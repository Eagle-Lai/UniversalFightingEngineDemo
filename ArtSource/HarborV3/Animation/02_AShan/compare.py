from skin import *
from PIL import Image,ImageDraw
code=(base/'src/view.py').read_text().split(' if extent>80:')[0].replace('size=1800','size=640').replace('Path(__file__).resolve().parents[1]','base')
env=dict(base=base);exec(code+' return im',env)
sheet=Image.new('RGB',(1200,1200))
for row,(id,f,angle) in enumerate([('AS00',1,-78),('BS00',1,87),('36',10,-55),('88',40,-70)]):
 t=frame(id,f)
 for col in [0,1]:
  z=np.load(D/('keys.npz' if col else 'BeforeJoint05/keys.npz'));sk=skin.__globals__;sk['pos']=z['pos'];sk['mat']=z['mat'];sk['v']=np.load(D/'sculpt.npy') if col else bind['points'][0].astype(float)
  p=skin(t)
  for j,k in enumerate(['elbow','knee']):
   center=sk['pos'][t,names.index(k+('_L' if angle>0 else '_R'))]
   pic=env['paint']('',angle,center,24 if j==0 else 27,v=p).resize((300,300))
   ImageDraw.Draw(pic).text((8,8),id+' F'+str(f)+('  AFTER' if col else '  BEFORE'),fill='black')
   sheet.paste(pic,((col+j*2)*300,row*300))
sheet.save(D/sys.argv[1])
