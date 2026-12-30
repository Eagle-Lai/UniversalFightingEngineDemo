"""Harbor orthographic drawing source. Maya cm; X left of the character, Y up, Z forward."""
from pathlib import Path
import os, math, json, io, copy
import numpy as np
from numpy import pi, sin, cos, exp, sqrt, clip, tanh
from scipy.interpolate import CubicSpline, PchipInterpolator
from scipy.spatial.transform import Rotation

BASE=Path(__file__).resolve().parent
X,Y,Z=np.eye(3)
I=np.eye(3)
TAU=2*pi
V=lambda a:np.asarray(a,dtype=float)
def unit(x):
    x=V(x)
    return x/np.maximum(1e-14,np.linalg.norm(x,axis=-1,keepdims=True))
def norms(x):return np.linalg.norm(x,axis=-1)
def mix(a,b,u):return V(a)+(V(b)-V(a))*u
def sat(x):return clip(x,0,1)
def sm(x):
    q=sat(x);return q*q*(3-2*q)
def ga(x,c,w):return exp(-((x-c)/w)**2)
def rot(axis,degrees):return Rotation.from_rotvec(unit(axis)*np.deg2rad(degrees)).as_matrix()
def align(u,v):
    u=unit(u);v=unit(v);k=np.cross(u,v);d=np.dot(u,v)
    if d<-.999999:return rot(np.cross(u,np.eye(3)[np.argmin(abs(u))]),180)
    a,b,c=k
    K=np.array([[0,-c,b],[c,0,-a],[-b,a,0]])
    return I+K+(K@K)/(1+d)
def basis(v,ref=None):
    """Local right-handed frame with Y along v and Z close to ref."""
    v=unit(v)
    if ref is None:ref=Z if abs(v@Z)<.93 else -Y
    x=unit(np.cross(v,ref));z=np.cross(x,v)
    return np.array([x,v,z]).T
def col(s):
    if isinstance(s,str):
        u=s.lstrip('#')
        if len(u)==3:u=''.join(v*2 for v in u)
        return np.frombuffer(bytes.fromhex(u),np.uint8).astype(float)/255
    return V(s)
def shade(s,r):return np.clip(col(s)*np.asarray(r),0,1)
def tint(s,t,a):return mix(col(s),col(t),a)
def rgbrow(c):return col(c)[None]
def side(k):return '_R' if k<0 else '_L'
def polycurve(points,n=30,cyclic=False,stiff=False):
    pts=V(points)
    if len(pts)==1:return pts
    if cyclic:pts=np.vstack([pts,pts[0]])
    d=np.r_[0,norms(np.diff(pts,axis=0)).cumsum()]
    d=d/d[-1]
    t=np.linspace(0,1,n,endpoint=not cyclic)
    if stiff:return PchipInterpolator(d,pts)(t)
    return CubicSpline(d,pts,bc_type='periodic' if cyclic else 'natural')(t)
def rails(points):
    return np.r_[0,norms(np.diff(V(points),axis=0)).cumsum()]
def signed(p,k):return np.sign(p)*np.abs(p)**k
# specular, metallic, surface family, relief. 0 lacquer, 1 garment, 2 hide, 3 skin,
# 4 metal, 5 hair, 6 eye/glass, 7 lamp, 8 rubber, 9 horn, 10 rope, 11 suede, 12 wet skin.
MAT={
 'cloth':(.18,0,1,.81),'silk':(.34,.04,1,.34),'canvas':(.15,0,1,1.26),
 'leather':(.34,.06,2,.79),'boot':(.33,.1,2,.91),'skin':(.22,0,3,.48),
 'bronze':(.72,.78,4,.60),'metal':(.64,.76,4,.38),'steel':(.7,.86,4,.26),
 'darkmetal':(.50,.64,4,.70),'gold':(.78,.86,4,.24),'hair':(.38,.08,5,.4),
 'glass':(.86,.56,6,.05),'eye':(.72,.09,6,.06),'glow':(.24,.04,7,.05),
 'rubber':(.18,.04,8,.72),'tooth':(.36,.10,9,.42),'rope':(.22,0,10,.9),
 'wool':(.20,.03,11,1.0),'suede':(.24,.04,11,.67),'wet':(.34,.05,12,.67),
 'lacquer':(.54,.27,0,.22),'paint':(.38,.25,0,.45),'plain':(.17,0,0,.1),
 'thread':(.20,.02,1,.46),'iris':(.31,.03,0,.1),'matte':(.07,0,0,.1),
}
def setting(m):return MAT[m] if isinstance(m,str) else m
def tris(i,j,loop=True,wrap=False):
    rows=np.arange(i if wrap else i-1)
    cols=np.arange(j if loop else j-1)
    a,b=np.meshgrid(rows,cols,indexing='ij')
    c=a*j+b;d=a*j+(b+1)%j; e=((a+1)%i)*j+b;f=((a+1)%i)*j+(b+1)%j
    # For a lathe with X=sin(t), Z=cos(t), rows grow upward. column tangent X, row tangent Y.
    return np.stack([c,d,e,d,f,e],axis=-1).reshape(-1,3)
