from neutral11 import *
def font(n):return ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',n)
def label(x,y,txt,color='#deebfb',size=22):draw.text((x,y),txt,fill=color,font=font(size),anchor='lm')
old=np.load(H/'Original.npy');new=np.load(H/'MayaRest.npy')
for k in ['arm','hand','leg','full']:
 panel=[];angles=(0,-42,-90,-138,180) if k not in ['hand','full'] else ((0,-45,-90,180) if k=='full' else (-5,-90,-142,126))
 for p in [old,new]:
  pic=render(p,k,angles=angles,mode=3 if k in ['arm','leg'] else 0)
  panel.append(pic)
 w,h=pic.size
 if k=='arm':
  cols=[render(p,k,angles=(0,-73,-124),mode=3) for p in [old,new]]
  sheet=Image.new('RGB',(1902,734),'#112030');draw=ImageDraw.Draw(sheet)
  for j,u in enumerate(cols):
   label(10+j*947,23,['上版    /    无动作','本版    /    无动作'][j],['#efdbbd','#c2ec8f'][j],24)
   sheet.paste(u,(10+j*947,46))
   for z,s in enumerate(['正面','前外侧','后外侧']):label(54+j*947+z*312,712,s)
  sheet.save(H/'UpperBody.jpg',quality=97)
 sheet=Image.new('RGB',(w+24,2*h+124),'#142130');draw=ImageDraw.Draw(sheet)
 for j in range(2):
  y=j*(h+56);sheet.paste(panel[j],(12,y+46))
  label(16,y+24,('上版' if j==0 else '新版')+'    /    '+dict(arm='肩至指端',hand='双手细节 · 右手',leg='裤腿与膝部',full='中性全身')[k]+'    ·    无动作',('#deebfb' if not j else '#c2ec8f'))
 sheet.save(H/(k+'Compare.jpg'),quality=96)
render(new,'full',angles=(0,-38,-90,180),mode=0).save(H/'NeutralViews.jpg',quality=97)
render(new,'hand',side='_L',angles=(10,90,138,-104),mode=0).save(H/'LeftHand.jpg',quality=96)
