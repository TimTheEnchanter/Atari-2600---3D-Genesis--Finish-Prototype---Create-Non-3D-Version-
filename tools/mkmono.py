# Build the mono (non-3-D) source from the byte-identical disassembly.
# Every change is listed here; the original source stays untouched.
import re,sys,os,json
sys.path.insert(0,'/home/claude/tools')
import monopaths
SRC='/home/claude/work/src/genesis_orig.asm'
OUT='/home/claude/work/src/genesis_mono.asm'
lines=open(SRC).read().split('\n')

def addr_of(l):
    m=re.search(r';\s*\$([0-9A-F]{4})\s*$',l)
    return int(m.group(1),16) if m else None
def idx(a):
    for i,l in enumerate(lines):
        if addr_of(l)==a and not l.strip().startswith('.byte'): return i
    raise KeyError(hex(a))
def repl(a,new,expect=None):
    i=idx(a)
    if expect: assert expect in lines[i], (hex(a),lines[i],expect)
    lines[i:i+1]=[('    '+n if not n.endswith(':') else n)+('    ; was $%04X'%a if k==0 else '') for k,n in enumerate(new)]
def operand(a,old,new):
    i=idx(a); assert old in lines[i],(hex(a),lines[i]); lines[i]=lines[i].replace(old,new,1)+'  ; mono'
def setbytes(a,vals):
    # rewrite bytes inside .byte rows
    for k,v in enumerate(vals):
        t=a+k; done=False
        for i,l in enumerate(lines):
            if l.strip().startswith('.byte'):
                base=addr_of(l); bs=l.split(';')[0].split('.byte')[1].split(',')
                if base<=t<base+len(bs):
                    bs[t-base]='$%02X'%v
                    lines[i]='    .byte '+','.join(x.strip() for x in bs)+'    ; $%04X'%base; done=True; break
        assert done,hex(t)

# ---------------------------------------------------------------- bank 0
# 1. colour switch never selects 3-D (7 tests)
for a in (0x92CD,0x9304,0x932E,0x9366,0xB32D,0xB344,0xB777):
    operand(a,'#$08','#$00')
# 2. spider multiplex: 4-frame stereo schedule -> 2-frame mono
operand(0x91E2,'#$02','#$01')
setbytes(0x9F32,[0x05,0x00,0x05,0x00])
operand(0xB13E,'#$02','#$01')
repl(0xB142,['NOP'],'LSR')
# 3. kernel B gone: the select falls through to kernel A
repl(0x936F,['JMP   L9400'],'JMP')
i0=idx(0x9700)
while not lines[i0-1].startswith('L9700'): i0-=1
i0-=1
i1=idx(0x99B4)
while not lines[i1-1].startswith('L99B4'): i1-=1
i1-=1
lines[i0:i1]=['; ---- eye-B kernel ($9700-$99B3) removed: free space ----']
lines[:]=[l for l in lines if not (l.strip().startswith('.byte') and 0x96B5<=(addr_of(l) or 0)<=0x96FF)]   # old EPROM junk
# keep the graphics/tables at their original addresses
i=[k for k,l in enumerate(lines) if l.strip().startswith('.byte') and addr_of(l)==0x99BC][0]
lines[i:i]=['    IF . > $99BC','      ECHO "bank 0 code overflows into $99BC"','      ERR','    ENDIF',
            '    ECHO "bank 0 free before $99BC:", ($99BC - .)','    ds.b $99BC - ., $FF']

# 4. band loops: PF rewrites -> per-line HMM1 table (same byte count, same cycles)
def band(a_lda10, c_ptr, filler):
    i=idx(a_lda10)
    assert 'LDA   #$10' in lines[i] and 'STA   PF1' in lines[i+1] and c_ptr in lines[i+2] and 'STA   GRP0' in lines[i+3]
    assert ('LDA   #$00' in lines[i+4] or 'LDX   #$00' in lines[i+4]) and ('PF2' in lines[i+5])
    lines[i:i+6]=['    LDA   %s    ; mono band'%c_ptr,'    STA   GRP0','    %s'%filler,'    LDA   HMM1T,Y','    STA.w HMM1']
