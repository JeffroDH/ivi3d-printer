# IVI3D rescue: U-Boot script for the FEL (USB, RAM-only) path (compiled to fel-boot-v4b.scr; use with the v4b DTB).
# sunxi-fel has already written zImage, DTB and uInitrd into DRAM at these addresses.
# v4: mmc request/response tracing from boot (copied to the microSD as mmc-trace.txt).
echo "== IVI3D rescue: FEL RAM boot (nothing is read from or written to storage) =="
setenv bootargs "console=ttyS0,115200 earlycon regulator_ignore_unused clk_ignore_unused rdinit=/sbin/init loglevel=4 ivi.boot=fel ivi.emmc=v4b trace_event=mmc:mmc_request_start,mmc:mmc_request_done trace_buf_size=2M"
bootz 0x42000000 0x43400000 0x43000000
echo "bootz returned: staying at the U-Boot prompt"
