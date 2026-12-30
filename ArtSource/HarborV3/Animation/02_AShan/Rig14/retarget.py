from pathlib import Path
import sys,json,os,shutil,numpy as np
from scipy.spatial.transform import Rotation as R
D=Path(__file__).resolve().parent;W=D.parent;rig=W.parents[1]/'Rigging'/W.name;C=W.parents[1]/'Characters'/W.name;prior=D/'Before'
prior.mkdir(exist_ok=True)
for n in ['keys.npz','weights.json','StressKeys08.npz','sculpt.npy','Motion.ma','Motion.fbx','Skin.fbx','Rig.ma','Stress08.fbx']:
 if not (prior/n).exists():shutil.copyfile(W/n,prior/n)
for n in ['skeleton.json','poses.npz','geometry.bin','Rig.ma','Motion.ma','Baked.fbx']:
 if (rig/n).exists() and not (prior/('rig_'+n)).exists():shutil.copyfile(rig/n,prior/('rig_'+n))
for n in ['clips.json','Slots.json','check.dll','unitycheck.dll','UFE.csv','清单.csv','映射.csv']:shutil.copyfile(W/n,D/n)
for f in C.glob('02_AShan_*.png'):shutil.copyfile(f,D/f.name)
sys.path.insert(0,str(C/'Anatomy12'));os.environ['AS12']=str(C/'Anatomy12')
from shape import part,basis,frame,stations
z=np.load(prior/'keys.npz');names=z['names'].tolist();idx=names.index
sk=json.load(open(prior/'rig_skeleton.json'));rows=json.load(open(D/'clips.json',encoding='utf8'))['rows']
old=np.array([x[1] for x in sk.values()]);assert list(sk)==names
P=old.copy();V=np.load(C/'Elbow14/Readma.npy');np.save(D/'sculpt.npy',V)
weights=json.load(open(prior/'weights.json'))
def norm(x):return np.linalg.norm(x,axis=-1,keepdims=True)
def unit(x):return x/np.maximum(norm(x),1e-10)
def dot(x,y):return (x*y).sum(-1,keepdims=True)
def mul(a,b):return (a@np.asarray(b)[...,None])[...,0]
def axes(t,f):
 a=unit(t);b=unit(np.cross(a,f));return np.stack([a,np.cross(b,a),b],axis=-1)
def blend(a,b,m):
 u=R.from_matrix(a);return (u*R.from_rotvec((u.inv()*R.from_matrix(b)).as_rotvec()*m)).as_matrix()
def weightsCurve(k,js,t):
 w=np.maximum(0.,1.-abs(t[:,None]-np.arange(len(js))[None,:]))
 weights[k]=[js,(w/w.sum(1,keepdims=True)).tolist()]
fingers=['thumb','index','middle','ringFinger','little']
hands={}
for s,g in [('_R',-1),('_L',1)]:
 o,t,x,f=basis(g);A,E,B=o+6.7*t,o+35.8*t,o+62.7*t
 ang=np.deg2rad(12);H=np.array([x*np.cos(ang)-f*np.sin(ang),t,x*np.sin(ang)+f*np.cos(ang)])
 _,HH=frame(g);align=HH.T@H;hands[s]=(H,align)
 for k,v in [('shoulder',A),('elbow',E),('wrist',B),('elbowCushion',E),('flex',E),('twist',E+.62*(B-E)),('palm',B+7.3*t),('grip',B+7.3*t)]:
  P[idx(k+s)]=v
 for k in ['lamp','beam']:P[idx(k+s)]=json.load(open(C/'Anatomy12/landmarks.json'))[k+s]
 for k in fingers:
  v=V[part(k+s)];line=v[:128].reshape(16,8,3).mean(1)
  piv=[1,5,10] if k=='thumb' else [1,7,11]
  for h,i in enumerate(piv):P[idx(k+str(h+1)+s)]=line[i]
  y=norm(v[:,None,:]-line[None]).squeeze(-1).argmin(1).astype(float);y[:128]=np.repeat(np.arange(16),8)
  y[129]=15
  if k!='thumb':y[214:]=15
  weightsCurve(k+s,['palm'+s]+[k+str(i)+s for i in [1,2,3]],np.interp(y,[0,2.7,piv[1]+1.1,piv[2]+1.4],[0,1,2,3]))
 v=V[part('arm'+s)]-E;dist=v@t;front=np.clip(v@f/5.,-1,1)
 # Localized 2-bone bands. Broader support on the inside, tighter around the point of the elbow.
 h=np.abs(dist);w=np.clip(h/(13.5-1.3*front),0,1)
 w=w*(1+.33*(1-w)*w)
 a=np.where(dist<0,1-w,1+w)
 a=np.where(dist>16,2+np.interp(dist,[16,21,23,25,27.8],[0,1,1.12,1.48,2]),a)
 weightsCurve('arm'+s,[k+s for k in ['shoulder','elbowCushion','flex','twist','wrist']],a)
