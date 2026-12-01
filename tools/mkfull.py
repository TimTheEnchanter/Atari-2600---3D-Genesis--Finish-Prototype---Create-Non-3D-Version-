# Completion build (M3) on top of the mono M2 source.
import re,sys
sys.path.insert(0,'/home/claude/tools')
import titlegen
SRC='/home/claude/work/src/genesis_mono.asm'
OUT='/home/claude/work/src/genesis_full.asm'
L=open(SRC).read().split('\n')

def addr_of(l):
    m=re.search(r';\s*\$([0-9A-F]{4})\s*$',l)
    return int(m.group(1),16) if m else None
def idx(a):
    for i,l in enumerate(L):
        if addr_of(l)==a and not l.strip().startswith('.byte'): return i
    raise KeyError(hex(a))
def at(a,expect):
    i=idx(a); assert expect in L[i],(hex(a),L[i],expect); return i
def repl(a,expect,new):
    i=at(a,expect); L[i:i+1]=['    '+n for n in new]; L[i]+='    ; M3 (was $%04X)'%a
def span(a1,a2,expects,new):
    i=idx(a1); j=idx(a2)
    for k,e in zip(range(i,j+1),expects): assert e in L[k],(L[k],e)
    L[i:j+1]=['    '+n for n in new]; L[i]+='    ; M3 (was $%04X-$%04X)'%(a1,a2)
def label_before(a,name):
    L.insert(idx(a),name)

# ---------------------------------------------------------------- equates
p=[k for k,l in enumerate(L) if l.startswith('    processor')][0]
L[p+1:p+1]=['HISCORE  = $A0    ; M3: high score, digit k (k=0 = 100,000s) at HISCORE+5k (old right-eye X bytes)',
            'LIFESFX  = $B9    ; M3: extra-life jingle timer (old right-eye X byte)',
            'TMP      = $D2    ; M3: scratch']

# ---------------------------------------------------------------- A. free the right-eye X bytes
repl(0x92CF,'BNE   L92E9',['BEQ   L92E9'])                     # skip the xL->xR copy
repl(0x9316,'AND   #$01',['AND   #$00']); repl(0x9318,'EOR   #$01',['EOR   #$00'])   # P0/M0 always use xL
for a,e in ((0xB173,'STA   $A0,X'),(0xB217,'STX   $A0'),(0xB22B,'STA   $A0'),(0xB517,'STA   $A5'),
            (0xB5F1,'STA   $A0'),(0xB8EB,'STA   $A0'),(0xB93B,'STA   $A0,X')):
    repl(a,e,['NOP','NOP'])
repl(0xB774,'LDA   SWCHB',['JMP   LB792'])                     # return-to-centre: no xR compare

# ---------------------------------------------------------------- B. bank 0 hooks
# Display-side cost must stay ~0 (the prototype reaches the kernel wait only 4 timer units early),
# so the row-1 hook (in VBLANK) precomputes everything into scratch $CE-$D0 + TMP:
#   TMP  = value for the score-row position test (0 in attract -> centred, else $96)
#   $CE  = row-2 text bitmap lo (0 = normal lives/multiplier/wave row)
#   $CF  = lives row column 4 lo: blank $B0 or "+" glyph ($9AE4)
#   $D0  = "Wave n" glyph lo (wave & 7)
span(0x9047,0x9049,['LDX   $87','LDY   $9F2C,X'],['JMP   Row1Hook','.byte $EA,$EA'])
label_before(0x904C,'R1_Back')
label_before(0x905E,'R1_Blank')
repl(0x9144,'LDX   $96',['LDX   TMP'])
span(0x9159,0x915B,['LDA   #$9A','STA   $F3'],['JMP   Row2Hook','NOP'])
label_before(0x915D,'R2_Back')
span(0x919A,0x919F,['LDA   $88,X','ASL','ASL','ASL','ADC   #$70'],['LDA   $D0','JMP   WD_Back','.byte $EA,$EA'])
label_before(0x91A1,'WD_Back')
repl(0x91B4,'LDA   #$B0',['LDA   $CF'])

def setbytes(a,vals):
    for k,v in enumerate(vals):
        t=a+k; done=False
        for i,l in enumerate(L):
            if l.strip().startswith('.byte') and addr_of(l) is not None:
                base=addr_of(l); bs=l.split(';')[0].split('.byte')[1].split(',')
                if base<=t<base+len(bs):
                    bs[t-base]='$%02X'%v; L[i]='    .byte '+','.join(x.strip() for x in bs)+'    ; $%04X'%base; done=True; break
        assert done,hex(t)
setbytes(0x9AE4,titlegen.PLUS)     # "+" glyph in page $9A (junk area)

