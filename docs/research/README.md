# Research archive

Line-level evidence behind the topic docs. The summaries are [../stm32.md](../stm32.md), [../a33.md](../a33.md), [../gd32.md](../gd32.md), [../laser_head.md](../laser_head.md), [../fdm_head.md](../fdm_head.md), and [../cnc_head.md](../cnc_head.md).

| Path | Contents |
|---|---|
| [stm32/README.md](stm32/README.md) | Annotated disassembly of the update path and of the fan, CAN, serial, and watchdog functions |
| [stm32/bootloader/REPORT.md](stm32/bootloader/REPORT.md) | Bootloader from the 2026-11-10 SWD dump: boot decision, update protocol, settings, recovery |
| [stm32/supx_stream_output.txt](stm32/supx_stream_output.txt) | CRC check of the stock `.supx`, from [tools/stm32/supx_stream.py](../../tools/stm32/supx_stream.py) |
| [gd32/README.md](gd32/README.md) | GD32E230 listing, functions, peripherals, pseudocode. Image: [firmware/gd32_dump/](../../firmware/gd32_dump/README.md) |
| [laser_head/README.md](laser_head/README.md) | Laser-head GD32E103 annotated listing and thermistor table. Image: [firmware/laser_head_dump/](../../firmware/laser_head_dump/README.md) |
| [fdm_head/README.md](fdm_head/README.md) | FDM-head GD32E103 annotated listing, thermistor table, controller cross-reference. Image: [firmware/fdm_head_dump/](../../firmware/fdm_head_dump/README.md) |
| [cnc_head/README.md](cnc_head/README.md) | CNC-head STM32F103 annotated listing, ESC32 config page, upstream diff. Image: [firmware/cnc_head_dump/](../../firmware/cnc_head_dump/README.md) |
| [a33_fwaudit/README.md](a33_fwaudit/README.md) | A33 boot-chain and touchscreen-app audit bundles: extracted QML tree, Ghidra and scan scripts, follow-up checks, BootROM and U-Boot reference copies |
| [a33_uart_boot_20261107.log](a33_uart_boot_20261107.log) | Redacted ttyS2 capture: boot0 through the UI, plus the read-only shell session used to map processes and USB |

The STM32 flash, system ROM, OTP, and option bytes from 2026-11-10 are in [firmware/stm32_dump/](../../firmware/stm32_dump/README.md). The toolhead flash and option bytes are in [firmware/laser_head_dump/](../../firmware/laser_head_dump/README.md) (2026-11-29), [firmware/fdm_head_dump/](../../firmware/fdm_head_dump/README.md) and [firmware/cnc_head_dump/](../../firmware/cnc_head_dump/README.md) (2026-11-30). The GD32E230 flash from 2026-11-08 is in [firmware/gd32_dump/](../../firmware/gd32_dump/README.md), and the A33 `script.fex` is in [firmware/a33/](../../firmware/a33/README.md). eMMC images and rootfs dumps are not in the repo. Password hashes, SSIDs, and the printer serial stay out.
