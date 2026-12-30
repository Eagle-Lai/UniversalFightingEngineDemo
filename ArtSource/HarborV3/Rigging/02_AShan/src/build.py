"""Harbor V3. Maya 2025 mayapy, numpy. Run from project root, separate MAYA_APP_DIR for each process."""
import os,sys,math,json,re,shutil,hashlib,csv
from pathlib import Path
import numpy as np
import maya.standalone as st
st.initialize(name='python')
import maya.cmds as c,maya.mel as mel,maya.api.OpenMaya as om,maya.api.OpenMayaAnim as oma
c.loadPlugin('fbxmaya')
c.evaluationManager(mode='off');c.undoInfo(state=False)
N=int(sys.argv[1]); W=Path(sys.argv[2]).resolve()
S=next(Path('ArtSource/HarborV3/Characters').resolve().glob('%02d_*'%N));key=S.name
pre='C%02d_'%N; D=W;src=S/(key+'.ma')
A=np.asarray; norm=np.linalg.norm
def unit(v):return v/norm(v)
def rot(axis,deg):return np.degrees(list(om.MQuaternion(math.radians(deg),om.MVector(*unit(axis))).asEulerRotation())[:3])
def path(m):return om.MSelectionList().add(m).getDagPath(0)
def shape(n):return c.listRelatives(pre+n,s=True,ni=True,f=True)[0]
def fn(n):return om.MFnMesh(path(shape(n)))
def pts(n):return np.array(fn(n).getPoints(om.MSpace.kWorld))[:,:3]
def pos(n):return A(c.xform(n,q=1,t=1,ws=1))
def skinfo(n):
 sk=next(x for x in c.listHistory(pre+n) if c.nodeType(x)=='skinCluster')
 f=oma.MFnSkinCluster(om.MSelectionList().add(sk).getDependNode(0))
 co=om.MFnSingleIndexedComponent();ob=co.create(om.MFn.kMeshVertComponent);co.setCompleteData(fn(n).numVertices)
 return f,path(shape(n)),ob,[i.partialPathName()[2:] for i in f.influenceObjects()]
def points(names):return np.concatenate([pts(n) for n in names])
def meshes():return sorted(i.split('|')[-2][4:] for i in c.ls(type='mesh',ni=True,l=True))
def load(file):
 c.file(new=True,f=True)
 if file.suffix=='.ma':c.file(str(file),o=True,f=True,prompt=False,executeScriptNodes=False)
 else:c.currentUnit(time='ntsc');c.file(str(file),i=True,type='FBX',prompt=False,ignoreVersion=True)
 c.currentTime(1)
def place(m,p):c.xform(m,t=list(p),ws=True)
def group(n,p,parent=None):
 g=c.group(em=True,n=n,**({'p':parent} if parent else {}));place(g,p);return g
def attach(source,target,orient=False):
 con=(c.orientConstraint if orient else c.parentConstraint)(source,target,mo=False)[0];return con
def follow(name):
 g=group('Space_'+name,P[name],rig);attach('J_'+name,g);return g
def ctrl(n,p,parent,r=4,normal=(0,0,1),move=False):
 z=group('Zero_'+n,p,parent);a=c.circle(n='CTL_'+n,r=r,nr=normal,ch=False,s=12)[0];c.parent(a,z,r=True)
 c.setAttr(a+'.overrideEnabled',1);c.setAttr(a+'.overrideColor',18 if n.endswith('_L') else 20 if n.endswith('_R') else 17)
 for ch in ['sx','sy','sz','v']+([] if move else ['tx','ty','tz']):c.setAttr(a+'.'+ch,l=True,k=False)
 C[n]=a;return a
def bone(n,p,b=None,driver=None,r=4,normal=(0,0,1),move=False,manual=True):
 p=A(p,dtype=float);P[n]=p;par[n]=b
 j=c.createNode('joint',n='J_'+n,**({'p':'J_'+b} if b else {}));place(j,p);c.setAttr(j+'.radius',min(1.4,r*.28));c.setAttr(j+'.segmentScaleCompensate',0)
 if manual:
  a=ctrl(n,p,driver or C[b],r,normal,move);attach(a,j);return a
 return j
def channel(a,k,v=0,low=0,high=1):
 c.addAttr(a,ln=k,at='double',min=low,max=high,dv=v,k=True);return a+'.'+k
