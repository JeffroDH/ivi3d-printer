# Laser-head GD32E103 firmware analysis, offline only

**Input:** a 131072-byte flash image, base `0x08000000`. SHA-256 `6afeebc29d283f8d109590eab4eb3afee4b4783fdca098a52ffbbe3a66f3355b`. A second read of the same chip was byte-identical. The image is [firmware/laser_head_dump/](../../../firmware/laser_head_dump/README.md). No hardware was touched for this write-up. Current-knowledge page: [docs/laser_head.md](../../laser_head.md).

**Method:** recursive-descent Thumb/M-class disassembly (Capstone), starting from every vector, call target, code-pointer literal, and TBB case. Peripheral literals are annotated from the GD32E103 / STM32F1 register map.

## Files

| File | Content |
|---|---|
| `listing.s` | Annotated linear listing of the used flash |
| `thermistor_table.tsv` | 64-entry PA0 lookup: 8-sample ADC sum vs °C |

## Flash map

| Range | What |
|---|---|
| `0x08000000`–`0x0800014F` | Vector table (81 words used; unused slots are 0 or `Default_Handler`) |
| `0x08000150`–`0x080020E7` | Code and literal pools |
| `0x080020E8`–`0x080021E7` | 64-entry thermistor table (ADC sum, int16 °C) |
| `0x080021F0`–`0x0800229F` | CAN bit-timing search table |
| `0x080022A8`–`0x080022C7` | Scatter-load region table |
| `0x080022C8`–`0x080022FF` | `.data` initial values (56 bytes) |
| `0x08002300`–`0x0801FFFF` | `0xFF` |

`.data` is copied to `0x20000000` (0x38 bytes). BSS at `0x20000038` is 0x450 bytes (includes the CAN RX struct). Initial SP `0x20000488`.

`.data` words: `0x20000030` = 120000000 (SystemCoreClock), `0x20000034` = 2000 (default PWM period constant, then overwritten at init). Everything else starts at 0.

## SRAM map

| Address | Size | Role |
|---|---|---|
| `0x20000000` | 1 | A1 byte 1 bit 0 (P0 fan flag). Never written; stays 0 |
| `0x20000001` | 1 | A1 byte 1 bit 1 / `B4` fan state |
| `0x20000002` | 1 | A1 byte 1 bit 2. Never written; stays 0 |
| `0x2000000C` | 4 | Last temperature, float °C (A1 bytes 4–7) |
| `0x20000010` | 4 | Float flag for A1 bit 5. Never written; stays 0 |
| `0x20000014` | 2 | PWM frequency in Hz (default 25000) |
| `0x20000016` | 1 | Last `B1` power byte (also A1 byte 2) |
| `0x20000018` | 2 | `B6` u16 payload. Written, never read |
| `0x2000001C` | 4 | Next A1-send deadline (ms) |
| `0x20000020` | 4 | Next LED / IWDG-kick deadline (ms) |
| `0x20000024` | 1 | LED phase |
| `0x20000028` | 4 | Optional SysTick countdown, unused in the main path |
| `0x2000002C` | 4 | Millisecond tick |
| `0x20000030` | 4 | SystemCoreClock, 120000000 |
| `0x20000034` | 4 | Current TIM2 ARR (period ticks at 1 MHz) |
| `0x20000038` | … | CAN RX message struct (FIFO 0) |

## Vector table and ISRs

Every IRQ except `CAN_RX0` (`USB_LP_CAN_RX0` at `0x080001B0`) is `Default_Handler` (`b .` at `0x0800017E`), or a named fault stub that also loops. SysTick at `0x08000208` increments the millisecond counter and ticks a unused countdown word. Fault handlers (`NMI`, `HardFault`, `MemManage`, `BusFault`, `UsageFault`) loop. `SVCall`, `PendSV`, and `DebugMon` are empty `bx lr` or near-empty.

No TIMER, USART, I2C, SPI, EXTI, or DMA ISR does any work.

## Clock tree

`SystemInit` (`0x08000214`) enables the FPU (`CPACR`), turns on IRC8M, and calls the PLL setup (`0x080019BC` via `0x08001A7C`). Flash wait states are set to 3. `RCU_CFG0` bit 10 is set (APB1 /2). The PLL is started and selected as SYSCLK. `SystemCoreClock` in `.data` is **120 MHz**.

That gives AHB 120 MHz, APB1 60 MHz, APB2 120 MHz. APB1 timers are clocked at 2 × PCLK1 = 120 MHz because the APB1 prescaler is not 1. CAN uses PCLK1 = 60 MHz. SysTick uses the processor clock and reloads at `120000000/1000 − 1` (1 ms).

## Annotated listing

See `listing.s`. Function labels are in comments at each entry.
