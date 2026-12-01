# CNC head STM32F103 (ESC32-based spindle controller)

The CNC toolhead MCU is an **STM32F103 medium-density** part (DEV_ID `0x410`), Cortex-M3 r1p1, 128 KB flash by the size register **[V]**. It is not a GD32E103 like the [laser](laser_head.md) and [FDM](fdm_head.md) heads. The package marking was not recorded **[U]**. Its firmware is **AutoQuad ESC32 v1.5.0**, an open-source sensorless BLDC motor controller (GPL, `github.com/bn999/esc32`), modified by IVI to take commands over CAN and to run without a crystal **[V]**.

A 2026-11-30 read-only SWD image is in [firmware/cnc_head_dump/](../firmware/cnc_head_dump/README.md). The notes below are from that image **[V]** unless marked otherwise. Annotated listing, config page and upstream diff: [research/cnc_head/](research/cnc_head/README.md).

## SWD and IDs

Same 5-pin header labels, wiring and read-only rules as the laser head ([laser_head.md](laser_head.md#swd-header)). The SW-DP id differs, so the toolhead configs accept both `0x2BA01477` and `0x1BA01477`.

| Register | Value | Meaning |
|---|---|---|
| DPIDR | `0x1BA01477` | SW-DP, Cortex-M3 |
| DBGMCU_IDCODE | `0x20036410` | DEV_ID `0x410` (STM32F10x medium density), REV_ID `0x2003` |
| CPUID | `0x411FC231` | Cortex-M3 r1p1 |
| Flash-size register (`0x1FFFF7E0`) | `0xFFFF0080` | 128 KB |
| `FLASH_OBR` | `0x03FFFFFC` | Readout protection off. Option bytes `A5 5A FF 00…`, identical to the other heads |

Used flash: code and constants `0x08000000`–`0x0800AADB`, and the ESC32 config page at `0x0800FC00`–`0x0800FCBF`. The rest is `0xFF`. Strings are the upstream ESC32 CLI text (`ESC32 ver %s`, `1.5.0`, parameter names). No serial number, key or credential.

## What the firmware does

ESC32 drives a three-phase sensorless BLDC motor (the spindle) from six FET gate outputs, detecting back-EMF zero crossings with the ADC. IVI kept the motor-control core unchanged and replaced the input side:

- The ESC32 CLI, binary protocol, PWM-servo input and 1-Wire are no longer called. A polled CAN interface (and a matching 2-byte USART parser) takes their place.
- Speed is **open loop**: the controller sends a duty in percent; there is no RPM regulation (`STARTUP_MODE` 0 and the feed-forward terms are 0).
- The head reports itself as **type 2** (`info:Head CNC`), firmware 1.1, hardware 1, and returns a speed value on `A7`.

## Clocks

IVI added a new `rccInit` that runs from **HSI**: PLL = HSI/2 × 15 = **60 MHz**, APB1 30 MHz, APB2 60 MHz **[I]**, flash latency 2. There is no crystal start. The upstream `rccInit` is still called afterwards for its peripheral clocks, GPIO defaults (all analog), JTAG-off/SWD-on remap and ADC clock (PCLK2/6 = 10 MHz). Its upstream "turn HSI off" tail was removed **[V]**.

The CMSIS `SystemCoreClock` word stays at the upstream **72 000 000**. Code that derives timing from it therefore runs slow by 60/72 **[V]**:

- SysTick reload is 71 999, so the "1 ms" tick is **1.2 ms**. The run watchdog, LED timing and CAN poll use this tick.
- The FET PWM period is computed from `SystemCoreClock/2`, so the real switching frequency is 5/6 of the configured value (about 16.7 kHz for `SWITCH_FREQ` 20) **[I]** (timer clock 60 MHz versus 72 MHz upstream).

TIM2 (the microsecond timer used for commutation and timeouts) has its prescaler changed to 29, so it still counts at 2 MHz (0.5 µs) **[V]**. The USART baud rate is computed from the RCC registers rather than `SystemCoreClock`, so 115200 should be exact **[I]**.

The independent watchdog is **disabled**: `runIWDGInit` returns 0 and `runFeedIWDG` is empty.

## Pin map

FET, ADC and LED pins are upstream ESC32's; IVI's code uses the same port/pin constants **[V]** for the LEDs, test point and CAN. FET and ADC assignments are taken from upstream source and the unchanged init code **[I]**.

| MCU pin | Role |
|---|---|
| PA7 / PB0 / PB1 | Phase A / B / C low-side FET (GPIO) |
| PB6 / PB7 / PB8 | Phase A / B / C high-side FET (TIM4 PWM) |
| PA1 / PA2 / PA3 | Phase A / B / C back-EMF sense (ADC) |
| PA4 | Supply voltage sense (ADC) |
| PA5 | Shunt current sense (ADC) |
| PB3 | `statusLed` (active low) |
| PB4 | `errorLed` (active low) |
| PB15 | Debug test point (`ESC_DEBUG` build): driven low at boot, toggled on two of the six zero-crossing events while the motor runs |
| PA9 / PA10 | USART1 TX / RX, 115200 8N1. Whether the board brings these out is **[U]** |
| PA11 | CAN RX (input pull-up) |
| PA12 | CAN TX (AF push-pull) |
| PA13 / PA14 | SWDIO / SWCLK |

## CAN

IVI-added, **polled**, no CAN interrupt **[V]**:

- 500 kbit/s: prescaler 4, SJW 1 tq, BS1 6 tq, BS2 8 tq from 30 MHz PCLK1 (1+6+8 = 15 tq). The sample point is early, 7/15 ≈ 47 % (the GD32 heads use 73 %). Normal mode, automatic retransmission **off**, so a frame that loses arbitration or gets no ACK is dropped.
- Filter bank 0, 32-bit mask 0, FIFO 0: **accept-all**.
- Polled from SysTick every tick (1.2 ms): one FIFO 0 message at a time, then the dispatch.
- **Every frame the head sends uses standard id `0x12`** — the same id the controller transmits on. The controller accepts every id, so this works, but CNC replies cannot be told apart from controller frames by id on a sniffer.

### Command table

| Byte 0 | Payload | Effect **[V]** | Controller use |
|---|---|---|---|
| `A0` | — | Replies `A0 02 01 01 01` (type 2, firmware 1.1, hardware 1) | Type query |
| `A7` | — | Replies `A7 hi lo`: u16 speed value, big-endian | Spindle speed query |
| `B1` | 0–100 | Duty = byte × fetPeriod / 100, clamped to 0…fetPeriod. Applied immediately | Spindle power. The controller ramps it in 10 % steps every 300 ms after `B8 01` |
| `B8 01` | — | Duty 20 counts, state = RUNNING, start commutation at step 0 | Tool power on (`M3`) |
| `B8 02` | — | `runStop`: open-loop mode, duty 0; state = STOPPED | Tool power off (`M5`, with `B1 00` first) |
| `B7 01` / `B7 02` | — | Stop, all FETs off, then load one of two built-in commutation tables. Likely **rotation direction** **[I]** | Never sent by the controller |
| other | — | Ignored | — |

The `A7` value is written by IVI code in the ADC interrupt, once per electrical revolution. The interrupt has two zero-crossing blocks, apparently one per `B7` commutation table **[I]**. One stores `18 000 000 / Δt`, with Δt the TIM2 time in 0.5 µs ticks since the previous phase-B falling crossing; the other stores `60 000 / n` from a counter. For the configured 14-pole motor, mechanical RPM is `17 142 857 / Δt`, so the first form reads about 5 % above RPM **[I]**. Which path runs on this board, and the exact unit, are **[I]**. The value is not cleared when the motor stops.

### USART1

The upstream USART1 interrupt is replaced by a parser for the same 2-byte `B1` / `B8` / `B7` commands. `cliInit` still runs at boot and prints the upstream banner (`ESC32 ver 1.5.0`, `CLI ready.`) at 115200 baud. Nothing calls the CLI line handler or the binary-mode handler afterwards **[V]**; their code and strings are dead weight in flash.

## Run states and safety

States are upstream's: 0 DISARMED, 1 STOPPED, 2 NOCOMM, 3 STARTING, 4 RUNNING. The firmware boots in DISARMED (state 0 from zeroed RAM); IVI removed the upstream `runDisarm(STARTUP)` call and the arming requirement. `B8 01` goes straight to RUNNING from any state.

Kept from upstream, checked every tick:

- **Stall / lost sync:** if no zero crossing is seen for 250 ms while the duty is non-zero, the ESC disarms (reason 2, crossing timeout). Too many bad detections (`BAD_DETECTS_DISARM` 48) disarm with reason 1.
- **Current limit:** `MAX_CURRENT` 20 A through `runThrotLim`, which reduces the duty if the averaged shunt current goes over the limit.
- **Brown-out:** PVD at 2.2 V disarms (reason 4) and lights both LEDs.
- **Faults:** HardFault and the other fault handlers switch all FETs off and stop.

Not present:

- **No CAN timeout.** If the controller stops talking, the spindle keeps the last duty until a stall, fault or power loss.
- No PWM-input timeout (input mode is forced to CAN).
- No watchdog reset.

After a disarm, a fresh `B8 01` restarts the motor.

## Stored settings

The config page at `0x0800FC00` holds the 48 ESC32 parameters (`CONFIG_VERSION` 1.503). **Every value equals the ESC32 v1.5.0 default except `BAUD_RATE` = 115200** (upstream 230400). IVI's compiled-in defaults are identical to the stored page, so the page is factory default for this build and was never tuned. The full table is [research/cnc_head/config_page.tsv](research/cnc_head/config_page.tsv). Highlights:

| Parameter | Value |
|---|---|
| `STARTUP_MODE` | 0 (open loop) |
| `MOTOR_POLES` | 14 |
| `MAX_CURRENT` | 20 A |
| `SWITCH_FREQ` | 20 kHz configured (see [Clocks](#clocks)) |
| `SHUNT_RESISTANCE` | 0.5 mΩ |
| `ADVANCE` | 10° |
| `START_VOLTAGE` / `START_ALIGN_VOLTAGE` / `START_ALIGN_TIME` | 1.1 V / 0.9 V / 600 ms |
| `GOOD_DETECTS_START` / `BAD_DETECTS_DISARM` | 75 / 48 |
| `MIN_PERIOD` / `MAX_PERIOD` | 50 / 12000 µs |
| `PTERM` / `ITERM` | 0.25 / 0.0006 (RPM loop, unused in open loop) |
| `FF1TERM` / `FF2TERM`, `CL1TERM`–`CL5TERM` | 0 (no RPM or thrust calibration) |
| `FET_BRAKING` | 0 |

The config is only rewritten if the stored version is missing or older. In that case IVI's build would hang after the write: `configWriteFlash` still has upstream's "disable HSI and wait for it to stop" sequence, and HSI is the system clock here **[I]** (code path verified; not observed). The stored page matches the current version, so a normal boot does not take this path.

## Status LEDs

ESC32 has two LEDs, both active low: `statusLed` PB3 and `errorLed` PB4. What this firmware does with them **[V]**:

| Phase | PB3 status | PB4 error | PB15 test point |
|---|---|---|---|
| Boot, through the seven start-up beeps (about 0.7 s) | On | On | Low |
| Idle, DISARMED | Off | **Toggles every 100 ticks = 120 ms** (about 4 Hz blink) | Low |
| `B8 01`, RUNNING | Off | Left in whatever phase it was | Toggles with motor speed |
| `B8 02`, STOPPED | Off | Frozen (no toggle outside DISARMED) | Low or high, frozen |
| Disarm after stall / bad detects | Off | On, then blinking again | — |
| Brown-out (PVD) | On, stays on | On, then blinking | — |

So a CNC head powered from the SWD 3.3 V pin, booted normally, has **no output that blinks except PB4**. PB3 sits high and PB15 sits low, both solid. A **solid** LED on SWD power therefore means one of:

1. The visible LED is not on PB4: it is on PB3 wired active high, on PB15, or on a power rail **[I]**. This is the most likely explanation; the firmware is running normally in this case.
2. The firmware stopped during boot with both LEDs on, for example in a fault handler or the config-rewrite hang above. Nothing in the image leads there on a normal boot: the config page is current and the boot path has no other wait that can stall **[I]**.

The laser and FDM heads blink because their firmware toggles PA6 every 200 ms. The CNC firmware is a different program with different pins; it was not built from the same head code.

Which LED is fitted on the CNC board, and to which pin, is **[U]**; tracing the LED to the MCU (or watching PB4 with a meter) would settle it.

## Changes versus upstream ESC32 v1.5.0

Base is upstream commit `596ad16` (last v1.5.0 tree). Full list with addresses: [research/cnc_head/README.md](research/cnc_head/README.md#ivi-changes-versus-upstream).

1. HSI-only 60 MHz clock (new `rccInit`); TIM2 prescaler 29; HSI-off tail removed from the upstream `rccInit` but not from `configWriteFlash`.
2. `BAUD_RATE` default 115200.
3. CAN interface added: 500 kbit/s, polled from SysTick, TX id `0x12`, commands `A0`, `A7`, `B1`, `B7`, `B8`.
4. USART1 interrupt replaced by the same 2-byte command parser; CLI, binary mode, PWM input and 1-Wire not called; input mode forced to CAN.
5. No arming step; `B8 01` goes straight to RUNNING.
6. Speed measurement for `A7` added to the ADC interrupt.
7. Two selectable commutation tables (`B7`).
8. Built with `ESC_DEBUG` (PB15 test point).
9. Rebuilt with the ARM (Keil) toolchain and software float **[I]** from the scatter-load tables and library strings; upstream used GCC.

## For a future Klipper port

Klipper does not drive BLDC motors directly. Options are to keep this firmware and add the stock CAN commands to a host module, or flash upstream ESC32 (CAN input) and talk its protocol. Either way:

| Function | This board / protocol |
|---|---|
| MCU | STM32F103 medium density, 128 KB, no crystal (HSI) |
| CAN | 500 kbit/s, PA11 RX / PA12 TX. Head TX id `0x12` |
| Spindle on / off | `B8 01` / `B8 02` |
| Speed | `B1` 0–100 % duty, open loop. Ramp it from the host |
| Feedback | `A7` → u16 BE speed value |
| Direction | `B7 01` / `B7 02` **[I]** |

## Unconfirmed

- Package and board wiring: which LED is fitted, FET driver and gate wiring, shunt value on the board, whether USART1 is reachable.
- `B7` table meaning (direction is inferred from the two 6-step table sets).
- `A7` units.
- The real FET switching frequency (computed from code, not measured).

## Related

[laser_head.md](laser_head.md) · [fdm_head.md](fdm_head.md) · [stm32.md](stm32.md#can-toolhead) · [laser_cnc_gcode.md](laser_cnc_gcode.md) · [firmware/cnc_head_dump/](../firmware/cnc_head_dump/README.md) · [research/cnc_head/](research/cnc_head/README.md)
