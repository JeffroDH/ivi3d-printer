# A33 firmware audit bundles (2026-11-07)

Working material behind the A33 boot-chain and touchscreen-app notes in [docs/a33.md](../../a33.md). Each bundle is a gzip tarball; `sha256sum -c SHA256SUMS` checks them. No eMMC image, rootfs dump, password hash, Wi-Fi credential or printer serial is in them.

| File | Contents |
|---|---|
| `qrc_full_20261107.tgz` | Every QML and resource file extracted from the stock app's Qt resource tree (`files/qml/…`), with `manifest.tsv` (path, size, hash) and the list of files an earlier scan missed |
| `ivi3d_fwaudit_scripts_20261107.tgz` | Ghidra scripts (`Seed.java`, `DumpAll.java`), the command scanner, caller and annotation scripts, and their outputs (`hashes.txt`, `boot0.calls.tsv`, `uboot.calls.tsv`) |
| `ivi3d_fwaudit_followup_20261107.tgz` | Follow-up checks: MBR/script check, U-Boot environment parser with the parsed p5 environment, caller cross-reference, and the audit summary |
| `ivi3d_source_audit_copies_20261107.tgz` | Reference copies of public sources used in the audit: U-Boot sunxi docs, `bootinfo.c`, `fel-sdboot.S`, and write-ups on Allwinner boot |
| `ivi3d_brom_research_sources_20261107.tgz` | BootROM, eGON and FEL references: `sunxi_image.h`, `spl.h`, linux-sunxi wiki pages, a U-Boot board excerpt, and text from the A33 user manual |

Scripts in the bundles use the paths of the machine they ran on as defaults; pass your own paths as arguments.

The decoded board configuration (`script.fex`) is in [firmware/a33/](../../../firmware/a33/README.md).
