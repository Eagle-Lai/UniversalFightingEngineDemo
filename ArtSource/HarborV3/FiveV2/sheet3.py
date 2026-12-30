from parts import *
from PIL import Image,ImageDraw
import sys
def render(n,angle,w,h,zoom,cy,wire=False,posed=None):
 data=json.loads((W/(n+'.parts3')).read_text())['meshes']
 tex=np.array(Image.open(pathlib.Path('Assets/HarborV3')/n/(n+'.png')).convert('RGB'))[::-1]
 z=np.full((h,w),-1e6);out=np.full((h,w,3),[225,230,234],dtype='u1')
 a=np.deg2rad(angle);c=np.cos(a);s=np.sin(a)
 for k,d in data.items():
  p=np.array(d['p'] if posed is None else posed[k])@np.array([[c,0,s],[0,1,0],[-s,0,c]])
  t=[];uv=[]
  for f,g in zip(d['f'],d['ids']):
   for j in range(1,len(f)-1):t.append([f[0],f[j],f[j+1]]);uv.append([g[0],g[j],g[j+1]])
  t=np.array(t);q=p[t];norm=np.cross(q[:,1]-q[:,0],q[:,2]-q[:,0]);nn=np.zeros_like(p)
  for j in range(3):np.add.at(nn,t[:,j],norm)
  nn/=np.maximum(1e-8,np.linalg.norm(nn,axis=1)[:,None])
  q=(q-[0,cy,0])*[zoom,-zoom,1]+[w/2,h/2,0];mn=np.maximum(np.floor(q.min(1)[:,:2]).astype(int),0);mx=np.minimum(np.ceil(q.max(1)[:,:2]).astype(int),[w-1,h-1])
  size=np.maximum(0,mx-mn+1);count=size.prod(1);b=np.r_[0,count.cumsum()]
  for start in range(0,b[-1],200000):
   m=np.arange(start,min(start+200000,b[-1]));j=np.searchsorted(b,m,'right')-1
   x=mn[j,0]+(m-b[j])%size[j,0];y=mn[j,1]+(m-b[j])//size[j,0]
   A,B,C=q[j].transpose(1,0,2);B-=A;C-=A
   u=x-A[:,0];v=y-A[:,1];det=B[:,0]*C[:,1]-B[:,1]*C[:,0];det[abs(det)<1.e-10]=np.inf
   g=(u*C[:,1]-v*C[:,0])/det;l=(v*B[:,0]-u*B[:,1])/det
   dep=A[:,2]+g*B[:,2]+l*C[:,2];mask=(g>=0)&(l>=0)&(g+l<=1)&(dep>z[y,x])&np.isfinite(det)
   x,y,j,g,l,dep=[r[mask] for r in (x,y,j,g,l,dep)]
   np.maximum.at(z,(y,x),dep);mask=dep==z[y,x];x,y,j,g,l=[r[mask] for r in (x,y,j,g,l)]
   bar=np.stack([1-g-l,g,l],1)
   N=(nn[t[j]]*bar[:,:,None]).sum(1);shade=.66+.46*np.maximum(0,N@[-.42,.64,.64])+.13*np.maximum(0,N@[.85,.4,-.4])
   if 'color' in d:rgb=np.array(d['color'])**.45*255
   else:
    coord=(np.array(d['uv'])[np.asarray(uv)[j]]*bar[:,:,None]).sum(1)
    U,V=(coord*(np.array(tex.shape[1::-1])-1)).astype(int).T;rgb=tex[V,U].astype(float)
   if wire:rgb=np.where((bar.min(1)<.075)[:,None],np.array([43,61,69]),np.array([175,206,214]))
   out[y,x]=np.clip(rgb*shade[:,None]+np.maximum(0,N@[-.23,.35,.907])[:,None]**32*16,0,255)
 return Image.fromarray(out)
if __name__=='__main__':
 dest=W/sys.argv[1];dest.mkdir()
 for i,n in roles.items():
  im=Image.new('RGB',(1800,900))
  for x,args in [(0,(0,800,900,4,104)),(800,(60,550,900,4,104)),(1350,(12,450,450,9,[181,174,0,162,178,154][i])),(1350,(0,450,450,4,133,True))]:
   im.paste(render(n,*args),(x,450 if len(args)>5 else 0))
  im.save(dest/(n+'.jpg'),quality=95);print(n,flush=True)

