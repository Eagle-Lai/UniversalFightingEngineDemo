from elbow import *
from PIL import Image,ImageDraw,ImageFont
base=shape.base
code=(base/'src/view.py').read_text().split(' if extent>80:')[0].replace('size=1800','size=1536').replace('Path(__file__).resolve().parents[1]','base').replace('Frag=vec4(a,1.)','if(mode==3)a=vec3(.89,.89,.90)*(.52+.33*max(0.,dot(n,normalize(vec3(-.54,.7,.55))))+.155*n.z);Frag=vec4(a,1.)').replace('fb.clear(.81,.855,.905,1)','fb.clear(.335,.337,.35,1)')
env=dict(base=base);exec(code+' return im',env)
def title(im,x,y,t,c='#bfcbd8',n=21):
 ImageDraw.Draw(im).text((x,y),t,fill=c,font=ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',n),anchor='lm')
def frame(v,angle,ctr,extent,w,h,solo=False,mode=3):
 pts=v.copy()
 if solo:
  for k in shape.parts:
   if k!='arm_L':pts[part(k)]=[888,888,888]
 p=env['paint']('',angle,ctr,extent,mode,v=pts)
 return p.crop((0,768-768*h//w,1536,768+768*h//w)).resize((w,h),Image.Resampling.LANCZOS) if w>=h else p.crop((768-768*w//h,0,768+768*w//h,1536)).resize((w,h),Image.Resampling.LANCZOS)
def compare(v,name,spec):
 cells=[]
 for a,ctr,extent,w,h,solo,label in spec:
  for i,q in enumerate([orig,v]):
   p=frame(q,a,ctr,extent,w,h,solo)
   cells.append((p,label,i))
 im=Image.new('RGB',(sum(t.width+5 for t,l,i in cells)+13,h+67),'#122031')
 x=9
 for p,label,i in cells:
  title(im,x+8,28,('13  上版' if not i else '14  加强版')+'   /   '+label,'#b3e6d6' if i else '#f2d1a8',20)
  im.paste(p,(x,57));x+=p.width+5
 im.save(H/(name+'.jpg'),quality=96,subsampling=0)
if __name__=='__main__':
 name=sys.argv[1];v=np.load(H/(name+'.npy'))
 compare(v,'Elbows',[(90,[27,108,0],19,295,530,True,'右视图'),(180,[27,108,0],19,295,530,True,'背面'),(0,[27,108,0],19,295,530,True,'正面')])
 compare(v,'Side',[(90,[0,110,2.8],36,555,790,False,'侧面')])
 compare(v,'Front',[(0,[0,111,0],45,768,552,False,'正面')])
 compare(v,'Back',[(180,[0,111,0],45,768,552,False,'背面')])

