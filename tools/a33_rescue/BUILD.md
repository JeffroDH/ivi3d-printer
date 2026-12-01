# IVI3D A33 rescue kit: what was built, versions, how to rebuild

Built offline on Debian 13 (trixie, x86_64), 2026-11-10 (America/Chicago).
No board was touched. The backup image itself was not used (a synthetic
64 MiB stand-in with the same partition types was used for tests).

## Built (binaries in `out/`, checksums in `out/SHA256SUMS`)

| Artifact | What | Built from |
|---|---|---|
| `u-boot-sunxi-with-spl.bin` | Mainline SPL + U-Boot for A33 (FEL or microSD at 8 KiB) | U-Boot **v2026.10** (commit 5508406582f6), `Sinlinx_SinA33_defconfig` + `configs/u-boot-ivi3d-rescue.fragment` + `patches/u-boot-0001-ums-force-read-only.patch` + `patches/u-boot-0002-sunxi-probe-musb-gadget-for-ums.patch` + `dts/sun8i-a33-sinlinx-sina33-u-boot.dtsi` (eMMC 4-bit, 25 MHz) |
| `u-boot-sunxi-with-spl.padded.bin` | Same, padded to a 1 KiB multiple for macOS raw-disk `dd` | |
| `zImage` | Linux **6.18.62** (longterm) | `sunxi_defconfig` + `configs/linux-ivi3d-rescue.fragment` + `patches/linux-0001-sunxi-mmc-ivi3d-emmc-sdr-overrides.patch` |
| `u-boot-sunxi-with-spl-v3.bin` | The previous U-Boot build, the one that has reached the U-Boot prompt on the board. Same patches, U-Boot DT without the eMMC changes. Not rebuilt by `build-all.sh`; `IVI_UBOOT=u-boot-sunxi-with-spl-v3.bin` selects it in `fel/fel-ramboot.sh` and `fel/fel-ums.sh` | |
| `sun8i-a33-ivi3d-rescue.dtb` | Rescue DT, variant v4a (default) | `dts/sun8i-a33-ivi3d-rescue.dts` (includes mainline `sun8i-a33-sinlinx-sina33.dts`) |
| `initramfs.cpio.gz`, `uInitrd` | RAM-only rescue userspace | BusyBox **1.37.0** static, e2fsprogs **1.47.3** static (`e2fsck`, `dumpe2fs`), `initramfs/rootfs/` scripts |
| `sun8i-a33-ivi3d-rescue-v4b.dtb` | Rescue DT, variant v4b (conservative eMMC) | `dts/sun8i-a33-ivi3d-rescue-v4b.dts` |
| `ivi-rescue.scr`, `fel-boot.scr`, `fel-boot-v4b.scr`, `fel-ums.scr` | U-Boot scripts | `bootscripts/*.cmd` |
| `fel-sdboot.sunxi` | 8 KiB eGON image that jumps to BootROM FEL | sunxi-tools commit 34dfa20f8284 (`bin/fel-sdboot.sunxi`, upstream prebuilt; disassembled and checked: `mrc p15 SCTLR; tst V; bx 0xffff0020`) |
| `ivi-rescue-sd-64M.img` | Bootable 64 MiB card image (boot test only). **Not in the git tree** (64 MiB). Its hash is in `out/SHA256SUMS`. Rebuild with the command below | `sdcard/make-sdcard-image.sh` |

`out/ivi-rescue-sd-64M.img` is not in the repo. Its sha256 in `out/SHA256SUMS` is `92b6e197dbcd0bcc9927bc058fb4188881afed974f2737dbac3f455b976ed5f0`. After the other `out/` files are present:

```
sdcard/make-sdcard-image.sh out out/ivi-rescue-sd-64M.img
```

`sha256sum -c out/SHA256SUMS` reports that file missing until the rebuild. The image is a rescue microSD. It is not an eMMC dump. No eMMC image is in this kit.

## Scripted only (not built or not run here)

- **sunxi-fel for macOS arm64.** It was not built: the Linux build host has no macOS SDK or toolchain, and Homebrew has no sunxi-tools formula (formulae.brew.sh/formula/sunxi-tools returned 404 on 2026-11-10). `fel/build-sunxi-fel-macos.sh` builds the same pinned commit natively with Homebrew `libusb dtc pkg-config`. The identical commit was built and run on Linux x86_64 here (`sunxi-fel v1.4.2-221-g34dfa20`, A33 = soc_id 0x1667 in `soc_info.c`).
- **All `fel/*.sh` and the `make-*-macos.sh` scripts** are syntax-checked only. They are untested on macOS, and none has run against a board.

## Toolchain

arm-linux-gnueabihf-gcc (Debian 14.2.0-19) 14.2.0 · GNU ld (GNU Binutils for Debian) 2.44 · glibc (armhf cross) 2.41 · Version: DTC 1.7.2 · mkimage 2025.01 (u-boot-tools) · QEMU 10.0.13 (tests).
Debian packages came from mirrors.kernel.org/debian, because the default deb.debian.org http mirror returned HTTP 500 from the build host.

