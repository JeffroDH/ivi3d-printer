# CNC-head STM32F103 firmware analysis, offline only

**Input:** a 131072-byte flash image, base `0x08000000`. SHA-256 `05df3c1a24a263a19c431d48612d849c9649c0125160765a6173ab3a866d5035`. A second read of the same chip was byte-identical. The image is [firmware/cnc_head_dump/](../../../firmware/cnc_head_dump/README.md). No hardware was touched for this write-up. Current-knowledge page: [docs/cnc_head.md](../../cnc_head.md).

**Method:** recursive-descent Thumb/M-class disassembly (Capstone) from every vector, call target, code-pointer literal and TBB case, with peripheral literals annotated from the STM32F1 register map. The version string and parameter names identify AutoQuad ESC32 v1.5.0; functions were mapped by hand against the upstream source at commit `596ad16` (`github.com/bn999/esc32`, the last v1.5.0 tree, August 2013). The compressed `.data` image and `configLoadDefault` were run in a CPU emulator (no peripherals) to read initial RAM values and the compiled-in defaults.

## Files

| File | Content |
|---|---|
| `listing.s` | Annotated listing of `0x08000000`–`0x0800AAFF`. About 54 % is reached as code; the unreached part is mostly the dead CLI / binary-mode code, its tables and strings, and the soft-float library's unused entry points |
| `config_page.tsv` | The 48 stored ESC32 parameters at `0x0800FC00`, with upstream and IVI compiled-in defaults |

## Flash map

| Range | What |
|---|---|
| `0x08000000`–`0x080000EB` | Vector table (59 words, STM32F10x medium density) |
| `0x080000EC`–`0x0800A82F` | Code, literal pools, CLI strings and tables, commutation tables (`0x0800A0C0`, `0x0800A168`) |
| `0x0800A830`–`0x0800A853` | Scatter-load region table (one compressed RW region, one zero-init region) |
| `0x0800A854`–`0x0800AADB` | C-library ctype tables and the compressed `.data` image (`0x0800A994`) |
| `0x0800AADC`–`0x0800FBFF` | `0xFF` |
| `0x0800FC00`–`0x0800FCBF` | ESC32 config page, 48 × float32 (flash page 63) |
| `0x0800FCC0`–`0x0801FFFF` | `0xFF` (the upper 64 KB is beyond the 64 KB that the F103x8 datasheet guarantees, but the size register reports 128 KB) |

RW: 0x3C8 bytes decompressed to `0x20000000` by `0x0800016C`; ZI: 0x22B0 bytes at `0x200003C8` cleared by `0x080001C8`. Initial SP `0x20002678`, reset `0x080002AD`. `SystemCoreClock` (`0x20000014`) initialises to 72000000 and is never updated.

## Key SRAM

| Address | Role |
|---|---|
| `0x20000014` | `SystemCoreClock` (72 000 000, stale; real clock 60 MHz) |
| `0x2000023C`…`0x200002C8` | Six 7-byte commutation arrays in RAM, reloaded by `B7` |
| `0x200002E4` | CAN RX buffer |
| `0x200002F8` | `fetPeriod` (PWM period in timer counts; `B1` scale) |
| `0x20000300` | `fetDutyCycle` |
| `0x2000034C` | `state` (0 DISARMED, 1 STOPPED, 2 NOCOMM, 3 STARTING, 4 RUNNING) |
| `0x2000034D` | `inputMode`, forced to 3 (CAN) |
| `0x2000034E` | Commutation table select (0 / 1) from `B7` |
| `0x20000350` | `A7` speed value |
| `0x20000334` / `0x20000338` / `0x2000033C` | `errorLed` PB4 / `statusLed` PB3 / `tp` PB15 handles |
| `0x20000380` | `runMilis` (SysTick count) |
| `0x200003AC` | Disarm reason |
| `0x200003AF` | `runMode` |
| `0x200005D8` | `p[]`, the 48 config floats |
| `0x20000E98` / `0x20000329` | USART1 frame buffer / index |

## Vector table and ISRs

| Vector | Address | Work |
|---|---|---|
| `SysTick` | `0x080046AC` | Empty IWDG feed, `runMilis`++, averages, `runWatchDog` and `runThrotLim` (or servo), then `ivi_can_poll_dispatch` |
| `DMA1_Channel1` | `0x0800390C` | ADC block done: back-EMF averaging, zero-crossing detection, commutation scheduling, IVI speed value, `tp` toggle |
| `TIM2` | `0x08004960` | Microsecond timer compare: commutation and delayed events |
| `TIM1_CC` | `0x080048B4` | Upstream PWM-input capture. `pwmInit` is not called, so this stays idle |
| `USART1` | `0x08004DC8` | IVI 2-byte `B1` / `B8` / `B7` parser |
| `DMA1_Channel4` | — | USART1 TX DMA (upstream serial driver) |
| `PVD` | `0x080043B8` | `runDisarm(4)`, both LEDs on |
| HardFault / MemManage / BusFault / UsageFault | `0x08004244` / `0x080042F0` / `0x08003250` / `0x08005288` | FETs off (bit-band and BSRR writes), then loop |