band(0x94CB,'($C1),Y','CMP   #$00')    # band 2 rows 75-95
band(0x95DE,'($C3),Y','CMP   #$00')    # band 3 rows 142-162
band(0x963F,'($C3),Y','LDX   #$00')    # band 4 rows 164-184 (X must stay 0)
# band 1: first line peeled (still clears the rim's PF bits, HMM1 = $FF left by the rim), then the loop
i=idx(0x9463); j=idx(0x948D)   # STA WSYNC .. DEY
first=[l.split(';')[0].rstrip() for l in lines[i:j+1]]
first=[f if f.startswith(' ') else '    '+f for f in first if f.strip() and not f.startswith('L9463')]
lines[i-1:i-1]=['B1First:    ; mono: peeled first line of band 1 (row 53)']+first
band(0x946B,'($C1),Y','CMP   #$00')    # band 1 loop rows 54-73

# 4b. realign loops: padding after the 3-cycle 'JMP L94AD' delay (never executed)
PADS=json.loads(os.environ.get('PADS','null') or 'null') or (json.load(open('/home/claude/work/src/pads.json')) if os.path.exists('/home/claude/work/src/pads.json') else [0,0,0])
for a_jmp,lab,n in sorted(zip((0x9425,0x94AA,0x9575),('L9428','L94AD','L958F'),PADS),reverse=True):
    i=idx(a_jmp); assert 'JMP   '+lab in lines[i],lines[i]
    if n: lines.insert(i+1,'    ds.b %d, $EA    ; mono: alignment pad (skipped by the JMP)'%n)
# 5. symmetric cube lines (reflected PF, centred)
operand(0x949A,'#$FE','#$FF'); operand(0x94B4,'#$11','#$10')   # row 74 intermediate line 48..111
operand(0x94F5,'#$80','#$F0'); operand(0x950E,'#$FC','#$F0')   # row 96 inner box top 64..95
operand(0x95AC,'#$80','#$F0'); operand(0x95C3,'#$FC','#$F0')   # row 141 inner box bottom
operand(0x960D,'#$FE','#$FF'); operand(0x9626,'#$11','#$10')   # row 163 intermediate line
i=idx(0x95A6); assert 'STX   HMBL' in lines[i]; lines[i]=lines[i].replace('STX   HMBL','STX   HMCLR')+'  ; mono: ball no longer steps on row 141'
i=idx(0x95CB); assert 'STA   HMCLR' in lines[i]; lines[i]=lines[i].replace('STA   HMCLR','STX   HMBL ')+'  ; mono: X=$F0, ball steps right on row 142 (mirrors M1)'

# 6. diagonal motion tables. P[k]: ball steps left (top), Q[k]: ball steps right (bottom)
P=[1,1,1,0]*5+[1]          # P[20] also drives rows 74/75 and 96 (no writes on those lines)
Q=[P[19-k] for k in range(20)]+[1]
assert P[0]==1 and sum(P[:20])==15
hmbl={}; hmm1={}
for k in range(21):
    hmbl[0x9F15-k]=0x10 if P[k] else 0x00      # bands 1+2 share $9F01-$9F15
    hmbl[0x9F2B-k]=0xF0 if Q[k] else 0x00      # bands 3+4 share $9F17-$9F2B
    for Y in (0x93-k,0x7D-k): hmm1[Y]=0xF0 if P[k] else 0x00
    for Y in (0x3B-k,0x25-k): hmm1[Y]=0x10 if Q[k] else 0x00
for a,v in hmbl.items(): setbytes(a,[v])
HMM1T=0x9F40
tab=[0]*0x94
for Y,v in hmm1.items(): tab[Y]=v
setbytes(HMM1T+0x11,tab[0x11:0x94])            # $9F51-$9FD3 (junk area), no page crossing
lines.insert([k for k,l in enumerate(lines) if l.startswith('    processor')][0]+1,'HMM1T    = $%04X    ; mono: per-line HMM1, indexed by kernel line Y'%HMM1T)

