"""Lofting and trim for the Harbor model sheets. Coordinates are in cm."""
from harbor3d import *
from contextlib import contextmanager

@contextmanager
def local(s,center=(0,0,0),R=I):
    prev=s._transform
    try:
        if prev is not None:R,center=prev[0]@R,prev[0]@center+prev[1]
        s._transform=(R,V(center))
        yield
    finally:s._transform=prev

def ball(s,o,r,c,m='cloth',R=I,j=28,i=16,k=1,warp=None):
    a=(np.arange(j)*TAU/j)[None,:];b=np.linspace(-pi/2+.001,pi/2-.001,i+1)[:,None]
    p=np.stack(np.broadcast_arrays(sin(a)*cos(b),sin(b),cos(a)*cos(b)),axis=-1)
    if k!=1:p=signed(p,k)
    p=p*V(r)
    if warp is not None:p=warp(p)
    if callable(c):c=c(p)
    s.grid(p@V(R).T+V(o),c,m)
def oval(o,rx,rz,n=48,phase=0,k=1):
    t=np.arange(n)*(TAU/n)+phase
    return V(o)+signed(sin(t),k)[:,None]*V(rx)+signed(cos(t),k)[:,None]*V(rz)
def tube(s,q,r,c,m='cloth',n=10,ref=None,loop=False,aspect=1,roll=0,cap=True):
    p=V(q)
    if len(p)<2 or np.any(norms(np.diff(p,axis=0))<1.e-7):
        sel=np.r_[True,norms(np.diff(p,axis=0))>1.e-7]
        p=p[sel]
        if np.ndim(r)>0:r=np.asarray(r)[sel]
        if len(p)<2:return
    x,t,z=curve_frame(p,ref,loop)
    a=TAU*np.arange(n)[None,:]/n+V(roll).reshape(-1,1)
    u,v=np.broadcast_arrays(r,np.asarray(aspect)*r) if np.ndim(r) else (V(r),V(aspect)*r)
    vec=x[:,None,:]*(sin(a)*u.reshape(-1,1))[:,:,None]+z[:,None,:]*(cos(a)*v.reshape(-1,1))[:,:,None]
    arr=p[:,None,:]+vec
    if callable(c):c=c(p,a,arr)
    s.grid(arr,c,m,wrap=loop)
    if cap and not loop:
        for j in (0,-1):
            cc=c if np.ndim(c)<2 or isinstance(c,str) else c[j]
            mm=m if np.ndim(m)<2 or isinstance(m,str) else m[j]
            uv=arr[j]
            tri=np.stack([np.full(n,n),np.arange(n),(np.arange(n)+1)%n],-1)
            if np.ndim(cc)==2:cc=np.vstack([cc,cc.mean(0)])
            s.add(np.vstack([uv,p[j]]),tri,cc,mm,np.tile(t[j]*(1 if j else -1),(n+1,1)),flip=(j==0))
def line(s,q,r,c,m='cloth',n=10,N=None,ref=None,aspect=1,loop=False,roll=0,stiff=False):
    q=V(q)
    if N is None:N=max(8,len(q)*4)
    p=polycurve(q,N,loop,stiff)
    if callable(r):r=r(np.linspace(0,1,N))
    elif np.ndim(r) and len(r)!=N:
        a=rails(q)
        if loop:a=np.r_[a,a[-1]+norms(q[-1]-q[0])];r=np.r_[r,r[0]]
        r=PchipInterpolator(a/a[-1],r)(np.linspace(0,1,N,endpoint=not loop))
    tube(s,p,r,c,m,n,ref,loop,aspect,roll)
    return p
def ring(s,o,v,r,w,c,m='metal',n=48,j=10,ref=None,r2=None):
    B=basis(v,ref)
    tube(s,oval(o,B[:,0]*r,B[:,2]*(r2 if r2 is not None else r),n),w,c,m,n=j,ref=v,loop=True)
def lathe(s,profile,c,m='cloth',o=(0,0,0),R=I,n=48,k=1,phase=0,cap=True,skip_end=False,fn=None):
    """(y, radiusX, [radiusZ, centerZ, centerX])"""
    rows=np.array([[v[0],v[1],v[2] if len(v)>2 else v[1],v[3] if len(v)>3 else 0,v[4] if len(v)>4 else 0] for v in profile])
    y,x,z,cz,cx=[r[:,None] for r in rows.T]
    t=np.arange(n)[None,:]*TAU/n+phase
    p=np.stack(np.broadcast_arrays(cx+x*signed(sin(t),k),y,cz+z*signed(cos(t),k)),-1)
    if fn is not None:p=fn(p,t)
    if callable(c):c=c(p,t)
    s.grid(p@V(R).T+V(o),c,m)
    if cap:
        for ix in (0,-1):
            if skip_end and ix:continue
            edge=p[ix];center=edge.mean(0)
            a=np.arange(n)
            tri=np.stack([np.full(n,n),a,(a+1)%n],-1)
            cc=c if isinstance(c,str) or np.ndim(c)<2 else c[ix]
            if np.ndim(cc)==2:cc=np.vstack([cc,cc.mean(0)])
            s.add(np.vstack([edge,center])@V(R).T+V(o),tri,cc,m,np.tile(V(R)[:,1]*(1 if ix else -1),(n+1,1)),flip=ix==0)
    return p@V(R).T+V(o)
def cyl(s,a,b,r,c,m='metal',bev=.13,n=32,r2=None,ref=None,aspect=1,k=1,phase=0):
    a,b=V(a),V(b);d=b-a;h=norms(d);R=basis(d,ref)
    if r2 is None:r2=r
    v=min(bev,h*.35,r*.45,r2*.45)
    sec=[(0,r-v),(v*.32,r-.24*v),(v,r),(h-v,r2),(h-.32*v,r2-.24*v),(h,r2-v)] if v>0 else [(0,r),(h,r2)]
    lathe(s,[(y,x,x*aspect) for y,x in sec],c,m,a,R,n,k,phase)