## Source integrity

| Source | URL | SHA-256 |
|---|---|---|
| linux-6.18.62.tar.xz | https://cdn.kernel.org/pub/linux/kernel/v6.x/ | 490a7aedf1b355c565d3a6c05333ccccb5da82064eca46b590448a7099d7d651 |
| busybox-1.37.0.tar.bz2 | https://busybox.net/downloads/ | 3311dff32e746499f4df0d5df04d7eb396382d7e108bb9250e7b519b837043a4 |
| e2fsprogs-1.47.3.tar.xz | https://cdn.kernel.org/pub/linux/kernel/people/tytso/e2fsprogs/v1.47.3/ | 857e6ef800feaa2bb4578fbc810214be5d3c88b072ea53c5384733a965737329 |
| U-Boot v2026.10 | https://source.denx.de/u-boot/u-boot.git (tag) | commit 5508406582f6f7120dce0c4b3059819a41788db2 |
| sunxi-tools | https://github.com/linux-sunxi/sunxi-tools | commit 34dfa20f8284273085666436e4cac09af19646c8 |

The tarball hashes are pinned in `build/build-all.sh`. All three match the upstream published checksum files (kernel.org `sha256sums.asc` for Linux and e2fsprogs, busybox.net `.sha256`), checked 2026-11-10. The PGP signatures on those files were not verified.

## Rebuild

```
W=/path/to/workdir ./build/build-all.sh      # about 3 min on 8 cores from a warm tree
```
The package list is at the top of `build/build-all.sh`. The script fails if any safety audit below fails.

## Safety properties enforced at build time

**U-Boot** (`configs/u-boot-ivi3d-rescue.config.full`):
- `MMC_WRITE` and `SPL_MMC_WRITE` are off, and `mmc_write.o` is not built. `nm` shows no `mmc_bwrite`, `mmc_berase`, `env_save`, `fastboot_init` or `efi_set_variable_int`.
- `SUPPORT_EMMC_BOOT` is off, so there is no `mmc partconf` or `bootbus`.
- `ENV_IS_NOWHERE`, with no `saveenv`, `eraseenv` or `gpt` commands.
- There is no fastboot, DFU, EFI loader, network, LCD (video) or USB host (EHCI/OHCI/MUSB host, no `usb` command). U-Boot never powers the GL850G hub, CH340 or STM32 side. The U-Boot DT (`dts/sun8i-a33-sinlinx-sina33-u-boot.dtsi`) also disables `ehci0`/`ohci0`, forces the OTG controller to `dr_mode = "peripheral"` and removes every USB0 ID/VBUS GPIO and VBUS supply.
- The UMS LUN is forced read-only by patch 0001 (`initially_ro = 1`). Patch 0002 adds `board_usb_init()` to probe the MUSB gadget controller (device mode only); without it `ums` fails with "Controller uninitialized" in this NET-less build.
- `PREBOOT` runs only when FEL-booted, before the autoboot countdown: it sources the script `sunxi-fel` passed, or, if none was passed, runs `ums 0 mmc 1 || ums 0 mmc 0` (read-only). The build audit fails if `PREBOOT` mentions `usb start/reset`, fastboot, DFU or `mmc write/erase`.
- `bootcmd` loads `ivi-rescue.scr` from `mmc 0:1` only when not FEL-booted, otherwise stays at the prompt. It never scans the eMMC. The distro-boot variables are still defined, but nothing runs them.
- DRAM 408 MHz, ZQ 15291 (0x3bbb), ODT on. AXP223 at the stock `[power_sply]` values. `bootdelay=3`.

**SPL boot device:** the sunxi SPL boots only from the device the BootROM reports (`sunxi_get_boot_device`). There is no board fallback list, so SPL from SD never reads U-Boot from the eMMC.

**Kernel:**
- No USB serial, USB host (EHCI/OHCI), DRM, sound, Wi-Fi or networking. The USB host core itself (`CONFIG_USB`) is not built, and MUSB is gadget-only (`USB_MUSB_GADGET`; no `USB_MUSB_HOST`/`DUAL_ROLE`). The build audit checks this plus `USB_MUSB_SUNXI`, `PHY_SUN4I_USB`, `USB_LIBCOMPOSITE`, `USB_CONFIGFS_MASS_STORAGE`, `USB_F_MASS_STORAGE`, and in the DTB: OTG `dr_mode = "peripheral"` with its `extcon` (the Linux sunxi MUSB glue needs it), EHCI/OHCI disabled, and no usb0 ID/VBUS GPIO, AXP VBUS supply or usb1 VBUS supply on the PHY.
- **FEL boot (`ivi.boot=fel`) auto-starts `ivi-ums-ro start auto`** after the eMMC lock: eMMC exported `lun ro=1` + block device ro, microSD fallback if there is no eMMC (unmounted and set ro first), retry loops and a log. `confirm_typed` (every eMMC write) refuses while an export is bound.
- The DT disables the display, audio and USB host, keeps the SoC at the bootloader clock (no 1.1/1.2 GHz OPPs), and aliases the SD to `mmcblk0` and the eMMC to `mmcblk1`.
- `regulator_ignore_unused clk_ignore_unused` leave the PMIC rails as the bootloader set them.

