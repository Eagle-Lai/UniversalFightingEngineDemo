from bind4 import *
c.evaluationManager(mode='off');c.undoInfo(state=False)
B=json.loads((W/'book.json').read_text('utf8'));dest=W/sys.argv[2];dest.mkdir()
for i,(n,h) in roles.items():
 c.file((W/sys.argv[1]/(n+'.ma')).as_posix(),o=True,f=True,executeScriptNodes=False)
 parts=json.loads((W/(n+'.parts3')).read_text())['meshes']
 sets=[[om.MFnMesh(shape('F:'+label(k))) for k in parts if k.startswith(s)] for s in ['Foot_L','Foot_R','Head/','Body/','Hand_L','Hand_R','Leg_L','Leg_R','Arm_L','Arm_R','Tail/']]
 log={}
 for m in B[str(i)]:
  frames=[];key=m['id']
  for t in range(m['start'],m['start']+m['total']+1):
   c.currentTime(t)
   floor=[round(min((o.boundingBox.min.y for o in group),default=1e4),5) for group in sets]
   frames.append(floor)
  log[key]=frames
 (dest/(n+'.json')).write_text(json.dumps(log))
 print(n,sum(min(map(min,r))<-.05 for r in log.values()),min(min(map(min,r)) for r in log.values()),flush=True)
ms.uninitialize()
