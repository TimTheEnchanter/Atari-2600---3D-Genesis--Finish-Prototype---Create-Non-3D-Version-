import sys,random; sys.path.insert(0,'/home/claude/tools')
from vcs import VCS
def run(path,bw,frames=6000,seed=3,keep_lives=True):
    v=VCS(open(path,'rb').read()); m=v.m
    if bw: m.swchb&=~0x08
    def runf():
        t=len(m.frames)+1
        while len(m.frames)<t: v.step()
    for _ in range(30): runf()
    m.swchb&=~1
    for _ in range(5): runf()
    m.swchb|=1
    random.seed(seed); trace=[]; deaths=0; prev=3; launches=0; outsteps=[]
    state={}
    for f in range(frames):
        if f%45==0: m.swcha=random.choice([0xFF,0xBF,0x7F,0xEF,0xDF])
        m.inpt4=0x00 if f%8<4 else 0x80
        if keep_lives:
            if m.ram[0xBD-0x80]<prev: deaths+=1
            if m.ram[0xBD-0x80]<2: m.ram[0xBD-0x80]=3
            prev=m.ram[0xBD-0x80]
        runf()
        # spider launch/arrival tracking: state byte bit7 = moving outward, timer $37 at launch
        for o in (0xA8,0xAD,0xB2,0xB7):
            st=m.ram[o-0x80]; tm=m.ram[o+4-0x80]
            key=o
            if (tm&0x3F)==0x37 and (tm&0x80) and state.get(key)!='out': state[key]='out'; state[(key,'t')]=f; launches+=1
            elif state.get(key)=='out' and not (tm&0x80): state[key]='in'; outsteps.append(f-state[(key,'t')])
        trace.append(bytes(m.ram))
    return trace,deaths,launches,outsteps,[round(x/76) for x in m.frames[-frames:]]
if __name__=='__main__':
    a=run(sys.argv[1],False); b=run(sys.argv[2],False)
    same=sum(1 for x,y in zip(a[0],b[0]) if x==y)
    print('Normal (Color): RAM identical on %d/%d frames'%(same,len(a[0])))
    for tag,bw in (('Normal',False),('Expert',True)):
        t,d,l,o,L=run(sys.argv[2],bw)
        print('%s: deaths %d, spider launches %d, avg frames centre->rim %.0f, frame lengths %s'%(tag,d,l,sum(o)/max(1,len(o)),sorted(set(L))))