def multiply(source,k,target):
 u=c.createNode('multDoubleLinear');c.connectAttr(source,u+'.input1');c.setAttr(u+'.input2',float(k));c.connectAttr(u+'.output',target)
def mix(q,names,breaks):
 v=np.clip(np.interp(q,breaks,np.arange(len(names))),0,len(names)-1)
 return dict(zip(names,np.maximum(0,1-abs(v[None]-np.arange(len(names))[:,None]))))
def bind(n,w):
 if isinstance(w,str):w={w:np.ones(len(V[n]))}
 labels=list(w);arr=np.stack(list(w.values()),1).astype(float)
 arr[arr<.0011]=0;arr/=arr.sum(1,keepdims=True)
 assert np.all(np.isfinite(arr)) and (arr>=0).all() and (arr>0).sum(1).max()<=4,n
 sk=c.skinCluster(['J_'+x for x in labels],pre+n,tsb=True,mi=4,omi=False,nw=1,sm=0,n='Skin_'+n)[0]
 f,sh,ob,order=skinfo(n)
 arr=arr[:,[labels.index(i) for i in order]]
 f.setWeights(sh,ob,om.MIntArray(range(len(order))),om.MDoubleArray(arr.ravel().tolist()),False)
 weights[n]=[order,arr.tolist()]
def limb(side,arm):
 a,b,e=[i+side for i in (['shoulder','elbow','wrist'] if arm else ['hip','knee','ankle'])]
 base='clavicle'+side if arm else 'pelvis';k=('Arm' if arm else 'Leg')+side
 upper,mid,end=[P[i] for i in (a,b,e)]
 d=unit(end-upper);pole=mid+unit(mid-upper-d*np.dot(d,mid-upper))*38
 ik=ctrl('IK_'+k,end,C['root'],8,(0,1,0),True)
 pv=ctrl('PV_'+k,pole,C['root'],4,(0,0,1),True)
 sw=channel(ik,'IK',1)
 target=ik
 if not arm:
  heel=group('Heel'+side,[end[0],0,-7],ik)
  ball=group('Ball'+side,[end[0],0,P['toe'+side][2]*.65],heel)
  target=group('Sole'+side,end,ball)
  multiply(channel(ik,'Heel',0,-60,0),1,heel+'.rx');multiply(channel(ik,'Roll',0,0,65),1,ball+'.rx')
 chain=[];prev=C[base]
 for n in [a,b,e]:
  j=c.createNode('joint',n='Solver_'+n,p=prev);place(j,P[n]);chain.append(j);prev=j
 c.hide(chain[0])
 h=c.ikHandle(sj=chain[0],ee=chain[-1],sol='ikRPsolver',n='RP_'+k)[0]
 c.parent(h,target);c.hide(h);c.poleVectorConstraint(pv,h)
 rev=c.createNode('reverse');c.connectAttr(sw,rev+'.inputX')
 for i,n in enumerate([a,b,e]):
  z=base if not i else [a,b][i-1]
  j=bone(n,P[n],z,manual=False)
  fk=ctrl(n,P[n],C[z],6,(1,0,0))
  con=c.orientConstraint(fk,chain[i] if i<2 else target,j,mo=False)[0]
  c.setAttr(con+'.interpType',2)
  for u,label in zip([rev+'.outputX',sw],c.orientConstraint(con,q=True,wal=True)):c.connectAttr(u,con+'.'+label)
 n=('elbowCushion' if arm else 'hipCushion')+side
 aux=bone(n,mid if arm else upper,a if arm else base,manual=False)
 con=c.orientConstraint('J_'+(a if arm else base),'J_'+(b if arm else a),aux)[0];c.setAttr(con+'.interpType',2)
 if not arm:
  knee=bone('kneeCushion'+side,mid,a,manual=False)
  con=c.orientConstraint('J_'+a,'J_'+b,knee)[0];c.setAttr(con+'.interpType',2)
 C[e]=follow(e)
 if arm:
  twist=bone('twist'+side,mid+.62*(end-mid),b,manual=False)
  con=c.orientConstraint('J_'+b,'J_'+e,twist)[0];c.setAttr(con+'.interpType',2)
  bone('palm'+side,P['hand'+side],e,r=3)
  bone('grip'+side,P['hand'+side],'palm'+side,r=2,move=True)
 else:
  bone('toe'+side,end+[0,-end[1]*.65,P['toe'+side][2]*.63],e,r=5,normal=(1,0,0))
