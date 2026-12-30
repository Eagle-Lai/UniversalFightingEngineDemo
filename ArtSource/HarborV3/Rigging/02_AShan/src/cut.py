from harbor_body import *
import surface
from PIL import Image
import inspect,textwrap
vio='502571';dark='28143F';lime='D6EE24';purple='411F59';white='F3F1EF';ink='292637';orange='FF8C11';metal='99919D'
SKIN[8]='BC7952';HAIR[8]='1C1521'
DIMS[8]=([0,146.4,1.95],[18.85,136,0],[31.5,109.8,-.17],[41,85,3.6],[9.4,87,0],[12.6,47,1.8],[15.1,9,0],1.01,1.,1.)
class Runner(Body):
 def bracer(self,k):pass
 def shoe(self,k,p):
  su=side(k);s=self.s;f=self.j['ankle'+su]*[1,0,1]
  s.use('knee'+su,'sock'+su)
  with local(s,f):
   lathe(s,[[5,3.9,4,0],[13,3.4,3.8,0],[24,4.48,4.76,-.51],[31,5.1,5.2,-.7],[36.2,4.25,4.25,.1]],'AE79CE','wool')
   for y,h,c in [(29,2.9,white),(27,1.3,'a49eb2'),(34.5,4.2,purple),(33,.7,vio)]:
    disc(s,[-k*(1 if y>32 else 0),y,-.6],Y,7.8 if y>32 else 5.43,h,c,'wool',bev=.24)
  with local(s,f,rot(Y,k*6)):
   s.use('ankle'+su,'sole'+su)
   lathe(s,[[0,5.35,13.1,5],[.4,5.97,13.77,5],[1.1,6,14,5]],'50485C','rubber',k=.69)
   lathe(s,[[.95,6,14,5],[1.5,6.18,14.15,5],[3.55,6.04,14,5],[3.97,5.91,13.94,5]],white,'rubber',k=.69)
   s.use('ankle'+su,'sneaker'+su)
   lathe(s,[[3.5,5.95,14,5],[5.6,5.83,13.5,4.95],[6.85,5.58,12.25,4.5],[7.65,5.12,10.7,3.34],[9.8,5.17,7.86,.42],[12,5.2,6.34,-.25],[12.8,4.91,5.89,-.12]],'E3DFE1','leather',k=.74)
   ring(s,[0,12.39,0],Y,4.38,.84,white,'wool',ref=X,r2=5.5)
   ball(s,[0,10,6.45],[3.65,5.6,1.3],white,'leather',R=rot(X,-31))
   s.use('ankle'+su,'laces'+su)
   for u in range(5):
    y=7.53+u*1.17;z=11.55-u*1.29
    line(s,[[-3,y-.9,z-.8],[0,y+.39,z+.26],[3,y-.9,z-.8]],.27,white,'thread',n=9,N=12)
   s.use('ankle'+su,'shoe_mark'+su)
   for z in (2.8,6.5):
    line(s,[[k*5.9,5,z-1.8],[k*5.8,8,z],[k*5.9,5,z+1.7]],.44,vio,'suede',N=7)
 def arm(self,k):
  self.i=10;super().arm(k);self.i=8
 def hand(self,k):
  self.i=8;super().hand(k);self.i=10
  s=self.s;su=side(k);P=self.j['hand'+su];B=self.j['wrist'+su];v=unit(P-B)
  W=basis(v,V([-k*.9,-.19,.52]));out=-W[:,2]
  s.use('wrist'+su,'cuff'+su)
  disc(s,B-2* v,v,4.13,4.3,vio,'wool',bev=.45)
  for t in (-3.78,-.25):disc(s,B+t*v,v,4.22,.56,dark,'leather')
  lamp=B+4.7*v+out*2.65
  s.use('wrist'+su,'lamp_case'+su)
  disc(s,lamp,out,2.94,1.32,ink,'darkmetal')
  ring(s,lamp+out*.66,out,2.42,.33,metal,'steel')
  s.use('wrist'+su,'lamp_glass'+su)
  disc(s,lamp+out*.75,out,2.12,.46,orange,'glow')
  disc(s,lamp+out*1.03,out,1.39,.17,'FFD86B','glow')
  s.marker('lamp'+su,lamp+out*1.14);s.marker('beam'+su,lamp+out*1.14+v*8)
  s.marker('heel'+su,[k*14.5,0,-7.8]);s.marker('ball'+su,[k*16.3,0,12])
  s.marker('finger'+su,B+v*15)
