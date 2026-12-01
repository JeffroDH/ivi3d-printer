# Firmware images and builds

Every folder has a README and a `SHA256SUMS`; run `sha256sum -c SHA256SUMS` inside it. Nothing here holds a password hash, Wi-Fi credential, SSH key, API key, chip UID or the printer serial.

| Folder | Contents |
|---|---|
| [Firmware/](Firmware/) | Stock IVI release: `firmware` (touchscreen app v1.222), `firmware.supx` (STM32 motion firmware), `config.ini` / `config2.ini` |
| [stm32_dump/](stm32_dump/README.md) | STM32 motion controller, read-only SWD dump (2026-11-10) |
| [gd32_dump/](gd32_dump/README.md) | GD32E230 soft-power MCU, read-only SWD dump (2026-11-08) |
| [laser_head_dump/](laser_head_dump/README.md) | Laser-head GD32E103, read-only SWD dump (2026-11-29) |
| [fdm_head_dump/](fdm_head_dump/README.md) | FDM-head GD32E103, read-only SWD dump (2026-11-30) |
| [cnc_head_dump/](cnc_head_dump/README.md) | CNC-head STM32F103, read-only SWD dump (2026-11-30) |
| [a33/](a33/README.md) | A33 board configuration, `script.bin` decoded to `script.fex` |
| [touchscreen_app/](touchscreen_app/README.md) | Patched and packed touchscreen app builds |
| [ivibridge_releases/](ivibridge_releases/README.md) | Built on-printer bridge releases and the PC bridge packages |

The A33 rescue kit binaries are in [tools/a33_rescue/out/](../tools/a33_rescue/README.md). eMMC images and rootfs dumps are not in the repo.
