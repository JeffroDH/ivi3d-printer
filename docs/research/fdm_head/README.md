# FDM-head GD32E103 firmware analysis, offline only

**Input:** a 131072-byte flash image, base `0x08000000`. SHA-256 `f62fba86356fb3ab19c3bf74acac8052487255f648659b34286b5187577a3542`. A second read of the same chip was byte-identical. The image is [firmware/fdm_head_dump/](../../../firmware/fdm_head_dump/README.md). No hardware was touched for this write-up. Current-knowledge page: [docs/fdm_head.md](../../fdm_head.md).

**Method:** recursive-descent Thumb/M-class disassembly (Capstone), starting from every vector, call target, code-pointer literal, and TBB case. Peripheral literals are annotated from the GD32E103 / STM32F1 register map. Functions were matched against the [laser-head listing](../laser_head/README.md) by instruction sequence; most are identical. The motion-controller side was read from the 2026-11-10 STM32 image ([firmware/stm32_dump/](../../../firmware/stm32_dump/README.md)).

## Files

| File | Content |
|---|---|
| `listing.s` | Annotated linear listing of the used flash (about 85 % reached as code; the rest is tables and pools) |
| `thermistor_table.tsv` | 64-entry PA0 lookup: 8-sample ADC sum vs °C. Same values as the laser head |

## Flash map

| Range | What |
|---|---|
| `0x08000000`–`0x0800014F` | Vector table (84 words) |
| `0x08000150`–`0x08002443` | Code and literal pools |
| `0x08002444`–`0x08002543` | 64-entry thermistor table (u16 ADC sum, int16 °C) |
| `0x08002544`–`0x0800254B` | Clock prescaler shift table |
| `0x0800254C`–`0x08002603` | CAN bit-timing search table (same as the laser's) |
| `0x08002604`–`0x08002623` | Scatter-load region table |
| `0x08002624`–`0x0800265F` | `.data` initial values (60 bytes) |
| `0x08002660`–`0x0801FFFF` | `0xFF` |

`.data` (0x3C bytes) is copied to `0x20000000`; BSS at `0x2000003C` is 0x454 bytes. Initial SP `0x20000490`, reset `0x08000165`. Initialised words: `0x20000030` = 120000000 (SystemCoreClock), `0x20000034` = 2000 (`B1` scale), `0x20000038` = 800 (unused). Everything else starts at 0.

## SRAM map

| Address | Size | Role |
|---|---|---|
| `0x20000000` | 1 | Fan P0 flag (`B3`), A1 b1 bit 0 |
| `0x20000001` | 1 | Fan P1 flag (`B4`), A1 b1 bit 1 |
| `0x20000002` | 1 | Heater flag (`B2`), A1 b1 bit 2. Not cleared by the over-temperature cut |
| `0x20000004` | 6 | Three u16 returned by `A3`. Never written |
| `0x2000000C` | 4 | Temperature, float °C (table + 1.0) |
| `0x20000010` | 4 | Float for A1 bit 5. Never written |
| `0x20000014` | 2 | "PWM frequency", 500, returned by `A4` |
| `0x20000016` | 1 | Last `B1` byte |
| `0x20000018` | 2 | `B6` target °C, int16 |
| `0x2000001C` | 4 | Next A1 deadline (ms) |
| `0x20000020` | 4 | Next LED / IWDG deadline (ms) |
| `0x2000002C` | 4 | Millisecond tick |
| `0x20000034` | 4 | `B1` scale (ARR value; set by `B0`) |
| `0x2000003C` | … | BSS, CAN RX message struct |

## Vector table and ISRs

Three live handlers; everything else is a `b .` default or a looping fault stub.

| Vector | Address | Work |
|---|---|---|
| `USB_LP_CAN_RX0` | `0x080001B0` | `can_receive` FIFO 0, then `can_dispatch` (`0x080010C0`) |
| `EXTI3` | `0x080001D0` | If line 3 pending: send `C0 <PA3>` (DLC 2), clear the flag |
| `SysTick` | `0x08000234` | Millisecond tick and a countdown word |

## Key functions

| Address | Name in listing | Notes |
|---|---|---|
| `0x08001868` | `main` | systick → CAN GPIO → CAN 500k → `board_init` → IWDG(600, ÷32) → LED → IWDG start → stores 500 at `0x20000014` → heater off → loop |
| `0x08000562` | `board_init` | PA2/PA3 inputs + EXTI3 falling; PA10; PA4/PA5; ADC PA0; PA6 LED; `tim2_ch3_pwm_init` (PA2 → AF_PP, PSC 119, ARR 15999, CCR 12000) |
| `0x08000924` | `can_gpio_init_PA11_rx_PA12_tx` | `gpio_init(GPIOA, 0x48 IPU, 50 MHz, PA11)`, `gpio_init(GPIOA, 0x18 AF_PP, 50 MHz, PA12)` |
| `0x080010C0` | `can_dispatch` | TBB on `b0 − 0xA0`, 23 cases |
| `0x08001360` | `periodic_temp_and_A1` | Read temp (+1.0), over-temp check, A1 every 20 ms |
| `0x080017EC` | `overtemp_cut` | If target > 0 and T > target + 10: PA10 low |
| `0x080017A0` | `heater_gate_PA10_set` | BSRR/BRR bit 10 |
| `0x08001CF8` | `b1_set_duty_percent` | Clamp 0–100, CCR3 = scale × d / 100 |
| `0x08001CB8` | `pwm_set_freq_and_duty` | `B0` path; never called at boot |
| `0x08000EE0` | `can_send_payload` | Standard id `0x321`, data frame |

## Motion-controller cross-reference (STM32 image)

| Address | What |
|---|---|
| `0x08019674` / `0x08019694` / `0x080196C8` / `0x08019700` / `0x08019738` | Senders for `B1`, `B2` (cached at `0x200012EE`, sent on change), `B3` (cache `0x20001320`), `B4` (cache `0x20001331`), `B6` (u16 LE) |
| `0x0801975E` | Generic two-byte sender |
| `0x08019614` / `0x0801977C` | `A3` and `A7` queries |
| `0x08019396`, `0x080193B2` | RX parser compares for `A7` and `C0` |
| `0x0801C2E0` | `setTargetHotend`: clamp to maxtemp − 15, send `B2` (target > 0) and `B6` |
| `0x0802EAF4` | Temperature ISR soft-PWM: counter at `0x20000272` wraps at 127; for class > 2 sends `B2 = (output ≠ 0)` at cycle start and `B2 00` when the counter reaches the output |

The controller never sends `B0`. `B1` comes only from the laser and spindle (`M3` / `M5`) paths.

## Clock tree

Same code as the laser head ([research/laser_head/](../laser_head/README.md#clock-tree)): IRC8M + PLL to 120 MHz, AHB 120, APB2 120, APB1 60 MHz, APB1 timers 120 MHz, flash wait 3, FPU on, SysTick 1 ms.

## Annotated listing

See `listing.s`. Function labels are in comments at each entry.
