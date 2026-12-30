from bind3 import *
dest=W/sys.argv[2];dest.mkdir()
for i,(n,h) in roles.items():
 c.file((W/sys.argv[1]/(n+'.ma')).as_posix(),o=True,f=True,executeScriptNodes=False)
 meshes=json.loads((W/(n+'.parts3')).read_text())['meshes']
 def read():return {k:[[p.x,p.y,p.z] for p in points(label(k))] for k in meshes}
 aux={0:{'Knot':22,'Rope':6},1:{},3:{'Fold_L':-25,'Fold_R':25},4:{'Tail2':26,'Tail4':17,'Jaw':14},5:{'Curl_L':17,'Curl_R':-17}}[i]
 for b,v in aux.items():c.setAttr('J_'+b+'.rotate'+('Y' if b.startswith('Tail') else 'X'),v)
 for sign,su in [(1,'_L'),(-1,'_R')]:
  c.setAttr('J_Elbow'+su+'.ry',-sign*105)
  c.setAttr('J_Knee'+su+'.rx',115)
 pose=read();stats={}
 for k,r in meshes.items():
  e={(min(x,y),max(x,y)) for f in r['f'] for x,y in zip(f,f[1:]+f[:1])}
  p=pose[k];q=r['p']
  vals=[math.dist(p[x],p[y])/math.dist(q[x],q[y]) for x,y in e if math.dist(q[x],q[y])>.05]
  stats[k]=[round(min(vals),4),round(max(vals),4),sum(v<.5 or v>1.7 for v in vals),round(max(math.dist(x,y) for x,y in zip(p,q)),3)]
 print(n,[(k,v) for k,v in stats.items() if v[2] or k.startswith(('Tail/Tail','Neck/Knot','Head/Curl','Arm_L/Fold'))][:14])
 (dest/(n+'.json')).write_text(json.dumps(stats,indent=1));(dest/(n+'.pose')).write_text(json.dumps(pose))
ms.uninitialize()
