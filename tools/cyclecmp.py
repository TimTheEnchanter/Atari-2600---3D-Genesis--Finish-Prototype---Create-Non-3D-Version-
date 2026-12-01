import sys; sys.path.insert(0,'/home/claude/tools')
from vcs import VCS
NAMES={2:'WSYNC',8:'COLUPF',0x1B:'GRP0',0x1C:'GRP1',0x1D:'ENAM0',0x1E:'ENAM1',0x1F:'ENABL',0x0D:'PF0',0x0E:'PF1',0x0F:'PF2',0x24:'HMBL',0x23:'HMM1',0x2A:'HMOVE',0x2B:'HMCLR',0x11:'RESP1',0x21:'HMP1'}
def capture(path,bw,frames=200):
    v=VCS(open(path,'rb').read()); m=v.m
    if bw: m.swchb&=~0x08
    def runf(n):
        for _ in range(n):
            t=len(m.frames)+1
            while len(m.frames)<t: v.step()
    runf(frames); m.log=[]; start=v.cpu.processorCycles; runf(1)
    out={}
    vs=[c for c,r,val in m.log if r==0 and val&2]
    base=m.log[0][0]
    for c,r,val in m.log:
        line=(c-base)//76; cyc=c%76
        out.setdefault(line,[]).append((NAMES.get(r,'%02X'%r),cyc,val))
    return out
o=capture(sys.argv[1],True); n=capture(sys.argv[2],True)
diff=0
for line in sorted(set(o)|set(n)):
    a=[(r,c) for r,c,v in o.get(line,[]) if r not in('HMM1',)]
    b=[(r,c) for r,c,v in n.get(line,[]) if r not in('HMM1',)]
    if a!=b:
        diff+=1
        if diff<=40: print('line %3d\n  orig %s\n  mono %s'%(line,a,b))
print('lines with different write timing (ignoring HMM1):',diff,'of',len(set(o)|set(n)))
