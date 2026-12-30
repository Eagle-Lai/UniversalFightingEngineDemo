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
pre='C%02d_'%N; D=W/key;src=S/(key+'.ma')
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
  q=norm(v[:,None]-line,axis=2).argmin(1).astype(float);q[:128]=np.repeat(np.arange(16),8);q[128:130]=[0,15]
  names=['palm'+side];ax=np.cross(line[5]-line[0],line[12]-line[5])
  if norm(ax)<.02:ax=[1,0,0]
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
  bone('eye'+s,P.get('eye'+s,P['head']+[3.4*g,7.3,11]),'head',r=2)
 bone('jaw',P['head']+[0,4,7],'head',r=5,normal=(1,0,0))
def basic(n,v):
 x,y,z=v.T;s=n[-2:];b=n[:-2];H=P['pelvis'][1]
 if b in ('arm','armhole','bracer','upper_arm','forearm','elbow_joint','arm_trim','sleeve_edge','shoulder_band','rescue_patch','wrist_wrap','cable_braid','cable_cuff'):
  a,m,e=[P[i+s] for i in ['shoulder','elbow','wrist']]
  if b in ('wrist_wrap','cable_braid','cable_cuff','bracer'):return 'twist'+s
  if b in ('rescue_patch','shoulder_band','sleeve_edge','arm_trim','armhole'):return 'shoulder'+s
  q=(v-m)@unit(e-a);l=norm(m-a);h=norm(e-m)
  return mix(q,['shoulder'+s,'elbowCushion'+s,'elbow'+s,'twist'+s,'wrist'+s],[-l*.48,0,h*.48,h*.76,h+4])
 if b=='glove':return 'palm'+s
 if b in ['trousers','gaiter','gather','knee_guard','pocket','thigh_webbing','boot','long_coat','tunic_tail','side_flap']:
  if b=='boot':return mix(z,['ankle'+s,'toe'+s],[P['toe'+s][2]*.48,P['toe'+s][2]*.81])
  if b in ('pocket','thigh_webbing'):return 'hip'+s
  if b=='knee_guard':return 'knee'+s
  k=P['knee'+s][1];a=P['ankle'+s][1]
  yy=np.interp(y,[a+1,a+13,k-11,k+11,H-21,H-3,H+10],[0,1,1,2,2,3,4])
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


def geometry(n,p,faces,uvpoint):
 tr=c.createNode('transform',n=pre+n,p=pre+'Equipment')
 f=om.MFnMesh();obj=f.create([om.MPoint(*q) for q in p],[len(t) for t in faces],sum(faces,[]),parent=path(tr).node())
 f=om.MFnMesh(obj);f.setUVs([uvpoint[0]],[uvpoint[1]]);f.assignUVs([len(t) for t in faces],[0]*sum(map(len,faces)))
 c.rename(f.fullPathName(),tr+'Shape');c.sets(tr,e=True,forceElement=pre+'SG');V[n]=pts(n)
def uv(n):
 a,b=fn(n).getUVs();return a[0],b[0]
def space(n,source,other,p,channelName):
 z='Zero_'+n;c.parent(z,C['root'])
 a=group('Socket_'+n,P[n],C[source]);b=group('Alt_'+n,p,C[other])
 control=channel(C[n],channelName);rev=c.createNode('reverse');c.connectAttr(control,rev+'.inputX')
 node=c.parentConstraint(a,b,z,mo=False)[0];c.setAttr(node+'.interpType',2)
 for k,label in zip([rev+'.outputX',control],c.parentConstraint(node,q=True,wal=True)):c.connectAttr(k,node+'.'+label)
