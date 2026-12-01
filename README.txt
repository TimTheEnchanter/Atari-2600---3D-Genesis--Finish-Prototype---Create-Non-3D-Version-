3-D Genesis (Amiga 1983 prototype) - completed build M3
=========================================================
ROM: build/3-D Genesis (M3).bin  (8K F8, md5 22cfe6d984dcfc98c4cdaa8c018ffb37)

Build:  dasm src/genesis_full.asm -f3 -o genesis.bin
        genesis_full.asm = tools/mkfull.py applied to genesis_mono.asm (M2), which is tools/mkmono.py
        applied to genesis_orig.asm (byte-for-byte rebuild of the prototype).

Switches
- Game Select: 1 or 2 players (alternating).  Reset: start.
- Color/B&W: difficulty. Color = Normal (the prototype's rules), B&W = Expert.
- Left/right difficulty switches: unused.

M3 completion features
- Attract/title: when no game is running, the top two rows cycle (~4.3 s each) through
  "3-D / GENESIS", the high score / "HI SCORE", and the last game's scores / "PLAYER 1" ("PLAYER 2").
  These rows are always centred.
- High score: 6 digits (5 stored + fixed 0). It survives Reset but not power-off. It is folded in during
  attract and on Reset, so a game abandoned with Reset still counts.
- Extra life: one on every carry into the 10,000s digit (10k, 20k, ...), max 6. A rising jingle plays on
  channel 1. A "+" appears after the 3 life icons when you have more than 3.
- After wave 8: loop 2 (waves 1-8 again, new colour set). Spiders are faster there: Normal loop 2 = 3 steps
  in 4, Expert loop 2 = every pass. The rail-snail ramp continues, clamped at period 6. After loop 2's
  wave 8, loop 2 repeats.
- 2-player fix: the turn no longer passes to a player with no lives (the prototype stalled ~1 s).

M3 implementation notes
- RAM: the right-eye X bytes are freed. $92CF skips the xL->xR copy, $9316/$9318 force eye 0, and the
  remaining writes are NOPed. HISCORE digit k is at $A0+5k, LIFESFX = $B9, TMP = $D2.
  $CE-$D0 are scratch between the end of the logic and the next pass.
- Timing: the score area reaches the kernel wait only 4 timer units early in the prototype, and overscan
  has ~1 unit in kill frames. So the display-side hooks are plain loads of values precomputed in VBLANK
  (Row1Hook), and per-wave lookups are direct 16-entry tables (Kills16, Snail16, Colours16).
  Kernel bytes are identical to M2.
- Verified: every frame is 264 lines in all 16 wave indices x both difficulties; overscan margin equals M2
  (never expires); VBLANK worst 3 units (M2 4); kernel-wait margin better than M2. Masked RAM is
  identical to M2 for 8000 frames of 1-player play. Extra life at exactly 10,000; loop 2 entry; high score
  after game over and after a mid-game Reset; no 2-player stall (M2: 64 frames).

---- earlier milestones ----
3-D Genesis (Amiga 1983 prototype) - mono build M2
===================================================
ROM: build/3-D Genesis (mono M2).bin  (8K F8, md5 617a88280fb5062fd3ee885a5a0cd9d4)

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
- Always mono, with the per-wave colours. The right-eye X is no longer
  stepped in the logic (the kernel setup copies xL into it every frame).
- The dev profiler that wrote INTIM into ROM ($B870) is removed.

M2: the colour/B&W switch is the difficulty switch (read live; applies to both players)
- Color = Normal: exactly the prototype's rules. Over 6000 frames the RAM is identical to M1 on every frame.
- B&W = Expert: attacking spiders step on 3 frames in 4 instead of 1 in 2 (1.5x); idle spiders launch on a 1-in-4 roll
  instead of 1-in-8. The rail snail ramp is unchanged.
- Code: SpiderGate / LaunchRoll at $BB6B (bank 1), called from $B679 and $B7CB (same byte counts). The RNG is inlined
  because the stack is only $FE-$FF.
- Expert worst-case headroom is the same as Normal (13x64 cycles); 264 lines every frame in all 8 waves.

Verified (M1): geometry on every kernel row (tools/measure.py); 264 lines every frame in all 8 waves;
worst-case CPU headroom 13x64 cycles (original 10x64); 2-player through game over; hit rate in line
with the original over 4 seeds; runs in Stella 6.7 with F8 auto-detected.

Free ROM: bank 0 ~700 B contiguous after the kernel (to $99BB) plus small scraps; bank 1 $BB60-$BFF7
(~1.2K). RAM: still only $D2 is free. The eye-2 X bytes ($A0,$A5,$AA,$AF,$B4,$B9) are still in the
5-byte object records; freeing them means repacking the records.
