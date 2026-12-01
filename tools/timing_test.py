import sys,random,time; sys.path.insert(0,'/home/claude/tools')
from vcs import VCS
rom=open(sys.argv[1],'rb').read(); bw=len(sys.argv)>2 and sys.argv[2]=='bw'
v=VCS(rom); m=v.m
if bw: m.swchb&=~0x08
else: m.swchb|=0x08
heads=[]
def runf(n):
    out=[]
    for _ in range(n):
        tgt=len(m.frames)+1
        while len(m.frames)<tgt:
            if v.cpu.pc==0xB870 and m.bank==1: heads.append(m.intim())
            v.step()
        out.append(m.frames[-1])
    return out
t0=time.time()
runf(30)
m.swchb&=~0x01; runf(5); m.swchb|=0x01   # press RESET
random.seed(7); lines={}; hist=[]
dirs=[0xFF,0xBF,0x7F,0xEF,0xDF]  # none,left,right,up,down (P0 high nibble)
for f in range(int(sys.argv[3]) if len(sys.argv)>3 else 1500):
    if f%45==0: m.swcha=random.choice(dirs)
    m.inpt4=0x00 if f%8<4 else 0x80
    m.ram[0xBD-0x80]=3                     # invincible-ish: keep lives
    if f%300==0 and m.ram[0xBF-0x80]>3: m.ram[0xBF-0x80]=2   # push through waves
    c=runf(1)[0]; L=c/76.0
    lines[round(L)]=lines.get(round(L),0)+1
    hist.append((f,round(L),m.ram[0x88-0x80]))
print('elapsed %.1fs'%(time.time()-t0))
print('scanlines/frame histogram:',dict(sorted(lines.items())))
odd=[h for h in hist if h[1]!=262]
print('non-262 frames:',len(odd), odd[:15])
print('waves reached:',sorted(set(h[2] for h in hist)))
print('profiler INTIM headroom min/median:',min(heads),sorted(heads)[len(heads)//2], ' (x64 cycles)')
print('ROM writes seen:',sorted(set(a for a,_ in m.romwrites))[:10])