def digits(side):
 for f in ('index','middle','ringFinger','little','thumb'):
  m=f+side;v=V[m];line=v[:128].reshape(16,8,3).mean(1)
  q=norm(v[:,None]-line,axis=2).argmin(1).astype(float);q[:128]=np.repeat(np.arange(16),8);
  names=['palm'+side];ax=np.cross(line[5]-line[0],line[12]-line[5])
  if norm(ax)<.00001:ax=[1,0,0]
  for i,idx in enumerate([1,5,10]):
   n=f+str(i+1)+side;bone(n,line[idx],names[-1],r=1.45,normal=unit(ax));names.append(n)
   curl[n]=unit(ax)
  Wt[m]=mix(q,names,[0,2.8,7.5,12.5])
def body():
 global rig
 rig=group('ANIMATION',[0,0,0]);bone('root',P['root'],driver=rig,r=43,normal=(0,1,0),move=True)
 cog=ctrl('COG',P['pelvis'],C['root'],35,(0,1,0),True)
 for b,n,r in zip(['root','pelvis','spine','chest','neck'],['pelvis','spine','chest','neck','head'],[29,26,32,13,19]):
  bone(n,P[n],b,cog if n=='pelvis' else None,r,(0,1,0),n=='pelvis')
 for s,g in [('_L',1),('_R',-1)]:
  bone('clavicle'+s,P['neck']*.68+P['shoulder'+s]*.32,'chest',r=6)
  limb(s,True);limb(s,False);digits(s)
  if N==8:P['eye'+s]=A([3.29*g,159.25,9.05]) # skin level behind visor
  bone('eye'+s,P.get('eye'+s,P['head']+[3.4*g,7.3,11]),'head',r=2)
 bone('jaw',P['head']+[0,4,7],'head',r=5,normal=(1,0,0))
def basic(n,v):
 x,y,z=v.T;s=n[-2:];b=n[:-2];H=P['pelvis'][1]
 if b in ('arm','armhole','bracer','upper_arm','forearm','elbow_joint','arm_trim','sleeve_edge','shoulder_band','rescue_patch','wrist_wrap','cable_braid','cable_cuff'):
  a,m,e=[P[i+s] for i in ['shoulder','elbow','wrist']]
  if b in ('wrist_wrap','cable_braid','cable_cuff','bracer'):return 'twist'+s
  if b in ('rescue_patch','shoulder_band','sleeve_edge','arm_trim','armhole'):return 'shoulder'+s
  q=(v-m)@unit(e-a);l=norm(m-a);h=norm(e-m)
  return mix(q,['shoulder'+s,'elbowCushion'+s,'elbow'+s,'twist'+s,'wrist'+s],[-l*.59,0,h*.56,h*.84,h+4])
 if b=='glove':return 'palm'+s
 if b in ['trousers','gaiter','gather','knee_guard','pocket','thigh_webbing','boot','long_coat','tunic_tail','side_flap']:
  if b=='boot':return mix(z,['ankle'+s,'toe'+s],[P['toe'+s][2]*.48,P['toe'+s][2]*.81])
  if b in ('pocket','thigh_webbing'):return 'hip'+s
  if b=='knee_guard':return 'knee'+s
  k=P['knee'+s][1];a=P['ankle'+s][1]
  yy=np.interp(y,[a+1,a+13,k-13,k+11,H-20,H+1,H+15],[0,1,1,2,2,3,4])
  return mix(yy,['ankle'+s,'knee'+s,'hip'+s,'hipCushion'+s,'pelvis'],range(5))
 if n=='neck':return mix(y,['chest','neck','head'],[P['neck'][1]-6,P['neck'][1]+2,P['head'][1]+2])
 if n=='walrus_eyes':return {'eye_L':x>0,'eye_R':x<=0}
 if b=='orbital':return 'eye'+s
 if n in ('face','walrus_skin','octopus_mantle'):
  jaw=np.clip((P['head'][1]+4-y)/5,0,1)*np.clip((z-6)/6,0,1)
  out={'jaw':jaw,'head':1-jaw}
  if n=='face':
   for t in ['_L','_R']:
    eye=np.maximum(0,1-norm((v-P['eye'+t])/[2.8,1.65,3.3],axis=1))*.7
    out['eye'+t]=eye;out['head']-=eye
  return out
 if re.match('sailor|soft_cap|hair|visor|feather|headband|goggle|snout|tusk|whisker',n):return 'head'
 if re.match('belt|buckle|pants_seat|waist_tool|sash|compass|hook|cooler|lamp|tunic_front|chart_tab',n):return 'pelvis'
 if re.match('winch|anchor|wing|roll_case|collar|stand_collar|chest_|ratchet|rescue_lock',n):return 'chest'
 return mix(y,['pelvis','spine','chest'],[H+6,P['spine'][1],P['chest'][1]-2])


