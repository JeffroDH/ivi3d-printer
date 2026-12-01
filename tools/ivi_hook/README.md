# Touch-app hook sources (IviHook)

QML overlay used to pack a native-print hook into the stock
`IVI-Main-Controller` app. These are sources only; the packed builds are in
[firmware/touchscreen_app/](../../firmware/touchscreen_app/README.md).

| File | Role |
|---|---|
| `qml/IviHook.qml` | Always-live poller. Declared as a child of the main `Window`. Talks to ivibridge at `http://127.0.0.1:5001`. Starts jobs through the stock Status page / RUN path, and handles mid-job pause, resume, cancel, temperature, speed, flow, fan on/off, and Z-offset requests. Honours Auto-start from the request (default off). Refuses a new start while calibration is running. Pushes the slicer's progress (`progress` in `/api/ivi/settings`) into the Status page; two failed polls in a row put the stock percent back. |
| `qml/main.qml` | Stock main window with `IviHook { id: iviBridgeHook }` declared as a child, so a later `BusyWindow` `root.destroy()` cannot delete it. Holds the `iviPct` / `iviLeftS` progress properties. |
| `qml/ControlPageInPrinting.qml` | In-print Adjust page, including Z-offset jog steps. Shows the current Z adjustment for the print (`Current: ±0.00 mm`) under the “Z offset distance (mm)” label. |
| `qml/QmlCircularProgress.qml` | Progress ring and percent text. Uses the slicer's `M73` percent while the bridge reports one (`iviPct >= 0`), else the stock sent-bytes percent. |
| `qml/StatusPageNew.qml` | Print Status page. Contains the fan-switch sync (below), the slicer-progress display, and the Complete button that only closes the page. |

### Behaviour of the Status page overlay

- **Fan switch follows the bridge.** While the page is visible, a 2 s timer reads `GET http://127.0.0.1:5001/api/fan` (read-only, no key). If `on` is `true` or `false` the switch follows it; `null`, an error, or an unparseable answer leaves the switch alone. Tapping the switch holds the poll off for 3 s so it does not flip back before the bridge has seen the command. The poll never sends a command. The stock app derives its switch from the text of the G-code file (`M107` = off, else `M106` = on, `S` ignored), which is why a poll is needed. Needs `lo` up on the printer.
- **Complete only closes the page.** At the end of a file the app has already streamed the end-of-job words, closed the file, stopped its sender and set the status to Complete; the firmware is idle after `Finish stop`. The button hides the page, calls `setPrintStatus(operational)` (which only stores the status and emits `currentStatusChanged`), `itemDestroy()` and `destroy()`. It does not call `stopPrinting()`, which would send `M108` / `M104 S0` / `M140 S0` again and move the status to Stop, the state in which the same slot shows the Cancel button.
- **Slicer progress.** Percent and time left come from the `M73 P` / `M73 R` lines the bridge sees in the job stream.

The overlay files are byte-identical to the resources inside the shipped packs (`sha256` in [SHA256SUMS](SHA256SUMS)). The binary patch applied on top of the packed file is in [../app_patches/](../app_patches/README.md).

Build a new app binary with [../rcc_repack/README.md](../rcc_repack/README.md),
always from the fansync / stock baseline, never from a previously packed
output.

The end-to-end request flow is documented in
[docs/native_print.md](../../docs/native_print.md).
