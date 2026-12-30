from skin import *
import shutil,pickle,hashlib
root=D.parents[4];W=D.parent;C=base.parents[1]/'Characters'/'02_AShan'
assert (D/'02_AShan.ma').read_bytes()==(C/'02_AShan.ma').read_bytes()==(C/'Elbow14/02_AShan_Elbow14.ma').read_bytes()
def update(src,dst):
 if dst.exists() and src.read_bytes()==dst.read_bytes():return
 prev=D/'Before'/'Canonical'/dst.relative_to(root)
 prev.parent.mkdir(parents=True,exist_ok=True)
 if dst.exists() and not prev.exists():shutil.copyfile(dst,prev)
 shutil.copyfile(src,dst)
 assert src.read_bytes()==dst.read_bytes()
m,p=pickle.load(open(base/'geometry.bin','rb'))
for k,x in m.items():x[0]=v[part(k)].tolist()
p.update(json.load(open(C/'Anatomy12/landmarks.json')))
pickle.dump((m,p),open(D/'geometry.bin','wb'),protocol=4)
for k in ['Rig.ma','Skin.fbx','weights.json','skeleton.json','geometry.bin']:
 update(D/k,base/k)
for src,dst in [('Review16.ma','Motion.ma'),('Stress08.fbx','Baked.fbx'),('Stress08.npz','poses.npz')]:update(D/src,base/dst)
for k in ['02_AShan.ma','02_AShan.fbx','Rig.ma','Skin.fbx','Motion.ma','Motion.fbx','keys.npz','weights.json','skeleton.json','sculpt.npy','Stress08.fbx','StressKeys08.npz','Stress08.npz','MayaMesh.bin','readback.json','JointFinal.npz','JointFinal.csv','JointQA.csv','UnityFull.csv','UnityFull.npz','UnityStress.csv','PlaySummary.json','Ranges.csv','StressPlay.csv']:
 if (D/k).exists():update(D/k,W/k)
for src,dst in [('MayaSubframes.csv','Subframes.csv'),('StressRanges.csv','RangesStress.csv'),('StressTest.csv','StressFinal.csv'),('StressTest.npz','StressFinal.npz')]:update(D/src,W/dst)
for name in ['LimbLengths.csv','LimbLengths.json','Review16.mp4','Review16.ma','Preview16.jpg','UnityBetween.csv','Axes.json','Axis7036.csv','Axis197.csv','AxisCompare.jpg','AxisDeep.jpg','UnityReview.mp4','UnityJoints.jpg','UnityBend.jpg','UnityAction.jpg']:
 update(D/name,W/name)
for name in ['LimbSurface.csv','MayaSubframes.csv','Extra14.csv','UnityClipsSelf.csv','AllChecks.json','JointNotes.md','All197.mp4','Chapters.csv','Poster16.jpg','UnityStressSelf.csv','Detail16.jpg','Lens16.jpg']:
 update(D/name,W/name)
for name in ['PlaySummary.json','UnityStress.csv','UnityStressSelf.csv','StressProbes.csv','SurfaceReadback.json']:
 update(D/name,base/name)
update(D/'RigReadme.md',base/'README.md')
for f in (D/'JointPlay').glob('*'):
 if f.is_file() and f.suffix in ['.jpg','.txt'] or f.name=='seams.csv':update(f,W/'JointPlay'/f.name)
# Repartition the raw data to the existing parent-directory QA batch boundaries.
from io import BytesIO
out=D/'ExportLogs';out.mkdir(exist_ok=True)
logs=[];bins=[]
for i in [0,4,55,103,148]:
 logs.extend((D/'JointPlay'/f'play{i}.csv').read_text(encoding='utf-8-sig').splitlines())
 bins.append((D/'JointPlay'/f'joints{i}.bin').read_bytes())
raw=b''.join(bins);off=0
assert len(logs)==197 and len(raw)==7036*87*12
for i,j in zip([0,3,55,100,130,162],[3,55,100,130,162,197]):
 csvf=out/f'play{i}.csv';binf=out/f'joints{i}.bin';n=sum(r['total']for r in rows[i:j])*87*12
 csvf.write_text('\n'.join(logs[i:j])+'\n');binf.write_bytes(raw[off:off+n]);off+=n
 for f in [csvf,binf]:update(f,W/'JointPlay'/f.name)
ground=(D/'JointPlay/Ground0.csv').read_text(encoding='utf-8-sig').splitlines()
for i,j in [(0,3500),(3500,7000),(7000,len(ground))]:
 f=out/f'Ground{i}.csv';f.write_text('\n'.join(ground[i:j])+'\n');update(f,W/'JointPlay'/f.name)
# W hosts the canonical links. Relative links to new geometry tests stay under Hinge16.
for file in ['UnityReview.html']:
 f=out/file;f.write_text((D/file).read_text(encoding='utf8').replace('href="StressTest.csv"','href="StressFinal.csv"').replace('href="JointPlay/Ground0.csv"','href="Hinge16/JointPlay/Ground0.csv"'),encoding='utf8');update(f,W/file)
print('updated',len(parts),len(rows))