def specials():
 if N==6:
  for n in ('snout','whisker_L','whisker_R','tusk_L','tusk_R'):
   bone(n,P[n] if n!='snout' else [0,179,20],'head',r=2.5);Wt[n]=n
  Wt['walrus_jaw']='jaw'
  w=bone('winch',P['winch_axis'],'chest',r=22,normal=(1,0,0))
  for n in ['winch_barrel','winch_ground_cable']:Wt[n]='winch'
  p=P['anchor_eye'];a=bone('anchor',p,'chest',r=9,move=True);Wt['anchor_flukes']='anchor'
  # A quadratic guide in chest space. The free span lives inside the shackle when docked.
  g=ctrl('fairlead',p+[0,-1,-1],C['chest'],3,move=True)
  curve=c.curve(d=2,p=[[0,0,0],[0,-1,-1],[0,-2,-1]],n='PayOutGuide')
  c.parent(curve,C['chest'],r=True);c.setAttr(curve+'.t',*(p-P['chest']));c.hide(curve)
  for i,m in [(1,g),(2,a)]:
   node=c.createNode('plusMinusAverage');c.setAttr(node+'.input3D[0]',0,-i,-1)
   c.connectAttr(m+'.t',node+'.input3D[1]');c.connectAttr(node+'.output3D',curve+'.controlPoints[%d]'%i)
  # Midpoint motion plus animator's slack control.
  mid=c.listConnections(curve+'.controlPoints[1]',s=True,d=False)[0]
  for ax in 'xyz':multiply(a+'.t'+ax,.5,mid+'.input3D[2].input3D'+ax)
  cv=c.createNode('curveInfo');c.connectAttr(curve+'.local',cv+'.inputCurve')
  u=c.createNode('addDoubleLinear');c.connectAttr(cv+'.arcLength',u+'.input1');c.setAttr(u+'.input2',-c.getAttr(cv+'.arcLength'))
  multiply(u+'.output',-3.55,'Zero_winch.rx')
  rows=[];faces=[];names=[]
  for i in range(13):
   h=c.createNode('pointOnCurveInfo');c.connectAttr(curve+'.local',h+'.inputCurve');c.setAttr(h+'.parameter',i/12)
   offset=A(c.getAttr(h+'.position')[0]);n='rope%02d'%i;names.append(n)
   j=bone(n,p+offset,'chest',manual=False,r=1)
   ad=c.createNode('plusMinusAverage');c.setAttr(ad+'.input3D[0]',*(p-P['chest']));c.connectAttr(h+'.position',ad+'.input3D[1]');c.connectAttr(ad+'.output3D',j+'.t')
   for k in range(10):
    th=math.pi*k/5+i*.16;rows.append(p+offset+[1.12*math.cos(th),0,1.12*math.sin(th)])
    x=i*10+k;y=i*10+(k+1)%10
    if i:faces.append([x-10,y-10,y,x])
  geometry('payout',rows,faces,uv('anchor_cable'));Wt['payout']=mix(np.repeat(np.arange(13),10),names,range(13))
 if N==7:
  a=bone('umbrella',P['parasol_grip_L'],'grip_L',r=8)
  op=channel(a,'Open');base=P['parasol_base_L'];d=unit(P['parasol_tip_L']-base);hub=P['parasol_tip_L']-d*4.7
  ribs=['rib%d'%i for i in range(7)]
  def radial(q):return q-np.outer(q@d,d)
  r=radial(A([P['parasol_rib%02d_L'%(i+1)] for i in range(7)])-hub);r/=norm(r,axis=1)[:,None]
  for i,n in enumerate(ribs):
   j=bone(n,hub,'umbrella',manual=False)
   for ax,k in zip('xyz',rot(np.cross(-d,r[i]),60)):multiply(op,k,j+'.r'+ax)
  for n,v in V.items():
   if n.startswith('parasol'):
    if 'rib_' in n or 'fabric' in n:
     i=int(n.split('_')[2])-1;j=(i+1)%7
     q=radial(v-hub);u=np.arctan2(q@unit(r[j]-r[i]*np.dot(r[j],r[i])),q@r[i])/(2*np.pi/7)
     if 'rib_' in n:
      assert len(u)==62
      u[:34]=0;u[48:]=0
     Wt[n]=mix(u,[ribs[i],ribs[j]],[.025,.975])
    elif 'eye' in n:Wt[n]=ribs[int((r@radial(v-hub).mean(0)).argmax())]
    else:Wt[n]='umbrella'
  bone('lamp',P['lamp_R'],'pelvis');Wt['lamp_R']='lamp'
  bone('pin',P['hair_pin'],'head',r=2);v=V['hair_bun'];Wt['hair_bun']=mix(v[:,0],['pin','head'],[-8,-4])
 if N in (7,9):
  for side in ['_L','_R']:
   bone('mantle'+side,P['shoulder'+side],'shoulder'+side,follow('shoulder'+side),r=4)
  for part in ['cape_yoke','cape_lattice_L','cape_lattice_R','cape_front']:
   if part in V:
    x,y,z=V[part].T;w=np.clip((abs(x)-4)/10,0,1)
    Wt[part]={'chest':1-w,'mantle_L':w*(x>0),'mantle_R':w*(x<0)}
  bone('cape',P['chest']+[0,0,-12],'chest',r=12);Wt['cape_back']=mix(V['cape_back'][:,1],['cape','chest'],[P['spine'][1],P['chest'][1]])
 if N==8:
  for s in ('_L','_R'):
   for n in ['wing01','wing02','wing03','heel_fin']:
    b=n+s;bone(b,P[b] if n.startswith('wing') else P['ankle'+s]+[4 if s=='_L' else -4,-1.1,-5.1],'chest' if n.startswith('wing') else 'ankle'+s,r=3);Wt[b]=b
  Wt['wing_chip_L']='wing01_L';bone('hook_R',P['hook_R'],'pelvis');Wt['hook_R']='hook_R'
 if N==9:
  for s in ('_L','_R'):
   for t in ['inner','outer']:
    n='tendril_'+t+s;p=P[n];d=P[n+'_tip']-p
    bone(n,p,'head',r=2);bone(n+'End',p+.55*d,n,r=1.5)
    Wt[n]=mix((V[n]-p)@unit(d),['head',n,n+'End'],[0,.32*norm(d),.78*norm(d)])
  bone('pen',P['pen_R'],'tendril_outer_REnd',r=2);Wt['pen_R']='pen'
  bone('disc',P['disc_axis_L'],'grip_L',r=16,move=True);Wt['disc_L']='disc';space('disc','grip_L','root',P['disc_axis_L'],'Release')
  p=P['roll_bottom']+[0,0,-5];q=P['roll_top']+[0,0,-5];bone('scroll',q,'chest');Wt['roll_case']='scroll'
  d=unit(np.cross(q-p,[0,0,1]));bone('unroll',p,'scroll',move=True)
  bands=np.linspace(0,1,9);verts=[x+t*d*1.7+[0,0,.34*np.sin(np.pi*t)] for t in bands for x in [p,q]]
  geometry('chart',verts,[[j,j+1,j+3,j+2] for j in range(0,16,2)],uv('chart_tab'));Wt['chart']=mix(np.repeat(bands,2),['scroll','unroll'],[0,1])
  for k,t in enumerate([.07,.93]):
   edge='piping'+str(k);o=p+(q-p)*t;verts=[x+r*d*1.7+[0,0,.34*np.sin(np.pi*r)-.07] for r in bands for x in [o,o+(q-p)*.014]]
   geometry(edge,verts,[[j,j+1,j+3,j+2] for j in range(0,16,2)],uv('roll_case'));Wt[edge]=Wt['chart']
 if N==10:
  for s in ('_L','_R'):
   C['elbow'+s]=follow('elbow'+s)
   name='heel_wheel'+s;v=V[name];o=P[name]
   r=norm(v[:,1:]-o[1:],axis=1);scale=o[1]/r.max()
   v[:,1:]=o[1:]+(v[:,1:]-o[1:])*scale
   fn(name).setPoints([om.MPoint(*x) for x in v],om.MSpace.kWorld)
   for b in ['heel_wheel','heel_brake','rotor']:
    n=b+s;bone(n,P[n],('elbow' if b=='rotor' else 'ankle')+s,r=5,normal=(1,0,0));Wt[n]=n
   Wt['heel_fork'+s]='ankle'+s;Wt['rotor_cradle'+s]='elbow'+s
  bone('brake_L',P['brake_pivot_L'],'elbow_L')
  v=V['brake_L'];assert len(v)==380
  # Shell ranges from separate fitted metal and cable islands.
  value=np.ones(len(v));value[:38]=0;value[120:174]=0
  value[94:120]=np.clip((v[94:120,0]-53.5)/4.3,0,1)
  Wt['brake_L']={'elbow_L':1-value,'brake_L':value}
  for i in range(1,5):
   n='cooler_'+str(i);bone(n,P[n],'pelvis',r=2);Wt[n]=n
 if N==11:
  for n in ('tassel_L','tassel_mid','tassel_R','hair_ponytail'):
   p=P.get(n,P['hair_tie']);d=P[n+'_tip']-p if 'tassel' in n else A([0,-10,-32]);b='head' if 'hair' in n else 'pelvis'
   bone(n,p,b);bone(n+'End',p+.5*d,n)
   for t in ([n,'headband'] if b=='head' else [n]):Wt[t]=mix((V[t]-p)@unit(d),[b,n,n+'End'],[0,9,norm(d)*.73])
  for n in ('blue_drum_L','red_drum_R'):
   bone(n,P[n],'grip'+n[-2:],r=13,move=True)
   alt='blue_drum_L' if n.startswith('red') else 'red_drum_R'
   space(n,'grip'+n[-2:],'grip'+alt[-2:],P[alt],'Exchange')
   for t in V:
    if t.startswith(n):Wt[t]=n if 'bracelet' not in t else 'palm'+n[-2:]


