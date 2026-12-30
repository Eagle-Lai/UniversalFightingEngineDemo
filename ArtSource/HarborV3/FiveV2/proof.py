from sheet3 import *
dest=W/sys.argv[1]
for i,n in roles.items():
 frames=sorted(dest.glob(n+'_*.pose'),key=lambda p:tuple(map(int,p.stem.split('_')[1:])))
 im=Image.new('RGB',(360*len(frames),410),(23,33,45));draw=ImageDraw.Draw(im)
 for j,p in enumerate(frames):
  data=json.loads(p.read_text())
  im.paste(render(n,-64,360,380,1.74,101,posed=data),(360*j,0));draw.text((360*j+12,388),p.stem.replace('_','   ',1).replace('_','   F'),fill='white')
  for s in ['L','R']:
   y=min(x[1] for k,r in data.items() if k.startswith('Foot_'+s) for x in r)
   if abs(y)>.2:print(p.stem,s,round(y,2))
 assert not (dest/(n+'.jpg')).exists()
 im.save(dest/(n+'.jpg'),quality=93)
