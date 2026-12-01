# GD32E230 soft-power MCU SWD dump, 2026-11-08

Read-only capture of the GD32E230F4 soft-power / power-sequencer chip on the IVI3D board, with an ST-Link V2 at 100 kHz. OpenOCD 0.12 used a native `mem_ap` target only, with an explicit AP TAR write per 32-bit word: no reset assertion, no halt, no CPU target (`gd32e230_read.cfg`; expected SW-DP id `0x0bf11477`).

Two independent reads of the 16 KiB flash had the same SHA-256 (`540f4967976e390a5a1822347a148b332ee3da78329d03e1880c851ab17f0167`). One copy is stored here. `sha256sum -c SHA256SUMS` checks the files.

| File | What |
|---|---|
| `gd32e230_flash_20261108.bin` | Flash at `0x08000000`, 16384 bytes |
| `gd32e230_read.cfg` | The OpenOCD script used for the read |
| `gd32e230_read.log` | OpenOCD output of the first read, one `FLASH_WORD` line per word |
| `metadata.json` | Run metadata for both reads (exit codes, durations, word counts, hashes, byte-identical result). Local paths are replaced with `<capture-dir>` |

Used flash: `0x08000000`–`0x0800113F`; the rest is `0xFF`. There are no strings, no serial number, no key and no configuration block in the image. The chip UID is not in this folder.

Listing, functions, peripherals and pseudocode: [docs/research/gd32/](../../docs/research/gd32/README.md). Summary: [docs/gd32.md](../../docs/gd32.md).