def save(f):
 c.file(rename=str(D/f));c.file(save=True,type='mayaAscii',force=True)
 print('Saved',f,flush=True)
def start():
 global P,C,par,V,Wt,curl,weights
 D.mkdir(parents=True,exist_ok=False)
 for f in S.glob('*_*.png'):shutil.copyfile(f,D/f.name)
 os.chdir(D);c.workspace(dir=str(D));load(src)
 P={n[8:]:pos(n) for n in c.ls(pre+'LOC_*',type='transform')}
 print(len(P), list(P)[:6],flush=True)
 C={};par={};V={n:pts(n) for n in meshes()};Wt={};curl={};weights={}
 body();specials()
 for n,v in V.items():bind(n,Wt[n] if n in Wt else basic(n,v))
 c.setAttr(pre+'BaseColor.fileTextureName',key+'_BaseColor.png',type='string')
 c.setAttr('J_root.visibility',0);c.select(cl=True)
 c.currentUnit(time='ntsc');c.playbackOptions(min=1,max=121,ast=1,aet=121)
 print('bind max',max(norm(v-pts(n),axis=1).max() for n,v in V.items()),'cycles',str(c.cycleCheck(all=True,list=True))[:220],flush=True)
 save('Rig.ma')
 (D/'weights.json').write_text(json.dumps(weights,separators=(',',':')))
 (D/'skeleton.json').write_text(json.dumps({n:[b,P[n].tolist()] for n,b in par.items()},indent=1))


