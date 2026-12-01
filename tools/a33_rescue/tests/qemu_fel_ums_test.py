# v3: FEL-boot auto USB export (ivi.boot=fel) on the QEMU orangepi-pc (H3) model.
# QEMU has no MUSB, so no UDC ever appears: this checks everything up to the bind:
# the eMMC-missing microSD fallback, unmount, blockdev ro, configfs LUN ro=1, the UDC
# retry loop and its log, stop, and the eMMC path via the test hook on a loop device.
# The SD image is opened with snapshot=on: nothing is written to it.
import pexpect, sys
OUT='/workspace/a33_rescue_20261110/out'
DTB='/workspace/a33_build/linux-out/arch/arm/boot/dts/allwinner/sun8i-h3-orangepi-pc.dtb'
cmd=(f"qemu-system-arm -M orangepi-pc -m 1024 -nographic -no-reboot "
     f"-kernel {OUT}/zImage -initrd {OUT}/initramfs.cpio.gz -dtb {DTB} "
     f"-drive file=/workspace/a33_build/test/sd.img,format=raw,if=sd,snapshot=on "
     f"-append 'console=ttyS0,115200 regulator_ignore_unused clk_ignore_unused rdinit=/sbin/init loglevel=4 ivi.boot=fel'")
c=pexpect.spawn('/bin/bash',['-c',cmd],encoding='utf-8',timeout=240,codec_errors='replace')
c.logfile_read=open('/workspace/a33_build/test/qemu_fel_ums_session.log','w')
res=[]
def check(n,cond): res.append(bool(cond)); print(('PASS ' if cond else 'FAIL ')+n, flush=True)
i=c.expect(['FEL boot -> starting read-only USB export','Please press Enter to activate this console'])
check('fel: auto export announced at boot', i==0)
c.expect('Please press Enter to activate this console'); c.sendline('')
PR='ivi-rescue# '; c.expect_exact(PR)
def run(s,t=120):
    c.sendline(s); c.expect_exact(PR,timeout=t); return c.before
G='/sys/kernel/config/usb_gadget/ivi'
run('sleep 3')
out=run(f'cat {G}/functions/mass_storage.0/lun.0/ro {G}/functions/mass_storage.0/lun.0/file')
check('fel: configfs LUN ro=1', '\n1\r' in out or '\n1\n' in out.replace('\r',''))
check('fel: microSD exported when no eMMC', '/dev/mmcblk0' in out)
out=run('blockdev --getro /dev/mmcblk0; blockdev --getro /dev/mmcblk0p1; mountpoint /mnt/sd')
o=out.replace('\r','').split('\n'); check('fel: microSD blockdev ro (disk+p1)', o.count('1')>=2)
check('fel: microSD unmounted before export', 'is not a mountpoint' in out)
out=run('dd if=/dev/zero of=/dev/mmcblk0 bs=512 count=1 seek=100000 2>&1; echo RC=$?')
check('fel: write to exported microSD refused', 'RC=0' not in out)
out=run('cat /tmp/ivi-ums.log')
check('fel: log says eMMC NOT FOUND -> microSD', 'eMMC NOT FOUND' in out)
check('fel: UDC retry loop logged', 'no USB device controller yet (try 1/6' in out)
out=run(f'cat {G}/UDC; echo END')
check('fel: not bound without a UDC', 'END' in out and '/dev' not in out.split('UDC')[-1])
c.sendline('while ! grep -q "GAVE UP" /tmp/ivi-ums.log; do sleep 2; done; echo DONE-WAIT'); c.expect('DONE-WAIT\r', timeout=150); c.expect_exact(PR)
check('fel: gives up cleanly after 6 tries', 'GAVE UP: no USB device controller (OTG) after 6 tries' in run('cat /tmp/ivi-ums.log'))
run('ivi-ums-ro stop')
out=run(f'ls -d {G} 2>&1; echo END'); check('stop removes the gadget', 'No such file' in out)
# eMMC path (test hook: a loop device stands in for the eMMC)
run('dd if=/dev/zero of=/tmp/e.img bs=1M count=8 2>/dev/null; losetup /dev/loop0 /tmp/e.img')
out=run('IVI_TEST_EMMC=loop0 IVI_UDC_TRIES=1 IVI_UDC_WAIT=2 ivi-ums-ro start auto; echo RC=$?', t=60)
check('emmc: no UDC -> exit 1 (GAVE UP)', 'GAVE UP' in out and 'RC=1' in out)
out=run(f'cat {G}/functions/mass_storage.0/lun.0/file {G}/functions/mass_storage.0/lun.0/ro; blockdev --getro /dev/loop0')
check('emmc: LUN = eMMC stand-in, ro=1, blockdev ro', '/dev/loop0' in out and out.replace('\r','').split('\n').count('1')>=2)
run('ivi-ums-ro stop')
c.terminate(force=True)

# Phase B: the same H3 DT with the OTG node switched to dr_mode = "peripheral" (as in the
# IVI rescue DT). The Linux MUSB glue then probes on QEMU's stubbed registers and registers
# a UDC, so the bind, the host-wait/soft-reconnect loop and the write gate can be checked.
# (With dr_mode "otg" the gadget-only kernel refuses to probe MUSB: phase A above.)
import subprocess
PD='/workspace/a33_build/test/h3-periph.dtb'
subprocess.run(['cp',DTB,PD],check=True)
subprocess.run(['fdtput','-t','s',PD,'/soc/usb@1c19000','dr_mode','peripheral'],check=True)
c=pexpect.spawn('/bin/bash',['-c',cmd.replace(DTB,PD)],encoding='utf-8',timeout=240,codec_errors='replace')
c.logfile_read=open('/workspace/a33_build/test/qemu_fel_ums_session_b.log','w')
c.expect('Please press Enter to activate this console'); c.sendline(''); c.expect_exact(PR)
out=run('sleep 3; ls /sys/class/udc'); check('periph: MUSB probed, UDC present', 'musb-hdrc' in out)
out=run('cat /tmp/ivi-ums.log'); check('periph: gadget bound to the UDC automatically', 'bound to UDC musb-hdrc' in out)
out=run(f'cat {G}/UDC {G}/functions/mass_storage.0/lun.0/ro; blockdev --getro /dev/mmcblk0')
check('periph: bound LUN ro=1 and blockdev ro', 'musb-hdrc' in out and out.replace('\r','').split('\n').count('1')>=2)
out=run('(. /usr/lib/ivi/common.sh; confirm_typed TEST) 2>&1; echo RC=$?')
check('periph: eMMC write confirmations refused while exporting', 'USB export is active' in out and 'RC=1' in out)
c.sendline('while ! grep -q "soft reconnect 1/8" /tmp/ivi-ums.log; do sleep 2; done; echo DONE-WAIT'); c.expect('DONE-WAIT\r', timeout=90); c.expect_exact(PR)
out=run('ivi-ums-ro status'); check('periph: no host -> soft reconnect logged, still bound', 'soft reconnect 1/8' in out and 'UDC=musb-hdrc' in out)
run('ivi-ums-ro stop'); out=run(f'ls -d {G} 2>&1; echo END'); check('periph: stop unbinds and removes the gadget', 'No such file' in out)
print(f'{sum(res)}/{len(res)} passed'); c.terminate(force=True)
sys.exit(0 if all(res) else 1)
