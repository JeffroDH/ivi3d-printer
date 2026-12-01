# IVI3D A33 rescue kit

Offline build. On the board, FEL entry, the A33 identify, the mainline SPL DRAM init, U-Boot from RAM and the Linux RAM boot with a read-only microSD export over USB have worked. The eMMC did not initialise under the mainline DT; the two DT variants (v4a default, v4b conservative) in `out/` target that and are untested on the board. The remaining hardware verification list is in RESCUE.md.

The safest path is FEL plus a RAM boot: nothing is written to the eMMC. Steps are labelled R0 through W4.

- **RESCUE.md**: the runbook. Risk levels, safest-first paths, read steps vs write steps, how to enter FEL, the eMMC DT variants and the hardware verification list.
- **BUILD.md**: what was built vs only scripted, exact versions and sources, the safety audits and the QEMU test results.
- **out/**: the built binaries plus SHA256SUMS: U-Boot (current build and `u-boot-sunxi-with-spl-v3.bin`, the earlier build that has reached the prompt on the board), `zImage`, both rescue DTBs, the initramfs (`initramfs.cpio.gz`, `uInitrd`), the U-Boot scripts and `fel-sdboot.sunxi`. `ivi-rescue-sd-64M.img` is not in the repo (64 MiB). Its hash is in SHA256SUMS. Rebuild it from BUILD.md.
- **fel/**: the macOS sunxi-fel build, identify, RAM boot (`IVI_VARIANT=v4a|v4b`, `IVI_UBOOT=`), read-only UMS, eMMC imaging, and card makers.
- **initramfs/rootfs/**: rescue userspace scripts (`ivi-*`).
- **configs/, patches/, dts/, bootscripts/**: U-Boot and Linux configuration, the U-Boot read-only UMS and MUSB probe patches, the Linux sunxi-mmc override patch, the rescue DTs and U-Boot scripts.
- **build/build-all.sh**: a reproducible build. **sdcard/**: the Linux card-image builder. **tests/**: the QEMU harnesses, logs and results.

`sha256sum -c out/SHA256SUMS` checks every file in `out/` except the card image.

The kit contains no secrets and no backup image data. `known-good.txt` holds only sizes and MD5s.