def normals(p,t):
    a,b,c=t.T
    w=np.cross(p[b]-p[a],p[c]-p[a])
    # Corner weighting without the impact of triangle area
    w=w/np.maximum(1e-13,np.sqrt(norms(w)))[:,None]
    n=np.zeros_like(p)
    for j in (a,b,c):
        for k in range(3):n[:,k]+=np.bincount(j,weights=w[:,k],minlength=len(p))
    return unit(n)
def curve_frame(path,ref=None,loop=False):
    a=V(path)
    tang=unit(np.roll(a,-1,axis=0)-np.roll(a,1,axis=0))
    if not loop:tang[0],tang[-1]=unit(a[1]-a[0]),unit(a[-1]-a[-2])
    if ref is None:ref=I[np.argmin(abs(tang).max(axis=0))]
    if np.ndim(ref)==1 and np.max(abs(tang@unit(ref)))>.992:
        ref=I[np.argmin(abs(tang).max(axis=0))]
    x=unit(np.cross(tang,ref));z=unit(np.cross(x,tang))
    return x,tang,z
class Scene:
    fields='p n t rgb rest fx part names bones xyz ji jw'.split()
    def __init__(self,key=''):
        self.key=key;self.joints={};self.names=[];self._verts=[];self._count=0
        self._bone='pelvis';self._part='body';self._transform=None
    def use(self,bone,part=None):
        self._bone=bone;self._part=part or (bone if isinstance(bone,str) else 'skin')
        return self
    def marker(self,name,p):
        self.joints[name]=V(p)
        return self.joints[name]
    def add(self,p,t,c,m='cloth',n=None,flip=False,uv=None):
        pts=V(p).reshape(-1,3);t=np.asarray(t,dtype=np.int32).reshape(-1,3)
        if flip:t=t[:,::-1]
        if n is None:n=normals(pts,t)
        else:n=V(n).reshape(-1,3)
        if self._transform is not None:
            R,loc=self._transform;pts=pts@R.T+loc;n=n@R.T
        if self._part not in self.names:self.names.append(self._part)
        idx=self.names.index(self._part)
        color=col(c).reshape(-1,3)
        if len(color)==1:color=np.broadcast_to(color,pts.shape)
        assert len(color)==len(pts),(self._part,len(color),len(pts))
        mat=np.asarray(setting(m)).reshape(-1,4)
        if len(mat)==1:mat=np.broadcast_to(mat,(len(pts),4))
        b=self._bone
        if callable(b):b=b(pts)
        self._verts.append((pts,n,t+self._count,color,mat,idx,b,pts if uv is None else V(uv).reshape(-1,3)))
        self._count+=len(pts)
        return pts
    def grid(self,p,c,m='cloth',loop=True,wrap=False,flip=False,n=None,uv=None):
        a=V(p);i,j=a.shape[:2]
        if n is None:
            du=np.roll(a,-1,axis=1)-np.roll(a,1,axis=1)
            dv=np.roll(a,-1,axis=0)-np.roll(a,1,axis=0)
            if not loop:du[:,0],du[:,-1]=a[:,1]-a[:,0],a[:,-1]-a[:,-2]
            if not wrap:dv[0],dv[-1]=a[1]-a[0],a[-1]-a[-2]
            n=unit(np.cross(du,dv))
            if flip:n=-n
        return self.add(a,tris(i,j,loop,wrap),c,m,n,flip,uv)
    def finish(self,height=None):
        if not self._verts:return self
        sections=list(zip(*self._verts))
        self.p,self.n,self.t,self.rgb,self.fx=[np.concatenate(v).astype('i4' if j==2 else 'f4') for j,v in enumerate(sections[:5])]
        self.rest=np.concatenate(sections[7]).astype('f4')
        self.part=np.repeat(sections[5],[len(p) for p in sections[0]]).astype('i4')
        self.bones=list(self.joints)
        self.xyz=np.array(list(self.joints.values()),dtype='f8')
        self.ji=np.zeros((self._count,4),'i4');self.jw=np.zeros_like(self.ji,dtype='f4')
        at=0
        for p,_,_,_,_,_,b,_ in self._verts:
            end=at+len(p)
            if isinstance(b,str):b={b:1}
            for i,(k,v) in enumerate(b.items()):
                self.ji[at:end,i]=self.bones.index(k)
                self.jw[at:end,i]=v
            at=end
        self.jw/=np.maximum(1e-9,self.jw.sum(axis=1,keepdims=True))
        assert np.isfinite(self.p).all() and np.isfinite(self.n).all()
        assert abs(self.jw.sum(axis=1)-1).max()<.0001
        self._verts=[]
        if height:
            floor=self.p[:,1].min()
            assert floor>-.25,('underfloor',floor,self.names[self.part[self.p[:,1].argmin()]])
            s=height/float(np.ptp(self.p[:,1]))
            self.p[:,1]-=floor;self.p*=s
            self.xyz[:,1]-=floor;self.xyz*=s
            self.joints=dict(zip(self.bones,self.xyz))
            self.rest=self.p.copy()
        self.rgb=clip(self.rgb,0,1)
        return self
    def data(self):
        self.finish()
        return {k:getattr(self,k) for k in self.fields+['key']}
    def serialize(self):
        b=io.BytesIO();np.savez_compressed(b,**self.data());return b.getvalue()
    @classmethod
    def load(cls,path):
        with np.load(path,allow_pickle=False) as z:
            obj=cls(str(z['key']))
            for k in cls.fields:setattr(obj,k,z[k].tolist() if k in ['names','bones'] else z[k])
        obj.joints=dict(zip(obj.bones,obj.xyz))
        return obj
    def subset(self,parts,exclude=False):
        """Select full named components using str.startswith, or an explicit predicate."""
        pred=parts if callable(parts) else (lambda x:x.startswith(parts if isinstance(parts,str) else tuple(parts)))
        sel=np.array([bool(pred(x))!=exclude for x in self.names])[self.part]
        return self.filtered(sel)
    def filtered(self,sel):
        out=copy.copy(self)
        for k in 'p n rgb rest fx part ji jw'.split():setattr(out,k,getattr(self,k)[sel])
        out.t=(np.cumsum(sel)-1)[self.t[sel[self.t].all(1)]].astype('i4')
        return out
    def bounds(self):return np.array([self.p.min(0),self.p.max(0)])