# Roomy cropped sweatpants with gathered cuff
leg=textwrap.dedent(inspect.getsource(Body.leg)).replace('t=np.linspace((F[1]-K)/L','t=np.linspace((35-K)/L').replace('A=x+rr','rr+=2.22*ga(t,.28,.64)+.8*ga(t,-.19,.12);zz+=1.95*ga(t,.28,.64)+.8*ga(t,-.19,.12)\n    A=x+rr')
exec(leg);Runner.leg=leg
base=textwrap.dedent(inspect.getsource(Body.base)).replace('np.arange(88)[None,:]*TAU/88','np.arange(224)[None,:]*TAU/224').replace('[-1],77)','[-1],194)')
exec(base);Runner.base=base
b=Runner(8);b.coat=lime;b.glove=vio;b.pants=purple;s=b.build()
s.use('head','face')
with local(s,b.chin):
 face=Face(8);face.w=.968;face.jaw=.225;face.smile=-.065;face.profile=PchipInterpolator(*face.setup());face.skull(s)
 s.use('head','nose_tape')
 x,y=np.meshgrid(np.linspace(-1.92,1.92,32),np.linspace(7.26,8.24,8));y=y+.115*x+.055*cos(x*2);s.grid(np.stack([x,y,face.z(x,y)+.115],-1),white,'cloth',loop=False)
 s.use('head','hair');scalp(s,face)
 # Interleaved undercut, fringe and temple hooks. Curves in face-local cm.
 def curl(path,width,seed):
  rr=np.linspace(0,1,36)
  pp=polycurve(path,36)
  x,t,z=curve_frame(pp,Z)
  angle=TAU*np.arange(12)[None,:]/12
  depth=(.48+.18*sin(rr*pi))[:,None]
  r=width*PchipInterpolator([0,.26,.57,.78,.92,1],[.25,.96,1,.62,.24,.017])(rr)
  theta=angle+.35*sin(rr*5+seed)[:,None]
  bias=1+.088*sin(angle*4+rr[:,None]*3+seed)
  pts=pp[:,None]+r[:,None,None]*bias[...,None]*(x[:,None]*sin(theta)[...,None]+z[:,None]*(depth*cos(theta))[...,None])
  gloss=(.78+.17*sin(4*angle+seed)+.16*cos(rr[:,None]*12+seed)+.4*ga(rr[:,None],.55,.16))
  s.grid(pts,col(['241e22','1f1920','2a2024'][seed%3])*gloss[...,None],'hair')
 paths=[
 [(-5,18,3),(-6.7,15,4.4),(-7.45,13,4.6),(-6.97,11,4.9),(-7.6,10.4,4.8)],
 [(-3,17,5),(-4.4,15,7.1),(-6.7,13.8,6.3),(-7.3,12.1,5.4),(-6.55,11.1,5.7)],
 [(-2,17,6),(-3,14.7,8.7),(-5.65,13.6,7.6),(-5.7,12.5,7.25),(-4.35,12.15,7.95)],
 [(-1,17,7),(-2.4,15,8.96),(-2.1,13.22,9.2),(-.7,12.6,9.56),(-.2,11.52,9.04)],
 [(1.1,17.2,7.1),(1.85,15,8.93),(.7,13.7,9.43),(.58,12.55,9.31),(1.43,12.05,8.55)],
 [(2.9,17,6.8),(3.63,14.69,8.55),(2.67,13.4,8.98),(3.02,12.65,8.7),(4.72,12.19,7.52)],
 [(3,17,6),(5.65,14.8,7.28),(5.38,13.32,7.72),(6.29,12.25,6.81),(7.3,12.52,5.08)],
 [(5,17,4),(6.32,14.8,5.1),(7.61,13.25,4.33),(7.2,11.92,4.3),(6.61,11.28,5.1)]]
 for k in (-1,1):
  curl([(k*3.5,19,6),(k*1.1,17,8.5),(-k*.5,15.9,9.45),(-k*2.6,15.4,9.24),(-k*4.8,14.2,8.14)],1.12,1+k)
  curl([(k*2.5,18,6.5),(k*4.65,16,8.4),(k*6,15.5,7.68),(k*7.7,14,5.6),(k*8,14.61,4.8)],1.05,2+k)
 for j,path in enumerate(paths):
  curl(path,[1.06,1.27,1.38,1.18,1.26,1.17,1.36,1.11][j],j)
  curl([(x*.93+.41*sin(i+j),y+.43+.34*sin(j),z+.47) for i,(x,y,z) in enumerate(path)],.54+.21*cos(j),j+2)
 for k in [-1,1]:
  for j in range(3):
   curl([(5.1*k,16,4),(7*k,13.8,3.2+j*.64),(7.55*k,11.55,3.7+j*.57),(6.92*k,9.6-j*.53,4.6+j*.32),((7.54-.27*j)*k,8.3-j*.46,4.3+j*.28)],.79-j*.12,j)

  for label,x,y,z in [('eye',3.26,9.8,8.35),('ear',7.4,8.6,0),('jaw',4.9,2.83,4.85)]:
   s.marker(label+side(k),b.chin+V([x*k,y,z]))
 s.marker('nose',b.chin+V([0,7.4,face.z(0,7.4)]))
