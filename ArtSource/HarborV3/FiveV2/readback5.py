from bake2 import *
import struct
c.evaluationManager(mode='off');c.undoInfo(state=False)
B=json.loads((W/'book.json').read_text('utf8'));dest=W/sys.argv[1];dest.mkdir()
for path in sorted((W/'Compatible01').glob('*.fbx'))+[W/'Bake05'/(n+'.fbx') for n,h in roles.values()]:
 i=next((j for j,(n,h) in roles.items() if path.stem==n),None)
 old=i is None
 if old:i=int(path.stem[:2])
 c.file(new=True,f=True);c.currentUnit(time='ntscf');c.file(path.as_posix(),i=True,type='FBX',executeScriptNodes=False)
 names=['pelvis','spine','chest','neck','head'] if old else ['Hip','Spine','Chest','Neck','Head']
 for suffix in ['_L','_R']:
  names.extend(k+suffix for k in (['shoulder','elbow','wrist','hip','knee','ankle','toe'] if old else ['Shoulder','Elbow','Wrist','Thigh','Knee','Foot','Toe']))
 prefix=c.ls('*:J_'+names[0],'J_'+names[0])[0][:-len(names[0])]
 nodes=[dag(prefix+k) for k in names]
 total=sum(r['total']+1 for r in B[str(i)])
 with (dest/('%02d.bin'%i)).open('xb') as file:
  for t in range(1,total+1):
   c.currentTime(t)
   v=[round(10*x) for node in nodes for x in list(node.inclusiveMatrix())[12:15]]
   file.write(struct.pack('<57h',*v))
 print('READ',i,total,flush=True)
ms.uninitialize()