msgs=titlegen.MSGS
B0=['; ================= M3: attract/title display, extra-life marker =================',
'    MAC ATTRACT                 ; A = P1 lives | (2-player ? P2 lives : 0); Z=1 when no game is running',
'    LDA   #$00',
'    SEC',
'    SBC   $96',
'    AND   $BE',
'    ORA   $BD',
'    ENDM',
'PlusGlyph = $9AE4',
'Row1Hook:                 ; runs in VBLANK',
'    LDX   $87',
'    LDA   $88,X',
'    AND   #$07',
'    ASL',
'    ASL',
'    ASL',
'    ADC   #$70',
'    STA   $D0             ; "Wave n" glyph',
'    LDA   $BD,X',
'    CMP   #$04',
'    LDA   #$B0',
'    BCC   R1_NoPlus',
'    LDA   #<PlusGlyph',
'R1_NoPlus',
'    STA   $CF             ; lives column 4',
'    ATTRACT',
'    BEQ   R1_Att',
'    LDA   $96',
'    STA   TMP',
'    LDA   #$00',
'    STA   $CE',
'R1_Game',
'    LDX   $87',
'    LDY   $9F2C,X',
'    JMP   R1_Back',
'R1_Att',
'    JSR   B0HS            ; attract: fold the last game into the high score (VBLANK has room here)',
'    LDA   #$00',
'    STA   TMP             ; rows centred',
'    LDA   $9B             ; attract phase, ~4.3 s each: 0 title, 1 high score, 2-3 player scores',
'    AND   #$03',
'    BEQ   R1_Title',
'    CMP   #$01',
'    BEQ   R1_Hi',
'    LDA   #<(TXT+144)     ; PLAYER 1',
'    LDX   $87',
'    BEQ   R1_P',
'    LDA   #<(TXT+192)     ; PLAYER 2',
'R1_P',
'    STA   $CE',
'    JMP   R1_Game',
'R1_Hi',
'    LDA   #<(TXT+96)      ; HI SCORE',
'    STA   $CE',
'    LDX   #$00',
'    LDY   #$00',
'R1_HiL',
'    LDA   HISCORE,X',
'    STA.w $00F2,Y',
'    LDA   #$9A',
'    STA.w $00F3,Y',
'    TXA',
'    CLC',
'    ADC   #$05',
'    TAX',
'    INY',
'    INY',
'    CPY   #$0A',
'    BCC   R1_HiL',
'    LDA   #$9A',
'    STA   $FD             ; trailing "0" column',
'    JMP   R1_Blank        ; trailing 0 + leading-zero blanking',
'R1_Title',
'    LDA   #<(TXT+48)      ; GENESIS',
'    STA   $CE',
'    LDX   #<TXT           ; "3-D"',
'    JSR   TextRow',
'    JMP   L9078',
'Row2Hook:                 ; between the two score rows: keep it short',
'    LDX   $CE',
'    BNE   R2_Att',
'    LDA   #$9A',
'    STA   $F3',
'    JMP   R2_Back',
'R2_Att',
'    JSR   TextRow',
'    JMP   L91C5',
'B0HS:                    ; fold both players\' scores into the high score',
'    LDX   #$00',
'B0HS_P',
'    STX   TMP',
'    LDA   $9F2C,X',
'    SEC',
'    SBC   #$04',
'    TAY                   ; Y = this player\'s 100,000s digit',
'    LDX   #$00',
'B0HS_C',
'    LDA.w $008C,Y',
'    CMP   HISCORE,X',
'    BCC   B0HS_N            ; lower: keep',
'    BNE   B0HS_W            ; higher: copy from this digit on',
'    INY',
'    TXA',
'    CLC',
'    ADC   #$05',
'    TAX',
'    CPX   #25',
'    BCC   B0HS_C',
'    BCS   B0HS_N',
'B0HS_W',
'    LDA.w $008C,Y',
'    STA   HISCORE,X',
'    INY',
'    TXA',
'    CLC',
'    ADC   #$05',
'    TAX',
'    CPX   #25',
'    BCC   B0HS_W',
'B0HS_N',
'    LDX   TMP',
'    INX',
'    CPX   #$02',
'    BCC   B0HS_P',
'    RTS',
'TextRow:                  ; X = bitmap lo: 6 column pointers into page >TXT',
'    LDA   #>TXT',
'    STA   $F3',
'    STA   $F5',
'    STA   $F7',
'    STA   $F9',
'    STA   $FB',
'    STA   $FD',
'    TXA',
'    STA   $F2',
'    CLC',
'    ADC   #$08',
'    STA   $F4',
'    ADC   #$08',
'    STA   $F6',
'    ADC   #$08',
'    STA   $F8',
'    ADC   #$08',
'    STA   $FA',
'    ADC   #$08',
'    STA   $FC',
'    RTS',
'    ALIGN 256',
'TXT                       ; 48x8 text bitmaps, 8 bytes per column, bottom row first']
for m in msgs:
    B0.append('; "%s"'%m)
    for col in titlegen.render(m): B0.append('    .byte '+','.join('$%02X'%b for b in col))
