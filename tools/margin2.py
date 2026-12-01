import sys,random; sys.path.insert(0,'/home/claude/tools')
from vcs import VCS
def scan(path,bw=False,frames=3000,attract_frames=600,lives=None):
    v=VCS(open(path,'rb').read()); m=v.m
    if bw: m.swchb&=~0x08
    vb=[];dk=[];L=[]
    def runf(f):
        t=len(m.frames)+1; s1=s2=False
        while len(m.frames)<t:
            pc=v.cpu.pc
            if pc==0x9122 and m.bank==0 and not s1: vb.append((m.intim(),f)); s1=True
            if pc==0x9358 and m.bank==0 and not s2: dk.append((m.intim(),f)); s2=True
            v.step()
        L.append((round(m.frames[-1]/76),f))
    for f in range(attract_frames):
        m.ram[0x9B-0x80]=(f//150)&3; runf(f)
    m.swchb&=~1; runf(-1); runf(-1); m.swchb|=1
    random.seed(1)
    for f in range(frames):
        if f%40==0: m.swcha=random.choice([0xFF,0xBF,0x7F,0xEF,0xDF])
        m.inpt4=0x00 if f%8<4 else 0x80
        if lives: m.ram[0xBD-0x80]=lives
        elif m.ram[0xBD-0x80]<2: m.ram[0xBD-0x80]=3
        if f%700==350: m.ram[0x8B-0x80]|=0x02     # force a wave banner now and then
        runf(f)
    vbv=[x for x,_ in vb if x<128]
    return min(vbv) if vbv else None, min(x for x,_ in dk), sorted(set(x for x,_ in L)), [x for x in L if x[0]!=264][:5]
if __name__=='__main__':
    for p in sys.argv[1:]:
        for lv in (None,5):
            print(p.split('/')[-1],'lives' ,lv or 3,': min VBLANK INTIM at $9122 %s | min INTIM at kernel wait %s (>=184 ok) | lines %s %s'%scan(p,lives=lv))
