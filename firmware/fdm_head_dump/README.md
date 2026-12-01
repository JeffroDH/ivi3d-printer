# FDM-head GD32E103 SWD dump, 2026-11-30

Read-only capture of the **FDM (3D-print)** toolhead MCU over its 5-pin SWD header, with an ST-Link V2 clone. The head was unplugged from the printer and powered from the probe's 3.3 V pin. OpenOCD 0.12 used a `mem_ap` target only: no reset, no halt, and no `cortex_m` examine. The command pattern is [tools/toolhead/toolhead_dump.cfg](../../tools/toolhead/toolhead_dump.cfg), identify first with [tools/toolhead/toolhead_identify.cfg](../../tools/toolhead/toolhead_identify.cfg).

Two independent reads of the 128 KB flash had the same SHA-256. One copy is stored here. `sha256sum -c SHA256SUMS` checks the two files.

| File | What |
|---|---|
| `fdm_head_flash_20261130.bin` | Flash at `0x08000000`, 128 KB |
| `fdm_head_optbytes_20261130.bin` | Option bytes at `0x1FFFF800`, 16 bytes |

Used flash is `0x08000000`–`0x0800265F` (9824 bytes). The rest is `0xFF`. Initial SP `0x20000490`, reset vector `0x08000165`.

IDs at the time of the read: target 3.23 V, DPIDR `0x2BA01477`, DBGMCU_IDCODE `0x17120410` (GD32E103), CPUID `0x410FC241` (Cortex-M4), flash-size register `0x00200080` (128 KB flash, 32 KB SRAM), `FMC_OBSTAT` `0x03FFFFFC` (readout protection off). Option bytes `A5 5A FF 00…` (RDP `0xA5`, no write protection), byte-identical to the laser and CNC heads.

There is no serial number, unit ID, key, or credential in the image. Initialised `.data` holds a 120 MHz core-clock word and two small constants (2000 and 800). The chip UID is not in this folder.

This image identifies itself as type **3**, which the motion controller prints as `info:Head 3DP,0.3mm`. Current behaviour: [docs/fdm_head.md](../../docs/fdm_head.md). Annotated listing: [docs/research/fdm_head/](../../docs/research/fdm_head/README.md).
