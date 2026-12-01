# Simulate spider (outward) / shot (inward) X trajectories per rim segment, both eyes.
d=open('/home/claude/work/gen.bin','rb').read()
def b1(a): return d[4096+(a-0xB000)]
B9DC=[b1(0xB9DC+i) for i in range(8)]
def bit(row,t): return 1 if b1(0xBABC+row+((t&0x3F)>>3)) & B9DC[t&7] else 0
def seg(s):
    r=s*9; e=[b1(0xB9E4+r+i) for i in range(9)]
    return dict(dirs=e[0],shotx=e[1],shoty=e[2],xl=e[3],xr=e[4],y=e[5],rl=e[6],rr=e[7],ry=e[8])
def traj(s,which):
    g=seg(s)
    out={}
    for name,start,row,dbit in (('L',g['xl'],g['rl'],4),('R',g['xr'],g['rr'],2),('Y',g['y'],g['ry'],1)):
        x=start; xs=[x]
        for t in range(55,0,-1):
            if bit(row,t): x+= 1 if g['dirs']&dbit else -1
            xs.append(x)
        out[name]=xs
    return g,out
if __name__=='__main__':
    for s in range(24):
        g,o=traj(s,0)
        DL=o['L'][-1]-o['L'][0]; DR=o['R'][-1]-o['R'][0]
        print('seg%2d dirs=%02X start L=%3d R=%3d y=%3d  end L=%3d R=%3d y=%3d  DL=%+d DR=%+d  rows L=%02X R=%02X Y=%02X shot=(%d,%d)'%(s,g['dirs'],g['xl'],g['xr'],g['y'],o['L'][-1],o['R'][-1],o['Y'][-1],DL,DR,g['rl'],g['rr'],g['ry'],g['shotx'],g['shoty']))
