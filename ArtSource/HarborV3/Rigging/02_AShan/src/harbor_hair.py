"""Hair masses, streaks, feathers and work goggles. All local measurements relative to chin."""
from harbor_faces import *
def lock(s,keys,r,c,normal=Z,aspect=.42,streak=2,glow=.18,N=30,n=11):
    p=polycurve(keys,N)
    length=rails(keys)
    if np.ndim(r) and len(r)==len(keys):r=PchipInterpolator(length/length[-1],r)(np.linspace(0,1,N))
    elif np.ndim(r):r=PchipInterpolator(np.linspace(0,1,len(r)),r)(np.linspace(0,1,N))
    else:r=r*(.02+.98*sm(np.linspace(0,1,N)*6)*sm(np.linspace(1,0,N)*4))
    tube(s,p,r,c,'hair',n,ref=normal,aspect=aspect)
    if streak:
        x,t,z=curve_frame(p,normal)
        for j,f in enumerate(np.linspace(-.48,.59,streak)):
            path=p+(x*f+z*aspect*(sqrt(1-f*f)-.031))*r[:,None]
            tube(s,path,.004+r*(.046 if j else .073),shade(c,1+glow*(1 if j%2==0 else -.97)),'hair',n=5,ref=normal,aspect=.65)
def scalp(s,face):
    i=face.i;cc=face.hair;w=face.w;gender=face.f
    phase={7:.29,8:.0,10:.01,11:.06}[i]
    center=V([0,12.0,-.773]);radii=V([7.906*w,10.87,10.43])
    end=unit([0,.51,-.87]) if gender else unit([0,.25,-.98])
    # Hairline follows the forehead and dips in front of the ears.
    def surface(t,u):
        a=t+.085*sin(2*t)+phase*(.6+.4*cos(t))
        y=10.29+5.19*cos(a)-.83*ga(sin(a),0,.33)*sat(cos(a)*3)-1.89*ga(abs(a),1.31,.145)+1.19*ga(abs(a),1.77,.25)
        if i==10:y+=.26*ga(a,0,.45)-.57
        x,back,fr=np.moveaxis(face.profile(y),-1,0)
        z=(fr+back)*.5+(fr-back)*.5*cos(a)
        p0=np.stack([x*sin(a),y,z],-1)
        v=unit((p0-center)/radii)
        f=np.arccos(np.clip(v@end,-.9999,.9999))
        q=(v*np.sin((1-u)*f)[...,None]+np.sin(u*f)[...,None]*end)/np.sin(f)[...,None]
        q=unit(q)
        amt=sm(u*5.5)[...,None]
        p=q*radii+center
        p=p+((p0-v*radii-center)*(1-amt))
        if gender:
            p+=q*(.16+.53*sin(pi*u)+.72*u)[...,None]
            p+=q*(.071*cos(34*t+u*3)*sin(pi*u)**.62)[...,None]
        else:p+=q*(.12+.36*sin(pi*u)+.21*u)[...,None]
        return p,q
    t=np.linspace(-pi,pi,158,endpoint=False)[None,:]
    u=np.linspace(0,.999,39)[:,None]
    p,q=surface(t,u)
    a=1+.057*cos(39*t+.3*sin(6*u))+.023*cos(64*t-1.9*u)
    s.grid(p,col(cc)*a[...,None],'hair')
    rng=np.random.default_rng(i*371)
    total=57 if gender else 16
    for j,t0 in enumerate(np.linspace(-pi,pi,total,endpoint=False)):
        u=np.linspace(.001,.965,25);t=t0+.035*sin(4*u+4*t0)+.023*sin(7*t0+3*u)
        p,q=surface(t,u)
        rr=(.045+.36*sm(u*6)*sm((1-u)*4))*rng.uniform(.8,1.25)
        if i==10:rr*=1.24
        tube(s,p+.028*q,rr,shade(cc,rng.uniform(.87,1.23)),'hair',n=7,ref=q,aspect=.63)
        if j%2==0:
            tube(s,p+q*(.033+.61*rr)[:,None],rr*.115,shade(cc,rng.uniform(1.1,1.57)),'hair',n=5,ref=q)
