import sys,random; sys.path.insert(0,'/home/claude/tools')
from vcs import VCS
v=VCS(open(sys.argv[1],'rb').read()); m=v.m
def runf(n):
    for _ in range(n):
        t=len(m.frames)+1
        while len(m.frames)<t: v.step()
R=lambda a:m.ram[a-0x80]
runf(30); m.ram[0x96-0x80]=1; m.swchb&=~1; runf(5); m.swchb|=1
print('start: players=%d cur=%d lives P1/P2=%d/%d kills P1/P2=%d/%d'%(R(0x96)+1,R(0x87),R(0xBD),R(0xBE),R(0xBF),R(0xC0)))
random.seed(2); ev=[]; prev=(R(0x87),R(0xBD),R(0xBE))
for f in range(12000):
    if f%40==0: m.swcha=random.choice([0xFF,0xBF,0x7F,0xBB,0x77])
    m.inpt4=0x00 if f%10<5 else 0x80
    runf(1); s=(R(0x87),R(0xBD),R(0xBE))
    if s!=prev: ev.append((f,)+s); prev=s
    if R(0xBD)==0 and R(0xBE)==0: ev.append(('GAME OVER',f)); break
for e in ev: print(e)
runf(600); print('after game over: lives',R(0xBD),R(0xBE),'cur',R(0x87),'(attract continues, frames ok:',set(round(x/76) for x in m.frames[-600:]),')')
