# Laser head GD32E103

The laser toolhead board uses a GigaDevice **GD32E103TBU6**: Cortex-M4, 128 KB flash, 32 KB SRAM, built-in CAN, QFN36 **[O][D]**. The CAN transceiver is a **SIT3051**. This is a different chip from the mainboard's [GD32E230](gd32.md) soft-power controller.

A 2026-11-29 read-only SWD image is in [firmware/laser_head_dump/](../firmware/laser_head_dump/README.md). The notes below are from that image **[V]** unless marked otherwise. Annotated listing: [research/laser_head/](research/laser_head/README.md). The motion-controller side of the same protocol is [stm32.md](stm32.md#laser). The [FDM head](fdm_head.md) runs a close variant of this program; the [CNC head](cnc_head.md) is a different MCU and firmware.

## SWD header

A 5-pin **1.0 mm JST SH** header, labeled **DIO, CLK, RST, 3V3, GND** in that order **[O]**. Round test pads sit next to it. That pin order is not the same as the mainboard's lower GD32E230 header (DIO, 3V3, CLK, GND, RST).

The same limits as the STM32 apply: no reset, no halt, no erase, no program, no option-byte writes, and never clear readout protection. This unit is already unprotected (`FMC_OBSTAT` `0x03FFFFFC`, option-byte RDP `0xA5`); leave the option bytes alone anyway. Connect GND first, power the unplugged head from the probe's 3.3 V pin only, and leave RST and SWIM unconnected.

Read-only OpenOCD configs: [tools/toolhead/toolhead_identify.cfg](../tools/toolhead/toolhead_identify.cfg) and [tools/toolhead/toolhead_dump.cfg](../tools/toolhead/toolhead_dump.cfg). This ST-Link V2 clone needed `st-link vid_pid 0x0483 0x3748`.

| Register | Value | Meaning |
|---|---|---|
| DPIDR | `0x2BA01477` | SW-DP, Cortex-M4 |
| DBGMCU_IDCODE | `0x17120410` | GD32E103 |
| CPUID | `0x410FC241` | Cortex-M4 |
| Flash-size register (`0x1FFFF7E0`) | `0x00200080` | 128 KB flash, 32 KB SRAM |

Used flash is 8960 bytes (`0x08000000`–`0x080022FF`); the rest of the 128 KB is `0xFF`. There are no printable strings and no serial number, key, or Wi-Fi credential. The head serial the motion controller prints is in STM32 EEPROM, not in this image and not on CAN.

## Clocks and watchdog

IRC8M (8 MHz) feeds a PLL; `SystemCoreClock` is **120 MHz**. AHB is 120 MHz, APB2 is 120 MHz, APB1 is 60 MHz (div 2). APB1 timers run at 120 MHz. Flash wait states are 3. The FPU is enabled. SysTick is 1 ms.

The independent watchdog is started in `main`. Prescaler field 3 (÷32) and reload 600 give a timeout of `(600+1)×32 / f_LSI`. At the typical IRC40K of 40 kHz that is about **0.48 s**. The main loop reloads it every 200 ms, together with the LED blink. A hung MCU therefore resets, and a reset re-inits the laser PWM to duty 0. A quiet CAN host does not trigger this: the last `B1` duty keeps running.

## Pin map

QFN36 pin numbers are from the GD32E103Tx datasheet **[D]**. Board-level nets are **[U]** except where the firmware role is named.

| MCU pin | QFN36 | Firmware config | Role in this image |
|---|---|---|---|
| PA0 | 7 | Analog input, ADC0 IN0 | Temperature sense. Eight 12-bit samples are summed and interpolated through a 64-point NTC table (300 °C at low ADC down to −15 °C). Reported in the periodic `A1` float. Likely a module / heatsink thermistor; the 300 °C range looks like a shared hotend curve **[I]** |
| PA2 | 9 | AF push-pull, 50 MHz. TIM2_CH3 (0-based channel 2) | Laser power PWM, PWM mode 1 |
| PA6 | 13 | GPIO push-pull, 50 MHz | Status LED. The main loop toggles it every 200 ms |
| PA11 | 23 | Input pull-up, default CAN map | CAN RX |
| PA12 | 24 | AF push-pull, 50 MHz, default CAN map | CAN TX |
| PB6 | 33 | GPIO push-pull, 2 MHz | Heatsink fan, on/off only (`B4`) |
| PA13 / PA14 | 25 / 28 | Left at reset (SWD) | SWDIO / SWCLK |
| Other pins | — | Left at reset (analog input on this family) | Unused in this firmware |

No `AFIO_MAPR` write appears in the image, so CAN stays on the default PA11 / PA12 map and TIM2_CH3 stays on PA2. Continuity from those pins to the SIT3051 and the laser driver is **[U]**.

PB6's alternate function is `TIMER3_CH0` (STM32-style TIM4 channel 1) **[D]**, so the pin can do PWM if the firmware and AF were changed. This image never clocks TIM4 and only uses BSRR/BRR.

## CAN

500 kbit/s, confirmed from the init path: after a default `can_init`, the firmware calls a baud helper with **500000**. PCLK1 is 60 MHz. The helper selects prescaler 8, BS1 = 10 tq, BS2 = 4 tq, SJW = 1 tq (1+10+4 = 15 tq; 60 MHz / (8×15) = 500 kHz). Sample point 11/15 ≈ 73 %.

The RX filter is bank 0, 32-bit mask mode, mask 0, enabled, FIFO 0: **accept-all**. The incoming CAN id is not checked. FIFO 0 message-pending interrupt is the only CAN interrupt that is enabled.

The only live peripheral ISR is **CAN RX0** at `0x080001B0`. It reads FIFO 0 into `0x20000038` and dispatches on data byte 0.

**Every frame the head sends uses standard id `0x321`.** That was the missing head id on the motion-controller side. The controller transmits on id `0x12` and accepts every RX id, so the two ends interoperate.

## Command table

Dispatch is a TBB on `data[0] − 0xA0`. Valid range is `0xA0`–`0xB6`. Anything else returns without a reply.

| Byte 0 | Payload | Effect in this image **[V]** | Motion-controller use ([stm32.md](stm32.md#can-toolhead)) |
|---|---|---|---|
| `A0` | — | Replies `A0`, type **1**, firmware **1.1**, hardware **1** (all hardcoded), DLC 5 | Type-and-version query. Type 1 is `info:Head Laser` |
| `A1` | — | No immediate reply. The main loop sends an 8-byte `A1` every 20 ms (see below) | Status. Byte 1 bits 0–1 are documented as fan state; byte 2 as tool on/off; bytes 4–7 as °C |
| `A2` | — | No-op | Documented as a temperature frame. This image never sends `A2`; the °C value is in the periodic `A1` |
| `A3` | — | No-op | Info query (`M2080`) |
| `A4` | — | Replies `A4` plus the current PWM frequency as u16 LE (default 25000), DLC 3 | Not listed on the controller |
| `A5` | — | Replies `A5` plus the last `B1` power byte, DLC 2 | Not listed on the controller |
| `A6`, `A7` | — | No-op | Probe / CNC speed |
| `B0` | u16 LE Hz in bytes 1–2, u16 LE duty in bytes 3–4 | If the frequency changed: ARR = `1 000 000 / Hz`, CCR3 = ARR × duty / 255 | Not listed on the controller. Unused in normal laser jobs |
| `B1` | byte | Clamps to 0–255 and sets CCR3 = ARR × byte / 255. Stores the byte at `0x20000016` | Laser power after the 101-entry `S` table, or `M5` / pause / stop as `B1 00` |
| `B2` | 0/1 | **No-op** | Tool enable. Boot arming sends `B2 01`; `M104 S0` sends `B2 00`. This head does not gate the PWM on `B2` |
| `B3` | 0/1 | **No-op**. The P0 flag at `0x20000000` is never written | Part fan, FDM class only. The controller already sends nothing to a laser head |
| `B4` | 0/1 | 0 drives PB6 low; any other value drives PB6 high. Stores 0/1 at `0x20000001` | Heatsink fan P1, any class. With the auto-fan rule on, the controller forces `B4 01` every second |
| `B5` | — | No-op | — |
| `B6` | u16 LE | Stores the value at `0x20000018`. Nothing reads it | Hotend target °C on an FDM head |
| `B7`, `B8` | — | Outside the TBB; no-op | Controller `B8` is tool power 1/2. This head ignores it |

### Periodic `A1` (DLC 8, id `0x321`)

| Offset | Contents |
|---|---|
| 0 | `A1` |
| 1 | Bit 0 = P0 flag (always 0). Bit 1 = PB6 fan. Bits 2, 3, 5 stay 0 (their RAM sources are never written). Bits 4 and 6 (probe) are cleared |
| 2 | Last `B1` power byte (0–255), not a 0/1 | The controller prints this as `Current Status: ON/OFF`, so any non-zero power reads as ON |
| 3 | 0 |
| 4–7 | float32 temperature in °C from PA0 |

## Laser power path

TIM2 channel 3 on **PA2**, PWM mode 1, auto-reload preload on. Prescaler 119 gives a 1 MHz counter from the 120 MHz timer clock.

At init the firmware writes frequency 25000 Hz into `0x20000014` and calls the same path as `B0` with duty 0, then enables the timer. ARR is set to `1 000 000 / 25000` = **40**, not 39, so the actual PWM frequency is `1 MHz / 41` = **24.390 kHz**. Duty 255 produces CCR = 40, which is high for 40 of 41 ticks (about 97.6 %). Duty 0 is fully off. The timer is not enabled until after this duty-0 setup, so it does not start at the mid-init CCR.

`B1` is a linear duty: `CCR = ARR × min(byte, 255) / 255`. There is no extra ceiling, arming bit, or enable pin on the head. The motion controller's power-ceiling byte and `B2 01` arming live only on the STM32. If the head receives a non-zero `B1`, the PWM starts regardless of `B2` or `B8`.

The controller maps `M3 S` (0–100) through a 101-byte table and sends that table byte as `B1`. What the head does with the byte is therefore a 0–255 PWM duty, as the table layout suggested. `M5`, pause, and stop send `B1 00`, which this head treats as duty 0. A later bare `M3` on the controller re-sends the last S.

There is no door input on the head (the door switch is PE3 on the mainboard). There is no host-timeout that clears the PWM. The IWDG only helps if the MCU itself hangs.

## Fan

`B4` is the only fan output: **PB6** on/off. Boot sets it high. The auto-fan rule on the controller forces `B4 01` every second while a laser head is installed, so a `M107` only holds the fan off until the next 1 s tick unless `M2006 S0` was sent first.

## For a future Klipper port

This firmware speaks IVI's CAN protocol, not Klipper's. Replacing it with Klipper (or writing a host module that talks this protocol) needs:

| Function | This board / protocol |
|---|---|
| MCU | GD32E103TBU6, 128 KB flash, 32 KB SRAM, 120 MHz from IRC8M + PLL |
| CAN | 500 kbit/s, PA11 RX, PA12 TX, no remap. Head TX id **0x321**. Receives the controller on id `0x12` (filter is accept-all) |
| Laser output | PA2, TIM2_CH3, PWM ~24.39 kHz. Protocol: `B1 <duty 0–255>` is linear duty. `B0` can change frequency (u16 Hz + u16 duty) but the controller never sends it. Default 25000 in software, ARR off-by-one |
| Enable / arming | None on the head. `B2` and `B8` are ignored. Safety gating has to be on the host or in replacement firmware |
| Fan | PB6 GPIO, active high in this image (`B4` 0/1). Not PWM |
| Status LED | PA6 GPIO, firmware blinks at 2.5 Hz |
| Temperature | PA0 ADC IN0, 8-sample sum, table in [research/laser_head/thermistor_table.tsv](research/laser_head/thermistor_table.tsv). Reported as float °C in periodic `A1` |
| Identify | `A0` reply: type 1, firmware 1.1, hardware 1 |
| Watchdog | IWDG ~0.48 s at 40 kHz LSI, kicked every 200 ms |

## Unconfirmed

- Board-level continuity: PA11/PA12 to the SIT3051, PA2 to the laser driver, PB6 to the fan, PA6 to the LED, PA0 to a thermistor, and the thermistor's physical location.
- LSI (IRC40K) exact frequency, so the IWDG timeout is nominal.
- Whether PA11/PA12 are named as CAN in every package table; the firmware uses the family's default AF map and never remaps.
- RCU enable word `0x71A` (APB1 bit 26) is clocked with the CAN block; the bit's role is unclear.
- `B6`, `A2`–`A3`, `A6`–`A7`, and the unused A1 flag bytes look like leftovers from a shared head codebase. They have no effect here.
- Live behaviour on the machine (actual optical power vs `B1` duty, connector pinout) has not been measured.

## Related

[stm32.md](stm32.md) · [fdm_head.md](fdm_head.md) · [cnc_head.md](cnc_head.md) · [architecture.md](architecture.md) · [tools.md](tools.md) · [firmware/laser_head_dump/](../firmware/laser_head_dump/README.md) · [research/laser_head/](research/laser_head/README.md)
