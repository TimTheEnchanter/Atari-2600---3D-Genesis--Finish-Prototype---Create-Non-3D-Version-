import sys,random; sys.path.insert(0,'/home/claude/tools')
from vcs import VCS
rom=open(sys.argv[1],'rb').read()
for mode in ('color','bw'):
    v=VCS(rom); m=v.m; heads=[]
    if mode=='bw': m.swchb&=~0x08
    def runf(n):
        out=[]
        for _ in range(n):
            tgt=len(m.frames)+1
            while len(m.frames)<tgt:
                if v.cpu.pc==0xB870 and m.bank==1: heads.append(m.intim())
                v.step()
            out.append(round(m.frames[-1]/76))
        return out
    runf(30); m.swchb&=~0x01; runf(5); m.swchb|=0x01
    random.seed(1); res=[]
    for w in range(8):
        m.ram[0x88-0x80]=w; heads.clear(); L=[]
        deaths=0; prev=3
        for f in range(700):
            if f%40==0: m.swcha=random.choice([0xFF,0xBF,0x7F,0xEF,0xDF])
            m.inpt4=0x00 if f%6<3 else 0x80
            if m.ram[0xBD-0x80]<prev: deaths+=1
            if m.ram[0xBD-0x80]<2: m.ram[0xBD-0x80]=3
            prev=m.ram[0xBD-0x80]
            L+=runf(1)
        res.append((w+1,sorted(set(L)),min(heads) if heads else None,deaths, m.ram[0xBF-0x80]))
    print(mode, 'wave, line counts, min headroom(x64cyc), deaths, kills-left:')
    for r in res: print('  ',r)
