import subprocess,os,re,sys,json
sys.argv=['x','/home/claude/work/build/mono.bin']
exec(open('/home/claude/tools/gdis.py').read().split("ORGS=")[0])
os.chdir('/home/claude/work/src')
def crossings(lo,hi):
    d=open('/home/claude/work/build/mono.bin','rb').read(); a=lo; out=[]
    while a<hi:
        op=d[a-0x9000]
        if op not in T: a+=1; continue
        m,mode=T[op]; n=L[mode]
        if mode=='rel':
            o=d[a-0x9000+1]; t=(a+2+(o-256 if o>127 else o))&0xffff
            if (t>>8)!=((a+2)>>8): out.append(a)
        a+=n
    return out
def build(p):
    env=dict(os.environ,PADS=json.dumps(p))
    subprocess.run(['python3','-I','/home/claude/tools/mkmono.py'],env=env,check=True,capture_output=True)
    r=subprocess.run(['dasm','genesis_mono.asm','-f3','-o../build/mono.bin','-lmono.lst'],capture_output=True,text=True)
    assert 'Complete' in r.stdout,r.stdout
    lab={}
    for line in open('mono.lst'):
        f=line.split()
        if len(f)>=3 and re.fullmatch(r'L[0-9A-F]{4}|B1First',f[-1]) and re.fullmatch(r'[0-9a-f]{4}',f[1]): lab[f[-1]]=int(f[1],16)+0x9000
    for line in open('mono.lst'):
        f=line.split()
        if 'JMP' in f and 'L99B4' in f: lab['KEND']=int(f[1],16)+0x9000+3
    return lab
# segments: pad c (before rim) fixes up to L94AD; pad a fixes up to L958F; pad b fixes the rest
p=[0,0,0]
for k,upto in ((0,'L94AD'),(1,'L958F'),(2,'KEND')):
    for n in range(0,256):
        p[k]=n; lab=build(p)
        if not crossings(0x9400,lab[upto]): break
    print('pad',k,'=',n,' segment end',upto,'$%04X'%lab[upto])
print('pads',p,'crossings in kernel:',crossings(0x9400,lab['KEND']),'kernel end $%04X'%lab['KEND'])
json.dump(p,open('pads.json','w'))
