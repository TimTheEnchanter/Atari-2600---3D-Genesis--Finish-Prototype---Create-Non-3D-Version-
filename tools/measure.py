import sys; sys.path.insert(0,'/home/claude/tools'); from harness import *
import numpy as np
P=[1,1,1,0]*5+[1]
def top(r):
    x=31
    for rr in range(54,r+1):
        if rr<=73: x+=P[rr-54]
        elif rr<=75: x+=P[20]
        elif rr<=95: x+=P[rr-76]
        elif rr==96: x+=P[20]
    return x
def target(r):
    if r<=96: return top(r)
    if r<=141: return 64
    return top(237-r)
def grab(path, park=True, n=150):
    a=make(path)
    for i in range(n):
        if park:
            for y in (0xAB,0xB0,0xB5,0xBA): poke(a,y,0)
        a.act(A.NOOP)
    if park:
        for y in (0xAB,0xB0,0xB5,0xBA): poke(a,y,0)
    a.act(A.NOOP); return a,a.getScreenRGB().copy()
def objects(f):
    cube=f[100,64] if False else None
    res={}
    for r in range(53,185):
        row=f[r]; lit=row.sum(1)>40
        xs=[x for x in range(32,128) if lit[x]]
        res[r]=xs
    return res
if __name__=='__main__':
    a,f=grab(sys.argv[1])
    Image.fromarray(f).resize((640,420),0).save('/home/claude/work/mono_frame.png')
    o=objects(f); bad=0
    for r in range(53,185):
        xs=o[r]
        if not xs: print(r,'none'); continue
        m1=xs[0]; bl=xs[-1]-1
        t=target(r); tb=158-t
        flag='' if (m1==t and bl==tb) else '  <-- target M1 %d BL %d'%(t,tb)
        if flag: bad+=1
        if flag or r%10==0: print(r,'M1',m1,'BL',bl,'width',len(xs),flag)
    print('rows off target:',bad)
