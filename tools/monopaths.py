import sys; sys.path.insert(0,'/home/claude/tools')
from paths import *
ROWBASE=0xBB30   # new 8-byte rows in the junk area of bank 1 (offset from $BABC must stay <= $F8)
def bres(n,steps=55):
    # n moves spread evenly over t=55..1 ; returns set of t that move
    ts=set(); acc=0
    for i,t in enumerate(range(steps,0,-1)):
        acc+=n
        if acc*2>=steps*(1) and n>0:
            pass
    # simple even spread: move at step i if floor((i+1)*n/steps) > floor(i*n/steps)
    for i,t in enumerate(range(steps,0,-1)):
        if ((i+1)*n)//steps > (i*n)//steps: ts.add(t)
    return ts
def mkrow(ts):
    row=[0]*8
    for t in ts: row[(t&0x3F)>>3] |= B9DC[t&7]
    return row
def build():
    tbl=bytearray(d[4096+(0xB9E4-0xB000):4096+(0xB9E4-0xB000)+24*9])
    rows=[]; rowoff={}
    info=[]
    for s in range(24):
        g,o=traj(s,0)
        sm=(g['xl']+g['xr']+1)//2
        em=(o['L'][-1]+o['R'][-1]+1)//2
        D=em-sm; key=abs(D)
        if key not in rowoff:
            rowoff[key]=ROWBASE+8*len(rows)-0xBABC; rows.append(mkrow(bres(key)))
        r=s*9
        dirs=g['dirs']&0x91          # keep Y bits (b0 out, b4 in) and b7
        if D>0: dirs|=0x06           # outward: inc L and R
        else:   dirs|=0x60           # inward: inc L and R
        tbl[r+0]=dirs; tbl[r+3]=sm; tbl[r+4]=sm; tbl[r+6]=rowoff[key]; tbl[r+7]=rowoff[key]
        info.append((s,sm,em,D))
    assert max(rowoff.values())<=0xF8
    return tbl,rows,info
if __name__=='__main__':
    tbl,rows,info=build()
    for i in info: print('seg%2d mono start %3d end %3d D=%+d'%i)
    print(len(rows),'new rows', 'end addr $%04X'%(ROWBASE+8*len(rows)-1))