def ting_hair(s,face):
    c=face.hair;white='e1ebe4'
    scalp(s,face)
    # French roll and wrapped back bun
    ball(s,[0,17.8,-10.66],[6.28,5.9,5.26],shade(c,.81),'hair',R=rot(X,28),j=42,i=26)
    for a in np.linspace(0,TAU,25,endpoint=False):
        u=np.linspace(.0,pi,30)
        w=a+.67*u
        q=V([0,17.8,-10.66])+np.stack([6.17*sin(w)*sin(u),5.85*cos(w)*sin(u),5.32*cos(u)],-1)
        tube(s,q,.24+.39*sin(u),shade(c,1+.138*cos(3.4*a)),'hair',9,ref=unit(q-[0,17.8,-10.66]),aspect=.62)
    for k in (-1,1):
        # Dark side locks swept back from the temple.
        normal=[.76*k,.15,.72]
        for j in range(4):
            lock(s,[(k*(2.52+j*.21),20.6+.26*j,5.74-.4*j),(k*6.05,17.95+.22*j,6.39-.39*j),(k*(7.46+.25*j),13.67+.6*j,4.25-.47*j),
                    (k*(7.42+.16*j),10.49+.57*j,3.66-.47*j),(k*(6.74+.15*j),6.2+.8*j,3.37-.47*j),(k*(6.18+.45*j),3.65+.64*j,3.96-.53*j)],
                 [.31,1.28,1.05,1.02,.51,.038],shade(c,.9+.073*j),normal,.53,2,N=27)
        lock(s,[(k*4.74,19.56,4.66),(k*6.38,16.73,6.09),(k*7.23,13.78,4.62),(k*7.04,11,4.63),(k*6.61,8.55,4.66)],[.24,1.08,.91,.49,.037],shade(c,1.21),normal)
    # Dark part and a single broad silver lock split into fine parallel strands.
    for j in range(5):
        a=j*.56
        lock(s,[(2.13-a*.19,21.86,-1.8),(3.61-a*.11,21.74,3.95),(5.45-a*.12,19.45,6.77),(6.97-a*.14,16.45,6.35),(7.45-a*.1,12.46+a*.35,4.88)],[.32,1.02+a*.22,1.71,1.26,.046],shade(c,.92+.067*j),[.46,.25,1],.51,2)
    for j in range(7):
        a=(j-3)*.45
        lock(s,[(1.03+a*.5,22.12-a*.07,-2.51),(1.26+a*.83,22.942-a*.31,3.23),(.48+a*.89,20.39-a*.53,6.94),(-1.44+a*.83,17.75-a*.85,9.02),(-4.09+a*.46,15.32-a*.98,8.63),(-6.19+a*.18,13.48-a*.81,6.42),(-7.05+a*.21,9.78-a*.51,4.58)],
           [.07,.71,.76,.79,.66,.52,.023],shade(white,.823+.04*j),[0,.53,.866],.63,2,.082,N=35)
    # Flanking forelock and upturned fine hairs
    lock(s,[(2.36,21.89,4.46),(3.17,19.38,7.11),(1.05,16.12,9.54),(-1.86,13.97,9.73),(-3.64,12.62,8.24)],[.22,.93,.68,.36,.012],shade(c,1.08),Z,.55,2)
    lock(s,[(-.41,19.82,7.54),(-2.14,17.16,9.16),(-4.7,14.29,8.45),(-6.62,11.83,5.89),(-7.51,7.82,3.46)],[.02,.49,.36,.25,.018],white,Z,.51,1)
    v=unit([-1,-.19,-.03]);o=V((0,17.86,-12.49))
    cyl(s,o-v*9.18,o+v*9.42,.193,'d7a860','gold',r2=.272)
    cyl(s,o-v*10.62,o-v*9.04,.02,'eba754','gold',r2=.2)
    for k in (8.2,8.73,9.07):disc(s,o+v*k,v,.58,.25,'f3c877','gold')
    p=o+v*9.64
    ball(s,p,[.947,1.13,.91],'dfa84b','gold',j=24,i=14)
    ball(s,p+Z*.713,[.53,.66,.4],'5cc6b6','glass',j=20,i=12)
    for j in range(5):ring(s,p-Y*(1.16+.54*j),Z if j%2 else X,.381,.083,'e7b275','gold',n=14,j=6)
    ball(s,p-[0,4.8,0],[.96,1.59,.98],'7dd8bf','glass',j=24,i=18,warp=lambda a:a*[1,1,1]*np.stack([1-.24*a[:,:,1],np.ones(a.shape[:2]),1-.24*a[:,:,1]],-1))
    disc(s,p-Y*3.81,Y,.712,.33,'eab459','gold')

