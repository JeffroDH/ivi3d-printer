# OrcaSlicer profile for the IVI3D (FDM, delta)

| File | What |
|---|---|
| `IVI3D.orca_printer` | Bundle: printer + 7 filaments (PLA, ABS, ASA, PETG, PCTG, TPU 95A, SR-30 experimental) + 6 processes: 0.15 Standard, 0.20 Fast, 0.10 High Quality, plus Fast Print, Normal Quality and High Quality (one import) |
| `machine/IVI3D 0.3 nozzle.json`, `filament/*.json`, `process/IVI3D 0.15mm Standard.json`, `process/IVI3D 0.20mm Fast.json`, `process/IVI3D 0.10mm High Quality.json`, `process/Fast Print.json`, `process/Normal Quality.json`, `process/High Quality.json` | Same presets as separate user-preset JSON |
| `ivi_fdm_header.py` | Optional post-processing hook that adds the IVI 3licer `;Header Start … header_type: 3dp` block |
| [OrcaSlicer pull request #17978](https://github.com/OrcaSlicer/OrcaSlicer/pull/17978) | Upstream change that makes final slicing results available as placeholders in File header G-code, including print time, filament use, line counts and extruded bounds. These can populate the IVI 3licer-style header directly; the post-processing hook above remains available. |
| `build_profiles.py` | Regenerates everything (edit values here) · `tests/` validates JSON, geometry, bundle, header |

## Import
1. OrcaSlicer → **File → Import → Import Configs…** → pick `IVI3D.orca_printer` (or the three `.json` files).
2. Select printer **IVI3D 0.3 nozzle**, filament **IVI3D PLA**, process **IVI3D 0.15mm Standard** (or **0.20mm Fast** / **0.10mm High Quality** / **Fast Print** / **Normal Quality** / **High Quality**).
3. **On-printer bridge (normal path):** set the printer's connection host to `<printer-ip>:5001`. On a home LAN no API key is needed; from Tailscale or any non-LAN address, use the key stored on the printer ([a33_bridge/README.md](../a33_bridge/README.md#orca-slicer), [docs/orca_bridge.md](../docs/orca_bridge.md)). Skip the key step below.
   **Computer-side bridge (optional):** quit Orca and run the IVI Bridge installer, or `bridge/install/macos/Fix IVI Bridge Key.command` (Linux `bridge/install/linux/fix-key.sh`, Windows `bridge\install\windows\Fix IVI Bridge Key.bat`) if the bridge is already
   installed ([../bridge/README.md](../bridge/README.md)). It writes the bridge's API key over the
   `PASTE-API-KEY-FROM-IVI-BRIDGE-INSTALLER` placeholder in the imported preset, the Device tab connection and the
   plugin config. Do this again after every re-import. Optional: Connection icon on the Printer bar → Test.
4. Optional header hook: Process → Others → Post-processing scripts:
   `/usr/bin/python3 "<path-to-repo>/orca/ivi_fdm_header.py";`
   Both bridges already add the IVI header on upload. It is not needed for Orca **Upload and Print**; it supplies the type, material, and time that the touchscreen shows for a stored file.

The bed is a 105 mm-radius circle with the origin at the centre; the delta homes to the top, so the start G-code homes
then drops to Z15 at the bed edge before the purge line (same as IVI 3licer).

### Bed texture and model
`bed/IVI_plate.stl` (bed model) is the whole IVI plate outline (~300 mm wide at the front, ~190 mm at the flat back,
~240 mm deep; traced from a photo against the 20 mm grid, so expect a few mm of error), centred on the 210 mm printable
circle with the wide edge at the front. `bed/IVI_plate.svg` (bed texture) covers only the 210 mm printable circle,
because Orca stretches the texture over the printable area. It is transparent (only the IVI logo, text as paths and
the dashed 210 mm circle, plus a solid 200 mm circle), so Orca's bed grid stays visible. The printable area stays a 210 mm circle.
The preset sets `bed_custom_model` and `bed_custom_texture` to absolute paths
(`<path-to-repo>/orca/bed/IVI_plate.stl` / `.svg`, where `<path-to-repo>` is wherever this repository is checked out) because Orca keeps absolute paths and config
bundles do not carry them. On another machine, set `IVI3D_BED_MODEL` / `IVI3D_BED_TEXTURE` before running
`build_profiles.py`, or pick the files under Printer settings → Bed shape.

Scale is **estimated**: the only plate image (ivi3d.com product photo `bk11`) is a perspective render with no dimensions.
Its outline is a rounded triangle, modelled as an equilateral triangle (inradius 45 mm) offset by 70 mm (plate inradius
115 mm, so 10 mm of margin around the 105 mm printable circle), with 1.6 mm holes on an 8 mm hex grid kept 18 mm in from
the edge. Measure the real plate and update the constants in `make_bed.py` if precision matters.

## Values — sourced vs assumed
**Sourced** (IVI 3licer 1.6.2 `resources/CuraEngine/Config/ivi3d.def.json` = *def*, the user's
`~/Library/Application Support/ivi-3licer/Config/active_final.def.json` = *active*, printer `M503` = *M503*):
| Setting | Value | Source |
|---|---|---|
| Bed shape | circle Ø210 (r 105), origin centre | def: width/depth 210, `machine_shape: elliptic`, `machine_center_is_zero: true` |
| Max Z | 220 mm | def `machine_height` (M503 delta height H233.22) |
| Nozzle / filament | 0.3 mm / 1.75 mm | def; printer reports `info:Head 3DP,0.3mm` |
| Flavor / E mode | Marlin, absolute E (M82) | def `RepRap (Marlin/Sprinter)`; end G-code + observed start use M82 |
| Start / end G-code | IVI's, with Orca placeholders | active `machine_start_gcode` / `machine_end_gcode`; `G53` + `M82` from today's observed FDM start |
| Temps PLA | 210 / 215 first layer, bed 60 | active + `material.pla.def.json` |
| Retraction | 6.2 mm @ 25 mm/s (retraction tower, PLA 220 °C), retract on layer change, 2 mm wipe, no Z-hop, extra restart 0 | active |
| Layer | 0.15, first 0.3; widths 0.3 / 0.28 | active |
| Shells / infill | 3 walls, 6 top, 4 bottom, 15 % | active |
| Speeds (mm/s) | outer 45, inner 50, infill 60, top/bottom 30, travel 80, first layer 18, first-layer travel 30, skirt 18 | active |
| Accel / jerk | **0 = off** (no M204/M205 in G-code; firmware stalled on them, uses its own M503 limits) | active |
| Machine limits | max accel X/Y/E 1000; feed Z 500 | active (firmware M503: M201 3000, M203 500/500/500/100) |
| Skirt | 1 loop, brim width 8 (off) | active |
| Support | off, 50° | active |

**Fast / High Quality** — IVI 3licer built-in quality defs for the 0.3 nozzle, `resources/CuraEngine/Config/test/quality.(0.3).fast_print.def.json` / `quality.(0.3).high_quality.def.json` (*fast* / *hq*). Everything not listed equals Standard (first layer 0.3 @ 18 mm/s, skirt 1, brim 8 off, support off 50°, retraction 6.5 @ 25 no Z-hop, accel 500 / jerk 15 in IVI 3licer — disabled (0) in the Orca presets).
| Setting | 0.20mm Fast | 0.10mm High Quality | Source |
|---|---|---|---|
| Layer / first | 0.2 / 0.3 | 0.1 / 0.3 | fast/hq `layer_height`, `layer_height_0` — match the requested heights |
| Walls | 3 (0.8 mm) | 3 (0.8 mm) | `wall_thickness 0.8` ÷ 0.28 width (files' stale `wall_line_count` 4 / 8 ignored, as Standard) |
| Top / bottom | 5 (0.9 mm) / 3 (0.6 mm) | 12 (1.2 mm) / 6 (0.6 mm) | `top/bottom_thickness` ÷ layer, rounded up (files' stale 4/3, 10/6) |
| Infill | 15 % | 20 % | `infill_sparse_density` |
| Speeds outer / inner / infill / top-bottom / travel | 50 / 60 / 80 / 40 / 100 | 30 / 45 / 50 / 30 / 60 | `speed_wall_0`, `speed_wall_x`, `speed_infill`, `speed_topbottom`, `speed_travel` |
| Line widths | 0.3 / 0.28 | 0.3 / 0.28 | hq sets 0.28 everywhere; fast inherits def (same as Standard) |

**Additional IVI 3licer-named presets** — `Fast Print` (0.20 mm), `Normal Quality` (0.15 mm) and `High Quality` (0.10 mm) are full user presets for **IVI3D 0.3 nozzle**, aligned with IVI 3licer's three quality profiles and available alongside the presets above. They use a 0.20 mm first layer. Unlike the three `IVI3D` process presets, they contain nonzero acceleration and jerk values. The IVI3D firmware has stalled on OrcaSlicer's M204/M205 commands; set those values to 0 or remove the resulting M204/M205 lines if the printer stalls. Their JSON files in `process/` are the source data, and `build_profiles.py` includes them unchanged in the bundle.

**Assumed** (not in IVI's files; applies to all three processes): internal solid infill speed = infill speed; gap/support/bridge speeds as Standard; max layer 0.24 / min 0.05; deretraction speed = retraction speed; retraction min travel
1.5 mm; max jerk Z 10 / E 5 (M503 M205 has Z10 E5); machine limits not emitted to G-code (firmware keeps its own); `disable_m73` = 0 (M73 progress lines on; the 11-03 stall tests cleared M73, and the bridge uses M73 R for time left); Orca's `G90`/`G21` preamble cannot be turned off (GCodeWriter::preamble); G21 is harmless (bridge filtering is off by default);
`M107` added to the end G-code; fan 100 % after layer 1; max volumetric speed 8 mm³/s; skirt distance 3 mm; seam
aligned; grid infill; pause G-code `M2410`; PLA range 190–230 °C; thumbnails off. Today's observed start used
`M140 S50` — the profile uses the IVI default bed 60 °C. Firmware delta values (M665 L357.5 R160.31 H233.22, M666, M851
Z-14.29) live in the printer, not in Orca.

## Extra filament presets

Baseline: Anycubic's own OrcaSlicer vendor profiles (`resources/profiles/Anycubic/filament/`, the "Anycubic ABS/ASA/PETG @Anycubic Kobra S1 0.4 nozzle" and "Anycubic TPU 95A @Anycubic Kobra S1 Max 0.4 nozzle" JSONs). Max volumetric speed is scaled ~0.55x for the 0.3 nozzle (area ratio (0.3/0.4)^2 = 0.56) and capped at the PLA preset's 8 mm³/s. Retraction is inherited from the machine preset (6.2 mm @ 25 mm/s, tuned from the IVI 3licer 6.5) except TPU. All values are starting points; calibrate temperature, flow, and retraction per spool.

| Preset | Nozzle (1st layer) °C | Bed °C | Fan min–max (off first n layers) | Retraction | Max vol. mm³/s | Source |
|---|---|---|---|---|---|---|
| IVI3D ABS | 250 (250) | 90 | 10–80 % (5) | machine 6.2 mm | 8 (AC 15) | Anycubic ABS |
| IVI3D ASA | 260 (260) | 100 | 10–60 % (5) | machine 6.2 mm | 7 (AC 12) | Anycubic ASA |
| IVI3D PETG | 240 (245) | 70 | 30–90 % (3) | machine 6.2 mm | 7 (AC 12) | Anycubic PETG (250 °C, lowered 10 °C for this slower printer) |
| IVI3D PCTG (Tangled TUFF) | 260 (260) | 80 | 10–25 % (3) | machine 6.2 mm | 6 | Tangled TUFF Pro PCTG label: nozzle 250–280, bed 70–90, fan ≤25 %, 30–60 mm/s |
| IVI3D TPU 95A | 215 (220) | 35 | 100 % (1) | 1.0 mm @ 20 mm/s | 1.5 (AC 3.2) | Anycubic TPU 95A (205/215, retract 1 mm @ 30) |
| IVI3D SR-30 Soluble (EXPERIMENTAL) | 255 (260) | 100 | 0–20 % (3) | machine 6.2 mm | 4 | Stratasys / MakerBot SR-30 docs (support for ABS/ASA, ~250–260 °C class); assumed values |

Caveats:
- **ABS / ASA / SR-30:** enclosure strongly recommended (warping, fumes; ventilate). Bed 90–100 °C (the IVI supports bed up to 100 °C and nozzle up to 270 °C per its touchscreen presets; `build_profiles.py` clamps all filament temps to these limits).
- **PCTG / PETG:** stick very hard to smooth PEI/glass; use glue stick as a release agent.
- **TPU 95A:** keep slow (≈15–20 mm/s; 1.5 mm³/s cap enforces this). If the extruder path is Bowden, TPU may buckle — test first.
- **SR-30:** NOT PVA. Stratasys alkaline-soluble terpolymer, dissolved in a heated NaOH bath (~70 °C, Stratasys/MakerBot). Single nozzle means it can't be support under another material here; whole-part tests only. Hygroscopic: dry before use. Values are untested guesses.

## Upload vs Upload and Print
With the **on-printer bridge** (host `<printer-ip>:5001`):
- **Upload and Print**: the file is stored on the printer and the touchscreen Status page opens for it. Confirm the plate and tap RUN, or enable Auto-start in the web UI. The job then runs from the touchscreen app. The Device tab shows progress and offers Pause/Resume/Cancel and temperature, speed, flow, fan, and Z-offset changes ([docs/native_print.md](../docs/native_print.md)).
- **Upload**: stored only; start it on the touchscreen.

With the **computer-side bridge** (host `127.0.0.1:5001`):
- **Upload and Print** — the bridge streams the job over USB and shows live progress, temps and Pause/Resume/Cancel on
  the Device tab. Keep the Mac awake and the cable connected until it finishes.
- **Upload** — the file is stored on the printer over Wi-Fi; start it on the touch screen. USB controls on the Device
  tab are off during that print (opening USB mid-print stalls it); press *Printer idle, re-enable USB* afterwards.
