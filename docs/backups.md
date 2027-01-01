# Backups and restore

No disk image belongs in this repo. The notes below say what was checked and which restore routes exist. None of the write routes is authorized.

## A33 eMMC (checked 2026-11-09)

A live `dd` of the running system, taken 2026-11-07 to the microSD card, is stored off-repo on the owner's drive. It is a full user-area image (3959422976 bytes) plus the two 2 MiB hardware boot areas. Zip CRC, the image manifest, and the boot-area checksums taken on the device all matched.

Partition table and mounts agree with [a33.md](a33.md#boot-chain): p1 FAT32 Wi-Fi files, p2 FAT16 logos, p5 environment, p6 kernel, p7 ext4 rootfs (512 MiB). `fsck_msdos -n` was clean on p1 and p2. `e2fsck -fn` on p7 needed a journal replay, which is expected for a copy taken while the filesystem was mounted read-write; after replay the only message was cosmetic padding on the inode bitmap.

Limits of this backup:

- It was taken **live**, with the UI running. The rootfs is not a quiescent snapshot, and it has never been restored onto a board.
- p1 may have been mid-write. autorun will format p1 if it fails to mount.
- The eMMC EXT_CSD boot-partition enable was not recorded, so which boot area the BROM actually uses is **[U]**.
- The image contains credential material (password hash, Wi-Fi config). That is why it stays off-repo.

A redacted console log from the backup session and from earlier read-only UART sessions is [research/a33_uart_boot_20261107.log](research/a33_uart_boot_20261107.log).

## A33 eMMC — clean read-only image (2026-11-10)

A second full user-area image, `IVI_eMMC_fel_20261110_210224.img`, is stored off-repo in `IVI_eMMC_fel_20261110_210224.zip`. The A33 was booted over FEL with rescue kit v4a ([tools/a33_rescue/](../tools/a33_rescue/README.md)), and the eMMC was exported read-only over USB. The filesystem was unmounted when this image was taken, so it is the preferred eMMC backup. This image differs from the 2026-11-07 live backup and contains only the user area, not the separate hardware boot areas.

- Size: 3959422976 bytes
- MD5: `08c4bf7f5f0354d5b8c8cc71002dc0b6` (matches the checksum saved with the image)
- SHA-256: `8a569759da48fb9b148a9ead9d776d62a11486cefeb9d70abba6cfb84b31d694`

It contains device-specific data and credentials and is not published.

## Sanitized A33 eMMC recovery image

A sanitized user-area recovery image (`IVI3D_A33_eMMC_recovery_sanitized.img.zst`) is prepared from the clean 2026-11-10 read-only FEL backup for community recovery. It is **not** stored in this Git tree; [download IVI3D_A33_eMMC_recovery_sanitized.img.zst](https://github.com/JeffroDH/ivi3d-printer/releases/download/a33-recovery-v1/IVI3D_A33_eMMC_recovery_sanitized.img.zst) from the [a33-recovery-v1 pre-release](https://github.com/JeffroDH/ivi3d-printer/releases/tag/a33-recovery-v1). Checksums are also available as [SHA256SUMS](https://github.com/JeffroDH/ivi3d-printer/releases/download/a33-recovery-v1/SHA256SUMS).

> **Untested on hardware:** restoring this image onto an A33 eMMC has **not** been tested on a physical printer. Keep a private, untouched backup of your own eMMC before writing anything.

### Scope and preserved regions

- Covers the full eMMC user area (`3959422976` bytes). It does **not** include the two separate 2 MiB eMMC hardware boot areas (`mmcblk0boot0` / `mmcblk0boot1`).
- Kept byte-identical to the clean stock backup: MBR / partition table, boot0, U-Boot, extended boot records, `p2` (boot logos), `p5` (U-Boot environment), and `p6` (Linux 3.4.39 kernel + ramdisk; checked for credentials with zero hits).
- Rebuilt cleanly on zero-filled storage so no deleted files, journal entries, or free-space remnants remain:
  - `p7` (ext4 rootfs, UUID `57f8f4bc-abf4-655f-bf67-946fc0f9f25b`, 106496 x 4096-byte blocks, Linux 3.4-compatible features `has_journal ext_attr resize_inode filetype extent sparse_super large_file uninit_bg`).
  - `p1` (FAT32 `/userdata/WifiFile`, UUID `0000-0007`, 4096-byte clusters) reformatted empty with `/tmp_files` recreated for `kore`.

### Sanitization changes and dummy values

| Item | Change / dummy value | Notes |
|---|---|---|
| `/etc/wpa_supplicant.conf` | Emptied to `ctrl_interface=/var/run/wpa_supplicant` and `update_config=1` | Saved Wi-Fi networks removed. |
| `/etc/shadow` (`root`) | Default password set to **`ivi3d`** (MD5-crypt `$1$` hash) | Change after restore. |
| `/userapp/app/config.ini` (and `.nnS218`, `.nnS219`) | `ID=DeviceUniqueCode0000000` | `hostname=sinlinx` is kept because `IVI-Main-Controller` (`GlobalFuntions::getHostName`) checks it to identify the A33 board. |
| `/etc/init.d/S30platform` | `eth0` MAC set to `02:00:00:00:00:01` | Locally-administered dummy. Broadcom/Ampak NVRAM files under `/sinlinx/wlan/` and `/lib/modules/3.4.39/` retain their shared vendor default MACs (`00:90:4c:07:71:12` and `00:90:4c:c5:12:38`). |
| `/userapp/printer_http_api/conf/printer_http_api.conf` and `.bak` | `bind 0.0.0.0 8080` | Both files store `0.0.0.0`. See HTTP API bind address below. |
| `/userapp/printer_http_api/cert/key.pem`, `server.pem` | Fresh 2048-bit RSA self-signed pair (`C=SE, O=kore autogen: printer_http_api, CN=localhost`) | **Public keypair** — regenerate per device if enabling TLS (stock config uses `tls no`). `/opt/qt-5.9.6/examples/websockets/sslechoserver/localhost.key` is an untouched stock Qt 5.9.6 example file. |
| History and caches | Removed `/.ash_history`, `/.cache/*`, `/tmp/*`, `/kore.pid` | Rebuilt automatically on boot. |

### Device-ID format

In `/userapp/app/config.ini`, `[Device] ID` is a 23-character string consisting of the literal 16-character prefix `DeviceUniqueCode` followed by 7 decimal digits (`DeviceUniqueCodeDDDDDDD`). `Checksum=false` in the same section is a boolean flag, not a hash of `ID`.

Static analysis of `IVI-Main-Controller`, `printer_http_api.so`, and `/userapp/script/autorun.sh` shows that `ID` is not read, validated, or transmitted by the touchscreen UI, printing path, or HTTP API; only `Guide`, `NeedCalibration`, `version`, and `hostname` are read from `/userapp/app/config.ini`.

### HTTP API bind address

The original 2026-11-10 image stores the printer's LAN address on port 8080 in `/userapp/printer_http_api/conf/printer_http_api.conf`, while `printer_http_api.conf.bak` stores `bind 127.0.0.1 8080`. The sanitized image stores `bind 0.0.0.0 8080` in both files.

The stock startup scripts are unchanged:

- `/userapp/script/autorun.sh`, run from `/etc/profile` during a non-SSH startup, copies `printer_http_api.conf.bak` over `printer_http_api.conf`.
- `/userapp/printer_http_api/timeStartKore.sh` waits for `kore` to be absent and for `wlan0` to have an IPv4 address, then rewrites the bind address to that `wlan0` address and starts `kore`.

Consequently, the HTTP API still listens on the printer's Wi-Fi address, port 8080, without TLS under the stock configuration. Setting the stored value to `0.0.0.0` does not by itself make the running service listen on all interfaces.

### Checksums

| File | Size (bytes) | SHA-256 |
|---|---|---|
| `IVI3D_A33_eMMC_recovery_sanitized.img` (decompressed) | `3959422976` | `a406f387690a15f2593bd75afedd745313c9482d37f9f204b1551f9349f7d42f` |
| `IVI3D_A33_eMMC_recovery_sanitized.img.zst` | `106142992` | `4c84fe3b58d70eafe62f0c68d01d6a9e4bfe4fc191754fe6e72f4dee27b4dcb7` |

Decompress before writing: `zstd -d IVI3D_A33_eMMC_recovery_sanitized.img.zst`.

### Post-restore setup

After restoring and booting via the serial console (`ttyS2`, 115200 8N1) or SSH:

1. **Change the root password:** run `passwd` (default is `ivi3d`).
2. **Configure Wi-Fi:** connect from the touchscreen Wi-Fi menu, or add a `network={ ... }` block to `/etc/wpa_supplicant.conf` and run `wpa_cli -i wlan0 reconfigure`.
3. **Set your device ID (optional):** edit `ID=` in `/userapp/app/config.ini` (and `.nnS218` / `.nnS219` if desired) using your unit's `DeviceUniqueCode` + 7-digit value; leave `hostname=sinlinx` unchanged.
4. **Regenerate the `kore` TLS keypair (recommended if enabling TLS):**
   ```sh
   openssl req -x509 -newkey rsa:2048 -nodes      -keyout /userapp/printer_http_api/cert/key.pem      -out /userapp/printer_http_api/cert/server.pem      -days 3650 -subj "/C=SE/O=kore autogen: printer_http_api/CN=localhost"
   chmod 600 /userapp/printer_http_api/cert/key.pem
   ```

## Restore routes (none authorized)

| Situation | Route |
|---|---|
| UI binary damaged, Linux still boots | ttyS2 shell. Copy a known-good `firmware` onto `/userapp/app/IVI-Main-Controller` from a stick. Do not run the USB update package if the goal is only to replace that one file: the package copies `script/` and `printer_http_api/` before its checks |
| Rootfs will not mount, console still reaches U-Boot or a rescue ramdisk | Restore individual partitions from the off-repo image. Do not `dd` p7 while it is the running root. Run `e2fsck` so the journal replays before relying on the copy |
| No boot at all | [tools/a33_rescue/](../tools/a33_rescue/README.md). Safest is FEL plus a RAM boot, which writes nothing (risk **R1**). Read-only UMS and a rescue microSD are the next paths. A card the BootROM ignores falls through to a normal stock boot (**W2**). Partition restores and a full user-area write are **W3** / **W4** and stay unauthorized. Stock `work_mode=0` on a card does not burn. OTG gadget was disabled in the live capture (`enable=0`), and the micro-USB wiring is **[U]** |
| Motion application damaged, bootloader intact | Gentlest routes, in order, are in [stm32.md](stm32.md#recovery). A same-version USB-stick package rewrites sectors 4–5 only and also works when an interrupted update has left the bootloader waiting. USB-C entry from a computer is confirmed (2026-11-10); the update stream itself has not been sent. `A4` starts the app and writes no flash. SWD is last |

`saveenv`, partition restores, FEL writes, and SD/eMMC image writes need an explicit decision before anyone runs them.

## A33 rescue kit

[tools/a33_rescue/](../tools/a33_rescue/README.md) is the FEL and microSD kit for the routes above. The safest path is FEL plus a RAM boot: the BootROM loads the rescue system into DRAM, and the eMMC is not written. Risk labels run from **R0** (read only) to **W4** (whole user-area write). QEMU checked the userspace scripts, 24 of 24, on a stand-in disk. SPL, DRAM, FEL, the USB gadget, and EXT_CSD reads have not been run on this board. The hardware verification list in [RESCUE.md](../tools/a33_rescue/RESCUE.md) is still open.

Built binaries that fit are in `tools/a33_rescue/out/`, with checksums in `SHA256SUMS`. The 64 MiB rescue card image is left out of the repo. Its sha256 stays in that file. Rebuild it from [BUILD.md](../tools/a33_rescue/BUILD.md). No eMMC image is in the repo.

## STM32

RDP on this unit is **level 0** (`FLASH_OPTCR` `0x0FFFAAED`), with no sector write protection. OTP is blank. The 2026-11-10 read-only SWD image is [firmware/stm32_dump/](../firmware/stm32_dump/README.md): 512 KB flash (two reads, one MD5), system ROM, OTP, and option bytes. `firmware.supx` is only the application, and those bytes match the dump from `0x08010000`. Sectors 0–1 are the bootloader. Sectors 2–3 are Marlin `V81` settings (sector 3 live, sector 2 an older copy, no serial number). A later M500 rewrites sector 3, so compare regions separately.

Recovery, gentlest first. The mechanisms are in [stm32.md](stm32.md#recovery).

1. **A33 package.** Settings → Update Firmware with a stock package whose `firmware.supx` MD5 matches `config2.ini`. Rewrites sectors 4–5 only. An interrupted update leaves an EEPROM "pending" record, and the bootloader then stays up for a re-send. Settings and the bootloader are not restored, and they are not erased by this path.
2. **USB-C from a computer.** Confirmed reachable on 2026-11-10 **[V]**: `M997\n` to the running app (`/dev/cu.usbmodem*`, product `BLACK_F407VE CDC in FS Mode`) re-enumerated the bootloader as `STM32 Virtual ComPort` in about 0.9 s, and a second `M997\n` returned `C4 05 B0 19 A2`. The A1/A2/A3 stream has not been sent. Stop `ivi_bridge.py` first; it holds the USB port while it runs. Start it again afterwards. `tools/stm32/bootloader_probe.py` does the entry check and the return, and does not send a write frame.
3. **`A4 02 AA AA AA AA 9F BD`** starts the app and writes no flash **[V]** on that USB-C session (no reply, app back within 4 s, touchscreen clean). Use this when the board is sitting in the bootloader.
4. **SWD**, last. Program the dump, or one region, and read it back. Programming erases. Do not write option bytes. The read pattern is [tools/stm32/openocd_readonly.cfg](../tools/stm32/openocd_readonly.cfg): `mem_ap` only, no reset, no halt, no `cortex_m` examine.
5. **ROM DFU** (BOOT0 high) remains a fallback. BOOT0 has not been found **[?]**. Clearing readout protection mass-erases the chip; this unit is already level 0, so that step does not belong in a restore.

## GD32

Two SWD reads of the 16 KiB flash matched. The image is [firmware/gd32_dump/](../firmware/gd32_dump/README.md); the SHA-256 and the listing are in [gd32.md](gd32.md). Option bytes were not read. The listing is not a restore procedure.

## Related

[a33.md](a33.md) · [stm32.md](stm32.md) · [gd32.md](gd32.md) · [tools.md](tools.md) · [../tools/a33_rescue/README.md](../tools/a33_rescue/README.md)
