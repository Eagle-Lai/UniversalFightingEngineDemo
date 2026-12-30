from sheet3 import *
for i,n in roles.items():
 dest=W/'Stress04'/(n+'.jpg');assert not dest.exists()
 im=Image.new('RGB',(1200,660))
 for j,b in enumerate(['Stress03','Stress04']):
  pose=json.loads((W/b/(n+'.pose')).read_text())
  for k,(angle,cy) in enumerate([(75,55),(20,136)]):
   im.paste(render(n,angle,600,330,5,cy,posed=pose),(600*j,330*k))
 im.save(dest,quality=93)
 print(n,flush=True)
