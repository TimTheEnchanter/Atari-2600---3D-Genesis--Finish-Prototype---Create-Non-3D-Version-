import pickle,sys
sys.argv=['x','/home/claude/work/gen.bin']
exec(open('/home/claude/tools/gdis.py').read().split("ORGS=")[0])
ORGS=[0x9000,0xB000]
code,xrefs,labels,dataref=pickle.load(open('/home/claude/work/trace.pkl','rb'))
rom=open('/home/claude/work/gen.bin','rb').read()
def lab(b,a):
    if (b,a) in labels: return labels[(b,a)]
    if (b,a) in xrefs: return 'L%04X'%a
    return None
out=['    processor 6502','']
for k,v in sorted(TIAW.items()): out.append('%-8s = $%02X'%(v,k))
out+=['SWCHA    = $0280','SWCHB    = $0282','INTIM    = $0284','TIM64T   = $0296','INPT4    = $0C','CXM0P    = $00','']
def opnd(b,a,m,mode,o):
    if mode in('imp','acc'): return ''
    if mode=='imm': return '#$%02X'%o
    if mode=='rel':
        t=(a+2+(o-256 if o>127 else o))&0xffff; return lab(b,t) or '$%04X'%t
    if mode in('zp','zpx','zpy'):
        if o<0x80:
            nm=TIAW.get(o) if (m.startswith('ST') or m in('INC','DEC')) else None
            if m in('LDA','LDX','LDY','BIT','AND','ORA','EOR','CMP','ADC','SBC') and o in (0x00,0x0C): nm={0:'CXM0P',0x0C:'INPT4'}[o]
            s=nm or '$%02X'%o
        else: s='$%02X'%o
        return s+{'zp':'','zpx':',X','zpy':',Y'}[mode]
    if mode=='izx': return '($%02X,X)'%o
    if mode=='izy': return '($%02X),Y'%o
    if mode=='ind': return '($%04X)'%o
    # absolute
    if o in IO: s=IO[o]
    else:
        tb=b if ORGS[b]<=o<ORGS[b]+0x1000 else None
        s=(lab(tb,o) if tb is not None else None) or '$%04X'%o
    suf={'abs':'','abx':',X','aby':',Y'}[mode]
    return s+suf
for b in (0,1):
    out+=['',';'+'='*60,'; BANK %d  (runs at $%04X)'%(b,ORGS[b]),';'+'='*60,'    SEG bank%d'%b,'    ORG $%04X'%(b*0x1000),'    RORG $%04X'%ORGS[b]]
    a=ORGS[b]; end=a+0x1000
    while a<end:
        if a in code[b]:
            n,m,mode,o=code[b][a]; l=lab(b,a)
            if l: out.append(l)
            w='.w' if mode in('abs','abx','aby') and o<0x100 else ''
            out.append(('    %-5s %s'%(m+w,opnd(b,a,m,mode,o))).rstrip()+'    ; $%04X'%a)
            a+=n
        else:
            s=a
            while a<end and a not in code[b]:
                if (b,a) in xrefs: break
                a+=1
            if a==s: a+=1
            l=lab(b,s)
            if l: out.append(l)
            for p in range(s,a,16):
                out.append('    .byte '+','.join('$%02X'%rom[b*4096+(q&0xfff)] for q in range(p,min(p+16,a)))+'    ; $%04X'%p)
open('/home/claude/work/src/genesis_orig.asm','w').write('\n'.join(out)+'\n')