def specials():
 bone('hood',P['head'],'head',r=12)
 bone('pouch',P['pouch_front']-[0,0,7],'spine',r=9,move=True)
 for s in ['_L','_R']:
  for n,b in [('lens','hood'),('lamp','wrist'+s),('beam','lamp'+s),('zip','pouch'),('heel','ankle'+s),('ball','toe'+s)]:bone(n+s,P[n+s],b,r=1.7)
 for n,v in V.items():
  s=n[-2:];b=n[:-2];x,y,z=v.T
  if n.startswith(('hood','goggle')):Wt[n]='hood'
  if n=='nose_tape':Wt[n]='head'
  if b=='amber_lens':Wt[n]='lens'+s
  if b in ('lamp_case','lamp_glass'):Wt[n]='lamp'+s
  if b=='cuff':Wt[n]='wrist'+s
  if b=='shoulder_cap':Wt[n]='shoulder'+s
  if n in ['pocket','pouch','pouch_zip']:Wt[n]='pouch'
  if b=='pull':Wt[n]='zip'+s
  if b=='adjuster' or n.startswith('strap'):Wt[n]='spine'
  if n=='thigh_tab':Wt[n]=basic('trousers_R',v)
  if n=='draw_loop':Wt[n]='pelvis'
  if b in ('sole','sneaker','laces','shoe_mark'):Wt[n]=basic('boot'+s,v)
  if b=='sock':Wt[n]=mix(y,['ankle'+s,'knee'+s],[9,18])
  if n.startswith(('zip_edge','zipper','armhole','collar')):Wt[n]=basic('jacket',v)
  if n=='pants_seat':
   r=np.clip((93-y)/15,0,1)*np.clip(abs(x)/9,0,1)
   Wt[n]={'pelvis':1-r,'hipCushion_L':r*(x>0),'hipCushion_R':r*(x<=0)}
def model():
 import pickle
 M,marks=pickle.load(open(D/'geometry.bin','rb'))
 os.chdir(S);c.workspace(dir=str(S));c.file(new=True,f=True)
 mat=c.shadingNode('blinn',asShader=True,n=pre+'Shell')
 sg=c.sets(renderable=True,noSurfaceShader=True,empty=True,name=pre+'SG')
 c.connectAttr(mat+'.outColor',sg+'.surfaceShader')
 for label in ['BaseColor','ORM','Lights','Normal']:
  node=c.shadingNode('file',asTexture=True,n=pre+label)
  c.setAttr(node+'.fileTextureName',key+'_'+label+'.png',type='string')
  if label!='BaseColor':c.setAttr(node+'.colorSpace','Raw',type='string')
 c.connectAttr(pre+'BaseColor.outColor',mat+'.color')
 c.setAttr(mat+'.diffuse',1);c.setAttr(mat+'.specularColor',.16,.16,.16)
 c.connectAttr(pre+'ORM.outColorB',mat+'.reflectivity')
 bump=c.shadingNode('bump2d',asUtility=True,n='FabricDetail')
 c.setAttr(bump+'.bumpInterp',1);c.connectAttr(pre+'Normal.outAlpha',bump+'.bumpValue')
 c.connectAttr(bump+'.outNormal',mat+'.normalCamera')
 g=c.group(em=True,n=pre+'Landmarks');c.hide(g)
 for k,p in marks.items():
  a=c.spaceLocator(n=pre+'LOC_'+k)[0];place(a,p);c.parent(a,g)
 root=c.group(em=True,n='AShan_GEO')
 for n,(p,f,u,uf) in M.items():
  node=c.createNode('transform',n=pre+n,p=root)
  fnm=om.MFnMesh();counts=list(map(len,f));obj=fnm.create([om.MPoint(*v) for v in p],counts,sumflat(f),parent=path(node).node())
  fnm.setUVs(*list(zip(*u)));fnm.assignUVs(counts,sumflat(uf));fnm.updateSurface()
  c.rename(c.listRelatives(node,s=True)[0],node+'Shape');c.sets(node,e=True,forceElement=sg)
 c.select(cl=True);c.file(rename=str(src));c.file(save=True,type='mayaAscii',force=True)
