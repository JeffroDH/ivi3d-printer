# Laser-head GD32E103 SWD dump, 2026-11-29

Read-only capture of the **laser** toolhead MCU over its 5-pin SWD header, with an ST-Link V2 clone (V2J27S6). The head was unplugged from the printer and powered from the probe's 3.3 V pin. OpenOCD 0.12 used a `mem_ap` target only: no reset, no halt, and no `cortex_m` examine. The command pattern is [tools/toolhead/toolhead_dump.cfg](../../tools/toolhead/toolhead_dump.cfg). Identify first with [tools/toolhead/toolhead_identify.cfg](../../tools/toolhead/toolhead_identify.cfg).

Two independent reads of the 128 KB flash had the same SHA-256. One copy is stored here. `sha256sum -c SHA256SUMS` checks the two files.

| File | What |
|---|---|
| `laser_head_flash_20261129.bin` | Flash at `0x08000000`, 128 KB |
| `laser_head_optbytes_20261129.bin` | Option bytes at `0x1FFFF800`, 16 bytes |

Used flash is `0x08000000`–`0x080022FF` (8960 bytes). The rest is `0xFF`. Initial SP `0x20000488`, reset vector `0x08000165`.

IDs at the time of the read: DPIDR `0x2BA01477`, DBGMCU_IDCODE `0x17120410` (GD32E103), CPUID `0x410FC241` (Cortex-M4), flash-size register `0x00200080` (128 KB flash, 32 KB SRAM), `FMC_OBSTAT` `0x03FFFFFC` (SPC / readout protection off). Option bytes start `A5 5A FF 00…` (RDP `0xA5`, no write protection).

There is no serial number, unit ID, key, or Wi-Fi credential in the image. The only initialized `.data` values are a 120 MHz core-clock word and a default timer period of 2000. The chip UID was not part of these reads. The motion controller stores the head serial in its own EEPROM, not on CAN; see [docs/stm32.md](../../docs/stm32.md#can-toolhead).

This image identifies itself as type **1**, which the motion controller prints as `info:Head Laser`. Current behaviour: [docs/laser_head.md](../../docs/laser_head.md). Annotated listing: [docs/research/laser_head/](../../docs/research/laser_head/README.md).
