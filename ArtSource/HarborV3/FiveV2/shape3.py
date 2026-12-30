from parts import *
import hashlib,sys
from math import pi
def tube(path,radii,n=12):
 path=np.array(path);v=[];f=[];uv=[];ids=[];axis=np.array([1.,0,0])
 for j,o in enumerate(path):
  t=path[min(j+1,len(path)-1)]-path[max(0,j-1)];t/=np.linalg.norm(t)
  if abs(axis@t)>.98:axis=np.eye(3)[np.argmin(abs(t))]
  axis=axis-t*(axis@t);axis/=np.linalg.norm(axis);q=np.cross(t,axis)
  for k in range(n+1):
   a=2*pi*k/n;uv.append([.02+.96*k/n,.15+.7*j/(len(path)-1)])
   if k==n:continue
   v.append(o+radii[j]*(axis*np.cos(a)+q*np.sin(a)))
   if j:
    l=(j-1)*n+k;b=(j-1)*n+(k+1)%n;f.append([l,b,b+n,l+n]);l+=j-1;ids.append([l,l+1,l+n+2,l+n+1])
 for j in [0,len(path)-1]:
  a=list(range(n))[::1 if j else -1];f.append([j*n+k for k in a]);ids.append(list(range(len(uv),len(uv)+n)))
  uv.extend([[.5+.054*np.cos(2*pi*k/n),(.93 if j else .07)+.054*np.sin(2*pi*k/n)] for k in a])
 return dict(p=np.array(v).tolist(),f=f,uv=uv,ids=ids)
def generate(i):
 d,p,faces,uv,parts=read(i);n=roles[i];h=d['height']
 assert hashlib.sha256(PathFBX(n).read_bytes()).hexdigest()==d['sha']
 groups=collections.defaultdict(list)
 for j,(v,g,(x,y,z),(w,b,l),bone) in enumerate(parts):
  side='_L' if x>0 else '_R';a=abs(x);k=d['joints'][bone].lower()
  if i==0 and j<=27:
   p[v,0]*=45/parts[2][3][0]
   if j in range(24,28):p[v,2]-=1.05*(p[v,0]/10)**2
   name='Head/'+('Bell' if not j else 'Handle' if j==1 else 'Rim' if j<=5 else 'Rivet' if j<24 else 'Window')
  elif i==0 and 30<=j<=35:name='Neck/Rope'+str((j-30)//3)
  elif i==0 and j==29:name='Neck/Collar'
  elif i==4 and j==192:name='Neck/Ruff'
  elif i==3 and a>6 and 130<y<155 and a<27 and abs(z+2)>4:name='Arm'+side+'/FoldPlate'
  elif y>h*.835 and a<h*.16 and b<h*.28 and (i!=0):
   label='Face'
   if i==1 and j>=5:label='Beard'
   if i==3 and j>=7:label='Hair'
   if i==4 and j>=2:label='Ear' if y>187 else 'Muzzle'
   if i==5 and j>=13:label='Curl' if a>10 else 'Hair'
   name='Head/'+label+(side if a>3 else '')
  elif y>h*.76 and a<4 and w<h*.2 and b<h*.16:name='Neck/Collar'
  elif y<h*.52 and a>2 and y<h*.49 and a<h*.155:
   name=('Foot'+side+'/Shoe' if y<h*.086 else 'Leg'+side+('/Thigh' if y>h*.29 else '/Shin'))
  elif a>h*{0:.123,1:.123,3:.116,4:.141,5:.114}[i] and y>h*.37:
   hand=any(s in k for s in ['finger','thumb','index','middle','ring','little','pinky','hand','wrist']) or a>{0:57,1:58,3:74,4:75,5:65}[i]
   name='Hand'+side+'/Digit'+str(bone) if hand else 'Arm'+side+('/Bicep' if a<{0:39,1:44,3:46,4:52,5:42}[i] else '/Forearm')
  else:name='Body/'+('Torso' if b>h*.31 else 'Waist' if y<h*.63 else 'Gear')
  groups[name].extend(g)
 out={}
 for name,g in groups.items():
  v=sorted({k for j in g for k in faces[j]});m={k:j for j,k in enumerate(v)}
  a=sorted({k for j in g for k in uv[j]});t={k:j for j,k in enumerate(a)}
  out[name]=dict(p=p[v].tolist(),f=[[m[k] for k in faces[j]] for j in g],uv=[d['uv'][k] for k in a],ids=[[t[k] for k in uv[j]] for j in g],src=v)
 def add(key,path,r,color,seg=12):
  out[key]=tube(path,r,seg);out[key]['color']=color
 if i==4:
  u=np.linspace(0,1,49);line=np.stack([11*np.sin(u*3.9),105-35*np.sin(u*2.44),-19-75*u],1)
  line=line[0]+(line-line[0])*90/np.linalg.norm(np.diff(line,axis=0),axis=1).sum()
  r=4.1-2.6*u+1.5*np.exp(-((u-.92)/.055)**2);r[-1]=.16
  add('Tail/TailCoat',line,r,[.73,.685,.59],16)
  for j in range(6,45,5):add('Tail/Stripe'+str(j),line[j:j+3],r[j:j+3]+[.05,.13,.05],[.048,.036,.031],16)
  d['tail']=line[::6].tolist()
 if i==0:
  for j in range(3):
   t=np.linspace(0,2*pi,41);a=t+j*2*pi/3
   add('Neck/Knot'+str(j),np.stack([5*np.sin(t)+1.1*np.cos(3*a),151+4*np.sin(2*t)+np.sin(3*a),22+2*np.cos(t)+np.cos(3*a)],1),[1.12]*len(t),[.24+.04*j,.092+.02*j,.032])
 if False:
  for sign,side in [(1,'L'),(-1,'R')]:
   y0={1:181.6,3:166.7,5:157.4}[i]
   def skin(x,y):
    pts=p[parts[0][0]];ds=(pts[:,0]-x)**2+(pts[:,1]-y)**2
    near=pts[np.argsort(ds)[:12]];return float(max(near[:,2]-.32*((near[:,0]-x)**2+(near[:,1]-y)**2)))
   u=np.linspace(0,1,13);path=[]
   for t in u:
    x=sign*(1.25+5*t)*(1 if i==1 else .82);y=y0+(.85 if i==5 else .42)*np.sin(pi*t)+(.86 if i!=5 else -.28)*t
    path.append([x,y,skin(x,y)+.06])
   add('Head/Brow_'+side,path,.045+(.44 if i==1 else .23)*np.sin(pi*(.14+.85*u)),{1:[.38,.32,.25],3:[.018,.012,.014],5:[.31,.061,.056]}[i],8)
 print(n,len(out),set(k.split('/')[0] for k in out),len(d['counts']))
 with (W/(n+'.parts3')).open('x') as f:json.dump({'meshes':out,'tail':d.get('tail')},f)
def PathFBX(n):return pathlib.Path('Assets/HarborV3')/n/(n+'.fbx')
for i in roles:generate(i)

