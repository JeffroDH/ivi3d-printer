# FDM head GD32E103

The 3D-print (FDM) toolhead board uses a GigaDevice **GD32E103**, the same part family as the [laser head](laser_head.md): Cortex-M4, 128 KB flash, 32 KB SRAM, built-in CAN **[V]** (from the ID registers). The package marking was not recorded. QFN36 pin numbers below assume the same GD32E103TBU6 as the laser board **[I]**.

A 2026-11-30 read-only SWD image is in [firmware/fdm_head_dump/](../firmware/fdm_head_dump/README.md). The notes below are from that image **[V]** unless marked otherwise. Annotated listing: [research/fdm_head/](research/fdm_head/README.md). The motion-controller side is [stm32.md](stm32.md#can-toolhead).

## SWD and IDs

Same 5-pin header, wiring and rules as the laser head ([laser_head.md](laser_head.md#swd-header)). Read with [tools/toolhead/toolhead_identify.cfg](../tools/toolhead/toolhead_identify.cfg) and [tools/toolhead/toolhead_dump.cfg](../tools/toolhead/toolhead_dump.cfg). The head was unplugged and powered from the probe's 3.3 V pin.

| Register | Value | Meaning |
|---|---|---|
| DPIDR | `0x2BA01477` | SW-DP, Cortex-M4 |
| DBGMCU_IDCODE | `0x17120410` | GD32E103 |
| CPUID | `0x410FC241` | Cortex-M4 |
| Flash-size register (`0x1FFFF7E0`) | `0x00200080` | 128 KB flash, 32 KB SRAM |
| `FMC_OBSTAT` | `0x03FFFFFC` | Readout protection off. Option bytes `A5 5A FF 00…`, identical to the laser and CNC heads |

Used flash is 9824 bytes (`0x08000000`–`0x0800265F`); the rest is `0xFF`. There are no printable strings and no serial number, key, or credential.

## What the firmware does

It is the laser-head program with FDM outputs added. The SDK, clock setup, CAN driver, watchdog, LED blink, 20 ms status frame and thermistor table are the same code **[V]**. The head reports itself as **type 3** (`info:Head 3DP,0.3mm`), firmware 1.1, hardware 1.

The head does **not** run a temperature loop. It measures the hotend thermistor, reports it, and switches the heater gate on and off as the motion controller commands. The hotend PID runs on the STM32, which drives the gate with `B2 01` / `B2 00` as a slow software PWM ([below](#heater-control)). The only control decision on the head is an over-temperature cut-off.

## Clocks and watchdog

Identical to the laser head: IRC8M + PLL, **120 MHz** core, APB1 60 MHz, SysTick 1 ms, FPU on. IWDG prescaler ÷32, reload 600: about **0.48 s** at a nominal 40 kHz LSI. The main loop reloads it every 200 ms together with the LED toggle.

## Pin map

| MCU pin | QFN36 [I] | Firmware config | Role in this image |
|---|---|---|---|
| PA0 | 7 | Analog, ADC IN0 | Hotend thermistor. Eight 12-bit samples summed, 64-point table (same table as the laser), **+1.0 °C** added. Reported in `A1` / `A2` |
| PA2 | 9 | Floating input, then **re-initialised as AF push-pull TIM2_CH3** | Starts as an input (sensor), then TIM2 PWM init turns it into a 62.5 Hz output. `A1` bit 6 reads `NOT PA2`. See [PA2](#pa2-input-or-pwm) |
| PA3 | 10 | Floating input, EXTI3 falling edge, NVIC priority 2 | Probe switch. Falling edge sends `C0 <level>` at once. Also `A6` and `A1` bit 4 |
| PA4 | 11 | Push-pull 2 MHz | Fan **P1** (heatsink fan), `B4` on/off |
| PA5 | 12 | Push-pull 2 MHz | Fan **P0** (part-cooling fan), `B3` on/off |
| PA6 | 13 | Push-pull 50 MHz | Status LED, toggled every 200 ms (2.5 Hz blink) |
| PA10 | 22 | Push-pull 2 MHz, low at boot | **Heater gate**, `B2` on/off. High = heater on **[I]** (driver polarity not traced) |
| PA11 | 23 | Input pull-up, default CAN map | CAN RX |
| PA12 | 24 | AF push-pull 50 MHz | CAN TX |
| PA13 / PA14 | 25 / 28 | Reset default | SWDIO / SWCLK |

No `AFIO_MAPR` write: CAN and TIM2_CH3 stay on their default pins. Board nets beyond the firmware role (thermistor location, fan connectors, heater MOSFET) are **[U]**.

No filament-runout input exists in this firmware. The only digital inputs are PA2 and PA3.

## CAN

500 kbit/s, same driver and bit timing as the laser head (prescaler 8, BS1 10 tq, BS2 4 tq, SJW 1, 60 MHz PCLK1). Filter bank 0, mask 0: **accept-all**. FIFO 0 interrupt dispatches on byte 0. **Every frame the head sends uses standard id `0x321`**, the same id as the laser head. The controller sends on `0x12`.

### Command table

TBB on `data[0] − 0xA0`, range `A0`–`B6`. Other bytes are ignored.

| Byte 0 | Payload | Effect in this image **[V]** | Motion-controller use |
|---|---|---|---|
| `A0` | — | Replies `A0 03 01 01 01` (type 3, firmware 1.1, hardware 1), DLC 5 | Type query at boot and `M2051` |
| `A1` | — | No immediate reply; the periodic `A1` is below | — |
| `A2` | — | Replies `A2` + float32 °C, DLC 5 | Temperature frame |
| `A3` | — | Replies `A3` + three u16 LE, DLC 7. Nothing writes those words, so the reply is six zero bytes | Info query (`M2080`) |
| `A4` | — | Replies `A4` + u16 LE 500 (a stored "PWM frequency" value that does not match the real TIM2 rate) | Not sent |
| `A5` | — | Replies `A5` + last `B1` byte | Not sent |
| `A6` | — | Replies `A6` + PA3 level | Not in the controller's send list; it parses an `A6` reply |
| `B0` | u16 LE Hz, u16 LE duty % | TIM2 ARR = 1 000 000 / Hz (also stored as the `B1` scale), CCR3 = ARR × duty / 100 | Never sent |
| `B1` | 0–100 | If changed: CCR3 = scale × min(byte,100) / 100; stores the byte | Only from the laser and spindle (`M3` / `M5`) paths |
| `B2` | 0/1 | If changed: PA10 high (non-zero) or low (0); stores the flag | **Heater gate**, soft-PWM from the controller |
| `B3` | 0/1 | PA5 on/off | Fan P0 |
| `B4` | 0/1 | PA4 on/off | Fan P1 |
| `B6` | int16 LE | Target °C, used only by the over-temperature check | Sent by `M104`/`M109` with the target |
| `A7`–`AF`, `B5` | — | No-op | — |
| `B7`, `B8` | — | Outside the table; no-op | CNC only |

### Head-initiated frames

| Frame | When | Contents |
|---|---|---|
| `A1`, DLC 8 | Every 20 ms | b1: bit 0 P0 fan, bit 1 P1 fan, bit 2 `B2` heater flag, bit 3 (`B1` byte > 0 and `B2` flag), bit 4 PA3 level, bit 5 always 0, bit 6 `NOT PA2`. b2 last `B1` byte. b3 0. b4–7 float32 °C |
| `C0`, DLC 2 | PA3 falling edge | `C0 <PA3 level>` |

The controller reads `A1` bit 4 as the probe and bit 6 as probe-present ([stm32.md](stm32.md#can-toolhead)).

## Heater control

1. The STM32 runs Marlin's PID for the hotend. Its temperature ISR keeps a 7-bit soft-PWM counter (wraps at 127). For an FDM-class head it sends `B2 01` at the start of each cycle when the PID output is non-zero, and `B2 00` when the counter reaches the output **[V]** (mainboard image). The controller caches the last `B2` and only sends on change. The period is about 128 temperature-ISR ticks; the exact rate in Hz is **[I]**.
2. The head copies `B2` to PA10. It does no PID, no ramp and no duty of its own.
3. `M104`/`M109` also send `B6 <target>`. The STM32 clamps the target to `maxtemp − 15` before sending.

### Safety behaviour

- **Over-temperature cut-off:** each main-loop pass, if the `B6` target is above 0 and the measured temperature is above target + 10 °C, PA10 is driven low. The stored `B2` flag is not cleared, so `A1` bit 2 still reads 1 and a repeated `B2 01` is ignored as unchanged. The gate comes back on the next `B2 00` → `B2 01` pair if the temperature has dropped. With target 0 the check is off.
- **No absolute limit:** there is no fixed maximum temperature, no thermistor-open/short check, and no thermal-runaway logic on the head. Those are Marlin's job on the STM32.
- **No CAN timeout:** if the controller stops sending, PA10 keeps its last state. If the last frame was `B2 01`, the heater stays on until the over-temperature cut, a reset, or loss of power. The over-temperature cut only works if a `B6` target was received.
- **Watchdog:** a hung MCU resets in about 0.5 s, and boot drives PA10 low.
- Boot state: PA10, PA4 and PA5 low (heater and fans off if they are active-high **[I]**), PA2 PWM running at 75 %.

## PA2: input or PWM

Board init first sets PA2 and PA3 as floating inputs. It then runs the TIM2 channel 3 init copied from the laser firmware, which sets PA2 to AF push-pull with prescaler 119 (1 MHz), ARR 15999 and CCR 12000: a **62.5 Hz, 75 %** square wave from boot **[V]**. `B0` and `B1` change that duty, but the controller never sends either to an FDM head.

`A1` bit 6 is `NOT PA2` read back from the input register, so with the PWM running it reads 1 for about a quarter of each 16 ms period. The controller treats bit 6 as probe-present **[V]**. PA2 was most likely meant to stay a probe-present input and the PWM init is a leftover **[I]**. What PA2 drives on the FDM board is **[U]**; if it is a sensor input, the MCU is driving into it.

The `.data` word at `0x20000034` (the `B1` scale) starts at 2000, not 15999. A `B1 100` without a `B0` first would set CCR 2000, about 12.5 % **[V]**.

## Compared with the laser head

| | Laser | FDM |
|---|---|---|
| `A0` type | 1 (Laser) | 3 (3DP 0.3 mm) |
| TIM2_CH3 on PA2 | Laser power, ~24.4 kHz, `B1` 0–255 | 62.5 Hz 75 % from boot, `B1` 0–100, purpose unclear |
| `B2` | No-op | PA10 heater gate |
| `B3` / `B4` | No-op / PB6 fan | PA5 fan P0 / PA4 fan P1 |
| `B6` | Stored, unused | Over-temperature reference |
| `A2`, `A3`, `A6` | No-op | Temperature / six zero bytes / PA3 level |
| Probe | None | PA3 EXTI, `C0` push, `A1` bit 4 |
| Temperature | Table only | Table + 1.0 °C |
| Over-temperature | None | Gate off above target + 10 °C |
| Common | 120 MHz, CAN 500 kbit/s accept-all, TX id `0x321`, IWDG ~0.48 s, PA6 LED 2.5 Hz, 20 ms `A1`, same thermistor table, same option bytes |

## For a future Klipper port

| Function | This board / protocol |
|---|---|
| MCU | GD32E103 (128 KB / 32 KB), 120 MHz from IRC8M + PLL |
| CAN | 500 kbit/s, PA11 RX / PA12 TX, no remap. Head TX id `0x321`; controller `0x12` |
| Heater | PA10 on/off. Stock protocol: `B2 01/00` as soft-PWM from the host. Any replacement must add its own thermal protection |
| Thermistor | PA0 ADC IN0. Table: [research/fdm_head/thermistor_table.tsv](research/fdm_head/thermistor_table.tsv) (8-sample sum; stock adds +1 °C) |
| Part fan / heatsink fan | PA5 / PA4, GPIO on/off. Not on a timer channel in this image |
| Probe | PA3, low on trigger (falling-edge interrupt) **[I]** for polarity |
| PA2 | TIM2_CH3 capable; role on the board **[U]** |
| Status LED | PA6 |

## Unconfirmed

- Package and board nets (heater MOSFET on PA10 and its polarity, fan connectors on PA4/PA5, thermistor on PA0, probe on PA3, what PA2 connects to).
- The exact hotend soft-PWM period in seconds on the STM32.
- LSI frequency, so the IWDG timeout is nominal.
- `A4` 500, the `A3` words and `A1` bit 5 have no live source; they look like leftovers from the shared head code.

## Related

[laser_head.md](laser_head.md) · [cnc_head.md](cnc_head.md) · [stm32.md](stm32.md#can-toolhead) · [architecture.md](architecture.md) · [firmware/fdm_head_dump/](../firmware/fdm_head_dump/README.md) · [research/fdm_head/](research/fdm_head/README.md)
