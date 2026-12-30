"""Neutral Y-up body dimensions, continuous tailored surfaces, gloves and footwear."""
from harbor_hair import *
KEYS=['06_LanShan','07_TingYu','08_ZhuOu','09_MoChao','10_ChiLun','11_ShuangPai']
CN=['缆山','听雨','逐鸥','墨潮','驰轮','双拍']
H=[204,172,176,182,186,168]
CAST=[['C97925','FFD27D','203C50','995831','EFD6AD','322D29'],
['166E68','8FD9C5','13414A','D79878','E9F8EF','273D40'],
['DF5729','FFAC3F','243852','B26142','F9FAF4','E6E8EB'],
['5A458B','38C9BF','2E3156','67549A','84E9E0','372853'],
['205399','FA9437','293745','794439','FFCE76','252337'],
['C4303B','11A6AD','F1E1BF','C27756','FFE1A5','271F32']]
TRIM='dba653';GOLD='e6b365';OLD='9d6c3b';DARK='20232e';SOLE='25232b';STEEL='a6b2b9'
# Base head, shoulder, elbow, wrist, hip, knee, ankle; body, arm and boot volume
DIMS={
 6:([0,164.9,5.5],[30.1,154.8,0],[47.2,121.8,-.8],[62.7,93.3,6.6],[13.1,103,0],[18.9,55.1,2.6],[22.6,11,0],1.59,1.68,1.32),
 7:([0,146.9,1.95],[17.1,136,.0],[30.1,109.9,-.43],[40.2,86.56,4.6],[9,89.6,0],[12.25,48.6,1.9],[14.2,8.8,0],.96,.90,.926),
 8:([0,149.7,2.55],[19.4,140.3,0],[35.1,113.4,-.16],[46,89.4,5.65],[9.23,90.7,0],[13.68,48.5,2.13],[16.6,9,0],1.07,1.015,1.003),
 9:([0,153.6,3.5],[21.3,142.5,0],[37.38,115.1,-.45],[47.65,89.8,5.69],[10.1,92.03,0],[14.3,49.8,2.19],[16.9,9,0],1.16,1.08,1.064),
 10:([0,157.34,2.56],[23,147.55,0],[40.6,119.8,-.28],[50.7,93.12,6.7],[10.6,94.1,0],[15.07,50.6,2.5],[17.6,10.1,0],1.19,1.27,1.12),
 11:([0,141.94,2.17],[17.91,132.4,0],[32.32,107.7,-.55],[44.95,86.21,5.7],[9.21,86.2,0],[13.45,46.2,2.28],[15.66,8.7,0],1,.98,.943)}
