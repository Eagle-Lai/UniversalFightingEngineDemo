from pathlib import Path
import numpy as np,json,sys,csv
D=Path(__file__).resolve().parent;base=D.parents[3]/'Rigging'/D.parent.parent.name
Z=np.load(D/'keys.npz');names=Z['names'].tolist();pos=Z['pos'];mat=Z['mat']
P=np.array([q[1] for q in json.load(open(D/'skeleton.json')).values()])
mesh=np.load(D/'mesh18.npz');tri=mesh['tri'];b=mesh['bounds']
bind=np.load(base/'poses.npz');parts=bind['names'].tolist();v=bind['points'][0].astype(float)
weights=json.load(open((D if (D/'weights18.json').exists() and __name__!='__main_bind__' else base)/'weights18.json'))
rows=json.load(open(D/'clips.json',encoding='utf8'))['rows']
if (D/'sculpt18.npy').exists():v=np.load(D/'sculpt18.npy')
def part(k):
 i=parts.index(k);return slice(b[i],b[i+1])
def skinprep():
 W=np.zeros((len(v),len(P)))
 for k,(js,w) in weights.items():W[part(k),[names.index(x) for x in js]]=w
 assert (W>0).sum(1).max()<=4
 return [(j,np.where(a>0)[0],a[a>0,None]) for j,a in enumerate(W.T) if a.any()]
def skin(t):
 out=np.zeros_like(v)
 for j,h,w in influences:out[h]+=((v[h]-P[j])@mat[t,j].T+pos[t,j])*w
 return out
influences=skinprep()
def frame(i,f):
 return next(x['start'] for x in rows if x['id']==i)+f-1
def gallery(file):
 code=(base/'src/view.py').read_text().split(' if extent>80:')[0].replace('size=1800','size=520').replace('Path(__file__).resolve().parents[1]','base')
 env=dict(base=base);exec(code+' return im',env)
 from PIL import Image,ImageDraw
 sheet=Image.new('RGB',(1040,1040))
 for m,(i,f) in enumerate([('AS00',1),('BS00',1),('36',3),('36',8),('36',10),('88',10),('88',40),('88',67),('40',10),('B06',14),('61',11),('S20',2),('AS00',1),('36',3),('36',8),('88',10)]):
  t=frame(i,f);p=skin(t);cen=pos[t,names.index('elbow_R')] if m>=12 else (0,89,pos[t,1,2]+12)
  pic=env['paint']('',-68 if m>=12 else -47,cen,21 if m>=12 else 102,v=p).resize((260,260));ImageDraw.Draw(pic).text((4,4),i+' F'+str(f),fill='black');sheet.paste(pic,(m%4*260,m//4*260))
 sheet.save(D/file)
if __name__=='__main__':gallery(sys.argv[1])




