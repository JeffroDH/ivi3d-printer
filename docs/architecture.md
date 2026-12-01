# System architecture and ports

The IVI 3D Printer is a delta (rod 357.50 mm, radius 160.31 mm, height 233.22 mm) with three processors on one carrier, `A33_407MB_200916`. Photos and the pad map are in [mainboard.md](mainboard.md).

| Processor | Role | How you reach it |
|---|---|---|
| **STM32F407VET6** | Marlin-derived motion firmware, "V1.3.2-alpha". IDCODE `0x10076413`, RDP level 0, 512 KB. Dump: [firmware/stm32_dump/](../firmware/stm32_dump/README.md) | USB-C CDC serial, 115200 8N1. SWD on the central 5-pin header **[O]** |
| **Allwinner A33** (Sinlinx-style module) | Linux 3.4.39, Qt 5.9.6 touchscreen UI, kore HTTP | Wi-Fi TCP 8080 and UDP 20050 on stock boot; TCP 5001 and 80 when [ivibridge](../a33_bridge/README.md) is running. Debug console on `DEBUGUART` / the front 3-pin, **ttyS2 at 115200 8N1** **[V]** |
| **GD32E230F4** | Soft power button and rail sequencer. No serial link **[V]** | Lower SWD 5-pin is the likely target **[I]**; chip-pin continuity is **[U]** |
| **GD32E103** (laser and FDM heads), **STM32F103** (CNC head) | Head MCU on CAN. Laser: PWM and fan. FDM: heater gate, thermistor, fans, probe. CNC: ESC32-based BLDC spindle driver. Dumps: [laser](../firmware/laser_head_dump/README.md), [FDM](../firmware/fdm_head_dump/README.md), [CNC](../firmware/cnc_head_dump/README.md) | SWD on the toolhead 5-pin header (DIO, CLK, RST, 3V3, GND). See [laser_head.md](laser_head.md), [fdm_head.md](fdm_head.md), [cnc_head.md](cnc_head.md) |

## How the two main CPUs are wired

```
Wi-Fi  ── AP6236 ── A33 ── EHCI ── GL850G hub ── CH340C ── USART2 (PD5/PD6) ── STM32
                              │                                              │
                         ttyS2 console                               USB OTG FS CDC
                         PB0/PB1 [V]                                 PA11/PA12 [V]
                              │                                              │
                    DEBUGUART pads / front 3-pin                      USB-C to the PC
```

