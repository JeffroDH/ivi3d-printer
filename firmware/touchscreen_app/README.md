# Touchscreen app builds (IVI-Main-Controller)

ARM EABI5 ELF builds of `/userapp/app/IVI-Main-Controller` (Qt 5.9.6, not stripped). The stock app is [firmware/Firmware/firmware](../Firmware/firmware) (v1.222, 776,920 bytes). `sha256sum -c SHA256SUMS` checks the files.

| File | Bytes | What |
|---|---|---|
| `IVI-Main-Controller.extrude` | 776,920 | Same-size in-place patch of the stock app: the Filament page labels read "Extrude Speed" and "Extrude Distance" instead of "Jog …" |
| `IVI-Main-Controller.fansync` | 776,920 | Same-size in-place patch: the fan switch on the Filament and Status pages follows the bridge. **The baseline for every packed build** ([tools/rcc_repack/](../../tools/rcc_repack/README.md)) |
| `IVI-Main-Controller.nativeprint` | 776,920 | Same-size in-place native-print patch on top of fansync, without resource relocation |
| `IVI-Main-Controller.rccpack` | 1,106,786 | First relocated-resource build from fansync with [rcc_repack](../../tools/rcc_repack/README.md) |
| `IVI-Main-Controller.rccpack019` | 1,100,493 | Hook build paired with ivibridge 0.1.19 |
| `IVI-Main-Controller.rccpack020` | 1,109,560 | Adds the slicer-progress display (ivibridge 0.1.20) |
| `IVI-Main-Controller.rccpack021` | 1,110,159 | Hook, slicer progress and Status-page fan sync |
| `IVI-Main-Controller.rccpack022` | 1,110,499 | 021 plus the Complete button that only closes the page |
| `IVI-Main-Controller.rccpack023` | 1,110,499 | 022 with the 4-byte `no_second_stop.py` patch (no second `M2411 S3` at job end). Current build |

How 021–023 are produced from the sources, and their reference hashes: [tools/app_patches/](../../tools/app_patches/README.md). QML sources: [tools/ivi_hook/](../../tools/ivi_hook/README.md). Repacking always starts from `IVI-Main-Controller.fansync`, never from a packed file.

Install path on the printer: `/userapp/app/IVI-Main-Controller`. Keep the stock file to roll back.
