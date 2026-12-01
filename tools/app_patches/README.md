# Touchscreen app builds and the end-of-job patch

The touchscreen app is `/userapp/app/IVI-Main-Controller` (ARM EABI5, Qt 5.9.6, not stripped). Three layers are applied to the stock/fansync baseline. Each layer is reproducible from the sources here; the reference builds, including the baseline, are in [firmware/touchscreen_app/](../../firmware/touchscreen_app/README.md).

| Layer | Source | What it does |
|---|---|---|
| Baseline | `IVI-Main-Controller.fansync`, sha256 `eb576ec38cfd28dca01fb704dfaa1dc461fde8bdce6346454abb49eaa37c452c` | The stock app (v1.222) with the fan switch on the Filament and Status pages synced to the bridge. Always start from this file. |
| rccpack021 / 022 | [../ivi_hook/qml/](../ivi_hook/README.md), packed with [../rcc_repack/](../rcc_repack/README.md) | The hook, slicer progress, the Status-page fan sync (021), and the Complete button that only closes the page (022). The packed file is rccpack022. |
| rccpack023 | [no_second_stop.py](no_second_stop.py) | One 4-byte instruction patch on the packed file: the app no longer injects a second `M2411 S3` at the end of a job. |

Reference builds (sha256, size):

| Build | sha256 | Bytes |
|---|---|---|
| rccpack021 | `2539ce2e0cb882db9f1d3b75a4b3f39ecd1676ca8483dd5a89996d709332de43` | 1,110,159 |
| rccpack022 | `a0384d05003c9b4189ffec32423c3fae27d18df948be0da3e516c15c213d1d7b` | 1,110,499 |
| rccpack023 | `a7a935fc4f77b579f4464a5c6c05b84a7a6e7e08b8b1762236671593301f7f8d` | 1,110,499 |

Rebuilding rccpack022 from the overlay gives the same layout and the same resources; the sha256 differs only because `rcc` stores a 4-byte timestamp per resource. `no_second_stop.py` is byte-exact: applied to the reference rccpack022 it gives the reference rccpack023, and `revert` gives rccpack022 back.

```sh
mkdir -p /tmp/overlay && cp -r tools/ivi_hook/qml /tmp/overlay/qml
python3 tools/rcc_repack/repack_rcc.py pack --input IVI-Main-Controller.fansync \
  --overlay /tmp/overlay --output IVI-Main-Controller.rccpack022 \
  --rcc /path/to/qt-5.9.6/bin/rcc --work-dir /tmp/repack_work
python3 tools/app_patches/no_second_stop.py apply IVI-Main-Controller.rccpack022 IVI-Main-Controller.rccpack023
python3 tools/app_patches/no_second_stop.py check IVI-Main-Controller.rccpack023     # prints "patched"
```

## The end-of-job patch

At the end of a touchscreen job the stock app sends `M2411 S3` twice in the same second:

1. **First S3, in the stream.** `GlobalFuntions::cachegcodeFromFile` (0x428b0) reaches end of file, appends `M5` for laser and CNC heads, closes the file, calls `Sender::setfileIsEnd(1)`, and appends the literal `M2411 S3` (string at 0x5475c, referenced at 0x42c38) after the last file line. `Sender::sendNext` sends it in order with the other lines.
2. **Second S3, injected.** When the sender has nothing left, `Sender::sendNext` emits `printgcodefilefinish`, whose slot is `GlobalFuntions::PrintgcodefileFinish` (0x42330). For a normal job it logs `end of here:----`, sets progress to 100, injects `M5` (laser/CNC), sets the status to Complete (3, text "Compelete") and then calls `injectCommand("M2411 S3")` (`bl` at 0x4256c, string reference at 0x42558). It then calls `Sender::stopPrinting`, emits `currentStatusChanged`, disconnects three Sender signals and closes the file if it is open. A run-block job skips both the `M5` and this S3 and returns to Operational. The routine touches no fan or heater and writes no history.

The firmware accepts `M2411 S3` only while the job state is 2 (working), 5 (paused) or 8 (resume tail). The first S3 moves it to 9, then 10, then idle ("Finish stop"); the second arrives in state 1 and is answered `Can't trigger stop in current status[1]` / `trigger stop failed, err = 200`. The app ignores the replies to S3, and `Sender::stopPrinting` clears the app's own flags. Nothing in the app, the bridge or the firmware depends on the second S3, so it is removed.

`no_second_stop.py` replaces `bl 0x4ab6c` (`7e 21 00 eb`) at file offset 0x3a56c (vaddr 0x4256c) with an ARM NOP (`00 00 a0 e1`), after checking the neighbouring instructions. The app has no checksum or signature over itself. Unchanged paths:

- **Cancel / Stop** send their S3 through `stopPrinting` → `sendPrintStopCMD`.
- **Pause** sends `M2410`, **resume** sends `M2411 S1`; neither sends S3.
- **`M2411 S4`** is never sent by the app. The bridge uses it only for its own network-streamed jobs.

Checks that were run on the patched file: an emulator run of the real machine code of `PrintgcodefileFinish` (FDM, laser, run-block), `sendPrintPauseCMD`, `sendPrintResumeCMD`, `stopPrinting` (status 1, 2, 3, 5) and the end-of-file tail of `cachegcodeFromFile`, which differs from rccpack022 only by the missing `injectCommand("M2411 S3")` in the two normal-end cases; the full app under `qemu-arm` with Qt 5.9.6 (offscreen, mock bridge), alive for 25 s with a log identical to rccpack022; and the bridge suite (`T45_SingleS3_Cool`) with a single S3 at job end.

## Install and rollback

Idle printer only. Same steps as [the app install in the bridge README](../../a33_bridge/README.md#touchscreen-app-with-the-hook): copy to `/tmp`, verify the sha256, back up the installed file as `IVI-Main-Controller.bak-<name>`, `ivibridge-ram.sh stop`, copy to `IVI-Main-Controller.new`, `chmod 755`, `mv` over the app, then `boot.sh`. Never type `exit` on the UART shell. To roll back, put the backup back the same way, or run `no_second_stop.py revert` on the packed file.

After an install check: the app file and `/proc/<pid>/exe` have the expected sha256, the app stays alive, `/userapp/ivibridge/bootfail` returns to 0 after 60 s, the bridge log keeps printing `qml hook poll ... pending=0`, and the home screen renders. At the next job end the console should show one `M2411 S3`, then `Finish stop`, and no `Can't trigger stop` line.
