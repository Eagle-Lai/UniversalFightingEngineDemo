from skin import *
from PIL import Image,ImageDraw
code=(base/'src/view.py').read_text().split(' if extent>80:')[0].replace('size=1800','size=844').replace('Path(__file__).resolve().parents[1]','base')
env=dict(base=base);exec(code+' return im',env)
out=Image.new('RGB',(4*340,3*340))
for j,(i,f,s,a) in enumerate([('AS00',1,'R',90),('AS00',1,'R',130),('BS00',1,'L',-90),('BS00',1,'L',-140),('40',10,'R',110),('51',9,'R',130),('88',40,'L',-75),('B18',12,'L',-125),('36',8,'R',90),('36',10,'R',55),('S03',3,'L',-105),('AS00',1,'L',-70)]):
 t=frame(i,f);p=skin(t);cen=pos[t,names.index(('wrist_' if j in [1,3] else 'elbow_')+s)]
 im=env['paint']('',a,cen,19 if j in [1,3] else 28,0,v=p).resize((340,340))
 ImageDraw.Draw(im).text((5,5),i+' '+str(f),fill='black')
 out.paste(im,(340*(j%4),340*(j//4)))
out.save(D/(sys.argv[1]+'.jpg'),quality=95)
