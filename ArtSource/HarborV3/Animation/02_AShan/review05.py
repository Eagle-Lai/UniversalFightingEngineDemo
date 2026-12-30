from skin import *
from PIL import Image,ImageDraw
code=(base/'src/view.py').read_text().split(' if extent>80:')[0].replace('size=1800','size=1100').replace('Path(__file__).resolve().parents[1]','base')
env=dict(base=base);exec(code+' return im',env)
from PIL import ImageFont
def font(s):return ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',s)
for id,f,angle in [('AS00',1,-79),('BS00',1,84),('88',40,-68),('36',10,-65),('40',10,-61)]:
 t=frame(id,f);sheet=Image.new('RGB',(1304,824),(22,32,45));draw=ImageDraw.Draw(sheet)
 center0=pos[t,names.index('pelvis')].copy();center0[1]=86;center0[2]+=10
 for col in [0,1]:
  z=np.load(D/('keys.npz' if col else 'BeforeJoint05/keys.npz'));sk=skin.__globals__;sk['pos']=z['pos'];sk['mat']=z['mat'];sk['v']=np.load(D/'sculpt.npy') if col else np.load(D/'Round06/Stress/poses.npz')['points'][0].astype(float)
  p=skin(t);x=14+col*646
  draw.text((x,9),('修正前' if not col else '修正后')+'    /    '+id+'   F'+str(f),fill='#cae1f7' if not col else '#b6ec83',font=font(22))
  pic=env['paint']('',angle,center0,96,v=p).crop((272,0,855,1100)).resize((398,750),Image.Resampling.LANCZOS)
  sheet.paste(pic,(x,55))
  for m,k in enumerate(['elbow','knee']):
   j=names.index(k+('_L' if angle>0 else '_R'))
   center=sk['pos'][t,j]
   pic=env['paint']('',angle,center,20 if m==0 else 24,v=p).crop((0,0,1100,1100)).resize((245,245),Image.Resampling.LANCZOS)
   sheet.paste(pic,(x+391,100+350*m))
   draw.text((x+405,61+350*m),'肘部' if m==0 else '膝部',font=font(18),fill='#fafafa')
 sheet.save(D/('Review_'+id+'.jpg'),quality=96)

