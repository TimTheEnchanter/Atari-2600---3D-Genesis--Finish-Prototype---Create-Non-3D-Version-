import sys
d=open(sys.argv[1],'rb').read()
sys.argv=['x',sys.argv[1]]
src=open('/home/claude/tools/gdis.py').read().split("ORGS=")[0]
exec(src)
def scan(lo,hi,bank=0,org=0x9000):
    # linear sweep from lo, report taken-branch page crossings
    a=lo; out=[]
    while a<hi:
        op=d[bank*4096+(a-org)]
        if op not in T: a+=1; continue
        m,mode=T[op]; n=L[mode]
        if mode=='rel':
            o=d[bank*4096+(a-org)+1]; t=(a+2+(o-256 if o>127 else o))&0xffff
            if (t>>8)!=((a+2)>>8): out.append('%04X %s -> %04X CROSSES'%(a,m,t))
        a+=n
    return out
print('\n'.join(scan(int(sys.argv[2],16) if len(sys.argv)>2 else 0x9400,0x9700)) or 'no crossings')
