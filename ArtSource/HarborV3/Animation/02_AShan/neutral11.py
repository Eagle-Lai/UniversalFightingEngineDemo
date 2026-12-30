from skin import *
from PIL import Image,ImageDraw,ImageFont
H=D/'Anatomy11'
code=(base/'src/view.py').read_text().split(' if extent>80:')[0].replace('size=1800','size=1000').replace('Path(__file__).resolve().parents[1]','base').replace('Frag=vec4(a,1.)','if(mode==3)a=vec3(.78,.76,.74)*(.48+key*.46+n.z*.10)+spec*.21;Frag=vec4(a,1.)')
env=dict(base=base);exec(code+' return im',env)
def render(pts,kind,side='_R',angles=(0,-55,-90,-145,-180),mode=3):
 pt=pts.copy()
 group={'arm':('arm','shoulder_cap','cuff','glove','lamp_case','lamp_glass','thumb','index','middle','ringFinger','little'),'hand':('cuff','glove','lamp_case','lamp_glass','thumb','index','middle','ringFinger','little'),'leg':('trousers','sock','sneaker','laces','sole','shoe_mark')}
 if kind!='full':
  for k in parts:
   if k not in [n+side for n in group[kind]]:pt[part(k)]=[900,900,900]
 extent,c,w,h={'arm':(40,[-30,106,3],312,648),'hand':(12,[-42,79,5],315,420),'leg':(36,[-13,58,0],285,554),'full':(94,[0,87,0],374,650)}[kind]
 if side=='_L':c[0]*=-1
 sheet=Image.new('RGB',(len(angles)*w,h))
 for i,a in enumerate(angles):
  pic=env['paint']('',a,c,extent,mode,v=pt)
  edge=int(500*w/h)
  pic=pic.crop((500-edge,0,500+edge,1000)).resize((w,h),Image.Resampling.LANCZOS)
  sheet.paste(pic,(i*w,0))
 return sheet
if __name__=='__main__':
 name=sys.argv[1];pts=np.load(H/(name+'.npy'))
 for k in sys.argv[2:]:
  render(pts,k,angles=(0,-45,-90,180) if k=='full' else (0,-50,-90,-135,-180),mode=0 if k in ['full','hand'] else 3).save(H/(name+k+'.jpg'),quality=95)
