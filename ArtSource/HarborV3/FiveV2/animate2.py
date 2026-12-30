from bind4 import *
import maya.mel as mel
dest=W/sys.argv[1]
for i,(n,h) in roles.items():
 c.file(new=True,f=True);c.currentUnit(time='ntscf')
 c.file((W/'Rig04'/(n+'.ma')).as_posix(),reference=True,namespace='F',executeScriptNodes=False)
 c.setAttr('F:Controls.visibility',0)
 seq=json.loads((dest/(n+'.json')).read_text());start=1
 for clip in seq:
  clip['start']=start;frames=clip['frames'];total=len(frames)
  for k in frames[0]:
   obj='F:CTRL_'+('Hip' if k=='offset' else k)
   for j,x in enumerate('XYZ'):
    attr=('translate' if k=='offset' else 'rotate')+x;values=[r[k][j] for r in frames]
    for t in (range(total+1) if max(values)-min(values)>.0001 else [0,total]):
     c.setKeyframe(obj,at=attr,t=start+t,v=values[min(t,total-1)],itt='linear',ott='linear')
  start+=total+1
 c.playbackOptions(min=1,max=start-1,ast=1,aet=start-1);c.currentTime(1)
 out=dest/(n+'.ma');assert not out.exists()
 c.file(rename=out.as_posix());c.file(save=True,type='mayaAscii');c.file(out.as_posix(),o=True,f=True,executeScriptNodes=False)
 meshes=json.loads((W/(n+'.parts3')).read_text())['meshes']
 def read():return {k:[[p.x,p.y,p.z] for p in points('F:'+label(k))] for k in meshes}
 log=[]
 for clip in seq:
  for f in range(1,len(clip['frames'])+2):
   t=clip['start']+f-1;c.currentTime(t);floor=[min(p.y for k in meshes if k.startswith('Foot_'+s) for p in points('F:'+label(k))) for s in ['L','R']]
   log.append([clip['id'],f,t,*floor,*[c.xform('F:J_'+k,ws=True,q=True,t=True) for k in ['Wrist_L','Wrist_R','Foot_L','Foot_R']]])
   if f in clip['marks']:(dest/(n+'_'+clip['id']+'_'+str(f)+'.pose')).write_text(json.dumps(read()))
 (dest/(n+'.qa')).write_text(json.dumps(log))
 print('TEST',n,len(log),min(min(r[3:5]) for r in log),max(min(r[3:5]) for r in log),flush=True)
ms.uninitialize()

