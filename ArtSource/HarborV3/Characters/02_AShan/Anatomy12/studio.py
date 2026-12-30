from shape import *
from PIL import Image,ImageDraw,ImageFont
import sys
code=(base/'src/view.py').read_text().split(' if extent>80:')[0].replace('size=1800','size=1320').replace('Path(__file__).resolve().parents[1]','base').replace('Frag=vec4(a,1.)','if(mode==3){vec3 L2=normalize(vec3(-.79,.70,.43));a=vec3(.77,.756,.738)*(.395+max(0.,dot(n,L2))*.63+pow(1.-abs(n.z),3.)*.24)+spec*.26;}if(mode==4)a=vec3(0.);Frag=vec4(a,1.)')
env=dict(base=base);exec(code+' return im',env)
groups={'hand':['glove','cuff','thumb','index','middle','ringFinger','little','lamp_glass','lamp_case'],'leg':['trousers','sock'],'upper':['arm','shoulder_cap']}
groups['arm']=groups['upper']+groups['hand']
def shot(q,k='arm',s=-1,angle=0,mode=3):
 m=q.copy()
 if k!='full':
  for n in parts:
   if n not in [j+sideKey(s) for j in groups[k]]:m[part(n)]=900
 extent,c,w,h={'arm':(41,[s*30,105,2],368,684),'hand':(12.7,[s*40,79,3],353,465),'upper':(33,[s*28,112,1],352,706),'leg':(21,[s*12,49,1],338,494),'full':(91,[0,87,0],383,675)}[k]
 if k=='hand':
  c=(m[part('glove'+sideKey(s))].mean(0)+m[part('middle'+sideKey(s))][129])*.5
  c[1]+=3.
 pic=env['paint']('',angle,c,extent,mode,v=m);e=round(pic.height*.5*w/h)
 return pic.crop((660-e,0,660+e,1320)).resize((w,h),Image.Resampling.LANCZOS)
def sheet(q,k,s,angles,mode,file):
 shots=[shot(q,k,s,a,mode)for a in angles]
 w,h=shots[0].size; im=Image.new('RGB',(len(shots)*w,h))
 for i,p in enumerate(shots):im.paste(p,(i*w,0))
 im.save(H/(file+'.jpg'),quality=95)
if __name__=='__main__':
 q=np.load(H/'design.npy')
 for k in sys.argv[1:]:
  sheet(q,k,-1,[0,-45,-90,-135,-180] if k!='full' else [0,-55,-90,-180],0 if k in ['full','hand'] else 3,'Study'+k)

