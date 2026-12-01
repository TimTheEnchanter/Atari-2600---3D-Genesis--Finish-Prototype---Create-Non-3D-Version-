import pickle,sys
sys.argv=["x","/home/claude/work/gen.bin"]
exec(open('/home/claude/tools/gdis.py').read().split("ORGS=")[0])  # tables only
ORGS=[0x9000,0xB000]
code,xrefs,labels,dataref=pickle.load(open('/home/claude/work/trace.pkl','rb'))
rom=open('/home/claude/work/gen.bin','rb').read()
def lab(b,a):
    if (b,a) in labels: return labels[(b,a)]
    return ('L' if (b,a) in xrefs else None) and 'L%04X'%a
def fmt(b,a,n,m,mode,o):
    def addr(v,w):
        if w=='zp' or v<0x100:
            if v<0x80: return TIAW.get(v) if m.startswith('ST') else TIAR.get(v&0xf, '$%02X'%v)
            return '$%02X'%v
        if v in IO: return IO[v]
        bb=b if not (ORGS[1-b]<=v<ORGS[1-b]+0x1000) else 1-b
        return lab(bb,v) or '$%04X'%v
    if mode in('imp',): return m
    if mode=='acc': return m
    if mode=='imm': return '%s #$%02X'%(m,o)
    if mode=='rel': t=(a+2+(o-256 if o>127 else o))&0xffff; return '%s %s'%(m,lab(b,t) or '$%04X'%t)
    if mode=='zp': return '%s %s'%(m,addr(o,'zp'))
    if mode=='zpx': return '%s %s,X'%(m,addr(o,'zp'))
    if mode=='zpy': return '%s %s,Y'%(m,addr(o,'zp'))
    if mode=='izx': return '%s ($%02X,X)'%(m,o)
    if mode=='izy': return '%s ($%02X),Y'%(m,o)
    if mode=='ind': return '%s ($%04X)'%(m,o)
    if mode=='abs': return '%s %s'%(m,addr(o,'abs'))
    if mode=='abx': return '%s %s,X'%(m,addr(o,'abs'))
    if mode=='aby': return '%s %s,Y'%(m,addr(o,'abs'))
out=[]
for b in (0,1):
    out.append('\n;================ BANK %d  ($%04X) ================'%(b,ORGS[b]))
    a=ORGS[b]; end=a+0x1000
    while a<end:
        if a in code[b]:
            n,m,mode,o=code[b][a]
            l=lab(b,a)
            x=xrefs.get((b,a),[])
            far=[f for f in x if isinstance(f,tuple)]
            if l: out.append('%s:%s'%(l,'   ; FAR from '+','.join('b%d:%04X'%(f[1],f[2]) for f in far) if far else ''))
            raw=' '.join('%02X'%rom[b*4096+((a+i)&0xfff)] for i in range(n))
            out.append('  %04X  %-9s  %s'%(a,raw,fmt(b,a,n,m,mode,o)))
            a+=n
        else:
            s=a
            while a<end and a not in code[b]: a+=1
            out.append('; ---- DATA/UNREACHED $%04X-$%04X (%d bytes)'%(s,a-1,a-s))
            for p in range(s,a,16):
                out.append('  %04X  .byte %s'%(p,','.join('$%02X'%rom[b*4096+((q)&0xfff)] for q in range(p,min(p+16,a)))))
open('/home/claude/work/gen_listing.asm','w').write('\n'.join(out))
print(len(out))