i=[k for k,l in enumerate(L) if l.strip()=='IF . > $99BC'][0]
L[i:i]=B0

# ---------------------------------------------------------------- C. bank 1
span(0xB07C,0xB082,['INC   $87','LDA   $87','AND   $96','STA   $87'],['JSR   NextPlayer','.byte $EA,$EA,$EA,$EA,$EA'])
# wave index now 0-15 (8-15 = loop 2); per-wave lookups use 16-entry tables (same cycles as the prototype)
repl(0xB186,'LDA   $B9D4,Y',['LDA   Kills16,Y'])
repl(0xB18B,'CPY   #$08',['CPY   #$10'])
repl(0xB193,'CMP   #$08',['CMP   #$10'])           # waves 0-15: loop 2 = 8-15
repl(0xB197,'LDA   #$07',['LDA   #$08'])           # after loop 2: repeat loop 2
repl(0xB1AF,'JSR   LB87F',['JSR   AddScore'])
span(0xB111,0xB113,['LDA   #$03','STA   $BD'],['JSR   B1HS','NOP'])   # Reset: a game abandoned mid-way still counts
repl(0xB599,'JSR   LB87F',['JSR   AddScore'])
repl(0xB335,'LDY   $B9AC,X',['LDY   Colours16,X'])
span(0xB950,0xB955,['LDA   #$1F','SEC','SBC   $88,X','SBC   $88,X'],['LDY   $88,X','LDA   Snail16,Y','NOP','NOP'])
k=[n for n,l in enumerate(L) if 'mono: dev profiler' in l][0]
assert 'JMP   LB040' in L[k]; L[k]='    JMP   LifeSfx    ; M3: end of logic -> extra-life jingle'

