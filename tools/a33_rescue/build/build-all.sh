#!/bin/bash
# Reproducible offline build of the IVI3D A33 rescue kit.
# Host: Debian 13 (trixie) x86_64. Nothing here talks to the board.
#
# apt deps (Debian names):
#   make bc bison flex cpio bzip2 xz-utils python3-setuptools python3-pyelftools python3-libfdt
#   libssl-dev libgnutls28-dev device-tree-compiler gcc-arm-linux-gnueabihf libc6-dev-armhf-cross
#   mtools dosfstools fdisk kmod libelf-dev lzop u-boot-tools pkg-config libusb-1.0-0-dev
#   zlib1g-dev libfdt-dev rsync file
set -euo pipefail
export PATH=$PATH:/sbin:/usr/sbin
KIT=$(cd "$(dirname "$0")/.." && pwd)
W=${W:-/workspace/a33_build}
SRC=$W/src; OUT=$KIT/out
J=${J:-$(nproc)}
X=arm-linux-gnueabihf-
mkdir -p "$SRC" "$OUT"

UBOOT_TAG=v2026.10
LINUX_VER=6.18.62
BUSYBOX_VER=1.37.0
E2FS_VER=1.47.3
SUNXI_TOOLS_COMMIT=34dfa20f8284273085666436e4cac09af19646c8
declare -A SHA=(
 [linux-$LINUX_VER.tar.xz]=490a7aedf1b355c565d3a6c05333ccccb5da82064eca46b590448a7099d7d651
 [busybox-$BUSYBOX_VER.tar.bz2]=3311dff32e746499f4df0d5df04d7eb396382d7e108bb9250e7b519b837043a4
 [e2fsprogs-$E2FS_VER.tar.xz]=857e6ef800feaa2bb4578fbc810214be5d3c88b072ea53c5384733a965737329
)
UBOOT_COMMIT=5508406582f6f7120dce0c4b3059819a41788db2

fetch() { [ -f "$SRC/$2" ] || curl -fsSL -o "$SRC/$2" "$1"; echo "${SHA[$2]}  $SRC/$2" | sha256sum -c -; }

cd "$SRC"
[ -d u-boot ] || git clone -q --depth 1 -b $UBOOT_TAG https://source.denx.de/u-boot/u-boot.git u-boot
[ "$(git -C u-boot rev-parse HEAD)" = $UBOOT_COMMIT ] || { echo "u-boot commit mismatch"; exit 1; }
[ -d sunxi-tools ] || git clone -q https://github.com/linux-sunxi/sunxi-tools sunxi-tools
git -C sunxi-tools checkout -q $SUNXI_TOOLS_COMMIT
fetch https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-$LINUX_VER.tar.xz linux-$LINUX_VER.tar.xz
fetch https://busybox.net/downloads/busybox-$BUSYBOX_VER.tar.bz2 busybox-$BUSYBOX_VER.tar.bz2
fetch https://cdn.kernel.org/pub/linux/kernel/people/tytso/e2fsprogs/v$E2FS_VER/e2fsprogs-$E2FS_VER.tar.xz e2fsprogs-$E2FS_VER.tar.xz
[ -d linux-$LINUX_VER ] || tar xf linux-$LINUX_VER.tar.xz
[ -d busybox-$BUSYBOX_VER ] || tar xf busybox-$BUSYBOX_VER.tar.bz2
[ -d e2fsprogs-$E2FS_VER ] || tar xf e2fsprogs-$E2FS_VER.tar.xz