for j,k in enumerate(names):sk[k][1]=P[j].tolist()
json.dump(sk,open(D/'skeleton.json','w'));json.dump(weights,open(D/'weights.json','w'))
def fk(data):
 p=[];m=[]
 for j,k in enumerate(names):
  a=R.from_euler('xyz',data[:,j,3:],degrees=True).as_matrix();b=data[:,j,:3]
  if sk[k][0]:
   i=idx(sk[k][0]);a=m[i]@a;b=p[i]+mul(m[i],b)
  p.append(b);m.append(a)
 return np.stack(p,1),np.stack(m,1)
def retarget(data,stress):
 p,M=fk(data);N=len(p);orig=p.copy();ori=M.copy()
 touched=[]
 for s,g in [('_R',-1),('_L',1)]:
  a,e,b,c,fl,tw,cl=[idx(k+s) for k in ('shoulder','elbow','wrist','elbowCushion','flex','twist','clavicle')]
  o,t,x,f=basis(g);H,align=hands[s]
  A=p[:,cl]+mul(M[:,cl],P[a]-P[cl])
  delta=orig[:,b]-A;d=unit(delta);L=np.clip(norm(delta),32.9,55.93)
  pole=orig[:,e]-A;pole=unit(pole-dot(d,pole)*d)
  proj=(29.1**2-26.9**2+L**2)/(2*L)
  E=A+proj*d+pole*np.sqrt(np.maximum(0,29.1**2-proj**2));B=A+d*L
  qa=axes(E-A,B-E)@axes(t,f).T;qb=axes(B-E,A-E)@axes(t,f).T
  hand=ori[:,b]@align
  if stress:
   # Transport the measured stress bend plane without the old rest-pose offset.
   u=unit(orig[:,e]-orig[:,a]);d0=unit(orig[:,b]-orig[:,e])
   th=np.arccos(np.clip(dot(u,d0),-1,1))
   th=np.minimum(th,np.deg2rad(125)+np.deg2rad(7)*np.tanh(np.maximum(0,th-np.deg2rad(125))/np.deg2rad(7)))
   d0=u*np.cos(th)+unit(d0-dot(u,d0)*u)*np.sin(th)
   qa=axes(u,d0)@axes(t,f).T;qb=axes(d0,-u)@axes(t,f).T
   qa[0]=qb[0]=hand[0]=np.eye(3)
   E=A+mul(qa,P[e]-P[a]);B=E+mul(qb,P[b]-P[e])
  p[:,a]=A;p[:,e]=E;p[:,b]=B
  M[:,a]=qa;M[:,e]=qb;M[:,b]=hand
  M[:,c]=blend(qa,qb,.5);M[:,fl]=qb;rv=R.from_matrix(qb.transpose(0,2,1)@hand).as_rotvec()
  M[:,tw]=qb@R.from_rotvec(dot(rv,t)*t*.67+(rv-dot(rv,t)*t)*.09).as_matrix()
  bend=(1-dot(unit(E-A),unit(B-E)))*.5
  p[:,c]=E-mul(M[:,c],f)*bend*.38;p[:,fl]=E;p[:,tw]=E+mul(qb,P[tw]-P[e])
  touched.extend([a,e,b,c,fl,tw])
  for k in ['palm','grip','lamp','beam']+[u+str(i) for u in fingers for i in [1,2,3]]:
   j=idx(k+s);par=idx(sk[k+s][0])
   p[:,j]=p[:,par]+mul(M[:,par],P[j]-P[par]);M[:,j]=M[:,par]
   if k[-1].isdigit():
    deg=norm(R.from_matrix(ori[:,par].transpose(0,2,1)@ori[:,j]).as_rotvec())
    axis=unit(np.cross(t,-H[0]))
    if k.startswith('thumb'):axis=unit(np.cross(H[2],.8*t-.5*H[0]))
    M[:,j]=M[:,par]@R.from_rotvec(axis*deg*(1.25 if k.startswith('thumb') else 1.30)).as_matrix()
   touched.append(j)
 for j in touched:
  parent=idx(sk[names[j]][0]);inv=M[:,parent].transpose(0,2,1)
  data[:,j,:3]=mul(inv,p[:,j]-p[:,parent])
  a=R.from_matrix(inv@M[:,j]).as_euler('xyz')
  if stress:a=np.unwrap(a,axis=0)
  else:
   for r in rows:
    i=r['start'];l=i+r['total']+3;a[i:l]=np.unwrap(a[i:l],axis=0)
  data[:,j,3:]=np.rad2deg(a)
 print('fk error',abs(fk(data)[0]-p).max())
 return p,M,data
for stress in [False,True]:
 seq=np.load(prior/'StressKeys08.npz')['rows'] if stress else z['data']
 p,m,data=retarget(seq.astype(float),stress)
 if stress:np.savez(D/'StressKeys08.npz',rows=data,joints=['J_'+k for k in names],pos=p,mat=m)
 else:np.savez(D/'keys.npz',data=data,pos=p,mat=m,names=names)

