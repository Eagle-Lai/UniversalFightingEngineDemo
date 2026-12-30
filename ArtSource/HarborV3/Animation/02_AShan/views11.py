from skin import *
from PIL import Image,ImageDraw,ImageFont
L=D/'JointPlay';H=D/'Anatomy11';O=H/'OriginalPlay'
def font(n):return ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',n)
def title(draw,x,y,s,size=22,c='#DDE8F1'):draw.text((x,y),s,font=font(size),fill=c,anchor='lm')
def photo(n,root=L):return Image.open(root/(n+'.jpg')).convert('RGB')
im=Image.new('RGB',(1444,632),'#121e2e');dr=ImageDraw.Draw(im)
for i,(az,label) in enumerate([(180,'正面'),(135,'前侧'),(90,'侧面'),(0,'背面')]):
 v0=photo('HeroRest_'+str(az));im.paste(v0.crop((151,0,809,1120)).resize((350,596),Image.Resampling.LANCZOS),(6+360*i,36))
 title(dr,12+360*i,17,'Unity    /    '+label,18)
im.save(H/'UnityRest.jpg',quality=95)
for file,items in [('Flex',[('elbow_R_AS00F1_15','肩至肘 · 右侧'),('elbow_L_BS00F1_15','左侧屈肘'),('knee_R_AS00F1_-25','右膝'),('knee_R_88F40_15','抬膝')]),('Guards',[('HeroAS00F1_12','架势一'),('HeroBS00F1_12','架势二'),('Hero36F10_12','快光'),('Hero88F40_12','极速折返')])]:
 im=Image.new('RGB',(1500,990 if file=='Guards' else 858),'#142130');dr=ImageDraw.Draw(im)
 for y,base in enumerate([O,L]):
  for i,(n,label) in enumerate(items):
   pic=photo(n,base);a=round(364*pic.height/pic.width);top=8+y*(a+54)
   im.paste(pic.resize((364,a),Image.Resampling.LANCZOS),(8+374*i,top+40))
   title(dr,10+374*i,top+18,('上版' if not y else '本版')+'  /  '+label,20,'#d6e6f5' if not y else '#c0f1a3')
 im.save(H/(file+'.jpg'),quality=95)