# ---------- U-Boot ----------
cd "$SRC/u-boot"
git checkout -q -- drivers/usb/gadget/f_mass_storage.c board/sunxi/board.c
git apply "$KIT/patches/u-boot-0001-ums-force-read-only.patch"
git apply "$KIT/patches/u-boot-0002-sunxi-probe-musb-gadget-for-ums.patch"
# U-Boot-only DT additions (USB0 peripheral-only, USB1 host side off). Includes sunxi-u-boot.dtsi.
cp "$KIT/dts/sun8i-a33-sinlinx-sina33-u-boot.dtsi" arch/arm/dts/
rm -rf "$W/uboot-out"
make -s O="$W/uboot-out" CROSS_COMPILE=$X Sinlinx_SinA33_defconfig
scripts/kconfig/merge_config.sh -m -O "$W/uboot-out" "$W/uboot-out/.config" "$KIT/configs/u-boot-ivi3d-rescue.fragment" >/dev/null
make -s O="$W/uboot-out" CROSS_COMPILE=$X olddefconfig
make -s O="$W/uboot-out" CROSS_COMPILE=$X DTC=/usr/bin/dtc -j$J
# v4: this is the v4 U-Boot (eMMC 4-bit/25 MHz in its DT). out/u-boot-sunxi-with-spl-v3.bin is the
# hardware-proven v2/v3 binary, carried forward unchanged (not rebuilt here); select it with
# IVI_UBOOT=u-boot-sunxi-with-spl-v3.bin in fel/fel-ramboot.sh / fel/fel-ums.sh.
cp "$W/uboot-out/u-boot-sunxi-with-spl.bin" "$OUT/"
# Raw disk devices on macOS need whole-sector writes: pad to a 1 KiB multiple.
cp "$OUT/u-boot-sunxi-with-spl.bin" "$OUT/u-boot-sunxi-with-spl.padded.bin"
truncate -s %1024 "$OUT/u-boot-sunxi-with-spl.padded.bin"
cp "$W/uboot-out/.config" "$KIT/configs/u-boot-ivi3d-rescue.config.full"
# Safety audit: no MMC write/erase, no env save, no fastboot, no EFI in the binary.
if ${X}nm "$W/uboot-out/u-boot" | grep -E ' (mmc_bwrite|mmc_berase|env_save|efi_set_variable_int|fastboot_init|mmc_set_part_conf)$'; then
	echo "AUDIT FAILED: write-capable symbol present"; exit 1; fi
grep -q '^# CONFIG_MMC_WRITE is not set' "$W/uboot-out/.config"
# No USB host anywhere; PREBOOT must never start USB host; UMS must be able to probe MUSB.
for k in USB_EHCI_HCD USB_OHCI_HCD USB_MUSB_HOST USB_STORAGE CMD_USB DM_USB_GADGET CMD_UMS_ABORT_KEYED NET FASTBOOT DFU EFI_LOADER; do
	! grep -q "^CONFIG_$k=y" "$W/uboot-out/.config" || { echo "AUDIT FAILED: CONFIG_$k"; exit 1; }
done
grep '^CONFIG_PREBOOT=' "$W/uboot-out/.config" | grep -qiE 'usb (start|reset)|bootefi|fastboot|dfu|mmc (write|erase)' && { echo "AUDIT FAILED: PREBOOT"; exit 1; }
if ${X}nm "$W/uboot-out/u-boot" | grep -E ' (usb_init|usb_lowlevel_init|ehci_register|ohci_register|usb_new_device)$'; then
	echo "AUDIT FAILED: USB host symbol present"; exit 1; fi
${X}nm "$W/uboot-out/u-boot" | grep ' T board_usb_init$' >/dev/null || { echo "AUDIT FAILED: musb probe patch missing"; exit 1; }
fdtget "$W/uboot-out/u-boot.dtb" /soc/usb@1c19000 dr_mode | grep -qx peripheral || { echo "AUDIT FAILED: OTG not peripheral"; exit 1; }
for n in usb@1c1a000 usb@1c1a400; do fdtget "$W/uboot-out/u-boot.dtb" /soc/$n status | grep -qx disabled || { echo "AUDIT FAILED: $n enabled"; exit 1; }; done
# v4 eMMC (read-only) settings in U-Boot: 4-bit, 25 MHz, no DDR/HS200 properties.
fdtget "$W/uboot-out/u-boot.dtb" /soc/mmc@1c11000 bus-width | grep -qx 4 || { echo "AUDIT FAILED: U-Boot eMMC bus-width"; exit 1; }
fdtget "$W/uboot-out/u-boot.dtb" /soc/mmc@1c11000 max-frequency | grep -qx 25000000 || { echo "AUDIT FAILED: U-Boot eMMC max-frequency"; exit 1; }
for pr in mmc-ddr-1_8v mmc-ddr-3_3v mmc-hs200-1_8v; do ! fdtget "$W/uboot-out/u-boot.dtb" /soc/mmc@1c11000 $pr >/dev/null 2>&1 || { echo "AUDIT FAILED: U-Boot eMMC $pr"; exit 1; }; done

