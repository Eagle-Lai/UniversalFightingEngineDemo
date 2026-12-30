from skin import *
from PIL import Image,ImageDraw
code=(base/'src/view.py').read_text().split(' if extent>80:')[0].replace('size=1800','size=720').replace('Path(__file__).resolve().parents[1]','base')
env=dict(base=base);exec(code+' return im',env)
from PIL import ImageFont
def font(s):return ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',s)
import subprocess
old=np.load(D/'BeforeJoint05/keys.npz')
sets=[(old['pos'],old['mat'],np.load(D/'Round06/Stress/poses.npz')['points'][0].astype(float)),(pos,mat,v)]
def title(txt,pt,dim=23,color='#DDE6EE'):
 draw.text(pt,txt,font=font(dim),fill=color,anchor='lm')
process=subprocess.Popen(['ffmpeg','-loglevel','error','-y','-f','rawvideo','-pix_fmt','rgb24','-s','1280x800','-r','30','-i','-','-an','-vcodec','libx264','-crf','16','-pix_fmt','yuv420p','-movflags','+faststart',str(D/'JointReview.mp4')],stdin=subprocess.PIPE)
for id,angle,count in [('AS00',-79,30),('59',-73,17),('BS00',81,25),('36',-72,20),('AS04',-72,32),('B06',-74,37),('88',-82,75),('40',-63,27)]:
 row=next(x for x in rows if x['id']==id)
 for f in range(1,count+1):
  t=frame(id,f);sheet=Image.new('RGB',(1280,800),(21,31,43));draw=ImageDraw.Draw(sheet)
  title('02   阿闪     /     '+id+'   '+row['name'],(24,32),28);title('F '+str(f).zfill(3)+'   /   '+str(row['total']).zfill(3),(1080,32),22)
  for col,(ps,mt,vt) in enumerate(sets):
   sk=skin.__globals__;sk['pos']=ps;sk['mat']=mt;sk['v']=vt
   p=skin(t);x=14+col*633
   title(('修正前' if not col else '修正后'),(x,83),22,'#cae1f7' if not col else '#b6ec83')
   center=(p.min(0)+p.max(0))/2;center[1]=88
   pic=env['paint']('',angle,center,105,v=p).crop((140,0,580,720)).resize((399,655),Image.Resampling.LANCZOS)
   sheet.paste(pic,(x,110))
   for m,k in enumerate(['elbow','knee']):
    j=names.index(k+('_L' if angle>0 else '_R'))
    pic=env['paint']('',angle,ps[t,j],23 if m==0 else 27,v=p).resize((210,210),Image.Resampling.LANCZOS)
    sheet.paste(pic,(x+406,162+310*m))
    title('肘部' if m==0 else '膝部',(x+412,131+310*m),18)
  for _ in range(2 if id in ('36','59','88','B06','40') else 1):process.stdin.write(sheet.tobytes())
process.stdin.close();assert process.wait()==0

