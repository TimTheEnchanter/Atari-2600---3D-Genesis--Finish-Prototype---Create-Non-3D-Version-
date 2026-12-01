# Minimal VCS timing harness: 6502 (py65) + F8 banking + WSYNC + RIOT timer + inputs.
from py65.devices.mpu6502 import MPU
class Mem:
    def __init__(s,rom):
        s.rom=rom; s.bank=1; s.ram=bytearray(128); s.cyc=0; s.wsync=False
        s.timer_set_cyc=0; s.timer_val=0; s.timer_shift=6; s.vs=False; s.frames=[]; s.line_start=0
        s.swcha=0xFF; s.swchb=0x0B; s.inpt4=0x80; s.writes={}; s.romwrites=[]
        s.last_vsync_cyc=0; s.mpu=None
    def now(s): return s.mpu.processorCycles if s.mpu else 0
    def hot(s,a):
        if (a&0x1FFF)==0x1FF8: s.bank=0
        elif (a&0x1FFF)==0x1FF9: s.bank=1
    def intim(s):
        el=s.now()-s.timer_set_cyc
        v=s.timer_val-(el>>s.timer_shift)
        if v<0: v=0xFF - ((-v-1)) * 1  # post-expiry fast count (approx)
        return v&0xFF
    def __getitem__(s,a):
        if isinstance(a,slice): return [s[i] for i in range(*a.indices(0x10000))]
        a&=0x1FFF
        if a&0x1000:
            s.hot(a); return s.rom[s.bank*4096+(a&0xFFF)]
        if not a&0x80:
            r=a&0x0F
            if r==0x0C: return s.inpt4
            if r==0x00: return getattr(s,'cxm0p',0)
            return 0x00
        if a&0x200:
            r=a&0x2FF
            if r==0x280: return s.swcha
            if r==0x282: return s.swchb
            if r in(0x284,0x286): return s.intim()
            return 0
        return s.ram[a&0x7F]
    def __setitem__(s,a,v):
        a&=0x1FFF
        if a&0x1000: s.hot(a); s.romwrites.append((a,v)); return
        if not a&0x80:
            r=a&0x3F; s.writes[r]=s.writes.get(r,0)+1
            if getattr(s,'log',None) is not None: s.log.append((s.now(),r,v))
            if r==0x02: s.wsync=True
            elif r==0x00:
                on=bool(v&2)
                if on and not s.vs:
                    c=s.now(); s.frames.append((c-s.last_vsync_cyc)); s.last_vsync_cyc=c
                s.vs=on
            return
        if a&0x200:
            r=a&0x29F
            if r in(0x294,0x295,0x296,0x297):
                s.timer_val=v; s.timer_shift={0x294:0,0x295:3,0x296:6,0x297:10}[r]
                s.timer_set_cyc=s.now()+1
            return
        s.ram[a&0x7F]=v
class VCS:
    def __init__(s,rom):
        s.m=Mem(rom); s.cpu=MPU(memory=s.m); s.m.mpu=s.cpu
        s.cpu.pc=s.m[0xFFFC]|s.m[0xFFFD]<<8
    def step(s):
        s.cpu.step()
        if s.m.wsync:
            s.m.wsync=False; c=s.cpu.processorCycles; s.cpu.processorCycles=c+((76-(c%76))%76)
    def run_frames(s,n,hook=None,pchook=None):
        target=len(s.m.frames)+n
        while len(s.m.frames)<target:
            if pchook: pchook(s)
            s.step()
            if hook and s.m.vs: pass
        return s.m.frames[-n:]