# open-front draped hood: ring profiles along +Z
s.use('head','hood')
a=np.linspace(0,TAU,128,endpoint=False)[None,:]
q=np.linspace(.003,1,72)[:,None]
r=sin(q*pi*.676)**.61
x=sin(a)*r*(12.4-2*cos(a)+.67*sin(3*a+q*7)+1.28*ga(q,.45,.12))
y=155+cos(a)*r*16.4+2.47*ga(q,.62,.43)+1.4*sin(4*a+q*6)*ga(cos(a),-.5,.4)
z=-17.5+25.1*q**1.24+2.55*cos(a)*q+.57*(sin(2*a))*q*(1-q)+.85*cos(3*a+q*9)*ga(q,.71,.24)
y+=4.9*q**4*ga(cos(a),-1,.42);z+=3.65*q**4*ga(cos(a),-1,.42);p=np.stack([x,y,z],-1)
p[:,:,0]*=1+.029*cos(7*a+6*q)*ga(q,.56,.35)
p[:,:,2]+=.41*cos(6*a+8*q)*ga(q,.67,.29)
s.grid(p,vio,'wool',flip=True)
s.use('head','hood_lining');inner=(p-[0,155,0])*[.941,.957,.97]+[0,155,0]
s.grid(inner,dark,'wool');s.use('head','hood_welt')
tube(s,p[-1],.68,'64348A','cloth',loop=True)
tube(s,p[-2],.152,'9A6CC0','thread',loop=True)
tube(s,p[:,0],.22,'623884','cloth')
s.marker('hood_peak',p.reshape(-1,3)[p[:,:,1].argmax()]);s.marker('hood_rear',p.reshape(-1,3)[p[:,:,2].argmin()])
s.use('head','goggle_bridge');box(s,[0,168,10.3],[4.5,1.5,1.85],ink,'leather')
for k in (-1,1):
 su=side(k);g=V([k*4.2,168.15,10.1]);axis=unit([.12*k,.29,1])
 s.use('head','goggle_band'+su)
 line(s,[g,[k*6.73,167.1,9.45],[k*7.49,166.8,7.1],[k*8.33,165.9,5.19]],1.28,ink,'leather',ref=Y,aspect=.74,N=30)
 box(s,[k*7.91,166.53,7.62],[1.74,2.31,2.12],metal,'darkmetal',bev=.32)
 s.use('head','goggle_frame'+su);disc(s,g,axis,4.04,3.2,ink,'darkmetal',n=64,bev=.49)
 ring(s,g+axis*1.49,axis,3.44,.34,metal,'steel',n=72)
 ring(s,g+axis*1.73,axis,3,.21,'b57134','metal')
 s.use('head','amber_lens'+su)
 ball(s,g+axis*1.46,[3,3,1.04],orange,'glass',R=align(Z,axis),j=52,i=24)
 s.marker('lens'+su,g+axis*2.52)
 s.marker('buckle'+su,[k*15.9,108,1.3])