# ---------- Linux ----------
# The tree is a tarball extract (no git): restore the pristine driver, then apply the kit patch.
tar -C "$SRC" -xJf "$SRC/linux-$LINUX_VER.tar.xz" linux-$LINUX_VER/drivers/mmc/host/sunxi-mmc.c
cd "$SRC/linux-$LINUX_VER"
patch -p1 -s --no-backup-if-mismatch < "$KIT/patches/linux-0001-sunxi-mmc-ivi3d-emmc-sdr-overrides.patch"
cp "$KIT/dts/sun8i-a33-ivi3d-rescue.dts" "$KIT/dts/sun8i-a33-ivi3d-rescue-v4b.dts" arch/arm/boot/dts/allwinner/
grep -q 'sun8i-a33-ivi3d-rescue.dtb' arch/arm/boot/dts/allwinner/Makefile || \
	echo 'dtb-$(CONFIG_MACH_SUN8I) += sun8i-a33-ivi3d-rescue.dtb' >> arch/arm/boot/dts/allwinner/Makefile
grep -q 'sun8i-a33-ivi3d-rescue-v4b.dtb' arch/arm/boot/dts/allwinner/Makefile || \
	echo 'dtb-$(CONFIG_MACH_SUN8I) += sun8i-a33-ivi3d-rescue-v4b.dtb' >> arch/arm/boot/dts/allwinner/Makefile
make -s O="$W/linux-out" ARCH=arm CROSS_COMPILE=$X sunxi_defconfig
scripts/kconfig/merge_config.sh -m -O "$W/linux-out" "$W/linux-out/.config" "$KIT/configs/linux-ivi3d-rescue.fragment" >/dev/null
make -s O="$W/linux-out" ARCH=arm CROSS_COMPILE=$X olddefconfig
make -s O="$W/linux-out" ARCH=arm CROSS_COMPILE=$X -j$J zImage dtbs
make -s O="$W/linux-out" ARCH=arm CROSS_COMPILE=$X usr/gen_init_cpio >/dev/null 2>&1 || true
cp "$W/linux-out/arch/arm/boot/zImage" "$OUT/"
cp "$W/linux-out/arch/arm/boot/dts/allwinner/sun8i-a33-ivi3d-rescue.dtb" "$OUT/"
cp "$W/linux-out/arch/arm/boot/dts/allwinner/sun8i-a33-ivi3d-rescue-v4b.dtb" "$OUT/"
cp "$W/linux-out/.config" "$KIT/configs/linux-ivi3d-rescue.config.full"
for k in CPU_FREQ USB USB_SERIAL DRM NET USB_EHCI_HCD USB_OHCI_HCD USB_MUSB_HOST USB_MUSB_DUAL_ROLE USB_STORAGE; do
	! grep -q "^CONFIG_$k=" "$W/linux-out/.config" || { echo "AUDIT FAILED: CONFIG_$k enabled"; exit 1; }
done
for k in EVENT_TRACING MMC_SUNXI REGULATOR_AXP20X USB_MUSB_SUNXI USB_MUSB_GADGET PHY_SUN4I_USB USB_LIBCOMPOSITE USB_CONFIGFS_MASS_STORAGE USB_F_MASS_STORAGE; do
	grep -q "^CONFIG_$k=y" "$W/linux-out/.config" || { echo "AUDIT FAILED: CONFIG_$k missing"; exit 1; }
