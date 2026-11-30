"""A faithful port of stb_image v2.30's zlib inflate (stbi__zbuild_huffman, stbi__zhuffman_decode with the hit_zeof_once
rule, stbi__compute_huffman_codes, stbi__parse_huffman_block) to check whether a PNG's IDAT decodes in the client."""
import struct, sys, zlib
FAST=9; MASK=(1<<FAST)-1
LB=[3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258,0,0]
LE=[0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0,0,0]
DB=[1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577,0,0]
DE=[0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13]
class Err(Exception): pass
def rev16(n):
    n=((n&0xAAAA)>>1)|((n&0x5555)<<1); n=((n&0xCCCC)>>2)|((n&0x3333)<<2); n=((n&0xF0F0)>>4)|((n&0x0F0F)<<4); n=((n&0xFF00)>>8)|((n&0x00FF)<<8); return n
def rev(v,bits): return rev16(v)>>(16-bits)
class Huff:
    def __init__(s,sizelist):
        s.fast=[0]*(1<<FAST); s.firstcode=[0]*16; s.maxcode=[0]*17; s.firstsymbol=[0]*16; s.size=[0]*288; s.value=[0]*288
        sizes=[0]*17
        for x in sizelist: sizes[x]+=1
        sizes[0]=0
        for i in range(1,16):
            if sizes[i]>(1<<i): raise Err('bad sizes')
        code=0; k=0; nxt=[0]*16
        for i in range(1,16):
            nxt[i]=code; s.firstcode[i]=code; s.firstsymbol[i]=k
            code+=sizes[i]
            if sizes[i] and code-1>=(1<<i): raise Err('bad codelengths')
            s.maxcode[i]=code<<(16-i); code<<=1; k+=sizes[i]
        s.maxcode[16]=0x10000
        for i,sz in enumerate(sizelist):
            if sz:
                c=nxt[sz]-s.firstcode[sz]+s.firstsymbol[sz]
                fastv=(sz<<9)|i
                s.size[c]=sz; s.value[c]=i
                if sz<=FAST:
                    j=rev(nxt[sz],sz)
                    while j<(1<<FAST):
                        s.fast[j]=fastv; j+=(1<<sz)
                nxt[sz]+=1
class Z:
    def __init__(s,buf): s.b=buf; s.p=0; s.nb=0; s.cb=0; s.eof1=False; s.out=bytearray()
    def zeof(s): return s.p>=len(s.b)
    def get8(s):
        if s.zeof(): return 0
        v=s.b[s.p]; s.p+=1; return v
    def fill(s):
        while True:
            if s.cb>=(1<<s.nb): s.p=len(s.b); return
            s.cb|=s.get8()<<s.nb; s.nb+=8
            if s.nb>24: break
    def recv(s,n):
        if s.nb<n: s.fill()
        k=s.cb&((1<<n)-1); s.cb>>=n; s.nb-=n; return k
    def dec(s,z):
        if s.nb<16:
            if s.zeof():
                if not s.eof1: s.eof1=True; s.nb+=16
                else: return -1
            else: s.fill()
        b=z.fast[s.cb&MASK]
        if b:
            sz=b>>9; s.cb>>=sz; s.nb-=sz; return b&511
        k=rev16(s.cb&0xFFFF); sz=FAST+1
        while True:
            if k<z.maxcode[sz]: break
            sz+=1
        if sz>=16: return -1
        b=(k>>(16-sz))-z.firstcode[sz]+z.firstsymbol[sz]
        if b>=288 or z.size[b]!=sz: return -1
        s.cb>>=sz; s.nb-=sz; return z.value[b]
def inflate(buf, header=True):
    a=Z(buf)
    if header:
        cmf=a.get8(); flg=a.get8()
        if a.zeof(): raise Err('bad zlib header')
        if (cmf*256+flg)%31: raise Err('bad zlib header')
        if flg&32: raise Err('no preset dict')
        if cmf&15!=8: raise Err('bad compression')
    while True:
        final=a.recv(1); typ=a.recv(2)
        if typ==0:
            if a.nb&7: a.recv(a.nb&7)
            hdr=[]
            while a.nb>0: hdr.append(a.cb&255); a.cb>>=8; a.nb-=8
            if a.nb<0: raise Err('zlib corrupt')
            while len(hdr)<4: hdr.append(a.get8())
            ln=hdr[1]*256+hdr[0]; nl=hdr[3]*256+hdr[2]
            if nl!=(ln^0xffff): raise Err('zlib corrupt')
            if a.p+ln>len(a.b): raise Err('read past buffer')
            a.out+=a.b[a.p:a.p+ln]; a.p+=ln
        elif typ==3: raise Err('bad block type')
        else:
            if typ==1:
                zl=Huff([8]*144+[9]*112+[7]*24+[8]*8); zd=Huff([5]*32)
            else:
                hlit=a.recv(5)+257; hdist=a.recv(5)+1; hclen=a.recv(4)+4; ntot=hlit+hdist
                order=[16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15]; cl=[0]*19
                for i in range(hclen): cl[order[i]]=a.recv(3)
                zc=Huff(cl); lens=[]
                while len(lens)<ntot:
                    c=a.dec(zc)
                    if c<0 or c>=19: raise Err('bad codelengths')
                    if c<16: lens.append(c)
                    else:
                        fillv=0
                        if c==16:
                            c=a.recv(2)+3
                            if not lens: raise Err('bad codelengths')
                            fillv=lens[-1]
                        elif c==17: c=a.recv(3)+3
                        else: c=a.recv(7)+11
                        if ntot-len(lens)<c: raise Err('bad codelengths')
                        lens+=[fillv]*c
                if len(lens)!=ntot: raise Err('bad codelengths')
                print('  hlit',hlit,'hdist',hdist,'dist lens',lens[hlit:], 'len codes used', {i:l for i,l in enumerate(lens[:hlit]) if l})
                zl=Huff(lens[:hlit]); zd=Huff(lens[hlit:])
            while True:
                z=a.dec(zl)
                if z<256:
                    if z<0: raise Err('bad huffman code')
                    a.out.append(z)
                else:
                    if z==256:
                        if a.eof1 and a.nb<16: raise Err('unexpected end (hit_zeof_once, num_bits %d)'%a.nb)
                        break
                    if z>=286: raise Err('bad huffman code')
                    z-=257; ln=LB[z]
                    if LE[z]: ln+=a.recv(LE[z])
                    z=a.dec(zd)
                    if z<0 or z>=30: raise Err('bad huffman code (dist)')
                    d=DB[z]
                    if DE[z]: d+=a.recv(DE[z])
                    if len(a.out)<d: raise Err('bad dist')
                    for _ in range(ln): a.out.append(a.out[-d])
        if final: break
    return bytes(a.out), a
def idat(path):
    b=open(path,'rb').read(); i=8; out=b''
    while i<len(b):
        n,=struct.unpack('>I',b[i:i+4]); t=b[i+4:i+8]
        if t==b'IDAT': out+=b[i+8:i+8+n]
        i+=12+n
    return out
if __name__=='__main__':
    for p in sys.argv[1:]:
        d=idat(p)
        try:
            raw,a=inflate(d); ok=raw==zlib.decompress(d)
            print(p.split('/')[-1], len(d),'-> stb port', len(raw), 'same as zlib' if ok else 'DIFFERENT', 'eof1',a.eof1,'nb',a.nb)
        except Err as e:
            print(p.split('/')[-1], len(d), 'STB PORT FAILS:', e)
