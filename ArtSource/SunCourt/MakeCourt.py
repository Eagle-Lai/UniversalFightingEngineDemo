"""Sun Court. Generate editable Y-up interchange meshes for Maya in centimetres."""
from math import sin,cos,radians,pi,tau
from pathlib import Path
import sys

dest=Path(sys.argv[1])
dest.mkdir(parents=True,exist_ok=True)

class Obj:
    def __init__(self,name):
        self.name=name
        self.pos={}
        self.tex={}
        self.faces=[]
    def face(self,points,uv):
        # Maya's X axis is reversed by the FBX importer. Geometry below uses Unity space.
        f=[]
        for (x,y,z),(u,v) in zip(points,uv):
            key=tuple(round(i*100,5) for i in (-x,y,z))
            a=self.pos.setdefault(key,len(self.pos)+1)
            b=self.tex.setdefault((round(u,7),round(v,7)),len(self.tex)+1)
            f.append(f'{a}/{b}')
        self.faces.append("f "+" ".join(f))
    def save(self):
        rows=["# centimetres, Y up", "g "+self.name]
        rows+=['v %.5f %.5f %.5f'%p for p in self.pos]
        rows+=['vt %.7f %.7f'%t for t in self.tex]
        rows+=['s off']+self.faces
        (dest/(self.name+".obj")).write_text("\n".join(rows)+"\n",encoding="ascii")
        print(self.name,len(self.pos),"points",len(self.faces),"polygons")

def circle(radius,ang,h=0):
    return (radius*sin(ang),h,radius*cos(ang))

floor=Obj("Taiji")
for i in range(160):
    tri=[(0,0,0),circle(41.24,(i+1)*tau/160),circle(41.24,i*tau/160)]
    floor.face(tri,[(x/84+.5,z/84+.5) for x,_,z in tri])
floor.save()

def sheet(name,start,sweep,n,radius,bottom,top,seal=False):
    obj=Obj(name)
    for k in range(n):
        a=radians(start+sweep*k/n)
        b=radians(start+sweep*(k+1)/n)
        u,v=k/n,(k+1)/n
        obj.face([circle(radius,a,bottom),circle(radius,b,bottom),
                  circle(radius,b,top),circle(radius,a,top)],[(u,0),(v,0),(v,1),(u,1)])
        if seal:
            obj.face([circle(radius,a,top),circle(radius,b,top),(0,178,0)],[(u,1),(v,1),((u+v)/2,.9999)])
            obj.face([circle(radius,b,bottom),circle(radius,a,bottom),(0,-210,0)],[(v,0),(u,0),((u+v)/2,.0001)])
    obj.save()

sheet("CloudSea",-168.75,360,160,119,4-119*.295,4+119*.52,True)
sheet("Blossom",-56.25,180,80,54,4-49*.18,4+49*.526)
sheet("Pines",123.75,180,80,54,4-49*.18,4+49*.526)

rail=Obj("Balustrade")
def local(x,y,z):
    return ((radius+z)*sin(angle)+x*cos(angle),y,(radius+z)*cos(angle)-x*sin(angle))

def panel(verts,color):
    left=(color+.17)/8
    right=(color+.83)/8
    rail.face(verts,[(left,.1),(right,.1),(right,.9),(left,.9)][:len(verts)])

def block(cx,cy,cz,w,h,d,col,roll=0):
    a,b=cos(roll),sin(roll)
    def v(x,y,z):
        return local(cx+(x*w*a-y*h*b)/2,cy+(x*w*b+y*h*a)/2,cz+z*d/2)
    p=[v(x,y,z) for z in [-1,1] for x,y in [(-1,-1),(1,-1),(1,1),(-1,1)]]
    panel(p[:4],col)
    panel(p[4:][::-1],col)
    for j in range(4):
        k=(j+1)%4
        panel([p[k],p[j],p[j+4],p[k+4]],col)

def top(y0,y1,r0,r1,col,n=6):
    def v(i,r,y):return local(*circle(r,tau*i/n,y))
    for i in range(n):
        p=[v(i+1,r0,y0),v(i,r0,y0)]
        if r1: p.extend([v(i,r1,y1),v(i+1,r1,y1)])
        else: p.append(local(0,y1,0))
        panel(p,col)

# Eight swatches: alabaster, warm ivory, ochre, gold, jade, cinnabar, bronze, pearl
for i in range(40):
    angle=i*tau/40
    radius=40.63
    block(0,-7.87,0,6.55,16.26,1.32,1)
    block(0,.25,0,6.52,.32,1.67,0)
    block(0,.29,-.855,6.34,.083,.07,2)
    block(0,.62,0,6.45,.25,.51,1)
    block(0,2.14,0,6.42,.36,.62,0)
    block(0,1.935,0,6.39,.085,.46,2)
    if i%10==0:
        block(0,1.327,0,6,1.25,.42,4)
        block(0,1.35,-.234,5.91,.099,.085,3)
        block(0,1.35,-.318,1.01,1.01,.12,3,pi/4)
        block(0,1.35,-.398,.769,.769,.12,5,pi/4)
        block(0,1.35,-.48,.43,.43,.12,7,pi/4)
        for side in [-1,1]:
            block(side*1.51,1.53,-.25,1.1,.069,.08,7)
            block(side*1.69,1.17,-.25,1.4,.069,.08,7)
    else:
        for side in [-1,1]:
            block(side*1.84,1.33,0,.275,1.21,.32,0)
            block(side*1.84,1.36,0,.348,.25,.373,2)
        block(0,1.36,0,5.67,.18,.27,1)
        block(0,1.36,-.127,.973,.973,.2,3,pi/4)
        block(0,1.36,-.251,.673,.673,.142,4,pi/4)
    angle+=pi/40
    radius=40.75
    block(0,.611,0,1.17,.61,1.16,0)
    block(0,1.78,0,.797,2.03,.811,0)
    block(0,1.74,-.42,.28,1.39,.051,2)
    block(0,1.74,-.455,.134,1.17,.033,7)
    block(0,2.57,0,.902,.12,.976,2)
    block(0,2.832,0,1.065,.41,1.082,0)
    highlighted=i%5==2
    top(3.036,3.23,.42,.478,3)
    top(3.23,4.13 if highlighted else 3.72,.478,0,3 if highlighted else 7)

rail.save()
