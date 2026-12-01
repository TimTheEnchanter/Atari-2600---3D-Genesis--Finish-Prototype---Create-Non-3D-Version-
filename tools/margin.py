import sys; sys.path.insert(0,'/home/claude/tools')
from vcs import VCS
def margins(path,setup=None,frames=40,phases=(0,1,2,3)):
    out={}
    for ph in phases:
        v=VCS(open(path,'rb').read()); m=v.m
        if setup: setup(m)
        vals=[]; L=[]
        for f in range(frames):
            m.ram[0x9B-0x80]=ph
            t=len(m.frames)+1; seen=False
            while len(m.frames)<t:
                if v.cpu.pc==0x9358 and m.bank==0 and not seen: vals.append(m.intim()); seen=True
                v.step()
            L.append(round(m.frames[-1]/76))
        out[ph]=(min(vals),sorted(set(L[5:])))
    return out
if __name__=='__main__':
    print('attract (phase: min INTIM on reaching $9358 (must stay > $B8=184), frame lengths):')
    for k,v in margins(sys.argv[1]).items(): print('  phase',k,v)
