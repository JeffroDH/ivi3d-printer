# IVI3D rescue: FEL script that only exports the eMMC over USB from U-Boot (compiled to fel-ums.scr).
# This U-Boot build has no MMC write support and every UMS LUN is forced write-protected.
# Run from CONFIG_PREBOOT (before the autoboot countdown) when U-Boot was loaded over FEL.
# eMMC = mmc 1 (alias mmc1 = &mmc2). If the eMMC cannot be opened, the microSD (mmc 0) is
# exported instead, read-only, purely as a USB-path diagnostic: a ~7.4 GB disk on the Mac
# means USB works but the eMMC did not initialise. image-emmc-macos.sh refuses that disk.
echo "== IVI3D rescue v2: U-Boot UMS, eMMC exported READ-ONLY over the OTG port. Ctrl-C to stop. =="
mmc list
if ums 0 mmc 1; then
	echo "ums (eMMC) ended"
else
	echo "!! eMMC (mmc 1) export failed; exporting microSD (mmc 0) read-only as a USB diagnostic"
	ums 0 mmc 0
fi
echo "ums ended: staying at the U-Boot prompt"
