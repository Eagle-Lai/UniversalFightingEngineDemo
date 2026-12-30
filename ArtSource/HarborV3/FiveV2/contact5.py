from bake2 import *
i=int(sys.argv[1]);dest=W/sys.argv[2];n,h=roles[i]
c.evaluationManager(mode='off');c.undoInfo(state=False)
rows=json.loads((W/'book.json').read_text('utf8'))[str(i)]
motions=json.loads((W/'Library04'/(n+'.json')).read_text())
assert len(motions)==210
finale=json.loads((W/'Last01'/(n+'.json')).read_text())[0]['frames']
index=next(j for j,m in enumerate(rows) if m['id']=='88')
assert len(finale)==rows[index]['total']
motions[index]={k:[v[k] for v in finale] for k in finale[0]}
if i==5:
 feet=json.loads((W/'Last01'/(n+'.qa')).read_text())
 for j,point in enumerate(motions[index]['offset']):
  point[1]-=min(feet[j][3:5])
def measure(final):
 sets=[om.MFnMesh(dag(x)) for x in c.ls(type='mesh',ni=True,l=True)]
 assert len(sets)==len(json.loads((W/(n+'.parts3')).read_text())['meshes'])
 log={}
 for m,track in zip(rows,motions):
  k=m['id'];frames=[]
  for f in range(m['total']+int(final)):
   c.currentTime(m['start']+f)
   y=min(x.boundingBox.min.y for x in sets)
   frames.append(round(y,5))
   if not final and y<-.0001:track['offset'][f][1]+=.002-y
  log[k]=frames
 (dest/(n+('.after' if final else '.before'))).write_text(json.dumps(log))
 print('QA',n,final,min(map(min,log.values())),sum(min(a)<-.05 for a in log.values()),flush=True)
rig=W/'Rig04'/(n+'.ma');populate(rows,motions,rig)
c.file(rename=(dest/(n+'_before.ma')).as_posix());c.file(save=True,type='mayaAscii')
measure(False);populate(rows,motions,rig);export(dest,n,rows)
c.file((dest/(n+'.ma')).as_posix(),o=True,f=True,executeScriptNodes=False);measure(True)
ms.uninitialize()


