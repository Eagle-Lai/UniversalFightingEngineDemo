from PIL import Image,ImageDraw
from pathlib import Path
import csv
a=list(csv.reader(open('Review197.csv',encoding='utf-8-sig')))[1:]
for page in range(10):
 out=Image.new('RGB',(1110,10*82),'#172333')
 for i in range(page*20,min(len(a),page*20+20)):
  x=(i%2)*555;y=i%20//2*82
  d=ImageDraw.Draw(out);d.text((x,y+27),a[i][0],fill='#ffee95')
  im=Image.open('review/%03d.jpg'%i);out.paste(im.resize((312,78)),(x+40,y))
  poses=sorted(Path('poses').glob('%03d_*.jpg'%i))
  if poses:
   for j,p in enumerate([poses[0],poses[len(poses)//2],poses[-1]]):out.paste(Image.open(p).resize((66,66)),(x+353+66*j,y+6))
 out.save('grid%d.jpg'%page,quality=95)
for i in [5,17]:
 for m,j in [(min,i),(max,i+2)]:
  old=[m(float(x[j]),float(x[j+6])) for x in a];new=[m(float(x[j+1]),float(x[j+7])) for x in a]
  print(m(old),m(new),sum(x>y+1e-6 for x,y in zip(new,old)),sum(x<y-1e-6 for x,y in zip(new,old)),a[new.index(m(new))][0])

