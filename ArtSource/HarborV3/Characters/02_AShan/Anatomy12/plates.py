from studio import *
from scipy.ndimage import binary_dilation,binary_erosion
from scipy.spatial.transform import Rotation
q=np.load(H/'Readma.npy');warm='#ffbe90';cool='#9ce6cf';dim='#bccbdd'
def label(im,x,y,string,size=22,color=dim):
 dr=ImageDraw.Draw(im);font=ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',size)
 dr.text((x,y),string,font=font,anchor='lm',fill=color)
def align(t,s):
 C=t[part('arm'+sideKey(s))].reshape(36,24,3).mean(1)
 a=C[4];b=C[19];u=unit(b-a);d=np.array([0,-1,0]);axis=unit(np.cross(u,d))
 R=Rotation.from_rotvec(axis*np.arccos(u@d)).as_matrix()
 return (t-b)@R.T+[s*30,109,0]
def compare(k,name,file,angles,s=-1,mode=3,lined=False):
 cols=[]
 for A,text in angles:
  shots=[shot(align(m,s)if lined else m,k,s,A,mode)for m in [orig,q]]
  cols+=shots
 w,h=cols[0].size;W=len(cols)*(w+5)+14
 im=Image.new('RGB',(W,h+112),'#101c29')
 label(im,14,26,'02    阿闪    /    '+name,23,'#fff5e6')
 for i,p in enumerate(cols):
  x=9+i*(w+5);im.paste(p,(x,96));label(im,x+8,70,('11   旧版' if i%2==0 else '12   本版')+'   /   '+angles[i//2][1],20,cool if i%2 else warm)
 im.save(H/(file+'.jpg'),quality=96,subsampling=0)
def overlay():
 angles=[0,-55,-90,-145]
 im=Image.new('RGB',(1490,814),'#101c29')
 label(im,20,28,'阿闪   /   右肘中心重合，上臂方向对齐，保持原比例',22,'#fff5e6')
 label(im,817,28,'橙色   11 旧版',20,warm);label(im,1073,28,'绿色   12 本版',20,cool)
 for i,a in enumerate(angles):
  x=6+370*i
  mask=[]
  for m in [orig,q]:
   p=np.asarray(shot(align(m,-1),'arm',-1,a,4))
   mask.append((np.abs(p.astype(float)-p[0,0]).max(2)>100))
  b=np.zeros_like(p);b[:]=[31,47,66];b[mask[0]|mask[1]]=[56,72,86];b[mask[0]&mask[1]]=[91,105,117]
  for j,c in enumerate([(255,184,129),(124,255,198)]):
   m=mask[j];b[binary_dilation(m,iterations=2-j)&~binary_erosion(m,iterations=2-j)]=c
  im.paste(Image.fromarray(b),(x,64));label(im,x+145,778,['正面','前外侧','外侧','后外侧'][i],19)
 im.save(H/'Outline.png')
compare('arm','肩至指尖　原坐标、等比例、同一机位','Arm',[(0,'正面'),(-90,'外侧'),(-150,'后外侧')])
compare('arm','肩至指尖　左臂','ArmL',[(0,'正面'),(90,'外侧'),(150,'后外侧')],s=1)
compare('full','静态全身　同一机位','Body',[(0,'正面'),(-90,'外侧')],mode=0)
compare('leg','右膝　裤料外形','Knee',[(0,'正面'),(-90,'外侧'),(-180,'背面')])
compare('hand','右手　按掌心居中','Hand',[(-78,'手背'),(102,'手掌')],mode=0)
compare('hand','左手　按掌心居中','HandL',[(78,'手背'),(-102,'手掌')],s=1,mode=0)
sheet(q,'full',-1,[0,-48,-90,-180],0,'Model')
sheet(q,'upper',-1,[0,-50,-90,-135,-180],3,'Detail')
overlay()