There is no CAN interrupt.

## Boot sequence (`main`, `0x08007A88`)

1. `ivi_rccInit_hsi_pll_60mhz` (`0x080047D4`), then upstream `rccInit` (`0x08008528`): bootloader check (BKP magic `0xDECEA5ED`), fault enables, peripheral clocks, all GPIO analog, SWJ JTAG-off, `RCC_ADCCLKConfig(PCLK2/6)`, `RCC_ClearFlag`. Upstream's HSI-off and wait loop is gone.
2. `digitalInit` PB3 (`statusLed`), PB4 (`errorLed`), PB15 (`tp`, driven low). Both LEDs are on from here.
3. `timerInit` (`0x08009118`, TIM2 prescaler 29), `configInit` (`0x08006C74`), `adcInit` (`0x08005744`), `fetInit` (`0x0800710C`), `serialInit(…, 115200)` (`0x08005004`), `runInit` (`0x080087A4`, SysTick reload `72000000/1000 − 1`, PVD), `cliInit` (`0x08006B1C`, banner only).
4. `ivi_can_init_500k(SJW 1, BS2 8, BS1 6, prescaler 4, mode normal)` (`0x080034BC`): PA12 AF_PP, PA11 IPU, `CAN_Init` (`0x08003388`, NART on), `CAN_FilterInit` (`0x08003280`, bank 0 mask 0, FIFO 0).
5. `inputMode = 3`, `runMode = 0`, table select 0, `fetSetDutyCycle(0)`.
6. `fetBeep` 200, 300, 400, 500, 400, 300, 200 (100 each).
7. `statusLed` and `errorLed` high (off). Idle loop.

Upstream's `owInit`, `runDisarm(REASON_STARTUP)` and `pwmInit` are not called.

## CAN path

| Address | Function |
|---|---|
| `0x08003844` | `ivi_can_rx_poll`: if FIFO 0 has a message, copy to `0x200002E4` and release |
| `0x08003880` | `ivi_can_tx_id_0x12`: StdId = ExtId = `0x12`, standard data frame, mailbox write |
| `0x08005BA0` | `ivi_can_poll_dispatch`: compare chain on byte 0 (`A0`, `B1`, `B8`, `A7`, `B7`) |
| `0x080075E8` | `fetSetDutyCycle`: clamp 0…`fetPeriod`, store |
| `0x080076B0` | `fetStartCommutation` |
| `0x08008C08` | `runStop` |
| `0x0800760C` | `fetSetStep` |

## Motion-controller cross-reference (STM32 image)

| Address | What |
|---|---|
| `0x080260AA` | Spindle on: `B8 01`, then `B1` ramped up in 10 % steps every 300 ms to the target (clamped to 100) |
| `0x08026084` | Spindle off: `B1 00`, then `B8 02` |
| `0x0802606C` | `B8 01` alone |
| `0x0801977C` | `A7` query; the RX parser reads the u16 big-endian reply |

The controller never sends `B7`.

## IVI changes versus upstream

| Area | Upstream v1.5.0 | This image |
|---|---|---|
| Clock | HSE 8 MHz × 9 = 72 MHz | HSI/2 × 15 = 60 MHz (`0x080047D4`); upstream `rccInit` kept for peripherals, HSI-off tail removed |
| `SystemCoreClock` users | Correct at 72 MHz | Still 72 MHz: SysTick 1.2 ms, FET period 5/6 of nominal frequency |
| TIM2 prescaler | 35 | 29 (keeps 2 MHz) |
| `BAUD_RATE` default | 230400 | 115200 (code and stored page) |
| Inputs | PWM, UART CLI, binary, I2C/1-Wire | CAN (polled from SysTick) and a 2-byte USART parser; CLI banner only |
| Arming | Required before `start` | None. `B8 01` sets RUNNING directly |
| Speed feedback | Telemetry over CLI / binary | `A7` u16, IVI computation in the ADC ISR |
| Commutation | One fixed table | Two RAM tables selectable with `B7` |
| Build | GCC | ARM / Keil-style scatter loading, compressed RW, ARM C library strings, software float **[I]** |
| Debug | `ESC_DEBUG` optional | Built with `ESC_DEBUG` (PB15 test point) |
| IWDG | Off by default | Off (stubs) |
| `configWriteFlash` | HSI off + wait (HSE is the clock) | Unchanged, so it would wait forever on this HSI-clocked build **[I]** |

## Annotated listing

See `listing.s`. Function labels follow upstream ESC32 names where the match is clear and carry an `ivi_` prefix for IVI-added code.