def sumflat(a):return [x for row in a for x in row]
def animate():
 # Frame, center drop, yaw, forward lean, right wrist target, left wrist target, left knee lift, finger curl
 A0=None
 frames=[
 (1,0,0,0,A0,A0,0,0),
 (6,8,-18,8,[-24,136,34],[24,130,22],0,.7),
 (11,12,24,17,[-25,122,23],[21,124,41],0,.25),
 (16,34,-4,21,[-25,106,37],[25,107,35],0,.86),
 (20,9,-12,8,[-27,122,24],[21,128,29],0,.6),
 (23,10,-21,8,[-21,140,32],[22,123,27],0,.37),
 (28,10,20,9,[-15,129,59],[24,119,23],0,-.32),
 (30,10,9,8,[-20,133,43],[24,119,23],0,.06),
 (40,8,-9,9,[-24,130,32],[23,128,34],0,.65),
 (42,18,27,21,[-14,116,45],[30,109,24],0,.89),
 (50,14,-38,12,[-26,133,23],[12,124,33],0,.87),
 (61,8,-22,7,[-27,132,32],[22,134,27],24,.78),
 (80,5,3,5,[-28,143,26],[28,142,29],44,.93),
 (90,7,13,10,[-21,127,36],[24,139,27],0,.65),
 (100,-17,-9,-6,[-35,155,34],[37,155,34],14,.66),
 (106,28,6,25,[-28,118,29],[28,118,29],0,.5),
 (110,6,-18,-18,[-38,119,19],[39,127,19],0,.1),
 (115,10,28,10,[-11,126,58],[25,132,26],0,-.37),
 (121,0,0,0,A0,A0,0,0)]
 for t,low,yaw,lean,R,L,lift,curlval in frames:
  def setv(n,v,k='r'):
   for a,x in zip('xyz',v):c.setKeyframe(C[n]+'.'+k+a,t=t,v=float(x),itt='linear',ott='linear')
  zero=[0,0,0];setv('COG',[0,-low,-max(0,low)*.42],'t')
  setv('spine',[lean*.54,yaw*.42,0]);setv('chest',[lean*.46,yaw*.58,0]);setv('head',[-lean*.65,-yaw*.67,0])
  setv('jaw',[7 if t==110 else 0,0,0]);setv('pouch',[-lift*.17,0,0]);setv('pouch',[0,lift*.117,lift*.055],'t')
  for g,s,target in [(1,'_L',L),(-1,'_R',R)]:
   setv('IK_Arm'+s,target-P['wrist'+s] if target else zero,'t')
   setv('PV_Arm'+s,A([g*52,87-low,-14])-pos('Zero_PV_Arm'+s) if target else zero,'t')
   aim=om.MVector(*(P['beam'+s]-P['lamp'+s])).rotateTo(om.MVector(0,0,1)).asEulerRotation()
   setv('IK_Arm'+s,(np.degrees(list(aim)[:3]) if t==28 and g<0 else [-93,-g*17,65*g if t==115 else -g*22]) if target else zero)
   k=lift if g>0 else 0
   step=(13 if g<0 else -12) if t in (6,42,50) else (-11 if g<0 else 15) if t in (11,16) else 0
   setv('IK_Leg'+s,[0,k+max(-low,0),k*.72+step],'t')
   setv('PV_Leg'+s,[0,k,0],'t');setv('IK_Leg'+s,[-k*.46,0,0])
   setv('zip'+s,[lean*.4,0,yaw*.43]);setv('lens'+s,[-5 if t in (23,28,30) else 0,0,0])
   for j,axis in curl.items():
    if j.endswith(s):setv(j,rot(axis,curlval*([27,46,34][int(j[-3])-1] if not j.startswith('thumb') else 11)))
 for t,z in [(1,0),(40,0),(42,11),(46,28),(50,30),(80,30),(90,30),(100,8),(106,0),(121,0)]:c.setKeyframe(C['root']+'.tz',t=t,v=z,itt='linear',ott='linear')
 # Footfall tracks in world space. Subtract travelling root to pin the contact shoe.
 travel=[(1,0),(40,0),(42,11),(46,28),(50,30),(90,30),(100,8),(106,0),(121,0)]
 for side,track in [('_R',[(1,0,0),(3,7,4),(5,13,0),(8,13,0),(10,1,6),(12,-11,0),(16,-11,0),(17,-5,4),(18,0,0),(40,0,0),(43,19,8),(46,38,0),(90,38,0),(100,8,17),(106,0,0),(121,0,0)]),
                     ('_L',[(1,0,0),(4,0,0),(5,-6,3),(6,-12,0),(7,0,6),(8,15,0),(18,15,0),(19,7,5),(20,0,0),(44,0,0),(47,14,6),(50,22,0),(61,47,24),(80,92,44),(90,30,0),(100,18,31),(106,0,0),(121,0,0)])]:
  for t in range(1,122):
   nt,z,y=zip(*track);dz=np.interp(t,nt,z)-np.interp(t,*zip(*travel))
   for axis,val in [('z',dz),('y',np.interp(t,nt,y))]:c.setKeyframe(C['IK_Leg'+side]+'.t'+axis,t=t,v=float(val),itt='linear',ott='linear')
 if (D/'wristAngles.json').exists():
  for side,angles in json.loads((D/'wristAngles.json').read_text()).items():
   for t,rs in enumerate(angles,1):
    for axis,val in zip('xyz',rs):c.setKeyframe(C['IK_Arm'+side]+'.r'+axis,t=t,v=val,itt='linear',ott='linear')
 c.currentTime(1);save('Motion.ma')