s.use('neck','collar')
t=np.linspace(.014,TAU-.014,84)[None,:];v=np.linspace(0,1,18)[:,None]
a=t+.28*v**1.65*cos(t*.5)*ga(cos(t),1,.2)
rim=np.stack([sin(a)*(9.44+2.7*v+.45*sin(v*pi)),137.8+v*(7.65-2.0*cos(a)),cos(a)*(8.56+2.32*v)],-1)
s.grid(rim,lime,'canvas',loop=False)
s.use('neck','collar_lip')
tube(s,rim[-1],.31,'e3fa4b','cloth')
s.use('neck','collar')
s.grid((rim-[0,138,0])*[.96,.99,.95]+[0,138,0],'9bac22','canvas',loop=False,flip=True)
for k in [-1,1]:
 s.use('chest','zip_edge'+side(k))
 yy=np.linspace(96,143.48,80);pp=b.front(yy*0+.46*k,yy,.31);pp[:,2]=np.maximum(pp[:,2],np.minimum(9.96,(yy-137.3)*.218+8.66))
 pp[:,0]+=k*2.47*sat((yy-137.8)/5.8)**1.7;pp[:,2]+=.79*sat((yy-137.8)/5.8)**2
 tube(s,pp,.31,ink,'cloth');tube(s,pp-X*k*.25,.14,metal,'metal')
s.use('chest','zipper');box(s,[0,135.32,9.48],[1.12,2.75,.47],metal,'metal')
for j,y0 in enumerate([105.8,111.5]):
 b.belt(y0,2.35,ink,plus=1.07,name='strap_'+str(j))
 for k in [-1,1]:
  s.use('pelvis','adjuster'+side(k));frame(s,[k*15.9,y0,1],[3.2,3.1],.38,metal,R=rot(Y,k*90))
s.use('pelvis','pouch');box(s,[0,108.55,14.22],[24.25,14.65,7.5],'C7D92A','canvas',bev=2.5)
s.use('pelvis','pocket');box(s,[0,108.4,18.06],[21.48,10.8,1.55],lime,'canvas',bev=1.22)
frame(s,[0,108.55,18.86],[20.9,10.52],.22,'F2F45A','thread',bev=1.32)
s.use('pelvis','pouch_zip');box(s,[0,111.11,18.94],[17,1.03,.25],dark,'leather')

for k in [-1,1]:
 s.use('pelvis','pull'+side(k));frame(s,[k*7.95,110.22,19.5],[.76,2.31],.16,metal);s.marker('zip'+side(k),[k*7.95,111,19.5])
 s.marker('bag'+side(k),[k*11.95,108.55,14.22])
s.marker('pouch_front',[0,108.55,19.65]);s.marker('hem',[0,95.2,11])
s.use('pelvis','draw_loop');line(s,[[-1,96,11],[-1.5,89.5,11.42],[0,88.15,11.76],[1.5,89.5,11.42],[1,96,11]],.29,lime,'rope')
s.use('pelvis','thigh_tab')
line(s,[[-14,72,12.44],[-13.74,76,12.18],[-13.17,81,11.24]],.8,lime,'canvas',aspect=.3,ref=Z)
for k in [-1,1]:
 s.use('chest','armhole'+side(k))
 line(s,[[k*16.95,123,5.61],[k*14.2,133,7.86],[k*14.88,139.1,4.47],[k*15,140.37,0],[k*14.5,138.5,-5],[k*15,132,-7.7],[k*17,123,-6]],.72,'CDE423','canvas',N=62)
s.use('neck','collar_lip')


# Eyewear fasteners, raised seam piping, stitched cuff markers
for k in [-1,1]:
 su=side(k);g=V([k*4.2,168.15,10.1]);axis=unit([.12*k,.29,1]);B=basis(axis)
 s.use('head','goggle_frame'+su)
 for j in range(6):
  o=g+axis*1.72+(B[:,0]*cos(j*pi/3)+B[:,2]*sin(j*pi/3))*3.53
  disc(s,o,axis,.18,.21,'403949','steel',n=8)
 s.use('chest','jacket')
 for y in ((96,96.7) if k==1 else ()):
  aa=np.arange(80)*TAU/80
  tube(s,b.torso(aa,aa*0+y,.38),.14,'9FB823','thread',loop=True)
 s.use('hip'+su,'trousers'+su)
s.finish(174)
for j,n in enumerate(s.names):
 ix=np.where(s.part==j)[0];x,y,z=s.p[ix].T
 if n=='hair':s.p[ix[z<0],2]*=.76
 if n=='face':
  s.p[ix,0]*=1-.072*ga(y,149,3.8)
  s.p[ix,2]+=.34*ga(y,149,1.9)*ga(x,0,3.2)*sat(z/7)
 if n.startswith('goggle_band'):s.p[ix,0]*=.99
if __name__=='__main__':
 import collections
 print(collections.Counter((a[:2],d) for a,b,c,d,m in surface.spec if b and not d.endswith('_R')).most_common(74))
 print(len(surface.spec),len(s.t),len(s.names))