keys=[1,11,21,31,41,51,61,71,81,91,101,111,121]
def animate():
 settings={}
 def vec(n,v,k='r'):
  for a,x in zip('xyz',v):settings[C[n]+'.'+k+a]=float(x)
 def attr(n,a,v):settings[C[n]+'.'+a]=v
 def T(n,v):vec(n,v,'t')
 poses=[]
 H=P['pelvis'][1];l=H/100
 for i,t in enumerate(keys):
  settings={}
  B=[0,0,1,1,0,0,0,1,0,1,1,0,0][i];eff=[0,.5,1,.6,.25,.6,.8,1,.45,.75,1,.48,0][i]
  low=[0,8,12,5,3,29,4,9,12,20,30,10,0][i]*l
  yaw=[0,-12,13,0,-5,4,12,30,-18,0,0,0,0][i]
  T('COG',[0,-low,-low*.52]);vec('spine',[low*.39,yaw*.45,0]);vec('chest',[low*.18,yaw*.55,0]);vec('head',[-low*.36,-yaw*.5,0]);vec('jaw',[eff*9,0,0])
  for g,s in [(1,'_L'),(-1,'_R')]:
   vec('eye'+s,[-4*eff,-yaw*.3,0])
   a='IK_Arm'+s;u=P['shoulder'+s][0]*g;w=P['wrist'+s]
   reach=norm(P['elbow'+s]-P['shoulder'+s])+norm(w-P['elbow'+s])
   lead=(g<0)^(i in (2,7))
   x,z,y=[(0,0,0),(u*.84,.69 if lead else .54,5 if lead else -5),(u*1.45,.66,-3),(u+21,.26,41),(u+8,.54,4),(u+8,.65,0),(u,.64,4),(u+12,.51,1),(u*1.5,.58,-6),(u*.68,.76,1),(u*.8,.78,-15),(u+10,.52,-8),(0,0,0)][i]
   if N==7 and g>0:x=max(x,u+24);z=min(z,.56)
   if N==10 and i!=3:x=max(x,u+14);z=max(z,.74)
   if N==11:
    if i!=3:x=max(x,24);z=max(.69,z)
    if i in (8,10):x=20;y=(14*g-4);z=.68
    if i==9:x=-10;y=21 if g>0 else -35;z=.68
   target=A([g*x,P['shoulder'+s][1]-low+y*l,reach*z-low*.25])
   if i in (0,12):target=w
   T(a,target-w)
   vec(a,([0,0,0] if i in (0,12) else [(-23 if N==7 and g>0 else -74 if i!=3 else -123),g*(45 if i==4 else -8),-g*17]))
   if N==9 and g>0:vec(a,[0,0,0])
   vec('clavicle'+s,[0,0,g*(14 if i==3 else 3*eff)])
   mid=P['elbow'+s];prev=pos('Zero_PV_Arm'+s)
   T('PV_Arm'+s,([0,0,0] if i in (0,12) else A([g*(u+34),mid[1]-low-18,-19])-prev))
   T('PV_Leg'+s,([0,54,64] if g==1 and i==6 else [0,0,0]))
   T('IK_Leg'+s,([g*5,39*l,67*l] if g==1 and i==6 else [0,0,0]))
   vec('IK_Leg'+s,([-49,0,0] if g==1 and i==6 else [0,0,0]))
   vec('toe'+s,[-16 if i==6 and g==1 else 0,0,0])
   for k,ax in curl.items():
    if k.endswith(s):
     clenched=N in (6,10) or (N==7 and g>0)
     val=(-1 if i in (2,3,8,9) else 0) if clenched else (.94 if i in (1,4,5,10) else -.31 if i==3 else 0)
     if g>0 and N in (7,9):val*=.22
     vec(k,rot(ax,val*([18,49,46][int(k[-3])-1] if not k.startswith('thumb') else 12)))
   if N==6:
    vec('whisker'+s,[eff*10,g*eff*8,0]);vec('tusk'+s,[-3*eff,0,0])
   if N==7 and g>0 and i not in (0,12):vec(a,[-23+22*eff,-8,-17-24*eff])
   if N==8:
    for j in range(1,4):vec('wing0'+str(j)+s,[6*B,g*24*(1-B)*min(1,2*eff),g*((10-j)*B-35*(1-B)*min(1,2*eff))])
    vec('heel_fin'+s,[-19*eff,0,0]);vec('hook_R',[15*eff,0,0])
   if N==9:
    for q in ['inner','outer']:
     n='tendril_'+q+s;vec(n,[-15*eff,0,g*8*eff]);vec(n+'End',[14*eff,0,g*10*eff])
   if N==10:
    vec('rotor'+s,[i*60,0,0]);vec('heel_wheel'+s,[190*B,0,0]);vec('heel_brake'+s,[-17*B,0,0])
  if N==6:
   vec('anchor',[0,0,0]);vec('snout',[6*eff,0,0]);vec('winch',[0,0,0]);T('fairlead',[0,0,-4 if i in (9,10) else 0])
   T('anchor',[0,0,0] if i!=9 else [5,-30,-32])
  if N==7:
   attr('umbrella','Open',B);vec('lamp',[13*eff,0,-15*eff]);vec('pin',[0,10*eff,0]);vec('umbrella',[0,0,0])
  if N in (7,9):vec('cape',[14*eff,0,0])
  if N==9:
   attr('disc','Release',B);T('disc',[8*B,(12-low*.25)*B,48*B]);vec('disc',[12*B,142*B,0]);vec('pen',[6*B,0,0]);T('unroll',unit(np.cross(P['roll_top']-P['roll_bottom'],[0,0,1]))*32*B+[0,0,-18*B])
  if N==10:
   vec('brake_L',[-18*(1-B)*eff,0,0])
   for j in range(1,5):vec('cooler_'+str(j),[31*B,0,0])
  if N==11:
   for j,n in enumerate(('tassel_L','tassel_mid','tassel_R','hair_ponytail')):
    vec(n,[eff*22,yaw*.55,(-1)**j*eff*10]);vec(n+'End',[eff*12,0,-yaw*.35])
   for n in ('red_drum_R','blue_drum_L'):
    attr(n,'Exchange',1 if i in (4,5,6) else .5 if i in (3,7) else 0)
    T(n,[0,0,0])
    vec(n,[0,0,(1 if n[0]=='r' else -1)*eff*42])
  poses.append(settings)
 for t,frame in zip(keys,poses):
  for plug,val in frame.items():c.setKeyframe(plug,t=t,v=val,itt='linear',ott='linear')
 for side in ['_L','_R']:
  for t in (6,116):
   c.currentTime(t)
   plug=C['IK_Arm'+side]+'.tz'
   c.setKeyframe(plug,t=t,v=c.getAttr(plug)+10,itt='linear',ott='linear')
 # Match the FK forearm tangent at wrist keys. Twist about the local forearm axis.
 for g,s in [(1,'_L'),(-1,'_R')]:
  if N in (7,9) and g==1:continue
  prev=om.MEulerRotation()
  for t in range(1,122):
   c.currentTime(t)
   m=om.MMatrix(c.xform('J_elbow'+s,q=True,ws=True,m=True))
   angle=np.interp(t,keys,[0,8,-14,0,52,-6,9,14,18,-12,0,4,0])
   q=om.MQuaternion(math.radians(angle*g),om.MVector(*unit(P['wrist'+s]-P['elbow'+s])))
   ro=om.MTransformationMatrix(q.asMatrix()*m).rotation().closestSolution(prev)
   prev=ro
   for k,v in zip('xyz',list(ro)[:3]):c.setKeyframe(C['IK_Arm'+s]+'.r'+k,t=t,v=math.degrees(v),itt='linear',ott='linear')
 if N==11:
  for t in list(range(21,42))+list(range(61,82)):
   c.currentTime(t)
   phase=math.sin(math.pi*(t-21 if t<50 else t-61)/20)
   for n,g in [('red_drum_R',1),('blue_drum_L',-1)]:
    m=A(c.xform('Zero_'+n,q=True,ws=True,m=True)).reshape(4,4)
    offset=A([0,24 if g>0 else -24+165*(1-phase)**7,44 if g>0 else 44+98*(1-phase)**4])*phase@m[:3,:3].T
    # Clearance for Unity subframe interpolation at the catch and release.
    shift=A([0.,0.,0.])
    if g<0 and 21<=t<=23:shift=A([-.65,1.35,0])*(23-t)/2
    if 39<=t<=41:shift[0]=-g*(t-39)*.85
    if g<0 and 61<=t<=64:shift=A([1.2,3.7,0])*(64-t)/3
    if g<0 and 78<=t<=81:shift=A([-1.1,5.4,0])*(t-78)/3
    offset+=shift@m[:3,:3].T
    for ax,val in zip('xyz',offset):c.setKeyframe(C[n]+'.t'+ax,t=t,v=val,itt='linear',ott='linear')
 if N==6:
  c.currentTime(101)
  target=A([33,P['anchor_eye'][1]-V['anchor_flukes'][:,1].min(),-84])
  m=A(c.xform('Zero_anchor',q=True,ws=True,m=True)).reshape(4,4)
  for k,v in zip('xyz',np.r_[target,1]@np.linalg.inv(m)):c.setKeyframe(C['anchor']+'.t'+k,t=101,v=v,itt='linear',ott='linear')
  for k,v in zip('xyz',A(c.xform('J_chest',q=1,ws=1,ro=1))*(-1)):c.setKeyframe(C['anchor']+'.r'+k,t=101,v=v,itt='linear',ott='linear')
 c.currentTime(1);save('Motion.ma')