- The A33 sees the motion controller as **`/dev/ttyUSB0`** (CH340, `1a86:7523`, hub port 2). On stock boot only `IVI-Main-Controller` holds that port **[V]**. With ivibridge installed, the bridge holds the real node (`/dev/ivi-stm32`) and `/dev/ttyUSB0` is a pty link that the app opens, so the app and the network share the one link ([native_print.md](native_print.md)).
- The PC's USB-C port enumerates the STM32's own CDC interface (`0483:5740`, product `BLACK_F407VE CDC in FS Mode`), not Linux **[V]**. `M997` on that port restarts into the bootloader, which enumerates as `STM32 Virtual ComPort` on the same node **[V]**. See [stm32.md](stm32.md#boot-decision).
- G-code on both ports is plain lines. The A33 sends no line numbers and no checksums. The PC port uses Marlin line numbers and checksums **[V]**.
- Toolheads sit on **CAN2** at 500 kbit/s, controller TX id `0x12`. Hotend heat, the head fans, the probe, the laser, and the spindle are on the head, not on mainboard MOSFETs **[V]**. See [stm32.md](stm32.md), [laser_head.md](laser_head.md), [fdm_head.md](fdm_head.md) and [cnc_head.md](cnc_head.md). The laser and FDM heads transmit on id `0x321`; the CNC head transmits on `0x12`, the same id as the controller **[V]**. The hotend PID runs on the STM32, which switches the FDM head's heater gate over CAN **[V]**.

The front bottom-left 5-pin next to the CH340C is a separate connector. Which of the CH340's USB or UART pins it carries is **[U]**.

## What is listening

| Path | Opens | Does |
|---|---|---|
| TCP **8080** (kore, on wlan0) | Yes **[V]** | `connect`, `disconnect`, `status` (static `IDLE`), `setSystemTime`, `upload`, `sliceUpload`. No print start |
| UDP **20050** | Yes **[V]** | Answers ASCII `discover` only |
| TCP **5001** and **80** (ivibridge) | Only when ivibridge is installed and running **[V]** | OctoPrint-compatible API and web UI. LAN (RFC 1918) clients need no key; loopback and Tailscale `100.x` need the key. Start, pause, resume, and cancel go through the touchscreen app. See [a33_bridge/README.md](../a33_bridge/README.md) |
| TCP **22** | No, on stock boot **[V]** | `sshd` is on disk and not started. See [a33.md](a33.md) |
| USB-C CDC | Yes | Full G-code, including job control (`M2411`) |
| `DEBUGUART` / front 3-pin | Yes, on this unit **[V]** | Root shell on ttyS2, no login |

A LAN scan that shows port 22 closed is consistent with sshd never being started. It does not mean the binary is absent.

## How a job starts

The STM32 does not print from an SD card. The A33 **streams the file** line by line over `ttyUSB0`.

Touchscreen Start does, in order **[V]**:

1. `G53`, `G28`, and `G54` when the head is laser or CNC (homing, before any job-state command).
2. `M2001 S1` (restarts the USB CDC port and force-stops a job already running).
3. `M2411 S2` (enter the working state). This is accepted only from the idle state.
4. The file itself, paced by `CMD buffer:` on the screen port and by `ok`.

End of file appends `M2411 S3` (and `M5` for laser/CNC) after the last line. The firmware answers it with `Finish stop` about 2 s later and parks the head itself; `M2411 S4` is not used by the app. The stock app injects a second `M2411 S3` that the firmware rejects, which the patched app no longer sends ([../tools/app_patches/](../tools/app_patches/README.md)). Pause is `M2410`. Resume is `M2411 S1`, after which the firmware is in absolute E. Details: [stm32.md](stm32.md#job-states-stop-and-pause).

A job started from ivibridge (Orca, the web UI, or the control script) is started through the touchscreen app, so the sequence above is the app's own: the bridge uploads the file, a QML hook opens the Status page, and the stock RUN path starts it. While it runs the bridge refuses motion and any console G-code beyond a short allow-list. See [native_print.md](native_print.md).

A PC job on the USB-C port uses the same `M2411` codes on that port. The screen locks itself when it sees `Working Status: WORKING_PC`. Tapping Start or "Disconnect PC" during that job sends `M2001 S1` and stops it. Details: [stm32.md](stm32.md), [wifi_touch.md](wifi_touch.md).

## Fans, in one line

P0 is the part cooling fan and P1 is the heatsink fan. Bare `M106` turns **both head fans on** and ignores `S`, so `M106 S0` turns them on. Use `M107` or `M106 P0 S0` on an FDM head; the on-printer bridge rewrites `M106 S0` to `M107`. The auto heatsink-fan rule is on from boot, and with a laser head it forces P1 on every second. Full behaviour is in [stm32.md](stm32.md#fans).

## Hard limits

The STM32 on this board is irreplaceable.

- Over SWD: no reset, no halt, no erase, no program, and no option-byte writes. The 2026-11-10 read (RDP level 0, `mem_ap` only) is already in [firmware/stm32_dump/](../firmware/stm32_dump/README.md).
- Never clear readout protection. Unprotecting mass-erases the chip. This unit is level 0; leave the option bytes alone anyway.
- Every hardware test is individually authorized. The same SWD limits apply to the GD32 until a separate decision says otherwise.
- Do not write `ttyUSB0` while the Qt app is running.
- Do not commit eMMC images, rootfs dumps, serial numbers, MAC addresses, SSIDs, or password hashes.

## Where to go next

[stm32.md](stm32.md) · [a33.md](a33.md) · [gd32.md](gd32.md) · [laser_head.md](laser_head.md) · [fdm_head.md](fdm_head.md) · [cnc_head.md](cnc_head.md) · [wifi_touch.md](wifi_touch.md) · [native_print.md](native_print.md) · [calibration.md](calibration.md) · [backups.md](backups.md) · [mainboard.md](mainboard.md) · [tools.md](tools.md)
