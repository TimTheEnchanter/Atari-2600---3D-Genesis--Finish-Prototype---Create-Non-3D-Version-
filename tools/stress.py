import sys,random; sys.path.insert(0,'/home/claude/tools')
from vcs import VCS
def stress(path,bw=False,frames=6000,seed=1,hit_every=9,start_score=None):
    v=VCS(open(path,'rb').read()); m=v.m
    if bw: m.swchb&=~0x08
    os_=[];vb=[];dk=[];L=[];lives_seen=set();hs=[]
    def runf(f):
        t=len(m.frames)+1; s=[0,0,0]
        while len(m.frames)<t:
            pc=v.cpu.pc
            if m.bank==1 and pc==0xB399 and not s[0]: os_.append(m.intim()); s[0]=1
            if m.bank==0 and pc==0x9122 and not s[1]: vb.append(m.intim()); s[1]=1
            if m.bank==0 and pc==0x9358 and not s[2]: dk.append(m.intim()); s[2]=1
            v.step()
        L.append(round(m.frames[-1]/76))
    for f in range(30): runf(f)
    m.swchb&=~1; runf(0); runf(0); m.swchb|=1
    if start_score:
        for i,d in enumerate(start_score): m.ram[0x8C-0x80+i]=d*8
    random.seed(seed)
    for f in range(frames):
        if f%40==0: m.swcha=random.choice([0xFF,0xBF,0x7F,0xEF,0xDF])
        m.inpt4=0x00 if f%8<4 else 0x80
        m.cxm0p=0x80 if f%hit_every==0 else 0          # forced shot/spider collisions -> kills + scoring
        if m.ram[0xBD-0x80]<2: m.ram[0xBD-0x80]=2
        lives_seen.add(m.ram[0xBD-0x80])
        runf(f)
    neg=lambda xs:[x for x in xs if x>=128]
    return dict(overscan_min=min(x for x in os_ if x<128) if any(x<128 for x in os_) else None, overscan_expired=len(neg(os_)),
                vblank_min=min(x for x in vb if x<128), vblank_expired=len(neg(vb)), kernelwait_min=min(dk),
                lines=sorted(set(L[3:])), waves=m.ram[0x88-0x80], score=[m.ram[0x8C-0x80+i]//8 for i in range(5)],
                hiscore=[m.ram[0xA0-0x80+5*i]//8 for i in range(5)], lives_seen=sorted(lives_seen))
if __name__=='__main__':
    for p in sys.argv[1:]:
        for bw in (False,True):
            print(p.split('/')[-1],'B&W' if bw else 'Color',stress(p,bw))
