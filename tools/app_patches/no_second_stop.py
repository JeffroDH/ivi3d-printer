#!/usr/bin/env python3
"""Remove the second `M2411 S3` that the touchscreen app injects at the end of a job.

Usage:
    no_second_stop.py apply  IN OUT      # IN = stock/fansync ELF or a pack built from it
    no_second_stop.py revert IN OUT
    no_second_stop.py check  IN          # prints "original", "patched" or fails

What it changes: four bytes in `GlobalFuntions::PrintgcodefileFinish` (function at
vaddr 0x42330, file offset = vaddr - 0x8000 because .text is the first PT_LOAD):

    vaddr 0x4256c / file offset 0x3a56c
        7e 21 00 eb   bl   0x4ab6c    ; GlobalFuntions::injectCommand(QString) with "M2411 S3"
    ->  00 00 a0 e1   mov  r0, r0      ; ARM NOP

The instructions next to it are verified first (mov r0,r4 before, mov r0,r5 after) and must
match, so the script refuses a binary it does not recognise. Nothing else in the file changes.
The app has no checksum or signature over itself.

The first `M2411 S3` is not touched: cachegcodeFromFile appends it after the last file line
and the sender streams it in order. Stop (S3 from stopPrinting -> sendPrintStopCMD), pause
(M2410) and resume (M2411 S1) are separate code paths and are unchanged.
"""
import hashlib, sys

OFF = 0x3a56c
ORIG = bytes.fromhex("7e2100eb")      # bl 0x4ab6c
NOP = bytes.fromhex("0000a0e1")       # mov r0, r0
PRE = (OFF - 4, bytes.fromhex("0400a0e1"))    # mov r0, r4
POST = (OFF + 4, bytes.fromhex("0500a0e1"))   # mov r0, r5


def state(d):
    if d[:4] != b"\x7fELF" or d[4] != 1 or d[18:20] != b"\x28\x00":
        sys.exit("not an ELF32 ARM file")
    if len(d) < OFF + 8:
        sys.exit("file too short")
    for at, want in (PRE, POST):
        if d[at:at + 4] != want:
            sys.exit("unexpected instruction at file offset 0x%x: this is not the expected app build" % at)
    cur = d[OFF:OFF + 4]
    if cur == ORIG:
        return "original"
    if cur == NOP:
        return "patched"
    sys.exit("unexpected bytes %s at 0x%x" % (cur.hex(), OFF))


def main(a):
    if len(a) < 2 or a[0] not in ("apply", "revert", "check"):
        sys.exit(__doc__)
    d = bytearray(open(a[1], "rb").read())
    st = state(bytes(d))
    if a[0] == "check":
        print(st)
        return
    if len(a) != 3:
        sys.exit(__doc__)
    want = "original" if a[0] == "apply" else "patched"
    if st != want:
        sys.exit("input is already %s" % st)
    d[OFF:OFF + 4] = NOP if a[0] == "apply" else ORIG
    open(a[2], "wb").write(d)
    print("%s -> %s  sha256 %s" % (a[1], a[2], hashlib.sha256(d).hexdigest()))


main(sys.argv[1:])