def export(name):
 mel.eval('FBXResetExport; FBXExportInAscii -v true; FBXExportInputConnections -v true; FBXExportEmbeddedTextures -v false; FBXExportSmoothingGroups -v true; FBXExportTriangulate -v false; FBXExportCameras -v false; FBXExportLights -v false; FBXExportBakeComplexAnimation -v false; FBXExportConstraints -v false; FBXExportSkins -v true;')
 c.select(['J_root']+[pre+n for n in sorted(V)],r=True)
 mel.eval('FBXExport -f "'+(D/name).as_posix()+'" -s;')
def bake():
 joints=['J_'+i for i in par];rows=[];sample=[]
 names=sorted(V)
 for t in range(1,122):
  c.currentTime(t)
  rows.append([c.getAttr(n+'.t')[0]+c.getAttr(n+'.r')[0] for n in joints])
  sample.append(points(names).astype('f'))
 print('captured',flush=True)
 np.savez(W/(key+'.npz'),points=sample,rows=rows,names=names,joints=joints)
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
 for f in [*D.glob('*.ma'),*D.glob('*.fbx')]:
  raw=f.read_bytes()
  for prefix in [str(D)+'\\',D.as_posix()+'/',str(D).replace('\\','\\\\')+'\\\\']:raw=raw.replace(prefix.encode(),b'')
  f.write_bytes(raw.replace(str(D).encode(),b'.'))
 print('exported',flush=True)

start();animate();bake();st.uninitialize()