# 7. M1 / ball start positions for the mono view (eye index 0)
import json,os
pos=json.load(open('/home/claude/work/src/startpos.json')) if os.path.exists('/home/claude/work/src/startpos.json') else {'m1':0x1F,'bl':0x84}
setbytes(0x9F2E,[pos['m1']]); setbytes(0x9F30,[pos['bl']])

# ---------------------------------------------------------------- bank 1
# 8. averaged (cyclopean) spider/shot paths + new 8-byte movement rows at $BB30
tbl,rows,info=monopaths.build()
setbytes(0xB9E4,list(tbl))
setbytes(monopaths.ROWBASE,[b for r in rows for b in r])
# 8b. right-eye X no longer stepped along paths (the kernel setup copies xL into it every frame)
i=idx(0xB6D1); j=idx(0xB6D3); assert 'LDA   $A2,X' in lines[i] and 'AND   #$3F' in lines[j]
lines[i:j+1]=['    JMP   LB6F0    ; mono: skip right-eye X step','    .byte $EA']
# 9. drop the dev headroom profiler that wrote into ROM ($B870)
i=idx(0xB870); j=idx(0xB878); assert 'LDA   INTIM' in lines[i] and 'STA   $B87E' in lines[j]
lines[i:j+1]=['    JMP   LB040    ; mono: dev profiler (wrote INTIM into ROM at $B87E) removed','    .byte $EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA']
i=idx(0xB87B); assert 'JMP' in lines[i]

# 10. colour/B&W switch = difficulty (Color = Normal, B&W = Expert)
def carve(lo,hi,code):
    ks=[k for k,l in enumerate(lines) if l.strip().startswith('.byte') and addr_of(l) is not None and lo<=addr_of(l)<hi]
    assert ks and addr_of(lines[ks[0]])==lo, hex(lo)
    lines[ks[0]:ks[-1]+1]=code+['    IF . > $%04X'%hi,'      ECHO "difficulty code overflows"','      ERR','    ENDIF','    ds.b $%04X - ., $FF'%hi]
carve(0xBB6B,0xBBBB,[
'; ---- mono: difficulty on the colour/B&W switch (Color = Normal, B&W = Expert) ----',
'SpiderGate:              ; Z=1 -> an attacking spider holds still on this pass',
'    LDA   SWCHB',
'    AND   #$08',
'    BEQ   SG_Expert',
'    LDA   $99',
'    AND   #$01            ; Normal (prototype): steps on 1 frame in 2',
'    RTS',
'SG_Expert',
'    LDA   $99',
'    AND   #$03            ; Expert: steps on 3 frames in 4 (1.5x)',
'    RTS',
'LaunchRoll:              ; Z=1 -> an idle spider at the centre launches',
'    LDA   SWCHB',
'    AND   #$08',
'    BEQ   LR_Expert',
'    LDA   #$07            ; Normal (prototype): 1 in 8',
'    BNE   LR_Store',
'LR_Expert',
'    LDA   #$03            ; Expert: 1 in 4',
'LR_Store',
'    STA   $81             ; free temp here ($81 is reloaded before its next use)',
'    LDA   $97             ; inline copy of the RNG at LB988 (no nested JSR: the stack is only $FE-$FF)',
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
'    RTS'])
i=idx(0xB679); j=idx(0xB67B); assert 'LDA   $99' in lines[i] and 'AND   #$01' in lines[j]
lines[i:j+1]=['    JSR   SpiderGate    ; mono: difficulty switch','    NOP']
i=idx(0xB7CB); j=idx(0xB7CE); assert 'JSR   LB988' in lines[i] and 'AND   #$07' in lines[j]
lines[i:j+1]=['    JSR   LaunchRoll    ; mono: difficulty switch','    NOP','    NOP']

open(OUT,'w').write('\n'.join(lines))
print('wrote',OUT)