def segment(su):return [v+su for v in ('shoulder','elbow','wrist','hand','hip','knee','ankle','toe','sole')]
class Body:
    def __init__(self,i):
        self.i=i;self.f=i in (7,11);self.pal=CAST[i-6]
        self.H=H[i-6];self.key=KEYS[i-6];self.s=s=Scene(self.key)
        chin,A,B,C,D,E,F,self.q,self.a,self.b=DIMS[i]
        self.chin=V(chin);self.h=A[1];self.hip=D[1];self.knee=E[1]
        self.waist=self.hip+[11.5,9.07,8.75,10.26,9.57,9.6][i-6]
        self.skin=SKIN[i]
        self.pants=['203b52','18323f','283950','262b49','263649','ebd7ae'][i-6]
        self.coat=['bf732c','1c746c','e7edea','574388','2359a0','bc3037'][i-6]
        self.boot=['263441','203844','d85a29','272b43','2b3548','a52c36'][i-6]
        self.glove=['3a2b29','1d343b','253045','60488c','302c35','51242c'][i-6]
        s.marker('root',[0,0,0]);s.marker('pelvis',[0,self.hip,0]);s.marker('spine',[0,self.waist+4.67,.0])
        s.marker('chest',[0,self.h-11*self.q,.63]);s.marker('neck',[0,self.h+4.1*self.q,.85]);s.marker('head',self.chin+Y*4.12-Z*1.86)
        self.j=s.joints
        for k in (-1,1):
            a,b,c,d,e,f=[V(x)*[k,1,1] for x in [A,B,C,D,E,F]]
            r=unit(c-b)
            if i==9 and k>0:c=V([45.3,106.7,26.18]);r=unit([.26,.06,1])
            palm=c+7.2*self.hand_scale*r
            toe=f*[1,0,0]+V([k*1.56,3.28,17.9])*self.b
            sole=f*[1,0,0]
            for name,p in zip(segment(side(k)),[a,b,c,palm,d,e,f,toe,sole]):s.marker(name,p)
        self.profile=self.torso_profile()
    @property
    def hand_scale(self):return [1.39,.922,.999,1.035,1.105,.956][self.i-6]
    def torso_profile(self):
        # Fractions between hip socket and shoulder socket. The front of a garment lies on +Z.
        female=[[-.22,11.22,7.86,-.16],[-.13,16.16,10.23,-.64],[-.027,18.69,11.49,-.83],[.077,17.54,10.82,-.63],[.20,14.74,9.54,-.48],[.322,13.18,8.38,-.41],[.47,13.53,8.57,.08],[.59,15.46,9.26,.33],[.70,16.58,10.54,.43],[.785,17.54,10.19,.29],[.857,18.06,9.42,-.02],[.92,18.39,8.73,-.21],[.99,18.45,7.92,-.47],[1.059,15.83,6.53,-.66],[1.13,7.93,5.33,.19],[1.16,4.66,4.31,1.05]]
        male=[[-.19,10.76,7.71,-.29],[-.1,15.85,10.35,-.65],[.008,16.81,10.62,-.87],[.08,16.35,10.49,-.65],[.205,14.87,9.68,-.17],[.31,14.68,9.51,-.18],[.46,15.25,10.24,-.03],[.57,16.86,10.89,.03],[.72,18.95,11.61,.24],[.81,20.18,11.62,.23],[.91,20.43,10.78,-.23],[.985,20.47,9.35,-.62],[1.061,17.15,7.2,-.47],[1.12,9.4,6.02,.26],[1.158,5.7,4.91,.92]]
        rows=V(female if self.f else male)
        rows[:,0]=self.hip+(self.h-self.hip)*rows[:,0]
        rows[:,1:]*=self.q
        if self.i==6:
            rows[:,1]*=1.017;rows[:,2]*=1.14;rows[:,3]+=1.05
            rows[:,1:3]+=ga(rows[:,0],self.hip+14,18)[:,None]*2.12
        if self.i==9:rows[:,1:3]+=ga(rows[:,0],self.waist,9)[:,None]*1.27
        if self.i==11:rows[:,1]+=ga(rows[:,0],self.hip+5,8)*.82
        return PchipInterpolator(rows[:,0],rows[:,1:])
    def torso(self,a,y,extra=0,fold=1):
        a,y=np.broadcast_arrays(a,y); q=self.q;i=self.i
        f=(y-self.hip)/(self.h-self.hip)
        rx,rz,z=np.moveaxis(self.profile(y),-1,0)
        x=sin(a)*rx
        front=sat(cos(a))**1.65
        peak=abs(x/q)
        dr=(.36*cos(16*f+3*cos(a*2))+.18*cos(39*f+4*cos(a*3)))*ga(f,.397,.216)
        dr+=.28*sin(a*12+6*f)*ga(f,.25,.145)+.22*sin(32*f-2.6*cos(a*3))*ga(f,.883,.13)
        dr+=.12*sin(21*a+3.2*f)*ga(f,.42,.31)
        dr*=q*fold
        if self.f:
            bust=(2.69*ga(peak,6.57,5.46)+.75)*ga(f,.72,.122)
            bust-=.54*ga(peak,6.9,5.92)*ga(f,.573,.067)
            bust+=.61*ga(f,.89,.13)*ga(peak,3.36,5.22)
        else:
            bust=(1.66*ga(peak,7.73,6.74)+.44)*ga(f,.79,.129)
            bust+=.23*ga(f,.52,.23)*sin(f*42)*ga(peak,4.9,4.13)
            bust-=.43*ga(f,.637,.037)*ga(peak,7.4,7.2)
        z=z+(rz+extra+dr)*cos(a)+front*bust*q
        x=x+sin(a)*(extra+dr)
        return np.stack([x,y,z],-1)
    def front(self,x,y,extra=0,k=1):
        x,y=np.broadcast_arrays(x,y);rad=self.profile(y)[...,0]
        a=np.arcsin(clip(x/rad,-.996,.996))
        if k<0:a=pi-a
        p=self.torso(a,y,extra)
        return p
    def torso_weights(self,p):
        y=p[:,1]
        a=sm((y-self.waist+4*self.q)/(13*self.q));b=sm((y-self.waist-10*self.q)/(14*self.q))
        return {'pelvis':1-a,'spine':a*(1-b),'chest':a*b}
    def base(self):
        s=self.s;i=self.i;q=self.q
        s.use(self.torso_weights,'pants_seat')
        a=np.arange(88)[None,:]*TAU/88
        y=np.linspace(self.profile.x[0],self.waist+.3,26)[:,None]
        p=self.torso(a,y,-.09)
        p[:,:,1]+=np.cos(a)**2*sm((self.hip-y)/9)*1.18
        s.grid(p,self.pants,'canvas')
        s.use(self.torso_weights,'jacket')
        y=np.linspace(self.waist-.9,self.profile.x[-1],77)[:,None]
        p=self.torso(a,y)
        val=(.966+.045*cos(a*8+1.7*y/self.h)+.025*sin(y*1.31+cos(a)*5)*ga(y,self.waist+6,8))
        s.grid(p,val[...,None]*col(self.coat),'canvas' if i in (6,8,10) else 'cloth')
        # Layered neck with oblique sternomastoid muscles.
        s.use(weightseg('chest','neck',s.joints['chest'],s.joints['neck'],.63,1.05),'neck')
        v=self.h
        r=[9.55,5.07,5.77,7.66,6.74,5.18][i-6]
        p=[[v-1.8,1.66*r,1.31*r,-.68],[v+2,1.56*r,1.17*r,-.56],[v+5.7,1.15*r,1.04*r,.0],[self.chin[1]-.68,r,.98*r,.46],[self.chin[1]+3,1.011*r,1.09*r,.87],[self.chin[1]+8,1.05*r,1.14*r,1.03]]
        lathe(s,p,self.skin,'skin',n=52)
        for k in [-1,1]:
            ball(s,[k*r*.63,self.chin[1]-.84,r*.59+.89],[.216*r,.766*r,.193*r],shade(self.skin,.99),'skin',R=rot(Z,-18*k))
    def belt(self,y,h,c,trim=None,m='leather',plus=.67,name='belt'):
        s=self.s;s.use(self.torso_weights,name)
        t=TAU*np.arange(76)[None,:]/76
        a,b=y-h*.5,y+h*.5
        yy=np.array([a,a+.087,a+.25,b-.25,b-.087,b])[:,None]
        ex=plus- np.array([.19,.076,0,0,.076,.19])[:,None]
        p=self.torso(t,yy,ex)
        s.grid(p,c,m)
        if trim:
            for j in [1,-2]:tube(s,p[j],.112,trim,'thread',8,ref=Y,loop=True)
    def beltplate(self,y,w,h,c,trim=GOLD,x=0):
        s=self.s;s.use('pelvis','buckle')
        z=self.front(x,y,1.29)[2];o=V([x,y,z])
        box(s,o,(w,h,.96),c,'leather',bev=.43)
        frame(s,o+.51*Z,(w-.47,h-.48),.212,trim,bev=.53)
        return o+.601*Z
    def leg(self,k):
        s=self.s;i=self.i;su=side(k)
        D,E,F=[self.j[a+su] for a in ('hip','knee','ankle')]
        q=self.q;b=self.b
        K=E[1];H=D[1];L=H-K
        order=V([[-.98,4.39,4.39],[-.68,5.64,6.36],[-.38,6.73,7.18],[-.20,6.55,7.06],[-.068,6.01,6.3],
              [.025,6.31,6.64],[.122,6.68,7.39],[.262,7.06,8.1],[.467,8.34,9.23],[.726,9.37,10.47],[.90,9.72,10.82],[.991,9.33,10.33],[1.08,8.71,9.68],[1.16,6.54,7.72],[1.23,3.18,4.44]])
        order[:,1:]*=q
        if i==6:order[:,1:]*=V([.904,1.019])
        if i==7:order[:,1:]*=V([.989,.988])
        if i==11:
            order[4:13,1:]+=V([[.27,.25],[.7,.8],[2.44,2.16],[4.07,3.88],[4.12,4.52],[3.68,3.42],[2.49,1.98],[.96,.91],[.12,.27]])
        if i in (8,9,10,6):
            order[2:11,1:]+=ga(order[2:11,0],.38,.48)[:,None]*(.91 if i!=10 else 1.35)
        t=np.linspace((F[1]-K)/L,1.222,101)[:,None];a=np.arange(56)[None,:]*TAU/56
        rx,rz=np.moveaxis(PchipInterpolator(order[:,0],order[:,1:])(t),-1,0)
        x=np.where(t>=0,E[0]+(D[0]-E[0])*t,E[0]+(E[0]-F[0])*t*L/(K-F[1]))
        y=K+t*L
        z=np.where(t>0,E[2]*(1-t)-.78*ga(t,.81,.21),E[2]*(1+t*L/(K-F[1]))-2.28*ga(t,-.38,.22))
        fold=(.27*sin(50*t+2.76*cos(a*2)+k*.58)+.32*sin(27*t+sin(a*3)+1.81*cos(a)))
        fold*=ga(t,.08,.315)+.59*ga(t,.79,.156)
        fold+=.24*sin(10*a+4*t)*ga(t,.71,.49)+.17*cos(15*a-1.4*t)*ga(t,.31,.52)
        fold*=q*(.34 if i==7 else 1.14)
        if i!=7:
            fold=.16*q*sin(13*a+2.68*t)*ga(t,.69,.45)
            fold+=q*(.441*sin(31*t+3.41*sin(a-1.95*t*k))+.374*sin(56*t+2.63*cos(2*a+7*t)))*ga(t,.19,.193)
            fold+=q*.51*sin(39*t-3.29*cos(2*a+3*t*k))*ga(t,.764,.107)
            fold+=q*.45*sin(4.6*a-7*t)*ga(t,.423,.35)
            fold+=q*.24*cos(14*a+4.85*t)*ga(t,.65,.224)
            fold+=q*.323*sin(42*t-1.71*k*cos(3*a))*ga(t,-.42,.151)
        if i==11:
            x=x+2.72*k*ga(t,.48,.386)
            fold+=(1.02*sin(9*a+2.4*t)+.35*cos(a*18+6*t))*(ga(t,.215,.184)+.69*ga(t,.851,.275))
        rr=rx+fold;zz=rz+fold
        if i!=7:
            pull=1-.134*ga(t,.087,.191);rr*=pull;zz*=pull
        tuck=1-.146*(1-sm((t+.4)/.261));rr=rr*tuck;zz=zz*tuck
        A=x+rr*sin(a);B=np.broadcast_to(y,A.shape)
        C=z+zz*cos(a)+.46*q*ga(t,.07,.16)*sat(cos(a))**4
        p=np.stack([A,B,C],-1)
        def weights(p):
            t=(p[:,1]-K)/L
            hi=sm((t-.791)/.38);lo=1-sm((t+.169)/.347)
            return {'hip'+su:1-hi-lo,'knee'+su:lo,'pelvis':hi}
        s.use(weights,'trousers'+su)
        dye=(.985+.051*sin(14*a+1.85*t)+.065*fold/q) if i==7 else (.977+.015*sin(17*a+3.15*t)+.072*fold/q)
        s.grid(p,dye[...,None]*col(self.pants),'silk' if i==11 else 'canvas')
        # One folded outside seam and a small flat-felled inner seam.
        outer=14 if k==1 else 42
        sel=(y.ravel()>K+2.88)&(y.ravel()<self.waist-4.36)
        if i!=11:
            tube(s,p[sel,outer],.183*q,shade(self.pants,.61),'leather',n=7,ref=Z)
            tube(s,p[sel,outer-k],.114*q,shade(self.pants,1.31),'thread',n=7,ref=Z)
        else:
            for j in [outer-2*k,outer,outer+2*k]:
                tube(s,p[sel,j],.10 if j!=outer else .29,'b87c39' if j!=outer else 'aa3136','silk',n=8,ref=Z)
        self.shoe(k,p)
    def shoe(self,k,p):
        s=self.s;i=self.i;su=side(k);b=self.b;F=self.j['ankle'+su];E=self.j['knee'+su];K=E[1]
        v=F*[1,0,1];r=rot(Y,k*6)
        c=self.boot;t=shade(c,.72)
        highlight=[GOLD,'82cabc','faae4d','6ad8cd','ff9130','f3c985'][i-6]
        mat='leather' if i not in [6,8] else 'rubber'
        s.use('ankle'+su,'boot'+su)
        with local(s,v,r):
            def foot(sec,dye,mat,k=.723):
                lathe(s,[np.array(row)*b for row in sec],dye,mat,n=48,k=k)
            # Profile rises at toe and wraps around the ankle with a raised heel counter.
            foot([(0,5.71,13.46,5.55),(.28,5.99,13.86,5.55),(1.4,6.18,13.94,5.55),(1.89,6.14,13.92,5.55),(2.53,5.98,13.81,5.55)],SOLE,'rubber')
            foot([(2.16,6.17,13.95,5.55),(2.49,6.21,13.98,5.55),(2.92,6.13,13.91,5.55),(3.13,6.07,13.88,5.55)],shade(highlight,.86) if i in (7,8,10,11) else '906036','rubber')
            foot([(2.89,5.91,13.82,5.55),(3.53,5.99,13.84,5.55),(4.63,5.96,13.59,5.39),(5.56,5.82,12.91,4.97),(6.25,5.64,11.83,4.28),(7.08,5.39,10.43,3.26),
                   (8.13,5.21,9.07,2.41),(9.98,5.22,7.18,.83),(11.16,5.35,6.66,.39),(14.21,5.52,6.56,.11),(16,5.71,6.73,.23)],c,mat)
            # Stitched toecap
            a=np.linspace(-1.23,1.23,36)
            def toeedge(y,xx,zz,z0):
                return np.stack([xx*b*signed(sin(a),.725),np.full_like(a,b*y),b*z0+b*zz*signed(cos(a),.725)],-1)
            patch=V([toeedge(*v) for v in [(3.1,6.01,14,5.64),(4.29,6.06,13.76,5.55),(5.51,5.98,13.21,5.03),(6.13,5.79,12.31,4.42),(6.64,5.62,11.62,4.13)]])
            s.grid(patch,shade(c,.57) if i!=10 else '273044',mat,loop=False)
            tube(s,patch[-1],.129*b,highlight,'thread',n=7)
            for z in [-5,-2,1,4,7,10,13,16]:
                for sign in [-1,1]:
                    x=5.98*(max(.02,1-(abs(z-5.45)/13.9)**2.78))**.36
                    box(s,V([sign*x,.79,z])*b,V([.388,1.03,1.38])*b,'302d33','rubber',bev=.11)
            p1=V([[-2.48,6.55,14.54],[-2.49,7.03,12.82],[-2.46,7.85,11.04],[-2.46,9.11,9.29],[-2.39,10.65,7.83],[-2.39,12.13,6.94]])*b
            for sign in (-1,1):
                for j,q in enumerate(p1):
                    o=q*[sign,1,1]+Z*.31
                    if i not in (6,7):ring(s,o,[0,.83,.56],.306*b,.091*b,OLD if i!=8 else STEEL,'metal',n=10,j=6)
            if i in (6,7):
                for j in [1,4]:
                    a=p1[j]
                    box(s,a*[0,1,1]+[0,.28,.24],[7.96*b,1.96*b,.57],t,mat,R=rot(X,-52 if j==1 else -38),bev=.31)
                    box(s,a*[-1.21,1,1]+[0,.62,.53],[1.77*b,1.71*b,.58],GOLD,'gold',R=rot(X,-52 if j==1 else -38),bev=.22)
            else:
                for j in range(5):
                    for sign in (-1,1):
                        a=p1[j]*[sign,1,1]+Z*.33;d=p1[j+1]*[-sign,1,1]+Z*.33
                        line(s,[a,(a+d)/2+[0,.53+.08*sign,.57],d],.144*b,highlight if i!=10 else 'd27227','rope',n=7,N=8)
        self.shin(k)
    def shin(self,k):
        s=self.s;i=self.i;su=side(k);b=self.b;F=self.j['ankle'+su];E=self.j['knee'+su];K=E[1]
        c=self.boot;hi=[GOLD,'90d9c5','ffc460','71ccc1','f59837','f1ce88'][i-6]
        c1=[SOLE,'1c5658','a6452c','3c3561','173669','742837'][i-6]
        long=[.68,.83,.742,.89,.79,.823][i-6]
        s.use(weightseg('knee'+su,'ankle'+su,E,F,.75,1.08),'gaiter'+su)
        a=np.arange(48)[None,:]*TAU/48
        u=np.linspace(0,1,39)[:,None]
        b0=F[1]+1.39*b;top=F[1]+long*(K-F[1])
        y=b0+(top-b0)*u;v=(y-F[1])/(K-F[1])
        x=F[0]+v*(E[0]-F[0]);z=v*E[2]-1.29*b*ga(u,.71,.247)
        rx=b*(5.52+1.57*u+1.29*ga(u,.78,.286)+.49*ga(u,.126,.116))
        rz=b*(6.36+.94*u+1.26*ga(u,.68,.28)+.71*ga(u,.088,.196))
        fold=(.31*cos(28*u+1.3*cos(a*2))+.22*sin(32*u-2.1*cos(a)))*ga(u,.28,.23)
        P=np.stack(np.broadcast_arrays(x+(rx+fold)*sin(a),y,z+(rz+fold)*cos(a)),-1)
        s.grid(P,c,'leather')
        for j in [5,35,38]:
            tube(s,P[j],(.38 if j>30 else .51)*b,hi if j==38 else c1,'leather',9,ref=Y,loop=True)
        # Tailored curved front panel
        xx=np.linspace(-1,1,17)[None,:];tt=np.linspace(.18,.965,24)[:,None]
        ang=xx*(.58+.21*tt)
        j=tt*(len(P)-1)
        def ip(val):return np.interp(tt[:,0],u.ravel(),val.ravel())[:,None]
        Q=np.stack(np.broadcast_arrays(ip(x)+(ip(rx)+.49)*sin(ang),ip(y)+b*(1.25*tt-1.6)*(1-xx**2),ip(z)+(ip(rz)+.51)*cos(ang)),-1)
        s.grid(Q,c1,'leather' if i!=10 else 'paint',loop=False)
        for d in [0,-1]:tube(s,Q[:,d],.126*b,hi if i!=6 else 'bd8a42','thread',n=7,ref=Z)
        if i==7:
            for d in [6,10]:tube(s,Q[:,d]+.02*Z,.076*b,'7cbfba','thread',n=7,ref=Z)
        if i==10:
            for d in [-1,1]:tube(s,Q[:,8+d],.225*b,hi,'paint',n=7,ref=Z)
        for j in ([7,14,20] if i!=7 else [4,19]):
            if i in (6,8,11):
                path=Q[j].copy()+.21*Z;path[:,1]+=(np.linspace(-1,1,len(path))*k*1.51*(-1 if j==14 else 1))
                strip(s,path,1.22*b if i!=11 else 1.86*b,shade(hi,.78) if i==6 else c,'leather',Z,.166,edge=hi)
                if i!=11:bolt(s,path[3 if k<0 else -4]+.23*Z,Z,.295*b,GOLD)
            elif i in (7,9):tube(s,Q[j]+.074*Z,.164*b,hi,'silk',n=7,ref=Z)
        if i!=7:self.kneepad(k)
    def kneepad(self,k):
        s=self.s;i=self.i;su=side(k);q=self.q
        c=[ '79462d','195558','e7eeeb','473970','23477c','982636'][i-6];hi=['d8a454','96d5b8','ec8b38','81d2c8','fc9128','ffc76c'][i-6]
        E=self.j['knee'+su]
        s.use('knee'+su,'knee_guard'+su)
        o=E+[0,0,7.19*q]
        disc(s,E+Y*(.52*q),Y,7.062*q,6.53*q,shade(c,.56),'leather',aspect=1.088,n=40,bev=.46)
        with local(s,o,rot(Y,4*k)):
            ball(s,[0,.49,0],[6.89*q,7.62*q,2.31*q],shade(c,.67),'rubber',k=.74)
            a=np.linspace(-1,1,25)[None,:];u=np.linspace(-1,1,15)[:,None]
            P=np.stack(np.broadcast_arrays(q*5.98*a*(1-.156*(u-.18)**2),q*(6.98*u+(1-a*a)*.96),q*(2.92-2.13*a*a-1.44*u*u)),-1)
            s.grid(P,c,'paint' if i in (8,10) else 'leather',loop=False)
            for ix in (0,-1):tube(s,P[ix],.177*q,hi,'leather',7,ref=Z)
            for j in (7,10):
                tube(s,P[j,6:-6]+.116*q*Z,.206*q,hi,'paint',n=7,ref=Z)
            for a in [-1,1]:
                for d in (-1,1):bolt(s,[a*4.36*q,(.56+3.56*d)*q,1.41*q],Z,.323*q,hi)
    def arm(self,k):
        s=self.s;i=self.i;su=side(k);a=self.a
        A,B,C,P=[self.j[g+su] for g in ('shoulder','elbow','wrist','hand')]
        ab=norms(B-A);bc=norms(C-B)
        # continuous shoulder cap, deltoid, upper arm, fold and forearm
        t=np.linspace(-.241,1.032,56)
        if i==9 and k>0:t=np.linspace(-.24,1.0,56)
        def place(t):
            c=np.where(t[:,None]<1,A+(B-A)*t[:,None],B+(C-B)*(t[:,None]-1))
            return c
        sh=V([[-.242,.44],[-.20,4.02],[-.128,6.2],[.003,7.35],[.137,7.55],[.258,6.71],[.363,6.26],[.47,6.27],[.578,6.16],[.74,5.4],[.83,4.83],[.94,4.63],[1,4.72],[1.1,4.92],[1.198,5.47],[1.33,5.66],[1.64,4.52],[1.85,3.48],[2.08,3.315]])
        if i in (6,8,10):sh[:,1]+=ga(sh[:,0],.52,.22)*.568
        if self.f:sh[:,1]*=.933
        top=PchipInterpolator(sh[:,0],sh[:,1])
        color=self.skin if i in (6,10,11) else self.coat if i in (8,9) else '144749'
        family='skin' if i in (6,10,11) else 'cloth'
        def upper_weights(p):
            v=unit(B-A)
            t=((p-A)@v)/ab
            b=sm((t-.817)/.349)
            c=.59*(1-sm((t+.19)/.429))*sm((k*A[0]+2.35-k*p[:,0])/(6.11*a))
            return {'shoulder'+su:1-b-c,'elbow'+su:b,'chest':c}
        s.use(upper_weights,'upper_arm'+su)
        t=np.linspace(-.241,1.108,45);p=place(t);t=t[:,None];u=TAU*np.arange(40)[None,:]/40
        W=basis(B-A)
        r=a*top(t)
        d=r*(1-.13*ga(t,.69,.31));h=r*(1+.074*ga(t,.56,.236))
        y=sin(u)*d;z=cos(u)*h
        z+=a*.52*ga(t,.602,.19)*sat(cos(u))**3
        z-=a*.51*ga(t,.41,.19)*sat(-cos(u))**3
        y-=k*a*.52*ga(t,.19,.19)
        if family=='cloth':
            fw=.25*a*(sin(46*t+1.73*cos(u*2))+.63*cos(28*t+3.9*sin(u)))*(.29+ga(t,.89,.186))
            y+=sin(u)*fw;z+=cos(u)*fw
        arm=p[:,None]+y[...,None]*W[:,0]+z[...,None]*W[:,2]
        if i==7:s.grid(arm,color,family)
        # cover shoulder ends and bend
        if i==7:ball(s,p[2],[4.2*a,1.92*a,4.4*a],color,family,R=W,j=22,i=10)
        s.use('elbow'+su,'elbow_joint'+su)
        if i==7:ball(s,B,[4.61*a,4.71*a,4.69*a],color,family,j=24,i=15)
        def wrist_weights(p):
            t=((p-B)@unit(C-B))/bc
            z=sm((t-.87)/.25)
            return {'elbow'+su:1-z,'wrist'+su:z}
        s.use(wrist_weights,'forearm'+su)
        W=basis(C-B)
        t=np.linspace(0,1.038,31)[:,None];p=B+t*(C-B)
        r=top(t+1)*a
        ar=p[:,None,:]+(sin(u)*r*.946)[...,None]*W[:,0]+(cos(u)*r)[...,None]*W[:,2]
        if i==7:s.grid(ar,color,family)
        else:
            # Continuous developed arm surface with a soft, slightly flexed elbow.
            tt=np.linspace(-.241,2.041,78)
            pp=place(tt)
            D=sm((tt-.81)/.38)[:,None]
            pp+=np.minimum(D,1-D)*.057*(A-2*B+C)
            xx,_,zz=curve_frame(pp,Z if not(i==9 and k>0) else unit([-.25,0,.96]))
            amt=tt[:,None]
            radius=top(amt)*a*(1-.327*sm((amt-1.933)/.092))
            rx=radius*(1-.114*ga(amt,.66,.29))
            rz=radius*(1+.076*ga(amt,.495,.236))
            shift=-k*a*.5*ga(amt,.19,.19)
            bulge=a*.568*ga(amt,.607,.195)*sat(cos(u))**3-a*.544*ga(amt,.408,.202)*sat(-cos(u))**3
            fold=a*.19*(sin(45*amt+cos(u*2))+.58*sin(22*amt-2.53*sin(u)))*(.26+ga(amt,.897,.173)) if family=='cloth' else 0
            pp=pp[:,None]+xx[:,None]*((rx+fold)*sin(u)+shift)[...,None]+zz[:,None]*((rz+fold)*cos(u)+bulge)[...,None]
            def smootharm(p):
                M=lambda x:np.repeat(x,pp.shape[1])
                d=M(sm((tt-.832)/.336))
                w=M(sm((tt-1.856)/.22))
                q=M(.52*(1-sm((tt+.19)/.38)))*sm((k*A[0]+2.35-k*p[:,0])/(6.11*a))
                return {'shoulder'+su:1-d-q,'chest':q,'elbow'+su:d-w,'wrist'+su:w}
            s.use(smootharm,'arm'+su)
            s.grid(pp,color,family)
            s.use('shoulder'+su,'shoulder_cap'+su)
            cap=pp[0];nn=len(cap);cc=cap.mean(0)-unit(B-A)*.027
            s.add(np.vstack([cap,cc]),np.column_stack([np.full(nn,nn),np.arange(nn),(np.arange(nn)+1)%nn]),color,family,flip=True)
        if i in (7,8,9,10,11):self.bracer(k)
        if i in (8,9):
            s.use('shoulder'+su,'sleeve_edge'+su)
            for f,h,c in [(.524,4.54,shade(color,.78)),(.546,1.647,self.pal[0] if i==8 else self.pal[1]),(.617,.61,shade(color,.83))]:
                disc(s,mix(A,B,f),B-A,a*top(f)*(1.083 if f==.546 else 1.03),h,c,'cloth',aspect=1.187,bev=.21)
        self.hand(k)
    def bracer(self,k):
        s=self.s;i=self.i;su=side(k);a=self.a
        B,C=[self.j[g+su] for g in ('elbow','wrist')]
        W=basis(C-B);L=norms(C-B)
        c=['42363a','164746','cb502b','443971','193e77','862732'][i-6]
        trim=[GOLD,'92d9c6','ffc268','6bdbcc','ff993d','f5ce89'][i-6]
        s.use('elbow'+su,'bracer'+su)
        with local(s,B,W):
            ss=[[.146,5.48],[.17,5.75],[.275,6.11],[.344,6.114],[.48,5.77],[.72,4.78],[.924,4.09],[.991,4.051]]
            if i==11:ss[0][0]=.25;ss[1][0]=.261
            lathe(s,[(y*L,r*a,r*a*1.049) for y,r in ss],c,'leather',n=36)
            for y,h,r in [(.232,1.21,(6.231 if i!=7 else 5.97)),(.836,1.551,4.786),(.942,.897,4.346)]:
                disc(s,[0,y*L,0],Y,r*a,h*a,trim if i!=11 or y!=.232 else c,'leather' if i!=7 else 'paint',aspect=1.064,n=32)
            if i==7:
                for j in [0,1]:
                    t=np.linspace(0,1,16)[:,None]
                    u=np.linspace(-1,1,19)[None,:]*1.16
                    y=.207+t*.313+j*.269
                    radius=(6.39-.64*t-.88*j+.267*sin(t*pi))*a
                    Q=np.stack(np.broadcast_arrays(radius*sin(u),L*y+1.62*cos(u*1.67),radius*cos(u)*1.068+.41),-1)
                    s.grid(Q,'40968b' if j==0 else '64b5a3','lacquer',loop=False)
                    for l in (0,-1):tube(s,Q[l],.17,'c6e4c4','metal',n=7)
                    for l in (0,-1):tube(s,Q[:,l],.147,'296d66','metal',n=7)
                    bolt(s,Q[9,9],Z,.487,GOLD)
            elif i in (8,9,10):
                for y,r in [(.43,6.247),(.615,5.528)]:
                    disc(s,[0,y*L,0],Y,r*a,a*1.674,shade(c,.56),'leather',n=30,aspect=1.09)
                    box(s,[0,L*y,r*a*1.068],(4.2*a,a*1.384,.771),trim,'paint',bev=.22)
            else:
                for y,r in [(.42,6.321),(.58,5.719),(.699,5.41)]:
                    disc(s,[0,y*L,0],Y,r*a,1.42*a,'e7cfab' if k<0 else '459ca2','silk',n=32,aspect=1.069)
    def hand(self,k):
        s=self.s;su=side(k);i=self.i
        A,B,P=[self.j[x+su] for x in ('elbow','wrist','hand')]
        hold=i==7 and k==1;carry=i==9 and k==1;relax=i not in (6,10)
        v=unit(P-B)
        ref=Y if carry else (V([-.46,-.09,1.]) if hold else V([-k*.9,-.19,.52]))
        W=basis(v,ref)
        q=self.hand_scale
        s.use('wrist'+su,'glove'+su)
        glove=self.glove;skin=self.skin
        fully=i in (6,7,9)
        with local(s,B,W):
            # Thenar and hypothenar are shaped separately, distal ends give way to four fingers.
            yy=V([[-2.52,2.61,2.96],[-.86,3.14,3.06],[.72,3.24,2.755],[2.79,3.91,2.478],[5.27,4.18,2.241],[7.33,4.21,1.961],[8.26,3.896,1.57],[9.17,2.76,.84],[9.36,1.65,.45]])
            lathe(s,yy*q,glove,'leather' if i!=9 else 'wet',n=32,k=.875)
            disc(s,[0,.37*q,0],Y,3.53*q,1.53*q,shade(glove,.79),'leather',aspect=.926)
            thumb=-k
            ball(s,V([thumb*2.37,3.253,1.508])*q,V([1.847,3.38,1.58])*q,glove,'leather',R=rot(Z,-thumb*24),j=18,i=12)
            if i in (6,8,10,11):
                box(s,V([0,4.43,-2.147])*q,V([5.63,3.345,.555])*q,shade(glove,1.45),'leather',bev=.46)
                for a in [-1,0,1]:
                    box(s,V([a*1.59,4.56,-2.473])*q,V([.631,1.957,.284])*q,self.pal[1] if i!=11 else GOLD,'metal',bev=.106)
            for j in range(4):
                x=thumb*(3.04-j*2.04);L=[7.38,8.31,7.76,6.345][j];y0=[7.69,8.05,7.82,7.183][j]
                r=[.973,1.012,.963,.874][j]
                if hold or not relax:
                    pts=[[x,y0-1.12,.03],[x,y0+.93,.21],[x*.998,y0+2.384,1.399],[x*.946,y0+2.36,3.51],[x*.86,y0+.36,4.724],[x*.79,y0-1.27,4.257]]
                elif carry:
                    pts=[[x,y0-.68,-.21],[x,y0+1.02,.21],[x*1.08,y0+.53*L,.49],[x*1.184,y0+.856*L,.78],[x*1.178,y0+L,1.19]]
                else:
                    bend=[.74,.94,1.195,1.373][j]
                    pts=[[x,y0-.85,.07],[x,y0+1.02,.09],[x*1.081,y0+.47*L,.631*bend],[x*1.149,y0+.704*L,1.68*bend],[x*1.195,y0+.878*L,3.04*bend],[x*1.195,y0+.897*L,3.78*bend]]
                s.use("wrist"+su,["index","middle","ringFinger","little"][j]+su)
                pts=V(pts)*q
                curl=polycurve(pts,24)
                radius=PchipInterpolator([0,.22,.43,.63,.81,.921,.97,1],[1.009,1.05,.933,.881,.761,.716,.57,.115])(np.linspace(0,1,len(curl)))*q*r
                if fully:
                    tube(s,curl,radius,glove,'leather' if i!=9 else 'wet',10,ref=X)
                else:
                    tube(s,curl,radius*np.linspace(.60,.965,len(radius)),skin,'skin',10,ref=X)
                    tube(s,curl[:10],radius[:10]*1.12,glove,'leather',10,ref=X)
                for jj in ([8,15] if fully else [8]):
                    disc(s,curl[jj],curl[jj+1]-curl[jj-1],radius[jj]*1.044,.19*q,shade(glove,1.526),'leather',n=10,bev=.044)
                if not fully and relax and not carry:
                    ball(s,curl[-4]+V([0,.35,-.319])*q,[.453*q,.684*q,.154*q],tint(skin,'f7b197',.51),'skin',R=rot(X,55),j=9,i=7)
            if hold or not relax:
                pts=[[thumb*2.34,2.31,1.35],[thumb*4.31,3.56,2.41],[thumb*4.47,5.18,4.06],[thumb*3.73,6.56,5.325],[thumb*2.37,7.38,5.412]]
            elif carry:
                pts=[[thumb*2.42,2.19,1.032],[thumb*4.11,3.21,1.47],[thumb*5.68,4.51,1.94],[thumb*7.55,6.39,2.04],[thumb*8.27,7.43,2.14]]
            else:
                pts=[[thumb*2.31,2.277,1.31],[thumb*4.03,3.32,1.917],[thumb*5.07,4.88,2.584],[thumb*5.612,6.46,3.21],[thumb*5.47,7.921,3.934],[thumb*5.18,8.383,4.139]]
            s.use("wrist"+su,"thumb"+su)
            p=polycurve(V(pts)*q,20)
            r=PchipInterpolator([0,.31,.71,.91,1],[1.62,1.46,1.149,.94,.19])(np.linspace(0,1,20))*q
            if not fully:p=p.copy();p[0]=p[0]*.52;p[1]=mix(p[0],p[2],.5)
            tube(s,p,r*np.linspace(.57,.96,len(r)),glove if fully else skin,'wet' if i==9 else 'leather' if fully else 'skin',n=12,ref=X)
            if not fully:tube(s,p[:14],r[:14]*1.17,glove,'leather',n=12,ref=X)
    def build(self):
        self.base()
        for k in [-1,1]:
            self.leg(k)
            self.arm(k)
        return self.s


