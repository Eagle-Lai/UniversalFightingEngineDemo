from skin import *
from PIL import Image,ImageDraw
code=(base/'src/view.py').read_text().split(' if extent>80:')[0].replace('size=1800','size=760').replace('Path(__file__).resolve().parents[1]','base')
env=dict(base=base);exec(code+' return im',env)
out=Image.new('RGB',(4*340,4*340))
raw=np.load(D/'StressKeys08.npz')
for j,(i,f,a) in enumerate([('AS00',1,56),('AS00',1,90),('BS00',1,45),('BS00',1,90),('A07',4,74),('B03',13,51),('36',8,62),('36',10,61),('40',10,74),('88',10,49),('88',40,56),('88',68,54),('Review',1,55),('Review',44,55),('Review',68,55),('Review',78,10)]):
 if i=='Review':skin.__globals__.update(mat=raw['mat'],pos=raw['pos']);t=f-1
 else:t=frame(i,f)
 p=skin(t);cen=(p.max(0)+p.min(0))*.5
 im=env['paint']('',a,cen,max(83,np.ptp(p,axis=0).max()*.54),0,v=p).resize((340,340))
 ImageDraw.Draw(im).text((5,5),i+' '+str(f),fill='black')
 out.paste(im,(340*(j%4),340*(j//4)))
out.save(D/(sys.argv[1]+'.jpg'),quality=95)
