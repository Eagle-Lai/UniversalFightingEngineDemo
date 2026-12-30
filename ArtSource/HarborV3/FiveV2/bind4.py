from model3 import *
import math
# hip spine chest neck head, left and right limb chains
spec={0:([0,None,9,28,29],1,5,11,31,3),1:([0,13,14,15,16],3,8,34,58,4),3:([0,10,11,31,33],1,5,13,35,3),4:([0,1,10,None,11],2,6,13,31,3),5:([0,9,10,30,31],1,5,12,37,3)}
def shape(t):return dag(c.listRelatives(t,s=True,ni=True,f=True)[0])
def points(t):return om.MFnMesh(shape(t)).getPoints(om.MSpace.kWorld)
def rig(i,dest):
 n,h=roles[i];d=json.loads((W/(n+'.json')).read_text());a=json.loads((W/(n+'.parts3')).read_text())
 check=verify(i,W/'Model03'/(n+'.ma'));assert not any(check['faults'].values())
 body,legL,legR,armL,armR,stride=spec[i];P=d['bind'];J={};mapping={}
 def joint(name,parent,pos):
  node='J_'+name
  if isinstance(pos,int):mapping[pos]=node;pos=P[pos]
  c.createNode('joint',n=node,**({'p':'J_'+parent} if parent else {}))
  c.setAttr(node+'.radius',.6 if len(name)>7 else 1.5);c.xform(node,ws=True,t=pos)
  assert math.dist(c.xform(node,q=True,ws=True,t=True),pos)<1e-4
  J[node]=pos
 def chainJ(names,parent,ids):
  for k,b in zip(names,ids):joint(k,parent,b);parent=k
 joint('Root',None,[0,0,0])
 for b in [1,3]:
  if body[b]==None:body[b]=[(x+y)*.5 for x,y in zip(P[body[b-1]],P[body[b+1]])]
 chainJ('Hip Spine Chest Neck Head'.split(),'Root',body)
 for su,leg,arm in [('_L',legL,armL),('_R',legR,armR)]:
  chainJ([k+su for k in ['Thigh','Knee','Foot','Toe']],'Hip',range(leg,leg+4))
  joint('Clavicle'+su,'Chest',[P[arm][0]*.32,P[arm][1],P[arm][2]])
  chainJ([k+su for k in ['Shoulder','Elbow','Wrist']],'Clavicle'+su,range(arm,arm+3))
  for j,digit in enumerate(['Thumb','Index','Middle','Ring','Pinky'] if i==4 else ['Index','Middle','Pinky','Ring','Thumb']):
   base=arm+3+stride*j+int(i==4 and su=='_R')
   ids=[k for k in range(base,base+3) if i!=0 or j!=4 or k<arm+17]
   chainJ([digit+str(u)+su for u in range(1,4)],'Wrist'+su,ids)
  if i==3:joint('Fold'+su,'Clavicle'+su,P[arm]);mapping[arm-1]='J_Clavicle'+su
  if i==5:joint('Curl'+su,'Head',[10 if su=='_L' else -10,155,-3])
 if i==0:joint('Rope','Chest',[0,158,0]);joint('Knot','Rope',[0,154,21])
 if i==4:
  joint('Jaw','Head',[0,179,3]);chainJ(['Tail%d'%j for j in range(9)],'Hip',a['tail'])
 assert all(abs(c.getAttr(k+'.scale'+ax)-1)<1e-6 for k in J for ax in 'XYZ')
 def weights(key,r,j):
  x,y,z=r['p'][j]
  if key.startswith('Tail/'):
   u=(j//16+(int(key[11:]) if 'Stripe' in key else 0))/6;l=min(int(u),7)
   return {'J_Tail%d'%l:1-u+l,'J_Tail%d'%(l+1):u-l}
  if 'Knot' in key:return {'J_Knot':1}
  if 'Rope' in key:return {'J_Rope':1}
  if 'FoldPlate' in key:return {'J_Fold_'+key[4]:1}
  if 'Curl' in key:return {'J_Curl_'+key[-1]:1}
  if i==4 and key.startswith('Head/') and y<177 and z>4:
   w=min(1,(177-y)/5)*min(1,(z-4)/8);return {'J_Head':1-w,'J_Jaw':w}
  row={mapping[b]:w for b,w in d['weights'][r['src'][j]]}
  if len(row)==2:
   for segment,other,ratio in [('Thigh','Knee',.26),('Shin','Thigh',.26),('Bicep','Elbow',.53),('Forearm','Shoulder',.55)]:
    if key.endswith('/'+segment):
     bone='J_'+other+'_'+key.split('/')[0][-1]
     if bone in row:
      second=next(q for q in row if q!=bone)
      row[second]+=row[bone]*(1-ratio);row[bone]*=ratio
  return row
 for k,r in a['meshes'].items():
  t=label(k);rows=[weights(k,r,j) for j in range(len(r['p']))];bones=sorted(set().union(*rows))
  sk=c.skinCluster(bones,t,tsb=True,mi=4,sm=1,n='SK_'+t)[0]
  fn=oa.MFnSkinCluster(om.MSelectionList().add(sk).getDependNode(0));inf=[x.partialPathName() for x in fn.influenceObjects()]
  ic=om.MFnSingleIndexedComponent();comp=ic.create(om.MFn.kMeshVertComponent);ic.setCompleteData(len(rows))
  fn.setWeights(shape(t),comp,om.MIntArray(range(len(inf))),om.MDoubleArray([row.get(b,0)/sum(row.values()) for row in rows for b in inf]),True)
  saved,nb=fn.getWeights(shape(t),comp)
  assert all(abs(sum(saved[l:l+nb])-1)<1e-5 for l in range(0,len(saved),nb))
 out=dest/(n+'.ma');assert not out.exists();c.select(clear=True);c.file(rename=out.as_posix());c.file(save=True,type='mayaAscii');c.file(out.as_posix(),o=True,f=True,executeScriptNodes=False)
 meshes=[label(k) for k in a['meshes']]
 def error():return max(math.dist((p.x,p.y,p.z),q) for k,r in a['meshes'].items() for p,q in zip(points(label(k)),r['p']))
 e=error();assert e<.001,e
 stats=dict(joints=len(J),skins=len(c.ls(type='skinCluster')),rest=e,tests={})
 for su in ['_L','_R']:
  for b,ax,deg,child in [('Knee','X',110,'Foot'),('Elbow','Y',-100 if su=='_L' else 100,'Wrist')]:
   j='J_'+b+su;t='J_'+child+su;attr=j+'.rotate'+ax
   c.setAttr(attr,deg);shift=math.dist(c.xform(t,q=True,ws=True,t=True),J[t])
   delta=max(math.dist((p.x,p.y,p.z),q) for k,r in a['meshes'].items() if k.startswith(('Foot' if b=='Knee' else 'Hand')+su) for p,q in zip(points(label(k)),r['p']))
   c.setAttr(attr,0);stats['tests'][j]=[shift,delta];assert shift>10 and delta>10
 stats['reset']=error();assert stats['reset']<.001
 print('TEST',n,stats,flush=True);(dest/(n+'.json')).write_text(json.dumps(stats,indent=2))
if __name__=='__main__':
 dest=W/sys.argv[1];dest.mkdir()
 for i in roles:rig(i,dest)
 ms.uninitialize()



