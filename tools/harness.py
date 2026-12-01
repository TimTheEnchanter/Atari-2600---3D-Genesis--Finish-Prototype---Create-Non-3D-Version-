import ale_py, numpy as np
from PIL import Image
A=ale_py.Action
def make(path='/home/claude/alecopy/pong.bin'):
    a=ale_py.ALEInterface(); a.setLoggerMode(ale_py.LoggerMode.Error)
    a.setInt('random_seed',1); a.setFloat('repeat_action_probability',0.0); a.setInt('frame_skip',1)
    a.loadROM(path); return a
def ram(a,addr): return int(a.getRAM()[addr-0x80])
def poke(a,addr,v): a.setRAM(addr-0x80,v&0xff)
def frame(a): return Image.fromarray(a.getScreenRGB())
def grid(ims,cols,path,scale=2):
    w,h=ims[0].size; rows=(len(ims)+cols-1)//cols
    c=Image.new('RGB',(cols*(w+6),rows*(h+6)),'white')
    for i,im in enumerate(ims): c.paste(im,((i%cols)*(w+6),(i//cols)*(h+6)))
    c.resize((c.width*scale//2*2//1 if scale==1 else c.width*scale, c.height*scale),0).save(path)