# remove the M2 difficulty block and its padding; replace with one larger block $BB6B-$BE3B
a=[n for n,l in enumerate(L) if l.startswith('; ---- mono: difficulty')][0]
b=[n for n,l in enumerate(L) if l.strip()=='ds.b $BBBB - ., $FF'][0]
rows=[n for n,l in enumerate(L) if l.strip().startswith('.byte') and addr_of(l) is not None and 0xBBBB<=addr_of(l)<0xBE3B]
assert addr_of(L[rows[0]])==0xBBBB and rows==list(range(b+1,rows[-1]+1))
COL2=[0xC6,0x56,0x38,0x96,0xEA,0x76,0x0E,0xB6]     # loop-2 palette
B1=['; ================= M3 bank 1 code =================',
'; difficulty: level = (B&W ? 1 : 0) + (loop 2 ? 1 : 0)',
'SpiderGate:              ; Z=1 -> an attacking spider holds still on this pass',
'    LDY   $87',
'    LDA.w $0088,Y',
'    AND   #$08',
'    BEQ   SG_L1',
'    LDA   SWCHB',
'    AND   #$08',
'    BEQ   SG_Always       ; loop 2 + Expert: every pass',
'    BNE   SG_34           ; loop 2 + Normal: 3 in 4',
'SG_L1',
'    LDA   SWCHB',
'    AND   #$08',
'    BEQ   SG_34           ; loop 1 + Expert: 3 in 4',
'    LDA   $99',
'    AND   #$01            ; loop 1 + Normal (prototype): 1 in 2',
'    RTS',
'SG_34',
'    LDA   $99',
'    AND   #$03',
'    RTS',
'SG_Always',
'    LDA   #$01',
'    RTS',
'LaunchRoll:              ; Z=1 -> an idle spider at the centre launches',
'    LDA   #$07            ; Normal, loop 1: 1 in 8',
'    STA   $81',
'    LDY   $87',
'    LDA.w $0088,Y',
'    AND   #$08',
'    BNE   LR_Hard',
'    LDA   SWCHB',
'    AND   #$08',
'    BNE   LR_Roll',
'LR_Hard',
'    LDA   #$03            ; Expert or loop 2: 1 in 4',
'    STA   $81',
'LR_Roll',
'    LDA   $97             ; inline copy of the RNG at LB988 (the stack is only $FE-$FF)',
'    BNE   LR_R1',
'    LDA   #$A5',
'    STA   $97',
'LR_R1',
'    ASL',
'    ASL',
'    ASL',
'    EOR   $97',
'    ASL',
'    ROL   $97',
'    LDA   $97',
'    AND   $81',
'    RTS',
'B1HS:                    ; fold both players\' scores into the high score',
'    LDX   #$00',
'B1HS_P',
'    STX   TMP',
'    LDA   $B9BA,X',
'    SEC',
'    SBC   #$04',
'    TAY                   ; Y = this player\'s 100,000s digit',
'    LDX   #$00',
'B1HS_C',
'    LDA.w $008C,Y',
'    CMP   HISCORE,X',
'    BCC   B1HS_N            ; lower: keep',
'    BNE   B1HS_W            ; higher: copy from this digit on',
'    INY',
'    TXA',
'    CLC',
'    ADC   #$05',
'    TAX',
'    CPX   #25',
'    BCC   B1HS_C',
'    BCS   B1HS_N',
'B1HS_W',
'    LDA.w $008C,Y',
'    STA   HISCORE,X',
'    INY',
'    TXA',
'    CLC',
'    ADC   #$05',
'    TAX',
'    CPX   #25',
'    BCC   B1HS_W',
'B1HS_N',
'    LDX   TMP',
'    INX',
'    CPX   #$02',
'    BCC   B1HS_P',
'    LDA   #$03            ; the reset code\'s own LDA #3 / STA $BD',
'    STA   $BD',
'    RTS',
'NextPlayer:              ; turn passes only to a player who still has lives',
'    LDA   $87',
'    EOR   $96',
'    TAX',
'    LDA   $BD,X',
'    BEQ   NP_Keep',
'    STX   $87',
'NP_Keep',
'    RTS',
'Kills16',
'    .byte 12,15,19,24,29,35,40,40    ; loop 1 (prototype)',
'    .byte 12,15,19,24,29,35,40,40    ; loop 2',
'Snail16                  ; rail snail period $1F - 2*wave, clamped at 6 in loop 2',
'    .byte '+','.join('$%02X'%max(6,0x1F-2*w) for w in range(16)),
'Colours16',
'    .byte $26,$B4,$46,$84,$D6,$64,$06,$A4    ; loop 1 (prototype)',
'    .byte '+','.join('$%02X'%c for c in COL2)+'    ; loop 2',
'LifeSfx:',
'    LDA   LIFESFX',
'    BEQ   LS_Done',
'    DEC   LIFESFX',
'    STA   AUDF1           ; falling AUDF = rising pitch',
'    LDA   #$04',
'    STA   AUDC1',
'    LDA   #$08',
'    STA   AUDV1',
'LS_Done',
'    JMP   LB040',
'; AddScore: the prototype routine at LB87F plus an extra life on every carry into the',
'; 10,000s digit (max 6 lives). The high score is updated in Row1Hook (bank 0, VBLANK).',
'AddScore:',
'    TYA',
'    CLC',
'    ADC   $8A',
'    ADC   $8A',
'    ADC   $8A',
'    TAY',
'    LDA   $B8C3,Y',
'    STA   $82',
'    LDA   $B8C4,Y',
'    STA   $83',
'    LDA   $B8C5,Y',
'    STA   $84',
'    LDA   #$00',
'    STA   $80',
'    STA   $81',
'    LDX   $87',
'    LDY   $B9BA,X',
'    LDX   #$04',
'    CLC',
'AS_Loop',
'    LDA   #$00',
'    ROL',
'    ROL',
'    ROL',
'    ROL',
'    CPX   #$01',
'    BNE   AS_Add',
'    CMP   #$00',
'    BEQ   AS_Add',
'    STY   TMP             ; carry into the 10,000s digit: extra life',
'    LDY   $87',
'    LDA.w $00BD,Y',
'    CMP   #$06',
'    BCS   AS_NoLife',
'    ADC   #$01',
'    STA.w $00BD,Y',
'    LDA   #$20',
'    STA   LIFESFX',
'AS_NoLife',
'    LDY   TMP',
'    LDA   #$08',
'AS_Add',
'    CLC',
'    ADC   $80,X',
'    ADC.w $008C,Y',
'    STA.w $008C,Y',
'    CMP   #$50',
'    BCC   AS_Next',
'    SEC',
'    SBC   #$50',
'    STA.w $008C,Y',
'    SEC',
'AS_Next',
'    DEY',
'    DEX',
'    BPL   AS_Loop',
'    RTS',
'    IF . > $BE3B','      ECHO "bank 1 M3 code overflows"','      ERR','    ENDIF',
'    ECHO "bank 1 M3 block free:", ($BE3B - .)',
'    ds.b $BE3B - ., $FF']
L[a:rows[-1]+1]=B1
assert any('JSR   SpiderGate' in l for l in L) and any('JSR   LaunchRoll' in l for l in L)
open(OUT,'w').write('\n'.join(L)); print('wrote',OUT)
