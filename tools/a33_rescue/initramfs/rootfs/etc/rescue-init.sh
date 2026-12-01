#!/bin/sh
# IVI3D rescue system init (runs once, from RAM).
# Does NOT fsck, mount, or write anything on the eMMC.
mount -t proc proc /proc
mount -t sysfs sysfs /sys
mount -t devtmpfs devtmpfs /dev 2>/dev/null
mkdir -p /dev/pts && mount -t devpts devpts /dev/pts
mount -t tmpfs -o size=64m tmpfs /tmp
mount -t configfs configfs /sys/kernel/config 2>/dev/null
mkdir -p /mnt/sd /mnt/img
echo 1 > /proc/sys/kernel/printk 2>/dev/null   # keep kernel chatter off the console

. /usr/lib/ivi/common.sh

mount -t tracefs tracefs /sys/kernel/tracing 2>/dev/null

# Wait up to 15 s for the eMMC to appear.
wait_emmc() {  # $1 = seconds
	i=0
	while [ $i -lt "$1" ]; do
		ivi_find_devices && [ -n "$EMMC" ] && return 0
		sleep 1; i=$((i+1))
	done
	return 1
}
EMMC_LOG=/tmp/ivi-emmc.log
elog() { echo "[$(cut -d' ' -f1 /proc/uptime)s] $*" >> "$EMMC_LOG"; }
elog "eMMC variant $(sed -n 's/.*ivi\.emmc=\([a-z0-9]*\).*/\1/p' /proc/cmdline) (DT settings first)"
wait_emmc 15 && elog "eMMC found with DT settings: $EMMC"

# v4: eMMC retry ladder (read-only: only the controller is re-probed with slower settings;
# nothing is written). Disabled with ivi.emmc.retry=off on the kernel command line.
MP=/sys/module/sunxi_mmc/parameters; MDRV=/sys/bus/platform/drivers/sunxi-mmc; MHOST=1c11000.mmc
emmc_attempt() {  # $1 label  $2 bus width  $3 max clock Hz  $4 no_hs (Y/N)  $5 no_hw_reset (Y/N)
	[ -e "/sys/bus/platform/devices/$MHOST" ] || { elog "retry: no $MHOST eMMC host on this SoC"; return 2; }
	[ -d "$MP" ] && [ -e "$MDRV/unbind" ] || { elog "retry: driver controls missing"; return 2; }
	elog "retry $1: bus-width $2, max $3 Hz, no_hs=$4, no_hw_reset=$5"
	echo "$2" > $MP/ivi3d_bus_width; echo "$3" > $MP/ivi3d_max_freq
	echo "$4" > $MP/ivi3d_no_hs;     echo "$5" > $MP/ivi3d_no_hw_reset
	[ -e "$MDRV/$MHOST" ] && echo "$MHOST" > "$MDRV/unbind"
	sleep 1
	echo "$MHOST" > "$MDRV/bind" 2>>"$EMMC_LOG"
	if wait_emmc 10; then elog "retry $1: eMMC found: $EMMC"; return 0; fi
	elog "retry $1: no eMMC"; return 1
}
if [ -z "$EMMC" ] && [ -e "/sys/bus/platform/devices/$MHOST" ] && ! grep -qw 'ivi.emmc.retry=off' /proc/cmdline; then
	{ ! grep -qw 'ivi.emmc=v4b' /proc/cmdline && emmc_attempt R1 4 25000000 N Y; } ||
	emmc_attempt R2 4 10000000 Y Y ||
	emmc_attempt R3 1 10000000 Y Y ||
	emmc_attempt R4-diagnostic-very-slow 1 400000 Y Y ||
	elog "eMMC not found after all retries (see mmc-trace.txt / dmesg.txt)"
fi
# Keep only the eMMC host's (mmc1) trace lines, then stop tracing so imaging is not slowed.
T=/sys/kernel/tracing
if [ -r $T/trace ]; then
	grep ' mmc1: ' $T/trace > /tmp/mmc-trace.txt 2>/dev/null
	echo 0 > $T/events/mmc/enable 2>/dev/null; echo 0 > $T/tracing_on 2>/dev/null
fi

{
echo
echo "=============================================================="
echo " IVI3D A33 RESCUE  (kernel $(uname -r), running from RAM)"
echo "=============================================================="
if [ -n "$EMMC" ]; then
	ivi_lock_emmc
	echo " eMMC : /dev/$EMMC  -> READ-ONLY (blockdev --setro, whole disk + partitions)"
else
	echo " eMMC : NOT FOUND"
fi
if [ -n "$SDCARD" ]; then
	if ivi_mount_sd; then
		echo " SD   : /dev/$SDCARD  data partition mounted rw at /mnt/sd"
	else
		echo " SD   : /dev/$SDCARD  (no usable FAT/exFAT/ext4 partition 1; not mounted)"
	fi
else
	echo " SD   : none (FEL/RAM boot without a card is fine)"
fi
echo
echo " READ-ONLY commands : ivi-status  ivi-verify  ivi-image-check  ivi-ums-ro"
echo " SD-ONLY writes     : ivi-backup  ivi-prep-p7"
echo " eMMC WRITES        : ivi-restore-part  ivi-restore-full  ivi-fsck-p7"
echo "                      (each asks for a typed confirmation and checks MD5 first)"
echo " Leave              : ivi-off   (sync + power off; nothing was written unless you ran a write command)"
echo " Docs               : RESCUE.md on the build zip; 'ivi-help' here"
echo "=============================================================="
} > /tmp/ivi-banner.txt
cat /tmp/ivi-banner.txt

# v4: eMMC diagnostics onto the microSD (if mounted) so a run without a UART can be read on the Mac.
if mountpoint -q "$SD_MNT" 2>/dev/null; then
	mkdir -p "$SD_MNT/ivi-rescue-logs"
	cp "$EMMC_LOG" "$SD_MNT/ivi-rescue-logs/ivi-emmc.log" 2>/dev/null
	cp /tmp/mmc-trace.txt "$SD_MNT/ivi-rescue-logs/mmc-trace.txt" 2>/dev/null
	cat /proc/cmdline > "$SD_MNT/ivi-rescue-logs/cmdline.txt"
	dmesg > "$SD_MNT/ivi-rescue-logs/dmesg.txt" 2>/dev/null
	sync
fi

# FEL RAM boot: export the eMMC read-only over USB automatically (no console needed).
# Falls back to the microSD (read-only, unmounted) if no eMMC is found. ivi.ums=off disables.
if grep -qw 'ivi.boot=fel' /proc/cmdline && ! grep -qw 'ivi.ums=off' /proc/cmdline; then
	echo " USB  : FEL boot -> starting read-only USB export in the background (log /tmp/ivi-ums.log)"
	/usr/sbin/ivi-ums-ro start auto </dev/null >/dev/null 2>&1 &
fi
