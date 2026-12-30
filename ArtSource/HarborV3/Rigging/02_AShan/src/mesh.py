from cut import s,surface
from harbor3d import *
from PIL import Image
from scipy.ndimage import map_coordinates
import pickle
D=Path(__file__).resolve().parents[1]
S=D.parents[1]/'Characters'/D.name
patches=[];offset=0
def spacing(n,k,loop=False):
 return np.rint(np.linspace(0,n if loop else n-1,min(n,k),endpoint=not loop)).astype(int)
for shape,grid,flip,name,m in surface.spec:
 count=np.prod(shape[:-1]);sl=slice(offset,offset+count);offset+=count
 xyz=s.p[sl];rgb=s.rgb[sl];fx=s.fx[sl]
 if grid:
  i,j,_=shape;loop,wrap=grid
  rows=max(3,round(i*.38)) if i>8 else min(i,4)
  cols=max(4,round(j*.43))
  if j==16 and i==6:cols=12
  if name=='face':
   if i==152:rows,cols=76,88
   elif j==5 and i<=9:rows,cols=3,3
   elif j==83:rows,cols=13,39
  if name=='hair':
   if j==5:rows=0
   if j==7:rows,cols=6,4
   if j==11:rows,cols=14,7
   if j==12:rows,cols=18,8
   if j==158:rows,cols=10,32
  if name=='jacket' and i>100:rows,cols=40,56
  if name.startswith('arm_'):rows,cols=36,24
  if name.startswith('trousers') and i>80:rows,cols=42,28
  if name in ('hood','hood_lining'):rows,cols=(21,42) if name=='hood' else (13,32)
  if name[:-2] in ['index','middle','little','thumb','ringFinger'] and i>=20:rows,cols=16,8
  if name.startswith(('index','middle','ringFinger','little','thumb')) and i in (10,14):rows,cols=8,8
  if name.startswith('sole'):cols=28
  if name.startswith('sneaker') and j==48:cols=28;rows=i
  if name.startswith(('amber','goggle_frame','lamp_')):cols=max(cols,min(20,j))
  if name.startswith('strap'):cols=max(cols,min(j,36))
  if name=='hood_welt':rows=44
  col=spacing(j,cols,loop);row=spacing(i,rows,wrap)
  if not rows:last=(col,rows);continue
  # centre the seam behind torso
  if name in ('jacket','pants_seat') and j==224:col=(col+j//2)%j
  if i==6 and rows==4:row=np.array([0,2,3,5])
  ids=row[:,None]*j+col
  p=xyz[ids];c=rgb[ids];r=len(row);k=len(col)
  vi=np.arange(r*k).reshape(r,k)
  if wrap:vi=np.vstack((vi,vi[0]))
  if loop:vi=np.column_stack((vi,vi[:,0]))
  a=p.reshape(-1,3)[vi]
  def coord(q):
   dist=norms(np.diff(q,axis=0)).mean(1).clip(.002)
   return np.r_[0,np.cumsum(dist)]
  u=coord(a.transpose(1,0,2));v=coord(a)
  uv=np.stack(np.meshgrid(u,v),-1)
  def faces(g):
   f=np.stack([g[:-1,:-1],g[:-1,1:],g[1:,1:],g[1:,:-1]],-1).reshape(-1,4)
   return f[:,::-1] if flip else f
  F=faces(vi);U=faces(np.arange(vi.size).reshape(vi.shape))
  data=np.concatenate((a,c.reshape(-1,3)[vi]),-1)
  last=(col,rows)
 else:
  col,rows=last
  if not rows:continue
  assert col.max()<count-1,(name,shape)
  p=np.vstack([xyz[col],xyz[-1]])
  k=len(col);ix=np.arange(k);F=U=np.stack([np.full(k,k),ix,(ix+1)%k],-1)[:,::-1 if flip else 1]
  th=ix*TAU/k;uv=np.vstack([np.stack([cos(th),sin(th)],1),[0,0]])+1
  uv*=norms(p-p[-1]).max();data=None
 size=uv.reshape(-1,2).max(0)
 patches.append((name,p.reshape(-1,3),F,uv.reshape(-1,2)/size,U,data,fx[0],rgb[0],size))
print(len(patches),sum(len(x[2])*(x[2].shape[1]-2) for x in patches))
def pack(scale):
 boxes=[]
 for i,(name,*_,size) in enumerate(patches):
  a,b=np.ceil(size*scale*((2.28 if len(patches[i][1])>300 else 1.45) if name in ('face','nose_tape') or 'amber' in name else (1.27 if name=='hair' else 1))).astype(int).clip(4)
  boxes.append((b+8,a+8,i))
 out={};sky=np.zeros(2048,dtype=int)
 from scipy.ndimage import maximum_filter1d
 for h,w,i in sorted(boxes,reverse=True):
  if max(h,w)>2048:return None
  levels=maximum_filter1d(sky,w,mode='constant')[w//2:w//2+2049-w]
  x=int(levels.argmin());y=int(levels[x])
  if y+h>2048:return None
  sky[x:x+w]=y+h
  out[i]=(x,y,w,h)
 return out
scale=8.0
while not (places:=pack(scale)):scale-=.1
print(scale,flush=True)
from harbor3d import col
tex=np.zeros((2048,2048,3),np.uint8);orm=tex.copy();masks=tex.copy();normal=tex.copy();normal[:]=[128,128,255];mesh={}
rng=np.random.default_rng(27)
for idx,(name,p,f,uv,uf,data,fx,base,size) in enumerate(patches):
 l,t,w,h=places[idx]
 a,b=np.meshgrid(np.arange(w)-4,np.arange(h)-4)
 if data is not None:
  uv2=uv.reshape(*data.shape[:2],2)
  co=[np.interp(b/(h-9),uv2[:,0,1],np.arange(len(data))),np.interp(a/(w-9),uv2[0,:,0],np.arange(data.shape[1]))]
  x,y,z,*cc=[map_coordinates(e,co,order=1,mode='nearest') for e in data.transpose(2,0,1)]
  color=np.stack(cc,-1)
 else:
  color=np.broadcast_to(base,(h,w,3)).copy();x,y,z=p[-1]
 spec,metal,fam,rel=fx
 ao=np.ones((h,w));rough=1-spec;glow=ao*0
 if name=='jacket' and len(p)>500:
  cut=(y-x*.96)%31
  color[(cut<7)&(y>105)]=col('282338');color[(cut>15)&(cut<21)&(x>-12)&(y>112)]=col('512368')
  ao-=.21*ga(y,109,7)+.18*ga(x,0,1.1)+.17*ga(y,139,3)
 if name.startswith('trousers'):ao-=.22*ga(y,95,4)+.13*ga(y,35,3)
 if name=='pouch_zip' and data is None and z>19:
  color[((a%5)<3)&(np.abs(b-h*.5)<h*.16)]=col('b8abb8')
 if name=='face' and fam==3:ao-=.18*ga(y,160,1.8)+.11*ga(y,156.6,.64)*ga(abs(x),3.2,2)
 if name.startswith('amber'):metal=0;rough=.12;glow+=.35;color[:,:,1]+=.24*ga(y,167,1.65)
 if name.startswith('lamp_glass'):glow+=.86
 if name.startswith('sock'):ao+=.04*np.sin(x*8+z*8)
 if name=='hair':
  ao+=.19*sin(a*2.15+.53*sin(b*.27))+.065*sin(a*.8-b*.12)
  rough=.43+.19*cos(a*1.7)
 if name=='face' and fam==3:
  ao-=.13*ga(abs(x),3.3,1.7)*ga(y,156.9,.41)+.21*ga(y,152.5,.31)*ga(x,0,1.58)
  color+=ga(abs(x),3.5,1.6)[...,None]*ga(y,154.1,1.4)[...,None]*np.array([.053,.008,.002])
  rough=.5-.16*ga(x,0,1.45)*ga(y,154.3,1.75)
 if name.startswith('amber'):
  ao-=.39*ga(y,170.9,1.1)
  color[:,:,0]+=.04;color[:,:,1]-=.2*ga(y,170.6,.88)
 if name in ('hood','hood_lining'):
  ao-=.12*ga(y,146.5,5)
  rough=.8
 grain=(rng.normal(0,.024,a.shape)+.025*sin(a*2.45+b*2.16)+.016*cos(a*2.62-b*1.94))*rel
 height=grain*.91
 if fam in (1,11):height+=.085*cos(1.76*a+.65*sin(1.53*b))+.062*cos(1.56*b-1.39*a)
 if name=='hair':height+=.16*sin(a*1.75+.56*sin(b*.25))
 if name.startswith('sock'):height+=.145*sin(a*.94)
 if name.startswith('amber') or fam in (6,7):height*=.03
 gy,gx=np.gradient(height);nn=np.stack([-gx,-gy,np.ones_like(gx)],-1)
 sl=np.s_[t:t+h,l:l+w]
 normal[sl]=np.clip((unit(nn)*.5+.5)*255,0,255)
 tex[sl]=np.clip(color*(1+grain+.65*(ao-1))[...,None]*255,0,255)
 orm[sl]=np.clip(np.stack([ao,rough+grain,metal+0*ao],-1)*255,0,255)
 masks[sl]=np.stack([glow*(name.endswith('_L')),glow*(name.endswith('_R')),glow*('lamp' in name)],-1)*255
 M=mesh.setdefault(name,[[],[],[],[]])
 if data is not None:
  rim={tuple(pt):len(M[0])+k for k,pt in enumerate(p)}
  lastName=name
  M[1].extend((f+len(M[0])).tolist());M[0].extend(p.tolist())
 elif name==lastName and all(tuple(pt) in rim for pt in p[:-1]):
  lut=np.array([rim[tuple(pt)] for pt in p[:-1]]+[len(M[0])]);M[1].extend(lut[f].tolist());M[0].append(p[-1].tolist())
 else:
  M[1].extend((f+len(M[0])).tolist());M[0].extend(p.tolist())
 M[3].extend((uf+len(M[2])).tolist());M[2].extend(((uv*[w-9,h-9]+[l+4.5,t+4.5])/2048).tolist())
for k,img in zip(['BaseColor','ORM','Lights','Normal'],[tex,orm,masks,normal]):Image.fromarray(img[::-1]).save(S/('02_AShan_'+k+'.png'))
pickle.dump((mesh,{k:v.tolist() for k,v in s.joints.items()}),open(D/'geometry.bin','wb'),protocol=4)
json.dump(dict(density=scale,rects=places),open(D/'atlas.json','w'),default=int)







