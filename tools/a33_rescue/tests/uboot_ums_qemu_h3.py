import pexpect, sys
v=sys.argv[1]
c=pexpect.spawn('qemu-system-arm',['-M','orangepi-pc','-m','1024','-nographic','-no-reboot','-sd',f'h3-{v}.img'],encoding='utf-8',timeout=60,codec_errors='replace')
log=open(f'ums_qemu_{v}.log','w'); c.logfile_read=log
c.expect('=> ')
c.sendline('printenv preboot bootcmd'); c.expect('=> ')
c.sendline('load mmc 0:1 0x43100000 fel-ums.scr; setenv fel_booted 1; setenv fel_scriptaddr 0x43100000; run preboot')
i=c.expect(['ums ended: staying','UMS: LUN 0, dev mmc 0',pexpect.TIMEOUT],timeout=60)
print(v,'RESULT',['script finished (ums returned)','UMS gadget running on mmc0 fallback','timeout'][i])
if i==1:
    import time; time.sleep(3); c.send('\x03'); c.expect(['=> ',pexpect.TIMEOUT],timeout=20)
c.terminate(force=True)
