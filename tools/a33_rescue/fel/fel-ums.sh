#!/bin/bash
# [R1 USB-RO] Boot only U-Boot over FEL and export the eMMC to this computer as a
# write-protected USB disk (U-Boot 'ums'). This U-Boot has no MMC write code and the
# UMS LUN is forced read-only, so the host cannot write the eMMC through it.
# v4: the default U-Boot uses the eMMC at 4-bit/25 MHz (stock boot0/U-Boot width);
# IVI_UBOOT=u-boot-sunxi-with-spl-v3.bin selects the previous (v2/v3) binary.
set -euo pipefail
. "$(dirname "$0")/fel-common.sh"
UBOOT=${IVI_UBOOT:-u-boot-sunxi-with-spl.bin}
case "$UBOOT" in
	u-boot-sunxi-with-spl.bin|u-boot-sunxi-with-spl-v3.bin) ;;
	*) echo "IVI_UBOOT must be u-boot-sunxi-with-spl.bin or u-boot-sunxi-with-spl-v3.bin"; exit 2 ;;
esac
sha_check "$UBOOT" fel-ums.scr
require_a33
echo
echo "RISK R1: board RAM only; eMMC exported read-only. Image it with fel/image-emmc-macos.sh."
ask_yes "Start U-Boot UMS (read-only)?"
"$FEL" -v -p uboot "$OUT/$UBOOT" write 0x43100000 "$OUT/fel-ums.scr"
echo "Wait ~5 s, then:"
echo "  system_profiler SPUSBDataType | grep -B2 -A10 'IVI3D rescue'   # USB gadget 1f3a:1010"
echo "  diskutil list   # ~3.96 GB = eMMC; card-sized disk = microSD fallback (eMMC failed to open)"
