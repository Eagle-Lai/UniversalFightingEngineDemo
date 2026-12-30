from pathlib import Path
base=Path(__file__).resolve().parents[3]/'Rigging'/'02_AShan'
src0=(base/'src/build.py').read_text(encoding='utf8').split('def start():')[0]
src0=src0.replace('p=A(p,dtype=float);P[n]',"p=A(plan[n][1],dtype=float);P[n]").replace('pole=mid+unit','pole=mid+[0,0,-38] if arm else mid+unit').replace("sw=channel(ik,'IK',1)","sw=channel(ik,'IK',0 if arm else 1)").replace('place(j,P[n]);chain','place(j,P[n]+[0,0,-.08] if arm and n==b else P[n]);chain')
src0=src0.replace('mi=4,omi=False','mi=2,omi=False').replace('arr[arr<.0011]=0','arr[arr<1.e-7]=0')
exec(src0)
plan=json.load(open(D/'skeleton.json'));target=json.load(open(D/'weights.json'))
for ext in ('.ma','.fbx'):
 if (S/(key+ext)).exists():shutil.copyfile(S/(key+ext),D/(key+ext))
os.chdir(D);c.workspace(dir=str(D));load(src)
c.currentUnit(time='ntscf');c.currentTime(0)
P={n[8:]:pos(n) for n in c.ls(pre+'LOC_*',type='transform')}
P.update({k:A(p[1])for k,p in plan.items()})
C={};par={};V={n:pts(n) for n in meshes()};Wt={};curl={};weights={}
body();specials()
for s in ['_L','_R']:bone('flex'+s,P['elbow'+s],'elbow'+s,manual=False)
# Extract only roll about the physical forearm axis. Wrist pitch and yaw must not
# drive the twist influence. The export bakes this child in its parent space.
if not c.pluginInfo('quatNodes',q=True,loaded=True):c.loadPlugin('quatNodes')
for s in ['_L','_R']:
 e='J_elbow'+s;t='J_twist'+s;w='J_wrist'+s
 c.delete(c.listConnections(t+'.rotateX',s=True,d=False,type='orientConstraint') or [])
 ax=unit(P['wrist'+s]-P['elbow'+s])
 def node(k):return c.createNode(k,name='C02_Axial_'+k+s)
 eq=node('eulerToQuat');dp=node('vectorProduct');mul=node('multiplyDivide')
 qn=node('quatNormalize');qe=node('quatToEuler');mix=node('pairBlend')
 c.connectAttr(w+'.rotate',eq+'.inputRotate')
 c.setAttr(dp+'.operation',1);c.setAttr(dp+'.input2',*ax);c.setAttr(mul+'.input1',*ax)
 for x in 'XYZ':
  c.connectAttr(eq+'.outputQuat'+x,dp+'.input1'+x)
  c.connectAttr(dp+'.outputX',mul+'.input2'+x)
  c.connectAttr(mul+'.output'+x,qn+'.inputQuat'+x)
 c.connectAttr(eq+'.outputQuatW',qn+'.inputQuatW')
 c.connectAttr(qn+'.outputQuat',qe+'.inputQuat')
 c.setAttr(mix+'.rotInterpolation',1);c.setAttr(mix+'.weight',.63)
 c.connectAttr(qe+'.outputRotate',mix+'.inRotate2')
 c.connectAttr(mix+'.outRotate',t+'.rotate',f=True)
for n,z in plan.items():assert par[n]==z[0],(n,par[n],z[0])
print('hierarchy',len(par),len(V),flush=True)
for n,(labels,w) in target.items():bind(n,dict(zip(labels,A(w).T)))
for n in c.ls(type='file'):
 s=c.getAttr(n+'.fileTextureName');c.setAttr(n+'.fileTextureName',Path(s).name,type='string')
c.dgdirty(allPlugs=True)
c.hide('C02_Landmarks','J_root');c.select(clear=True)
c.playbackOptions(min=0,max=120,ast=0,aet=120)
save('Rig.ma')
load(D/'Rig.ma')
err=max(norm(pos('J_'+k)-v[1]) for k,v in plan.items())
mesherr=abs(points(sorted(target))-np.load(D/'sculpt.npy')).max()
print('neutral',err,mesherr,flush=True)
assert err<.001 and mesherr<.001
print('controls',len(C),len(c.ls(type='skinCluster')),flush=True)
for s in ['L','R']:
 c.setAttr('CTL_IK_Arm_'+s+'.IK',1);c.setAttr('CTL_IK_Arm_'+s+'.ty',12)
 print('pole',s,pos('CTL_PV_Arm_'+s),c.getAttr('RP_Arm_'+s+'.twist'),flush=True)
 print('IK test',s,pos('J_elbow_'+s),pos('J_wrist_'+s),flush=True)
st.uninitialize()
