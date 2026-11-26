#!/usr/bin/env python3
"""side.py out.png in1.png in2.png ... [--cols N] : tile PNGs (same size) into a grid."""
import sys, zlib, struct
def load(p):
    d=open(p,'rb').read();w,h=struct.unpack('>II',d[16:24]);i=d.index(b'IDAT');n=struct.unpack('>I',d[i-4:i])[0]
    raw=zlib.decompress(d[i+4:i+4+n]);return w,h,[raw[y*(w*3+1)+1:(y+1)*(w*3+1)] for y in range(h)]
def ch(t,b):return struct.pack('>I',len(b))+t+b+struct.pack('>I',zlib.crc32(t+b))
a=sys.argv[1:]; cols=0
if '--cols' in a: i=a.index('--cols'); cols=int(a[i+1]); del a[i:i+2]
out,names=a[0],a[1:]; imgs=[load(n) for n in names]; w=max(i[0] for i in imgs); h=max(i[1] for i in imgs); G=4
cols=cols or len(imgs); rws=(len(imgs)+cols-1)//cols; W=cols*(w+G); H=rws*(h+G)
can=[bytearray([40]*3*W) for _ in range(H)]
for k,im in enumerate(imgs):
    ox=(k%cols)*(w+G); oy=(k//cols)*(h+G)
    for y in range(im[1]): can[oy+y][ox*3:ox*3+len(im[2][y])]=im[2][y]
open(out,'wb').write(b'\x89PNG\r\n\x1a\n'+ch(b'IHDR',struct.pack('>IIBBBBB',W,H,8,2,0,0,0))+ch(b'IDAT',zlib.compress(b''.join(b'\0'+bytes(r) for r in can)))+ch(b'IEND',b''))
