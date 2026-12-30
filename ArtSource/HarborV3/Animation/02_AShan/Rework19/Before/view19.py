from pathlib import Path
import sys
v18=True
D=Path(__file__).resolve().parent
src=(D.parent.parent/'Hinge16/compare16.py').read_text(encoding='utf8').split('def one(')[0]
if v18:src=src.replace('from skin import','from oldskin import').replace("base/'02_AShan_mesh.npz'","D/'mesh18.npz'")
exec(src)
def shot(t,s,leg,n=288):
 a,b,c=[pos[t,names.index(k+s)]for k in (['hip','knee','ankle'] if leg else ['shoulder','elbow','wrist'])]
 u=vec(b-a);d=vec(c-b);x=vec(u+d);y=vec(d-u);z=vec(np.cross(x,y))
 if leg:x,y=y,-x
 return view((knee if leg else arm)[int(s=='_L')],n,b,20 if leg else 16,[x,y,z])
if __name__=='__main__':
 sheet=Image.new('RGB',(288*2,4*288))
 for i,(clip,f,s,leg) in enumerate([('36',10,'_R',0),('S20',1,'_L',0),('B14',8,'_R',0),('49',7,'_L',0),('28',6,'_R',1),('86',20,'_L',1),('A01',9,'_L',1),('27',6,'_R',1)]):
  t=frame(clip,f);update(skin(t));im=shot(t,s,leg)
  ImageDraw.Draw(im).text((8,8),clip+' F'+str(f)+'  v'+str(18+int("old" not in sys.argv)),fill='white')
  sheet.paste(im,(288*(i%2),288*(i//2)))
 sheet.save('new.png' if 'old' not in sys.argv else 'old.png')
 if 'old' not in sys.argv:
  pic=Image.new('RGB',(1152,1152));old=Image.open('old.png')
  for j in range(2):
   for l,img in enumerate([old,sheet]):pic.paste(img.crop((j*288,0,(j+1)*288,1152)),((2*j+l)*288,0))
  pic.save('Comparison19.png')