def save(f):
 c.file(rename=str(D/f));c.file(save=True,type='mayaAscii',force=True)
 print('Saved',f,flush=True)
def start():
 global P,C,par,V,Wt,curl,weights
 model()
 for f in S.glob('02*.png'):shutil.copyfile(f,D/f.name)
 os.chdir(D);c.workspace(dir=str(D));load(src)
 P={n[8:]:pos(n) for n in c.ls(pre+'LOC_*',type='transform')}
 print(len(P), list(P)[:6],flush=True)
 C={};par={};V={n:pts(n) for n in meshes()};Wt={};curl={};weights={}
 body();specials()
 if (D/'falloff.json').exists():
  for n,(labels,w,reference) in json.loads((D/'falloff.json').read_text()).items():
   assert V[n].shape==A(reference).shape and abs(V[n]-reference).max()<.015,n
   Wt[n]=mix(A(w),labels,range(len(labels)))
 if (D/'creases.json').exists():
  for n,profile in json.loads((D/'creases.json').read_text()).items():
   labels=list(Wt[n])
   Wt[n]=mix(A(profile),labels,range(len(labels)))
 # Corrective translation in elbow space using live shoulder-to-wrist distance.
 for side in ['_L','_R']:
  arm='arm'+side;elbow='elbow'+side
  flex=bone('flex'+side,P[elbow],elbow,manual=False)
  local=[]
  for joint in ['shoulder','wrist']:
   m=c.createNode('multMatrix',n='FlexSpace_'+joint+side)
   c.connectAttr('J_'+joint+side+'.worldMatrix[0]',m+'.matrixIn[0]')
   c.connectAttr('J_'+elbow+'.worldInverseMatrix[0]',m+'.matrixIn[1]')
   de=c.createNode('decomposeMatrix');c.connectAttr(m+'.matrixSum',de+'.inputMatrix');local.append(de+'.outputTranslate')
  d=c.createNode('distanceBetween');sub=c.createNode('plusMinusAverage');c.setAttr(sub+'.operation',2)
  for i,plug in enumerate(local):
   c.connectAttr(plug,d+'.point'+str(i+1));c.connectAttr(plug,sub+'.input3D['+str(1-i)+']')
  vec=c.createNode('vectorProduct');c.setAttr(vec+'.operation',0);c.setAttr(vec+'.normalizeOutput',True);c.connectAttr(sub+'.output3D',vec+'.input1')
  ramp=c.createNode('setRange',n='FlexDistance'+side)
  c.setAttr(ramp+'.oldMinX',17);c.setAttr(ramp+'.oldMaxX',26);c.setAttr(ramp+'.minX',2.55);c.setAttr(ramp+'.maxX',0)
  c.connectAttr(d+'.distance',ramp+'.valueX')
  for axis in 'XYZ':
   multiplyNode=c.createNode('multDoubleLinear')
   c.connectAttr(vec+'.output'+axis,multiplyNode+'.input1');c.connectAttr(ramp+'.outValueX',multiplyNode+'.input2')
   c.connectAttr(multiplyNode+'.output',flex+'.translate'+axis)
  Wt[arm]['flex'+side]=Wt[arm].pop(elbow)

 for n,v in V.items():bind(n,Wt[n] if n in Wt else basic(n,v))
 for label in ['ORM','Lights','Normal']:c.setAttr(pre+label+'.fileTextureName',key+'_'+label+'.png',type='string')
 c.setAttr(pre+'BaseColor.fileTextureName',key+'_BaseColor.png',type='string')
 c.setAttr('J_root.visibility',0);c.select(cl=True)
 c.currentUnit(time='ntsc');c.playbackOptions(min=1,max=121,ast=1,aet=121)
 print('bind max',max(norm(v-pts(n),axis=1).max() for n,v in V.items()),'cycles',str(c.cycleCheck(all=True,list=True))[:220],flush=True)
 save('Rig.ma')
 (D/'weights.json').write_text(json.dumps(weights,separators=(',',':')))
 (D/'skeleton.json').write_text(json.dumps({n:[b,P[n].tolist()] for n,b in par.items()},indent=1))