done
grep -q 'ivi3d,no-mmc-ddr' "$SRC/linux-$LINUX_VER/drivers/mmc/host/sunxi-mmc.c" || { echo "AUDIT FAILED: sunxi-mmc patch missing"; exit 1; }
strings "$W/linux-out/vmlinux" | grep -x 'sunxi_mmc.ivi3d_max_freq' >/dev/null || { echo "AUDIT FAILED: sunxi-mmc patch not built"; exit 1; }
# v4 eMMC + regulator audit, both DTBs (see dts/ for the stock evidence of every value).
for V in sun8i-a33-ivi3d-rescue sun8i-a33-ivi3d-rescue-v4b; do
	D=$W/linux-out/arch/arm/boot/dts/allwinner/$V.dtb; M=/soc/mmc@1c11000
	P=/soc/rsb@1f03400/pmic@3a3/regulators
	fdtget "$D" $M ivi3d,no-mmc-ddr >/dev/null || { echo "AUDIT FAILED: $V eMMC DDR not disabled"; exit 1; }
	for pr in mmc-ddr-1_8v mmc-ddr-3_3v mmc-hs200-1_8v mmc-hs400-1_8v vqmmc-supply mmc-pwrseq broken-cd; do
		! fdtget "$D" $M $pr >/dev/null 2>&1 || { echo "AUDIT FAILED: $V eMMC has $pr"; exit 1; }; done
	fdtget "$D" $M non-removable >/dev/null || { echo "AUDIT FAILED: $V eMMC not non-removable"; exit 1; }
	f=$(fdtget "$D" $M max-frequency); [ "$f" -le 52000000 ] || { echo "AUDIT FAILED: $V eMMC clock $f"; exit 1; }
	[ "$(fdtget "$D" $M vmmc-supply)" = "$(fdtget "$D" $P/dcdc1 phandle)" ] || { echo "AUDIT FAILED: $V vmmc is not DCDC1"; exit 1; }
	for r in dcdc1:3000000 dcdc2:1100000 dcdc3:1200000 dcdc5:1500000 aldo2:2500000 aldo3:3000000; do
		n=${r%%:*}; u=${r#*:}
		[ "$(fdtget "$D" $P/$n regulator-min-microvolt)" = "$u" ] && [ "$(fdtget "$D" $P/$n regulator-max-microvolt)" = "$u" ] || \
			{ echo "AUDIT FAILED: $V $n not pinned to stock $u uV"; exit 1; }
		fdtget "$D" $P/$n regulator-always-on >/dev/null || { echo "AUDIT FAILED: $V $n not always-on"; exit 1; }
	done
	for n in aldo1 dc5ldo dcdc4 dc1sw dldo1 dldo2 dldo3 dldo4 eldo1 eldo2 eldo3 ldo_io0 ldo_io1 drivevbus; do
		! fdtget "$D" $P/$n regulator-min-microvolt >/dev/null 2>&1 || { echo "AUDIT FAILED: $V $n has a voltage set"; exit 1; }
		! fdtget "$D" $P/$n regulator-always-on >/dev/null 2>&1 || [ $n = aldo1 ] || [ $n = dc5ldo ] || { echo "AUDIT FAILED: $V $n forced on"; exit 1; }
	done
	! fdtget "$D" $P x-powers,drive-vbus-en >/dev/null 2>&1 || { echo "AUDIT FAILED: $V drive-vbus-en"; exit 1; }
done
[ "$(fdtget "$W/linux-out/arch/arm/boot/dts/allwinner/sun8i-a33-ivi3d-rescue-v4b.dtb" /soc/mmc@1c11000 bus-width)" = 4 ] || { echo "AUDIT FAILED: v4b bus-width"; exit 1; }
D=$W/linux-out/arch/arm/boot/dts/allwinner/sun8i-a33-ivi3d-rescue.dtb
fdtget "$D" /soc/usb@1c19000 dr_mode | grep -qx peripheral || { echo "AUDIT FAILED: Linux OTG not peripheral"; exit 1; }
fdtget "$D" /soc/usb@1c19000 extcon >/dev/null || { echo "AUDIT FAILED: Linux OTG lost extcon (MUSB would not probe)"; exit 1; }
for n in usb@1c1a000 usb@1c1a400; do fdtget "$D" /soc/$n status | grep -qx disabled || { echo "AUDIT FAILED: Linux $n enabled"; exit 1; }; done
for pr in usb0_id_det-gpios usb0_vbus_det-gpios usb0_vbus_power-supply usb1_vbus-supply; do
	! fdtget "$D" /soc/phy@1c19400 $pr >/dev/null 2>&1 || { echo "AUDIT FAILED: Linux usbphy has $pr"; exit 1; }; done

# ---------- busybox (static, armhf) ----------
cd "$SRC/busybox-$BUSYBOX_VER"
make -s defconfig >/dev/null
sed -i -e 's/^# CONFIG_STATIC is not set/CONFIG_STATIC=y/' \
       -e 's/^CONFIG_TC=y/# CONFIG_TC is not set/' \
       -e 's/^CONFIG_FEATURE_TC_INGRESS=y/# CONFIG_FEATURE_TC_INGRESS is not set/' \
       -e 's/^CONFIG_SHA1_HWACCEL=y/# CONFIG_SHA1_HWACCEL is not set/' \
       -e 's/^CONFIG_SHA256_HWACCEL=y/# CONFIG_SHA256_HWACCEL is not set/' .config
make -s oldconfig </dev/null >/dev/null 2>&1 || true
make -s -j$J CROSS_COMPILE=$X >/dev/null
make -s CROSS_COMPILE=$X busybox.links >/dev/null
cp .config "$KIT/configs/busybox.config"

# ---------- e2fsprogs (static e2fsck + dumpe2fs, armhf) ----------
cd "$SRC/e2fsprogs-$E2FS_VER"; mkdir -p build-arm; cd build-arm
[ -f Makefile ] || ../configure -q --host=arm-linux-gnueabihf --disable-shared --enable-static --disable-nls \
	--disable-fuse2fs --disable-defrag --disable-imager --disable-uuidd --disable-e2initrd-helper \
	--without-libarchive LDFLAGS=-static >/dev/null
make -s -j$J libs >/dev/null 2>&1; make -s -j$J -C e2fsck e2fsck >/dev/null 2>&1; make -s -j$J -C misc dumpe2fs >/dev/null 2>&1

# ---------- initramfs ----------
R=$W/initramfs-root; rm -rf "$R"; mkdir -p "$R"
cp -a "$KIT/initramfs/rootfs/." "$R/"
mkdir -p "$R"/{bin,sbin,usr/bin,proc,sys,dev,tmp,mnt/sd,mnt/img,root}
install -m755 "$SRC/busybox-$BUSYBOX_VER/busybox" "$R/bin/busybox"
${X}strip -o "$R/sbin/e2fsck"   "$SRC/e2fsprogs-$E2FS_VER/build-arm/e2fsck/e2fsck"
${X}strip -o "$R/sbin/dumpe2fs" "$SRC/e2fsprogs-$E2FS_VER/build-arm/misc/dumpe2fs"
LIST=$W/initramfs.list
{
	echo "dir /dev 0755 0 0"; echo "nod /dev/console 0600 0 0 c 5 1"; echo "nod /dev/null 0666 0 0 c 1 3"
	(cd "$R" && find . -mindepth 1 -type d | sed 's#^\./##' | sort | while read -r d; do [ "$d" = dev ] || echo "dir /$d 0755 0 0"; done)
	(cd "$R" && find . -type f | sed 's#^\./##' | sort | while read -r f; do
		m=$(stat -c %a "$R/$f"); echo "file /$f $R/$f $m 0 0"; done)
	# Applet symlinks at busybox's own install paths (busybox.links), all -> /bin/busybox.
	while read -r a; do
		[ "$a" = /bin/busybox ] && continue
		echo "slink $a /bin/busybox 0777 0 0"
	done < "$SRC/busybox-$BUSYBOX_VER/busybox.links"
	echo "slink /init /sbin/init 0777 0 0"
} > "$LIST"
grep -q " /sbin/init " "$LIST"
"$W/linux-out/usr/gen_init_cpio" "$LIST" | gzip -9n > "$OUT/initramfs.cpio.gz"
mkimage -A arm -O linux -T ramdisk -C none -n "IVI3D rescue initramfs" -d "$OUT/initramfs.cpio.gz" "$OUT/uInitrd" >/dev/null

# ---------- U-Boot scripts ----------
for s in ivi-rescue fel-boot fel-boot-v4b fel-ums; do
	mkimage -A arm -O linux -T script -C none -n "IVI3D $s" -d "$KIT/bootscripts/$s.cmd" "$OUT/$s.scr" >/dev/null
done

# ---------- sunxi-tools (host Linux build for testing; FEL-forcing SD image) ----------
make -s -C "$SRC/sunxi-tools" sunxi-fel >/dev/null
cp "$SRC/sunxi-tools/bin/fel-sdboot.sunxi" "$OUT/fel-sdboot.sunxi"

# ---------- prebuilt 64 MiB microSD image (boot test; FAT32 p1 at 4 MiB) ----------
"$KIT/sdcard/make-sdcard-image.sh" "$OUT" "$OUT/ivi-rescue-sd-64M.img"

(cd "$OUT" && sha256sum $(ls | grep -v SHA256SUMS) > SHA256SUMS)
echo "BUILD OK -> $OUT"
