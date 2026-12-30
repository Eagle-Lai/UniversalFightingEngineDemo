"""Character sculpture for the four human fighters. Neutral mouth, individual facial anatomy."""
from harbor_shapes import *
SKIN={6:'935c3e',7:'d99876',8:'b76948',9:'68539e',10:'834937',11:'c77c59'}
HAIR={7:'192b31',8:'e5e9ec',10:'211e28',11:'2d1c2c'}
class Face:
    def __init__(self,i):
        self.i=i;self.f=i in (7,11);self.m=not self.f
        self.lip=col({7:'ad4b47',8:'8a4237',10:'753632',11:'aa3932'}[i])
        self.skin=col(SKIN[i]);self.hair=col(HAIR[i])
        self.w={7:.968,8:1.014,10:1.063,11:1.033}[i]
        self.jaw={7:-.31,8:.36,10:.807,11:.074}[i]
        self.nose={7:.98,8:1.012,10:1.29,11:1.015}[i]
        self.eye={7:9.92,8:9.80,10:9.74,11:9.465}[i]
        self.eyeX={7:3.17,8:3.26,10:3.39,11:3.305}[i]
        self.mouth={7:3.53,8:3.64,10:3.66,11:3.62}[i]
        self.mw={7:2.46,8:2.39,10:2.78,11:2.685}[i]
        self.smile={7:-.05,8:.14,10:-.08,11:.265}[i]
        self.profile=PchipInterpolator(*self.setup())
    def setup(self):
        a=np.array([[0,.06,6.05,6.17],[.16,1.48,4.35,7.52],[.5,2.43,2.92,8.1],
            [1.02,3.36,1.58,8.32],[1.7,4.39,.04,8.31],[2.4,5.23,-1.25,8.23],
            [3.35,5.93,-3.45,8.26],[4.7,6.36,-5.18,8.31],[5.95,6.58,-6.65,8.23],
            [7.65,6.96,-8.28,8.31],[8.55,7.09,-9.06,8.3],[9.83,7.09,-9.77,8.19],
            [11.05,7.06,-10.07,8.52],[12.9,7.32,-10.26,8.69],[14.25,7.49,-10.08,8.53],
            [15.86,7.42,-9.54,8.09],[17.7,7.04,-8.63,7.22],[19.22,6.16,-7.36,6.18],
            [20.56,4.8,-5.84,4.91],[21.63,2.84,-3.75,2.57],[22.08,.86,-1.61,.35],[22.12,.045,-.65,-.55]])
        a[:,1]=self.w*a[:,1]+self.jaw*(ga(a[:,0],3.32,2.62)+.36*ga(a[:,0],1.45,1.3))*sm(a[:,0]/.85)
        a[:,3]+=self.m*(.32*ga(a[:,0],1.36,1.4)+.20*ga(a[:,0],11.1,1.2))
        if self.i==11:a[:,3]-=.29*ga(a[:,0],1.22,.91)
        if self.i==10:a[:,1]+=.14*ga(a[:,0],3.7,1.44)
        if self.i==8:a[:,1]-=.29*ga(a[:,0],4.4,1.93)
        return a[:,0],a[:,1:]
    def field(self,x,y):
        ax=abs(x);dx=ax-self.eyeX;ey=y-self.eye
        nx=ax/self.nose
        G=lambda x,w,y,d:exp(-(x/w)**2-(y/d)**2)
        # Malar, orbit, masseter, temples and glabella.
        h=(.34+.27*(self.i==11))*G(ax-3.94,2.13,y-8.04,1.59)+.16*G(ax-5.05,1.1,y-7.95,1.1)
        h-=.29*G(ax-4.19,1.26,y-5.79,1.33)+.16*G(ax-5.76,1.06,ey-1.65,1.78)
        h-=(.76+.15*self.m)*G(dx,1.98,ey,.987)
        h+=.21*G(dx,1.29,ey+.88,.45)
        h+=(.56+.25*self.m)*G(dx+.2,2.68,ey-1.26-.26*dx,.61)
        h+=.21*G(ax,.81,ey-1.32,1.21)
        # Nasal ridge, bulb, alae, columella, nasolabial fold and philtrum.
        h+=(1.37+self.m*.15)*G(nx,.81,y-8.09,2.18)
        h+=(1.34+.17*self.m)*G(nx,.99,y-6.74,.81)
        h+=.42*G(nx,.56,y-6.22,.47)
        h+=1.09*G(nx-1.16,.54,y-6.25,.626)
        h-=.21*G(nx-1.64,.23,y-6.25,.55)
        h-=.19*G(nx-1.03,.41,y-5.975,.15)
        h-=.16*G(ax-(1.72+(5.95-y)*.47),.33,y-5.02,1.05)
        h+=.12*G(ax-.32,.20,y-5.21,.64)-.07*G(ax,.21,y-5.23,.57)
        h+=.29*G(ax,2.83,y-4.85,1.6)
        sy=y-self.seam(x);f=sat(1-(ax/self.mw)**2)
        h+=.41*ga(sy,.235,.285)*f+.51*ga(sy,-.30,.37)*f
        h-=.225*ga(sy,0,.062)*f+.23*G(ax,1.67,sy+.974,.32)
        h-=.21*G(ax-self.mw,.26,sy,.29)
        h+=.345*G(ax,1.92,y-1.37,.73)
        return h
    def seam(self,x):
        u=abs(x)/self.mw
        return self.mouth+.085*ga(u,.29,.17)-.065*ga(u,.68,.22)+self.smile*u**2
    def z(self,x,y):
        w,b,f=np.moveaxis(self.profile(clip(y,0,22.12)),-1,0)
        xx=clip(x/w,-.99999,.99999)
        return (b+f)*.5+(f-b)*.5*sqrt(1-xx*xx)+self.field(x,y)*(1-xx**4)
    def paint(self,x,y):
        ax=abs(x);dx=ax-self.eyeX;ey=y-self.eye;nx=ax/self.nose
        G=lambda x,w,y,d:exp(-(x/w)**2-(y/d)**2)
        c=np.broadcast_to(self.skin,(*x.shape,3)).copy()
        def glaze(color,a):c[:]+= (col(color)-c)*sat(a)[...,None]
        blush=G(ax-4.2,1.96,y-7.38,1.32)+.63*G(nx,.99,y-6.44,1.53)
        glaze('b3413d' if self.f else '8f392b',(.31 if self.f else .17)*blush)
        shade=G(dx,2.16,ey-.43,1.05)
        glaze('491726' if self.f else '351723',(.44 if self.f else .32)*shade)
        glaze('7e3c39' if self.f else '481b17',.23*G(dx,1.57,ey+.82,.55))
        glaze('772c29' if self.f else '50261d',.28*G(nx-1.05,.98,y-6.05,.44)+.29*G(ax,1.51,y-5.8,.22))
        glaze('542326',.26*G(ax-1.6,.23,y-6.17,.57))
        glaze('36181a',.68*G(nx-1.01,.35,y-6.015,.132))
        glaze('614234',.18*G(ax-(1.76+(5.95-y)*.485),.31,y-5.22,1.09))
        glaze('fff0cd',.11*G(ax,1.04,y-7.55,1.98)+.07*G(dx,1.48,ey-1.33,.52))
        if self.i==10:
            h=sat(ga(y,1.1,1.8)+ga(ax,2.14,1.16)*ga(y,4.46,.45)+ga(ax,3.,.37)*ga(y,3.33,1.42))
            glaze('271d22',.60*h)
        if self.i==8:glaze('4f3632',.19*ga(y,1.8,2.35))
        c*=1-(.14*ga(ax,1.78,1.12)*ga(y,self.mouth-.88,.36)+.065*ga(ax,1.31,.42)*ga(y,5.18,.83))[...,None]
        u=ax/self.mw;d=y-self.seam(x)
        f=sat(1-u*u)**.77;up=(.465+.203*ga(u,.27,.17))*f;down=(.62+.046*self.m)*f
        if self.i==10:up*=1.19;down*=1.21
        if self.i==11:up*=1.08;down*=1.13
        glaze(self.lip,(.68 if self.m else .95)*sm((up-d+.025)/.11)*sm((down+d+.025)/.12)*sm((1-u)*12))
        glaze('481925' if self.f else '371e22',.44*ga(d,.12,.23)*f)
        glaze('ffbaa3',(.31 if self.f else .2)*ga(d,-.31,.13)*ga(u,.16,.39))
        glaze('321419',.77*ga(d,.009,.071)*sm((1.03-u)*11))
        glaze('431d1d',.39*ga(u,1,.092)*ga(d,.04,.187))
        return c
    def skull(self,s):
        y=np.r_[np.linspace(.001,2.65,13,endpoint=False),np.linspace(2.65,7.37,69,endpoint=False),
                np.linspace(7.37,12.62,39,endpoint=False),np.linspace(12.62,22.119,31)][:,None]
        a=np.r_[np.linspace(-pi,-1.32,25,endpoint=False),np.linspace(-1.32,1.32,136,endpoint=False),np.linspace(1.32,pi,25,endpoint=False)][None,:]
        w,b,f=np.moveaxis(self.profile(y),-1,0)
        x=w*sin(a);yy=np.broadcast_to(y,x.shape)
        z=(b+f)*.5+(f-b)*.5*cos(a)+self.field(x,y)*sat(cos(a)*7)*(1-sin(a)**4)
        c=self.skin+(self.paint(x,yy)-self.skin)*sm(cos(a)*2.7)[...,None]
        s.grid(np.stack([x,yy,z],-1),c,'skin')
        for k in [-1,1]:
            # Nostril shadows follow the actual nasal surface and taper at both ends.
            u=np.linspace(-1,1,19)
            x=k*(1.008+.398*u)*self.nose;y=6.014+.052*u+.087*(1-u*u)
            tube(s,np.column_stack([x,y,self.z(x,y)+.022]),.013+.096*(1-u*u),'482521','matte',7,ref=Z,aspect=.54)
            x=k*self.nose*(1.48+.174*np.cos(u*1.59));y=6.295+.42*u
            tube(s,np.column_stack([x,y,self.z(x,y)+.012]),.011+.016*(1-u*u),shade(self.skin,.66),'skin',6,ref=Z)
        u=np.linspace(-1,1,83);x=self.mw*u;y=self.seam(x)
        tube(s,np.column_stack([x,y,self.z(x,y)+.029]),.014+.037*(1-u*u),'3a191c','matte',7,ref=Z,aspect=.86)
        if self.i==7:ball(s,(4.94,8.49,self.z(4.94,8.49)),(.084,.074,.061),'653332','skin',j=10,i=6)
        if self.i==11:
            rng=np.random.default_rng(311)
            for k in [-1,1]:
                for _ in range(19):
                    x=k*rng.uniform(.7,5.58);y=rng.uniform(7.06,8.31);r=rng.uniform(.028,.071)
                    ball(s,[x,y,self.z(x,y)],[r,r*.94,.025],tint(self.skin,'61271c',rng.uniform(.15,.60)),'skin',j=6,i=4)
        for k in [-1,1]:
            self.eye_build(s,k)
            self.ear(s,k)
    def eye_build(self,s,k):
        w={7:1.59,8:1.47,10:1.60,11:1.654}[self.i]
        h={7:.881,8:.77,10:.911,11:1.048}[self.i]
        tilt={7:.256,8:.226,10:.072,11:.14}[self.i]
        def eye(u,v):
            x=k*(self.eyeX+w*u)
            f=np.maximum(.00001,1-u*u)**.785
            y=self.eye+.034+tilt*u+h*f*(v-.398+.057*u)
            z=self.z(x,y)+.077+.38*f*(.85+.15*sin(v*pi))
            return np.stack(np.broadcast_arrays(x,y,z),-1)
        u=np.linspace(-.999,.999,83)[None,:];v=np.linspace(0,1,27)[:,None]
        p=eye(u,v);x,y,z=np.moveaxis(p,-1,0)
        cc=np.broadcast_to(col('d8c6b6'),p.shape).copy()
        def glaze(c,a):cc[:]+=(col(c)-cc)*sat(a)[...,None]
        glaze('924745',.63*(abs(u)**5))
        dx=x-k*(self.eyeX-.07);dy=y-self.eye-.176
        rr=sqrt(dx**2+dy**2);t=np.arctan2(dy,dx)
        radius=.57 if self.m else .61
        iris=col({7:'45635b',8:'75401c',10:'744327',11:'95532e'}[self.i])
        annulus=.97+.14*cos(t*32)+.075*cos(t*57+rr*6)-.35*dy/.57
        glaze('241c20',sm((radius-rr+.014)/.054))
        glaze(iris*annulus[...,None],sm((radius-.058-rr)/.098))
        glaze('17141b',sm((radius*.605-rr)/.063))
        glaze('201224',.56*sm((v-.64)/.375))
        glaze('fffbf0',ga(dx,-.17,.112)*ga(dy,.168,.113)*1.49+.73*ga(dx,.18,.065)*ga(dy,-.17,.048))
        s.grid(p,cc,'iris',loop=False,flip=k<0)
        # Fleshy lid rims and upper socket fold.
        for upper in [True,False]:
            d=1 if upper else -1
            a=np.linspace(-.999,.999,49)
            f=np.maximum(.0001,1-a**2)**.66
            b=eye(a,float(upper));uu=np.linspace(0,1,8)[:,None]
            ex=np.broadcast_to(b[:,0],(8,len(a)));ey=b[:,1]+d*uu*(.064+f*(.479 if upper else .372))
            ez=self.z(ex,ey)+(b[:,2]-self.z(b[:,0],b[:,1]))*(1-sm(uu))+.067*sin(uu*pi)*f-.011*uu
            c=np.broadcast_to(self.skin,(*ex.shape,3)).copy()
            lid=col('82423c' if self.f else '602e27')
            c+=(lid-c)*((1-uu)*(.57 if upper else .31))[...,None]
            s.grid(np.stack([ex,ey,ez],-1),c,'skin',loop=False,flip=k*d<0)
            if upper:
                q=b+Z*.052
                if self.f:
                    q=np.vstack([q,q[-1]+[k*.25,.11,-.083],q[-1]+[k*.43,.28,-.16]])
                rr=.016+(.075 if self.f else .045)*sm((a+1)*3)*(.68+(a+1)*.45)
                if self.f:rr=np.r_[rr,.071,.009]
                tube(s,q,rr,'29191d' if self.f else '2b191a','matte',7,ref=Z)
                ax=b[:,0];ay=b[:,1]+.15+.335*f
                tube(s,np.column_stack([ax,ay,self.z(ax,ay)+.048]),.009+.034*f,shade(self.skin,.47),'skin',6,ref=Z)
                if self.f:
                    for angle in np.linspace(.44,.96,10):
                        p0=eye(angle,1)+Z*.061
                        line(s,[p0,p0+[k*.085,.063,.074],p0+[k*.194,.138,.078]],[.032,.023,.005],'241827','matte',n=5,N=6)
            else:
                tube(s,b+Z*.032,.009+.034*(a*.5+.5),'6d3430' if self.f else '552b22','skin',6,ref=Z)
        # Individual brows and hairs.
        q=np.linspace(0,1,45)
        x=k*(1.27+4.55*q)
        y=self.eye+(1.18 if self.f else 1.12)+(.96 if self.f else .737)*q+.15*sin(q*pi)-(.65 if self.f else .54)*sm((q-.62)/.38)
        if self.i==10:y-=.174+.071*sin(q*pi)
        if self.i==11:y+=.145+.28*sin(q*pi)
        if self.i==8:y+=.27*q-.33+.06*k
        r=(.025+(.211 if self.f else .365)*(1-q*.45))*sm((1.01-q)*6)*(.24+.76*sm((q+.015)*8.7))
        color={7:'352022',8:'241b20',10:'25181a',11:'3e1f22'}[self.i]
        z=self.z(x,y)
        tube(s,np.stack([x,y,z+.08],-1),r,color,'wool',10,ref=Z,aspect=.5)
        rng=np.random.default_rng(832+self.i)
        for j in range(14):
            a=rng.integers(0,38);b=min(45,a+rng.integers(4,10))
            xx=x[a:b];yy=y[a:b]+r[a:b]*np.linspace(rng.uniform(-1.05,-.07),rng.uniform(.03,1.15),b-a)
            line(s,np.stack([xx,yy,self.z(xx,yy)+.176],-1),[.023,.035,.007] if b-a==3 else np.linspace(.027,.006,b-a),shade(color,rng.uniform(.76,1.46)),'wool',n=5,N=b-a)
        if self.i==10 and k==-1:
            for dx in [0,.23]:
                xx=-(4.48+dx+np.linspace(-.24,.24,10));yy=self.eye+np.linspace(1.04,2.17,10)
                tube(s,np.stack([xx,yy,self.z(xx,yy)+.268],-1),.076,tint(self.skin,'f1c791',.25),'skin',7,ref=Z)
    def ear(self,s,k):
        x=k*(7.04*self.w);R=rot(Y,54*k)@rot(Z,-k*9)
        with local(s,(x,8.64,.215),R):
            ball(s,(0,0,0),(1.36,2.67,.844),tint(self.skin,'983e2c',.17),'skin')
            ball(s,(k*.17,.32,.51),(.833,1.86,.367),shade(self.skin,[.74,.61,.56]),'skin')
            line(s,[(k*-.64,1.05,.54),(-.68*k,1.83,.42),(.29*k,2.45,.36),(1.05*k,1.72,.4),(1.24*k,.25,.43),(.72*k,-1.45,.51),(.17*k,-2.14,.47)],[.115,.22,.226,.23,.207,.197,.104],self.skin,'skin',n=10)
            line(s,[(k*-.39,1.31,.71),(.46*k,1.28,.79),(.36*k,.54,.89),(-.07*k,-.17,.894),(.056*k,-1.43,.75)],[.08,.165,.17,.22,.105],self.skin,'skin')
            ball(s,(-.46*k,-.48,.78),(.37,.54,.19),self.skin,'skin',j=14,i=9)
            if self.f:
                ball(s,[.03,-1.983,.85],[.316,.316,.278],'efb763','gold',j=14,i=8)
                if self.i==7:
                    ring(s,[0,-2.66,.81],Z,.612,.107,'f5bd6d','gold',n=20,j=7)
                    ball(s,[0,-3.61,.84],[.33,.58,.31],'77cebc','glass',j=14,i=8)
            if self.i==10:
                for u in [0,.66]:ring(s,[.42*k,-1.69+u,.67],X,.509,.128,'d5aa66','gold',n=24,j=8)