def export(name):
 mel.eval('FBXResetExport; FBXExportInAscii -v true; FBXExportInputConnections -v true; FBXExportEmbeddedTextures -v false; FBXExportSmoothingGroups -v true; FBXExportTriangulate -v false; FBXExportCameras -v false; FBXExportLights -v false; FBXExportBakeComplexAnimation -v false; FBXExportConstraints -v false; FBXExportSkins -v true;')
 c.select(['J_root']+[pre+n for n in sorted(V)],r=True)
 mel.eval('FBXExport -f "'+(D/name).as_posix()+'" -s;')
def bake():
 joints=['J_'+i for i in par];rows=[];sample=[];world=[]
 names=sorted(V)
 for t in range(1,122):
  c.currentTime(t)
  rows.append([c.getAttr(n+'.t')[0]+c.getAttr(n+'.r')[0] for n in joints])
  world.append([c.xform(j,q=True,ws=True,m=True) for j in joints])
  sample.append(points(names).astype('f'))
 print('captured',flush=True)
 np.savez(D/'poses.npz',points=sample,matrices=world,rows=rows,names=names,joints=joints)
 c.currentTime(1)
 c.delete(c.ls(type='constraint') or []);c.delete(rig,pre+'Landmarks')
 for j,vals in zip(joints,rows[0]):
  for ch,v in zip(('tx','ty','tz','rx','ry','rz'),vals):
   for plug in c.listConnections(j+'.'+ch,s=1,d=0,p=True) or []:c.disconnectAttr(plug,j+'.'+ch)
   c.setAttr(j+'.'+ch,v)
 c.showHidden('J_root')
 for n in sorted(V):c.parent(pre+n,w=True)
 export('Skin.fbx')
 for j,vals in zip(joints,A(rows).transpose(1,2,0)):
  for ch,seq in zip(('tx','ty','tz','rx','ry','rz'),vals):
   if np.ptp(seq)>1e-6:
    if ch[0]=='r':seq=np.degrees(np.unwrap(np.radians(seq)))
    for t,v in enumerate(seq,1):c.setKeyframe(j+'.'+ch,t=t,v=v,itt='linear',ott='linear')
 c.currentTime(1);export('Baked.fbx')
 for f in [src,*D.glob('*.ma'),*D.glob('*.fbx')]:
  raw=f.read_bytes().replace((S.as_posix()+'/').encode(),b'')
  for prefix in [str(D)+'\\',D.as_posix()+'/',str(D).replace('\\','\\\\')+'\\\\']:raw=raw.replace(prefix.encode(),b'')
  f.write_bytes(raw.replace(str(D).encode(),b'.'))
 print('exported',flush=True)

start();animate();bake();st.uninitialize()











