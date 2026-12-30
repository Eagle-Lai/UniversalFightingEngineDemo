from skin import *
src=(D.parent/'Hinge16/compare16.py').read_text(encoding='utf8')
exec(src.split('def one(')[0])
sheet=Image.new('RGB',(4*288,4*288))
for r,(clip,f,s,leg) in enumerate([('36',10,'_R',0),('88',40,'_L',0),('28',6,'_R',1),('86',20,'_L',1)]):
 t=frame(clip,f)
 a,b,c=[pos[t,names.index(k+s)]for k in (['hip','knee','ankle'] if leg else ['shoulder','elbow','wrist'])]
 u=vec(b-a);d=vec(c-b);x=vec(u+d);y=vec(d-u);z=vec(np.cross(x,y))
 if leg:x,y=y,-x
 for l in range(2):
  v[:]=np.load(D/('sculpt.npy' if l else 'Before/sculpt.npy'))
  import skin as mod
  mod.weights=json.load(open(D/('weights.json' if l else 'Before/weights.json')))
  mod.influences=mod.skinprep();update(mod.skin(t))
  for h in range(2):
   ox=vec(x+.74*h*z);oz=vec(np.cross(ox,y))
   im=view((knee if leg else arm)[int(s=='_L')],288,b,18 if leg else 13,[ox,y,oz])
   ImageDraw.Draw(im).text((6,6),clip+' F'+str(f)+'  v'+str(16+l),fill='white')
   sheet.paste(im,((2*h+l)*288,r*288))
sheet.save('Compare.png')