**Userspace:**
- `/etc/rescue-init.sh` sets the eMMC and every partition read-only (`BLKROSET`) before the prompt. It mounts only the microSD.
- Nothing fscks or mounts the eMMC automatically.

## Off-target test (QEMU)

QEMU `orangepi-pc` emulates an Allwinner H3, a sun8i Cortex-A7 sibling. There is no A33 model in QEMU. The test booted **the same `zImage` and `initramfs.cpio.gz`** with the mainline H3 DTB and a 512 MiB emulated microSD. A loop device stood in for the eMMC, using the test-only `IVI_TEST_EMMC`/`IVI_TEST_KNOWN` variables, which are never set on the board. Driver: `tests/qemu_test.py`. **24/24 checks passed** on the current `zImage` and `initramfs.cpio.gz` (`tests/qemu_test_v4_results.txt`; the harness accepts a test SD that already holds a backup):
- **Detection and locking:** SD detected and mounted; the read-only lock blocks writes to the whole disk and to p7.
- **Read-only checks:** `ivi-verify` MATCH; `ivi-image-check` MD5, layout and needs_recovery detection.
- **Refusals:**
  - p7 from the raw image (journal not replayed);
  - a wrong confirmation phrase (still read-only afterwards);
  - a non-tty confirmation;
  - p5.
- **Writes and verification:**
  - p6 restore and read-back VERIFIED, then relocked;
  - `ivi-prep-p7`, then the p7 restore VERIFIED with a clean journal;
  - after deliberate corruption, `ivi-restore-full` VERIFIED and `ivi-verify` MATCH;
  - `ivi-fsck-p7` cleared needs_recovery;
  - `ivi-backup` verified.

**FEL auto USB export (`tests/qemu_fel_ums_test.py`): 19/19** (`tests/qemu_fel_ums_v4_results.txt`). Same QEMU H3 model, `ivi.boot=fel`, SD opened with `snapshot=on`. Phase A (stock H3 DT, OTG `dr_mode = "otg"`, so the gadget-only MUSB refuses to probe and there is no UDC): auto export announced; no eMMC, so the microSD is unmounted, set ro (disk + p1), raw writes to it fail; configfs LUN `ro=1` on `/dev/mmcblk0`; UDC retry loop logged, gives up after 6 tries; `stop` cleans up; eMMC path via the test hook on a loop device. Phase B (same DT with `dr_mode = "peripheral"`, as in the IVI DT): MUSB probes on QEMU's stubbed registers and registers `musb-hdrc.2.auto`; the gadget binds automatically with `ro=1`; eMMC write confirmations are refused while bound; with no host attached the soft-reconnect loop runs; `stop` unbinds. Not covered: a real host enumerating the device. Logs: `tests/qemu_fel_ums_*`.

**U-Boot UMS path (`tests/uboot_ums_qemu_h3.py`).** QEMU has no A33 and no MUSB model, so the same U-Boot v2026.10 tree was built for `orangepi_pc` (H3) with this kit's fragment minus the A33 DRAM/AXP lines, with and without patch 0002, and booted from an emulated SD card. `fel-ums.scr` was loaded to 0x43100000 and `fel_booted`/`fel_scriptaddr` set by hand, then `run preboot`:
- without patch 0002: `UMS: LUN 0 ...` then `Controller uninitialized` / `g_dnl_register failed` (matches the board: no USB device);
- with patch 0002: `Allwinner mUSB OTG (Peripheral)` and the UMS service loop runs until Ctrl-C;
- the script's eMMC-missing fallback (`mmc 1` absent on that board, so `mmc 0` is exported) and PREBOOT's built-in no-script branch both work.
Logs: `tests/uboot_ums_qemu_h3_*.log`. This does not test the A33 PHY, real USB enumeration, or the eMMC.

**Not covered by the test:**
- the A33 SPL, DRAM, PMIC or eMMC driver;
- U-Boot itself (it is A33-specific);
- FEL;
- the USB gadget (`ivi-ums-ro`, U-Boot `ums`);
- EXT_CSD reading.

The session log is `tests/qemu_session.log`. The stand-in eMMC layout is `tests/layout.sfdisk`.

`build/build-all.sh` restores `drivers/mmc/host/sunxi-mmc.c` from the tarball, applies `patches/linux-0001-sunxi-mmc-ivi3d-emmc-sdr-overrides.patch`, and builds both DTBs (v4a, v4b) and `fel-boot-v4b.scr`. `out/u-boot-sunxi-with-spl-v3.bin` is not rebuilt.
