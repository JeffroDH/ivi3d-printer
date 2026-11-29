# Toolhead GD32E103

The FDM / laser / CNC toolhead board uses a GigaDevice **GD32E103TBU6**: Cortex-M4, 128 KB flash, 32 KB SRAM, built-in CAN, QFN36 **[O][D]**. The CAN transceiver is a **SIT3051**. This is a different chip from the mainboard's [GD32E230](gd32.md) soft-power controller.

A 2026-11-29 read-only SWD image is in [firmware/toolhead_dump/](../firmware/toolhead_dump/README.md). The notes below are from that image **[V]** unless marked otherwise.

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

## Image

Used flash is 8960 bytes (`0x08000000`–`0x080022FF`); the rest of the 128 KB is `0xFF`. There are no printable strings and no serial number, key, or Wi-Fi credential. The head serial the motion controller prints is in STM32 EEPROM, not in this image and not on CAN ([stm32.md](stm32.md#can-toolhead)).

An `A0` type-and-version query is answered with five bytes: `A0`, type **1**, firmware **1.1**, hardware **1**, all hardcoded. The motion controller maps type 1 to `info:Head Laser`. Whether the board that produced this dump was the FDM head or the laser head was not checked against `M2051` at the time of the read.

## CAN receive

The only peripheral ISR that is not a default `b .` stub is **CAN RX0** (`USB_LP_CAN_RX0` at `0x080001B0`). Timer interrupts are unused.

On each RX0 interrupt the firmware reads FIFO 0 into a message struct at `0x20000038` (`0x08000A14`), then dispatches on data byte 0 (`0x0800102C`). Commands in `0xA0`–`0xB6` are a TBB switch; anything else returns without a reply.

PA11 and PA12 are set to alternate-function push-pull, and `AFIO_MAPR` is never written, which is this family's default CAN TX / RX map **[V]**. Board-level continuity of those pins to the SIT3051 is **[U]**. Bit timing in this image was not fully decoded; the motion controller side is 500 kbit/s, TX id `0x12`.

| Byte 0 | This image **[V]** |
|---|---|
| `A0` | Replies with type 1, firmware 1.1, hardware 1 |
| `A1` | No immediate reply. The main loop sends an `A1` status frame on its own, with bit 0 = RAM `0x20000000`, bit 1 = the `B4` fan flag at `0x20000001`, and a float value in bytes 4–7 |
| `B1` | Clamps the payload byte to 0–255 and writes `TIM2` CCR3 = period × byte / 255 |
| `B3` | Empty: returns without changing an output or the fan-0 flag |
| `B4` | Payload 0 drives PB6 low; any other value drives PB6 high, and stores that 0/1 at `0x20000001` |
| `B6` | Stores the u16 little-endian payload as a halfword at `0x20000018` |
| `B0` | Sets the `TIM2` auto-reload from `1 000 000 / u16` and a duty from the following bytes, then updates CCR3. The motion-controller command table does not list `B0` |
| `A2`, `A3`, `A6`, `A7`, `B2`, `B5`, and `B7`–`B8` | No-ops in this image |

## Fan output

The motion controller sends part-fan (P0) frames as `B3` 0/1 and heatsink-fan (P1) frames as `B4` 0/1 ([stm32.md](stm32.md#fans)).

In this image, **only `B4` drives a pin**. `0x080020D0` writes GPIOB BSRR `0x00000040` (set) or BRR `0x00000040` (reset): **PB6**, QFN36 pin 33 **[V][D]**. PB6 is initialized as a general-purpose push-pull output at 2 MHz, not as a timer alternate function. Boot sets it high. The main loop's `A1` report uses bit 1 for this pin; bit 0 (P0) is read from `0x20000000`, which this image never writes, so it stays 0.

`B3` is a branch to the dispatcher epilogue. There is no second fan GPIO in the command switch.

**PWM.** PB6's alternate function is `TIMER3_CH0` (STM32-style TIM4 channel 1) **[D]**, so the pin can do PWM if the firmware and AF were changed. This firmware does not: TIM4 is never clocked or configured, and the fan path only uses BSRR/BRR. The on/off behaviour matches the motion controller, which also treats `M106` `S` as zero vs non-zero.

A PWM output does exist, but not on the fan pin. `B1` (and `B0`) drive **TIM2 channel 3**, on **PA2** (QFN36 pin 9) configured as alternate-function push-pull. That is the laser / spindle power path on the motion-controller side, not P0 or P1.

PA6 is a separate GPIO push-pull output that the main loop toggles on a ~200-count timebase. That matches a status LED, not a fan; pin function on the board is **[U]**.

## Related

[stm32.md](stm32.md) · [architecture.md](architecture.md) · [tools.md](tools.md) · [firmware/toolhead_dump/](../firmware/toolhead_dump/README.md)
