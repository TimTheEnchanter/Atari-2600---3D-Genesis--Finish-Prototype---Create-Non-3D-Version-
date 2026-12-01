import sys,json
# 6502 opcode table: (mnemonic, mode)
T={}
def op(c,m,mode): T[c]=(m,mode)
tbl="""00 BRK imp;01 ORA izx;05 ORA zp;06 ASL zp;08 PHP imp;09 ORA imm;0A ASL acc;0D ORA abs;0E ASL abs;10 BPL rel;11 ORA izy;15 ORA zpx;16 ASL zpx;18 CLC imp;19 ORA aby;1D ORA abx;1E ASL abx;20 JSR abs;21 AND izx;24 BIT zp;25 AND zp;26 ROL zp;28 PLP imp;29 AND imm;2A ROL acc;2C BIT abs;2D AND abs;2E ROL abs;30 BMI rel;31 AND izy;35 AND zpx;36 ROL zpx;38 SEC imp;39 AND aby;3D AND abx;3E ROL abx;40 RTI imp;41 EOR izx;45 EOR zp;46 LSR zp;48 PHA imp;49 EOR imm;4A LSR acc;4C JMP abs;4D EOR abs;4E LSR abs;50 BVC rel;51 EOR izy;55 EOR zpx;56 LSR zpx;58 CLI imp;59 EOR aby;5D EOR abx;5E LSR abx;60 RTS imp;61 ADC izx;65 ADC zp;66 ROR zp;68 PLA imp;69 ADC imm;6A ROR acc;6C JMP ind;6D ADC abs;6E ROR abs;70 BVS rel;71 ADC izy;75 ADC zpx;76 ROR zpx;78 SEI imp;79 ADC aby;7D ADC abx;7E ROR abx;81 STA izx;84 STY zp;85 STA zp;86 STX zp;88 DEY imp;8A TXA imp;8C STY abs;8D STA abs;8E STX abs;90 BCC rel;91 STA izy;94 STY zpx;95 STA zpx;96 STX zpy;98 TYA imp;99 STA aby;9A TXS imp;9D STA abx;A0 LDY imm;A1 LDA izx;A2 LDX imm;A4 LDY zp;A5 LDA zp;A6 LDX zp;A8 TAY imp;A9 LDA imm;AA TAX imp;AC LDY abs;AD LDA abs;AE LDX abs;B0 BCS rel;B1 LDA izy;B4 LDY zpx;B5 LDA zpx;B6 LDX zpy;B8 CLV imp;B9 LDA aby;BA TSX imp;BC LDY abx;BD LDA abx;BE LDX aby;C0 CPY imm;C1 CMP izx;C4 CPY zp;C5 CMP zp;C6 DEC zp;C8 INY imp;C9 CMP imm;CA DEX imp;CC CPY abs;CD CMP abs;CE DEC abs;D0 BNE rel;D1 CMP izy;D5 CMP zpx;D6 DEC zpx;D8 CLD imp;D9 CMP aby;DD CMP abx;DE DEC abx;E0 CPX imm;E1 SBC izx;E4 CPX zp;E5 SBC zp;E6 INC zp;E8 INX imp;E9 SBC imm;EA NOP imp;EC CPX abs;ED SBC abs;EE INC abs;F0 BEQ rel;F1 SBC izy;F5 SBC zpx;F6 INC zpx;F8 SED imp;F9 SBC aby;FD SBC abx;FE INC abx"""
for e in tbl.split(';'):
    c,m,mode=e.split(); T[int(c,16)]=(m,mode)
L={'imp':1,'acc':1,'imm':2,'zp':2,'zpx':2,'zpy':2,'izx':2,'izy':2,'rel':2,'abs':3,'abx':3,'aby':3,'ind':3}
TIAW={0:'VSYNC',1:'VBLANK',2:'WSYNC',3:'RSYNC',4:'NUSIZ0',5:'NUSIZ1',6:'COLUP0',7:'COLUP1',8:'COLUPF',9:'COLUBK',10:'CTRLPF',11:'REFP0',12:'REFP1',13:'PF0',14:'PF1',15:'PF2',16:'RESP0',17:'RESP1',18:'RESM0',19:'RESM1',20:'RESBL',21:'AUDC0',22:'AUDC1',23:'AUDF0',24:'AUDF1',25:'AUDV0',26:'AUDV1',27:'GRP0',28:'GRP1',29:'ENAM0',30:'ENAM1',31:'ENABL',32:'HMP0',33:'HMP1',34:'HMM0',35:'HMM1',36:'HMBL',37:'VDELP0',38:'VDELP1',39:'VDELBL',40:'RESMP0',41:'RESMP1',42:'HMOVE',43:'HMCLR',44:'CXCLR'}
TIAR={0:'CXM0P',1:'CXM1P',2:'CXP0FB',3:'CXP1FB',4:'CXM0FB',5:'CXM1FB',6:'CXBLPF',7:'CXPPMM',8:'INPT0',9:'INPT1',10:'INPT2',11:'INPT3',12:'INPT4',13:'INPT5'}
IO={0x280:'SWCHA',0x281:'SWACNT',0x282:'SWCHB',0x283:'SWBCNT',0x284:'INTIM',0x294:'TIM1T',0x295:'TIM8T',0x296:'TIM64T',0x297:'T1024T'}
rom=open(sys.argv[1],'rb').read()
BASE=[0xF000,0xB000]  # bank0 at F000? both RORG: bank0 $F000, bank1 $B000 per stella; reset B014
ORGS=[0x9000,0xB000]
def bank_of(a):
    for b,o in enumerate(ORGS):
        if o<=a<o+0x1000: return b
    return None