def weightseg(a,b,c0,c1,start=.78,end=1.1):
    v=V(c1)-V(c0)
    def blend(p):
        u=(p-V(c0))@v/(v@v)
        f=sm((u-start)/(end-start))
        return {a:1-f,b:f}
    return blend
def pose(scene,directions=None,rotations=None,offset=(0,0,0),attachments=None):
    """Linear blend skinning. World directions override inherited segment aim.
    rotations is a dict of local-to-parent deltas as right-handed 3x3 matrices in
    REST WORLD axes, e.g. {'pelvis': rot(Y,25), 'head': rot(Y,-12)}. Additional
    rotations of an aimed segment are applied AFTER aim in world axes. Pass
    attachments={'disc_axis_L':'wrist_L'} to override an anchor's default parent.
    """
    s=scene;directions=directions or {};rotations=rotations or {};j=s.joints
    parent={'root':None,'pelvis':'root','spine':'pelvis','chest':'spine','neck':'chest','head':'neck'}
    child={'pelvis':'spine','spine':'chest','chest':'neck','neck':'head'}
    for suf in ['_R','_L']:
        for chain in [('chest','shoulder','elbow','wrist','hand'),('pelvis','hip','knee','ankle','toe')]:
            for i in range(1,len(chain)):
                a=chain[i-1]+(suf if i>1 else '');b=chain[i]+suf
                parent[b]=a
                if i>1:child[a]=b
        parent['sole'+suf]='ankle'+suf
    parent.update(attachments or {})
    R={};O={}
    def build(k):
        if k in R:return
        if k not in parent:
            pfx=k.rsplit('_',1)[0];sf=k[-2:]
            par=next((v+sf for u,v in [('rotor','elbow'),('brake','elbow'),('heel','ankle'),('parasol','wrist'),('disc','wrist'),('red_drum','wrist'),('blue_drum','wrist')] if pfx.startswith(u)),'head' if k.startswith(('pen','tendril','hair','whisker','eye','crown','cap')) else 'chest' if k.startswith(('wing','hinge','chip','roll','chest','winch','anchor')) else 'pelvis')
            parent[k]=par
        par=parent[k]
        if par is not None:
            build(par);base=R[par];o=base@j[k]+O[par]
        else:base=I;o=j[k]+V(offset)
        if k in directions and child.get(k) in j:
            base=align(base@(j[child[k]]-j[k]),directions[k])@base
            base=V(rotations.get(k,I))@base
        else:base=base@V(rotations.get(k,I))
        R[k]=base;O[k]=o-base@j[k]
    for k in s.bones:build(k)
    r=V([R[k] for k in s.bones]).astype('f4');o=V([O[k] for k in s.bones]).astype('f4')
    out=copy.copy(s);out.xyz=np.einsum('nij,nj->ni',r,s.xyz)+o
    out.joints=dict(zip(s.bones,out.xyz))
    out.p=np.zeros_like(s.p);out.n=np.zeros_like(s.n)
    for h in range(4):
        w=s.jw[:,h];idx=w>1.e-6;k=s.ji[idx,h];w=w[idx,None]
        if len(k)==0:continue
        out.p[idx]+=(np.einsum('nij,nj->ni',r[k],s.p[idx])+o[k])*w
        out.n[idx]+=np.einsum('nij,nj->ni',r[k],s.n[idx])*w
    out.n=unit(out.n).astype('f4')
    return out