def disc(s,o,axis,r,h,c,m='metal',**kw):
    u=unit(axis)*h*.5
    cyl(s,V(o)-u,V(o)+u,r,c,m,**kw)
def rectpath(size,bev=.18,n=4):
    x,y=np.array(size)*.5;b=min(bev,x*.95,y*.95)
    a=np.linspace(0,pi/2,n)
    return np.concatenate([np.column_stack([np.cos(a+t)*b+u*(x-b),np.sin(a+t)*b+v*(y-b)]) for u,v,t in [(1,1,0),(-1,1,pi/2),(-1,-1,pi),(1,-1,pi*1.5)]])
def plaque(s,o,q,h,c,m='metal',R=I,bevel=.08):
    # Convex or star-shaped XY profile with softly rolled edge, thickness along local Z.
    q=V(q);a=q.mean(0)
    if ((q[:,0]-a[0])*np.roll(q[:,1]-a[1],-1)-(q[:,1]-a[1])*np.roll(q[:,0]-a[0],-1)).sum()<0:q=q[::-1]
    b=min(bevel,h*.43)
    t=1-b/max(.01,norms(q-a).min())
    x=np.array([t,1-(1-t)*.16,1,1,1-(1-t)*.16,t])[:,None,None]
    z=np.array([-h/2,-h/2+b*.27,-h/2+b,h/2-b,h/2-b*.27,h/2])[:,None]
    p=np.concatenate([a+(q[None]-a)*x,np.broadcast_to(z,(6,len(q)))[:,:,None]],2)@R.T+o
    s.grid(p,c,m)
    n=len(q);ix=np.arange(n)
    tri=np.column_stack([np.full(n,n),ix,(ix+1)%n])
    for j in [0,-1]:s.add(np.vstack([p[j],p[j].mean(0)]),tri,c,m,np.tile(R[:,2]*(1 if j else -1),(n+1,1)),flip=(j==0))
def box(s,o,size,c,m='metal',R=I,bev=.19):
    plaque(s,V(o),rectpath(size[:2],bev,4),size[2],c,m,R,bev*.64)
def frame(s,o,size,w,c,m='metal',R=I,bev=.54):
    q=rectpath(size,bev,7)
    p=np.column_stack([q,np.zeros(len(q))])@R.T+o
    tube(s,p,w,c,m,n=10,ref=R[:,2],loop=True)
def strip(s,p,width,c,m='leather',normal=Z,thick=.20,edge=None,stitch=None):
    p=V(p)
    w=V(width).reshape(-1,1)*.5
    x,t,z=curve_frame(p,normal)
    # Softly rounded rectangular band across local x.
    a=np.arange(20)*TAU/20
    q=p[:,None,:]+(x*w)[:,None,:]*signed(sin(a),.31)[None,:,None]+(z*thick)[:,None,:]*signed(cos(a),.31)[None,:,None]
    s.grid(q,c,m)
    for k in [-1,1]:
        if edge is not None:tube(s,p+k*x*w+z*thick*.64,min(.15,thick*.75),edge,'thread',7)
        if stitch is not None:stitches(s,p+k*x*(w-.23)+z*(thick+.025),stitch)
    tri=np.stack([np.zeros(18,int),np.arange(1,19),np.arange(2,20)],-1)
    for j in [0,-1]:s.add(q[j],tri,c,m,flip=j==0)
def stitches(s,q,c,step=.51,r=.041):
    length=rails(q)
    i=np.arange(.1,length[-1]-step*.62,step)
    if len(i)==0:return
    a=np.column_stack([np.interp(i,length,p) for p in V(q).T])
    b=np.column_stack([np.interp(i+step*.63,length,p) for p in V(q).T])
    v=unit(b-a);x=unit(np.cross(v,I[np.argmin(abs(v),axis=1)]));z=np.cross(x,v)
    p=np.stack([a+x*r,a+z*r,a-x*r,a-z*r,b+x*r,b+z*r,b-x*r,b-z*r],axis=1)
    normal=np.stack([x,z,-x,-z,x,z,-x,-z],axis=1)
    s.add(p,(tris(2,4)[None]+(8*np.arange(len(p)))[:,None,None]),c,'thread',normal,flip=True)
def bolt(s,o,v,r=.36,c='D8AC67',m='gold',n=12):
    o=V(o);v=unit(v)
    cyl(s,o-v*r*.18,o+v*r*.45,r,c,m,bev=r*.22,n=n)
def braid(s,p,r,c,m='rope',ref=None,pitch=None,n=8,ends=True,loop=False):
    p=V(p);d=rails(p);x,t,z=curve_frame(p,ref,loop)
    if pitch is None:pitch=5.2*r
    if loop:pitch=(d[-1]+norms(p[-1]-p[0]))/max(1,round((d[-1]+norms(p[-1]-p[0]))/pitch))
    tube(s,p,r*.62,shade(c,.73),m,n=n,ref=ref,loop=loop)
    for j in range(3):
        a=(TAU*(d/pitch+j/3))[:,None]
        tube(s,p+.49*r*(sin(a)*x+cos(a)*z),r*.54,shade(c,.89+.061*j),m,n,ref,loop)
def layered(s,p,axis,r,h,groups,ref=None):
    p=V(p);a=unit(axis)
    for y,size,depth,c,m in groups:
        disc(s,p+a*h*y,a,r*size,h*depth,c,m,ref=ref)
