# Tools

| Path | What it is |
|---|---|
| [ivi_touch_nav/](ivi_touch_nav/README.md) | v0.2.0 touchscreen navigator. Runs on the computer, injects taps over SSH. Tests: `python3 -m unittest discover -s tools/ivi_touch_nav/tests -v` from the repo root, or from that directory |
| [stm32/supx_stream.py](stm32/supx_stream.py) | Offline: split `firmware.supx` into the bootloader frames the A33 sends, and check every CRC. Sends nothing |
| [stm32/bl_protocol_model.py](stm32/bl_protocol_model.py) | Offline: run those frames through the bootloader rules and compare with the SWD dump. Sends nothing |
| [stm32/bootloader_probe.py](stm32/bootloader_probe.py) | USB-C: `M997`, check `C4 05 B0 19 A2`, send `A4` to start the app. Never sends A1/A2/A3. Stop `ivi_bridge.py` first. `--go` required |
| [stm32/openocd_readonly.cfg](stm32/openocd_readonly.cfg) | Read-only SWD via `mem_ap`. No reset, halt, or `cortex_m` examine |
| [toolhead/toolhead_identify.cfg](toolhead/toolhead_identify.cfg), [toolhead/toolhead_dump.cfg](toolhead/toolhead_dump.cfg) | Read-only SWD for a toolhead MCU (GD32E103 on laser and FDM heads, STM32F103 on the CNC head), same `mem_ap` rules. Identify first; stop if readout protection is on. Committed images: [laser](../firmware/laser_head_dump/README.md), [FDM](../firmware/fdm_head_dump/README.md), [CNC](../firmware/cnc_head_dump/README.md) |
| [stm32/thumbdis.py](stm32/thumbdis.py) | Offline Thumb disassembly of a raw image. Needs the `capstone` module |
| [stm32/bldis.py](stm32/bldis.py), [stm32/blq.py](stm32/blq.py) | Bootloader listings and one decompiled function plus its literals. Offline |
| [a33/](a33/README.md) | `fb2png.py` (raw framebuffer to PNG) and `ivitap.sh` / `ivitap.c` (BusyBox and C tap helpers) |
| [a33_rescue/](a33_rescue/README.md) | A33 FEL and microSD rescue kit. FEL plus a RAM boot writes nothing. FEL, SPL, U-Boot and the Linux RAM boot have run on the board; eMMC access is not verified yet. Built binaries in `out/`; the 64 MiB card image is not in the repo |
| [rcc_repack/](rcc_repack/README.md) | Relocate the IVI-Main-Controller QML resource tree so patches can be any size. Sources only; the packed builds are in [../firmware/touchscreen_app/](../firmware/touchscreen_app/README.md) |
| [ivi_hook/](ivi_hook/README.md) | QML overlay for the touchscreen app: IviHook.qml (native job start and mid-job controls for ivibridge), the stock main window that declares it, the in-print Adjust page, the progress ring, and the Status page. Used with the rcc packer |
| [app_patches/](app_patches/README.md) | Touchscreen app builds (reference checksums) and `no_second_stop.py`, the 4-byte patch that removes the duplicate `M2411 S3` at job end |
| [command_map/](command_map/README.md) | Regenerators for [docs/data/stm32_app_commands.csv](../docs/data/stm32_app_commands.csv) |

The on-printer bridge that these tools support lives in [../a33_bridge/](../a33_bridge/README.md) (daemon, web UI, installer). The computer-side bridge is [../bridge/](../bridge/README.md).

Session procedure for the navigator: [docs/home_session/RUNBOOK.md](../docs/home_session/RUNBOOK.md).

`docs/supx_pack.py` still packs a raw STM32 image into a `.supx` file. It lives next to the format notes on purpose.
