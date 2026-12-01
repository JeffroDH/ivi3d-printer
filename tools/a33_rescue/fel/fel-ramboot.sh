#!/bin/bash
# [R1 RAM] Boot the rescue system entirely from RAM over FEL.
# Loads U-Boot SPL (initialises DRAM), U-Boot, the kernel, DTB, initramfs and a boot script
# into DRAM and runs them. Nothing is read from or written to the eMMC or microSD by this step.
# The rescue system then sets the eMMC read-only at startup. Power-cycle to leave.
#
# v4 options (environment):
#   IVI_VARIANT=v4a (default)  eMMC per stock mmc2_para: 8-bit (auto fallback 4/1), 25 MHz, SDR,
#                              30 mA + pull-up, DCDC1, RST_n pulse
#   IVI_VARIANT=v4b            conservative: 4-bit, 10 MHz, legacy timing, no RST_n pulse
#   IVI_UBOOT=u-boot-sunxi-with-spl-v3.bin   the hardware-proven v2/v3 U-Boot instead of the v4 one
#                              (U-Boot does not touch the eMMC on this path either way)
set -euo pipefail
. "$(dirname "$0")/fel-common.sh"
VARIANT=${IVI_VARIANT:-v4a}
case "$VARIANT" in
	v4a) DTB=sun8i-a33-ivi3d-rescue.dtb;     SCR=fel-boot.scr ;;
	v4b) DTB=sun8i-a33-ivi3d-rescue-v4b.dtb; SCR=fel-boot-v4b.scr ;;
	*) echo "IVI_VARIANT must be v4a or v4b"; exit 2 ;;
esac
UBOOT=${IVI_UBOOT:-u-boot-sunxi-with-spl.bin}
case "$UBOOT" in
	u-boot-sunxi-with-spl.bin|u-boot-sunxi-with-spl-v3.bin) ;;
	*) echo "IVI_UBOOT must be u-boot-sunxi-with-spl.bin or u-boot-sunxi-with-spl-v3.bin"; exit 2 ;;
esac
sha_check "$UBOOT" zImage "$DTB" uInitrd "$SCR"
require_a33
echo
echo "Variant: $VARIANT  (DTB $DTB, script $SCR, U-Boot $UBOOT)"
echo "RISK R1: writes ONLY board RAM. Watch the debug UART (115200 8N1) for the rescue banner."
ask_yes "Load and start the rescue system in RAM?"
"$FEL" -v -p uboot "$OUT/$UBOOT" \
	write 0x42000000 "$OUT/zImage" \
	write 0x43000000 "$OUT/$DTB" \
	write 0x43400000 "$OUT/uInitrd" \
	write 0x43100000 "$OUT/$SCR"
echo "Started. Expect on UART: '(FEL boot)' then the 'IVI3D A33 RESCUE' banner; press Enter there."
echo "The eMMC is exported READ-ONLY over this USB cable automatically (no UART needed)."
echo "v4: if the eMMC does not come up, the rescue system retries it with slower settings (up to ~60 s)"
echo "before falling back to exporting the microSD. In ~30-90 s:"
echo "  system_profiler SPUSBDataType | grep -B2 -A12 'IVI3D rescue'   # 1d6b:0104, 'eMMC read-only'"
echo "  diskutil list   # ~3.96 GB = eMMC; card-sized disk ('microSD read-only') = no eMMC found"
echo "Logs (mmc trace, eMMC attempts, dmesg) are on the microSD in ivi-rescue-logs/."