def rd(b,a): return rom[b*4096+(a&0xfff)]
code={0:{},1:{}}   # addr -> (len,text,ops)
xrefs={}; labels={}; entries=[(1,0xB014,'Start'),(0,0x9000,'B0_Tramp'),(0,0x9014,'B0_Reset'),(1,0xB000,'B1_Tramp')]
todo=list(entries); unresolved=[]; dataref={0:set(),1:set()}
def name(a,mode,b):
    if mode in('zp','zpx','zpy') or (mode in('abs','abx','aby') and a<0x100):
        return None
    return None
while todo:
    b,a,lab=todo.pop()
    if lab: labels.setdefault((b,a),lab)
    last80=last81=None; lastA=None
    while True:
        if a in code[b] : break
        if bank_of(a)!=b and not (0x1000<=a<0x10000): unresolved.append((b,a,'oob'));break
        opc=rd(b,a)
        if opc not in T: unresolved.append((b,a,'badop %02x'%opc)); break
        m,mode=T[opc]; n=L[mode]
        bs=[rd(b,a+i) for i in range(n)]
        opnd= bs[1] if n==2 else (bs[1]|bs[2]<<8 if n==3 else None)
        code[b][a]=(n,m,mode,opnd)
        nxt=a+n
        if m=='LDA' and mode=='imm': lastA=opnd
        elif m=='STA' and mode=='zp' and opnd==0x80: last80=lastA
        elif m=='STA' and mode=='zp' and opnd==0x81: last81=lastA
        elif m in('LDA','TXA','TYA','PLA','ADC','SBC','AND','ORA','EOR') : lastA=None
        if mode=='rel':
            t=(nxt+ (opnd-256 if opnd>127 else opnd))&0xffff
            todo.append((b,t,None)); xrefs.setdefault((b,t),[]).append(a)
        if m=='JSR' or (m=='JMP' and mode=='abs'):
            t=opnd
            if (t&0xfff)==0 :
                tgt=[0xB047,0x9047][b]; tb=1-b; todo.append((tb,tgt,None)); xrefs.setdefault((tb,tgt),[]).append(('far',b,a))
                if m=='JMP': break
                unresolved.append((b,a,'JSR to x000'))
            elif (t&0xfff) in (0x008,0x00F) :
                if last80 is not None and last81 is not None:
                    tgt=last81<<8|last80; tb=bank_of(tgt)
                    if tb is None: unresolved.append((b,a,'tramp tgt %04x'%tgt))
                    else: todo.append((tb,tgt,None)); xrefs.setdefault((tb,tgt),[]).append(('far',b,a))
                else: unresolved.append((b,a,'tramp unknown'))
                if m=='JMP': break
            else:
                tb=bank_of(t)
                if tb is None: tb=b; t=ORGS[b]|(t&0xfff)
                if tb!=b: unresolved.append((b,a,'direct cross-bank %04x'%t)); 
                else: todo.append((b,t,None)); xrefs.setdefault((b,t),[]).append(a)
            if m=='JMP': break
        if m in('RTS','RTI','BRK') or (m=='JMP' and mode=='ind'):
            if m=='JMP' and not (opnd==0x80): unresolved.append((b,a,'jmp ind %04x'%opnd))
            break
        if mode in ('abx','aby','abs') and m not in('JMP','JSR') and opnd>=0x1000:
            dataref[b].add(opnd)
        a=nxt
cov=[sum(n for (n,*_) in code[b].values()) for b in (0,1)]
print('code bytes per bank',cov)
for u in unresolved: print('UNRES bank%d %04x %s'%u)
import pickle; pickle.dump((code,xrefs,labels,dataref),open('/home/claude/work/trace.pkl','wb'))
import json
