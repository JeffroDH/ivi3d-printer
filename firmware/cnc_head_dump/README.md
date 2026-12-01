# CNC-head STM32F103 SWD dump, 2026-11-30

Read-only capture of the **CNC (spindle)** toolhead MCU over its 5-pin SWD header, with an ST-Link V2 clone. The head was unplugged from the printer and powered from the probe's 3.3 V pin. OpenOCD 0.12 used a `mem_ap` target only: no reset, no halt, and no `cortex_m` examine. The command pattern is [tools/toolhead/toolhead_dump.cfg](../../tools/toolhead/toolhead_dump.cfg), identify first with [tools/toolhead/toolhead_identify.cfg](../../tools/toolhead/toolhead_identify.cfg). Both accept this chip's SW-DP id.

Two independent reads of the 128 KB flash had the same SHA-256. One copy is stored here. `sha256sum -c SHA256SUMS` checks the two files.

| File | What |
|---|---|
| `cnc_head_flash_20261130.bin` | Flash at `0x08000000`, 128 KB |
| `cnc_head_optbytes_20261130.bin` | Option bytes at `0x1FFFF800`, 16 bytes |

Used flash: `0x08000000`–`0x0800AADB` (code and constants) and `0x0800FC00`–`0x0800FCBF` (ESC32 config page, 48 floats). The rest is `0xFF`. Initial SP `0x20002678`, reset vector `0x080002AD`.

IDs at the time of the read: target 3.22 V, DPIDR `0x1BA01477`, DBGMCU_IDCODE `0x20036410` (STM32F10x medium density, rev `0x2003`), CPUID `0x411FC231` (Cortex-M3 r1p1), flash-size register `0xFFFF0080` (128 KB), `FLASH_OBR` `0x03FFFFFC` (readout protection off). Option bytes `A5 5A FF 00…`, byte-identical to the laser and FDM heads.

The firmware is AutoQuad ESC32 v1.5.0 (GPL) with IVI changes. There is no serial number, unit ID, key, or credential in the image; the strings are the upstream ESC32 CLI text. The chip UID is not in this folder.

This image identifies itself as type **2**, which the motion controller prints as `info:Head CNC`. Current behaviour: [docs/cnc_head.md](../../docs/cnc_head.md). Annotated listing and config table: [docs/research/cnc_head/](../../docs/research/cnc_head/README.md).
