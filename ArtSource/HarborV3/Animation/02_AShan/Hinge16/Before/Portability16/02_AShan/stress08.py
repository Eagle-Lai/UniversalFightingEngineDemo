from pathlib import Path
import sys
exec(Path(__file__).with_name('bake.py').read_text(encoding='utf8').split("if sys.argv[1]=='make'")[0])
def load(n):
 c.file(str(D/n),o=True,f=True,executeScriptNodes=False,prompt=False)
load('02_AShan.ma')
c.select(['C02_'+k for k in sorted(json.load(open('weights.json')))],r=True);c.select(clear=True)
load('Rig.ma')
for t in [0,1,11,42,121]:
 c.currentTime(t);print('Rig',t,c.xform('J_elbow_R',q=True,ws=True,t=True),flush=True)
load('Motion.ma')
c.cutKey(joints,clear=True)
stress=np.load(D/'StressKeys08.npz')
assert stress['joints'].tolist()==joints
seq=stress['rows'].astype(float)
c.currentUnit(time='ntscf')
c.playbackOptions(min=1,max=121,ast=1,aet=121)
for j,values in zip(joints,seq.transpose(1,2,0)):
 for ch,curve in zip(('tx','ty','tz','rx','ry','rz'),values):
  if ch[0]=='r':curve=np.degrees(np.unwrap(np.radians(curve)))
  for t,value in enumerate(curve,1):c.setKeyframe(j+'.'+ch,t=t,v=value,itt='linear',ott='linear')
c.currentTime(1);c.select(['J_root']+['C02_'+k for k in sorted(json.load(open('weights.json')))],r=True)
c.file(rename=str(D/'Review16.ma'));c.file(save=True,type='mayaAscii',force=True)
export('Stress08.fbx')
fn=[om.MFnMesh(shape(k)) for k in sorted(json.load(open('weights.json')))]
points=[]
for t in range(1,122):
 c.currentTime(t);points.append(np.concatenate([np.array(m.getPoints(om.MSpace.kWorld))[:,:3] for m in fn]).astype('f'))
print('stress neutral error',abs(points[0]-np.load(D/'sculpt.npy')).max(),flush=True)
assert abs(points[0]-np.load(D/'sculpt.npy')).max()<1.001
m=np.zeros((121,len(joints),4,4));m[:,:,:3,:3]=stress['mat'].transpose(0,1,3,2);m[:,:,3,:3]=stress['pos'];m[:,:,3,3]=1
np.savez(D/'Stress08.npz',points=points,names=sorted(json.load(open('weights.json'))),matrices=m.reshape(121,len(joints),16),**{k:stress[k] for k in stress.files if k!='points'})
st.uninitialize()
