# A33 board configuration (script.fex)

`script.fex` is the stock Allwinner `script.bin` (41320 bytes, SHA-256 `b442b549285533ebfbfaf42c1af9962abf670aad230ae3865c4f861fa718f836`) decoded with `sunxi-fexc` (bin2fex, sunxi-tools git 34dfa20). It is the board's pin, PMIC, DRAM, display, UART and MMC description used by boot0, U-Boot 2011.09 and the 3.4 kernel. Comment lines starting with `;;` were added; they list the vendor FEX-compile anomalies that are reproduced as found.

It is the evidence for the rescue kit's DRAM, PMIC and eMMC settings ([tools/a33_rescue/](../../tools/a33_rescue/README.md)) and for [docs/a33.md](../../docs/a33.md). It holds no serial number, MAC address or key.
