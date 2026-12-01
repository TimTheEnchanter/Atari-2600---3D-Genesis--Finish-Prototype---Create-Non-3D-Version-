3-D Genesis (Amiga 1983 prototype) - mono build M1
===================================================
ROM: build/3-D Genesis (mono M1).bin  (8K F8, md5 a43376e1fceb7835fc2f72a593815110)

Build:  dasm src/genesis_mono.asm -f3 -o genesis_mono.bin
        (src/genesis_orig.asm rebuilds the prototype byte-for-byte, md5 cac9928a...)

genesis_mono.asm is generated from genesis_orig.asm by tools/mkmono.py; every change is listed
there. The tools use absolute paths from the build workspace (/home/claude/work, /home/claude/tools).

Changes vs the prototype
- One centred kernel (the eye-A kernel reworked); the eye-B kernel ($9700-$99B3) is deleted.
  * The cube is symmetric about the reflected-playfield axis. Horizontal lines are plain reflected PF
    (rows 74/163: 48..111, rows 96/141: 64..95).
  * The diagonals are M1 + ball, mirrored by per-line tables: HMBL keeps the original shared tables
    ($9F01-$9F15 top, $9F17-$9F2B bottom); the new HMM1T is at $9F40+Y ($9F51-$9FD3).
  * The band loops no longer rewrite PF1/PF2 each line. Those 10 cycles now load and store HMM1.
    All colour, GRP1, ENAM0 and HMBL writes land on the same cycle as the original
    (checked per scanline with tools/cyclecmp.py).
  * The first line of band 1 is peeled (it still clears the rim's PF bits).
  * An 18-byte pad after the 3-cycle 'JMP L94AD' delay keeps every kernel loop branch off a page boundary.
  * Row 141/142: the ball step moved from row 141 to row 142 (mirrors M1).
  * M1/ball start positions are unchanged.
- Spiders are drawn in 2-frame pairs (30 Hz) instead of the 4-frame stereo schedule (15 Hz on/off).
- The spider/shot/death paths use the average of the two eyes (cyclopean view). Path table $B9E4 has
  xL = xR = avg; 6 new 8-byte movement rows sit at $BB30-$BB5F.
- The colour switch is ignored (always mono, with the per-wave colours). The right-eye X is no longer
  stepped in the logic (the kernel setup copies xL into it every frame).
- The dev profiler that wrote INTIM into ROM ($B870) is removed.

Verified: geometry on every kernel row (tools/measure.py); 264 lines every frame in all 8 waves;
worst-case CPU headroom 13x64 cycles (original 10x64); 2-player through game over; hit rate in line
with the original over 4 seeds; runs in Stella 6.7 with F8 auto-detected.

Free ROM: bank 0 ~700 B contiguous after the kernel (to $99BB) plus small scraps; bank 1 $BB60-$BFF7
(~1.2K). RAM: still only $D2 is free. The eye-2 X bytes ($A0,$A5,$AA,$AF,$B4,$B9) are still in the
5-byte object records; freeing them means repacking the records.
