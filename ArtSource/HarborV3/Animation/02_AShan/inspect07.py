from skin import *
from PIL import Image,ImageDraw
code=(base/'src/view.py').read_text().split(' if extent>80:')[0].replace('size=1800','size=530').replace('Path(__file__).resolve().parents[1]','base')
env=dict(base=base);exec(code+' return im',env)
sheet=Image.new('RGB',(1120,1120))
for y,(id,f,ang) in enumerate([('AS00',1,-76),('BS00',1,80),('36',8,-104),('88',40,-54)]):
 t=frame(id,f);p=skin(t)
 for x,key in enumerate(['elbow','knee','elbow','knee']):
  s='_R' if ang<0 else '_L'
  angle=ang if x<2 else ang*1.7
  pic=env['paint']('',angle,pos[t,names.index(key+s)],20 if key=='elbow' else 26,v=p).resize((280,280))
  sheet.paste(pic,(x*280,y*280))
sheet.save(D/sys.argv[1],quality=95)
