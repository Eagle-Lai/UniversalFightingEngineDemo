from skin import *
from PIL import Image,ImageDraw
code=(base/'src/view.py').read_text().split(' if extent>80:')[0].replace('size=1800','size=760').replace('Path(__file__).resolve().parents[1]','base')
env=dict(base=base);exec(code+' return im',env)
def unit(q):return q/np.linalg.norm(q)
def shot(p,P,s):
 a,b,c=[P[names.index(k+'_'+s)]for k in ('shoulder','elbow','wrist')]
 u=unit(b-a);d=unit(c-b);x=unit(u+d);y=unit(d-u);z=np.cross(x,y)
 q=(p-b)@np.stack((x,y,z),1)
 for k in parts:
  if k not in ['arm_'+s,'cuff_'+s,'glove_'+s,'shoulder_cap_'+s]:q[part(k)]=900
 im=env['paint']('',0,[0,10,0],23,0,v=q).resize((320,320));return im
out=Image.new('RGB',(1280,640))
for j,(i,f,s)in enumerate([('AS00',1,'R'),('BS00',1,'L'),('36',10,'R'),('88',40,'L'),('stress',10,'R'),('stress',56,'L'),('stress',6,'L'),('stress',80,'R')]):
 if j==4:
  zz=np.load(D/'StressKeys08.npz');skin.__globals__.update(mat=zz['mat'],pos=zz['pos'])
 t=frame(i,f) if j<4 else f-1
 im=shot(skin(t),skin.__globals__['pos'][t],s)
 ImageDraw.Draw(im).text((5,5),i+' '+str(f)+s,fill='black')
 out.paste(im,(320*(j%4),320*(j//4)))
out.save(D/(sys.argv[1]+'.jpg'),quality=94)
