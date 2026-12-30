import json,sys,hashlib,shutil,os
from pathlib import Path
n=int(sys.argv[1]);w=Path(sys.argv[2]);d=next(w.glob('%02d_*/Rig.ma'%n)).parent
src=next(Path('ArtSource/HarborV3/Characters').glob(d.name))
def check(file):return hashlib.sha256(file.read_bytes()).hexdigest()
assert all(check(src.parent/f)==h for h,f in [i.split('  ') for i in (src.parent/'SHA256.txt').read_text('utf-8-sig').splitlines()])
r=json.loads((d/'readback.json').read_text());g=json.loads((d/'deformation.json').read_text());height=[204,172,176,182,186,168][n-6]
for file in ('Rig.ma','Skin.fbx','Motion.ma','Baked.fbx'):
 a=r[file];assert a['unit']=='cm' and a['up']=='y' and a['relocated'] and not a['cycles'] and a['skin']==a['meshes'] and a['maxInfluences']<=4 and a['absolutePaths']==0,a
 assert abs(a['height']-height)<.005 and a['invalid']==a['crossSide']==0 and max(a['sumError'],a['weightDelta'])<1e-5 and max(a['jointMatrixDelta'],a['maxPointDelta'])<.005,a
 assert a['frames']==(121 if file.startswith(('Baked','Motion')) else 1)
a=r['Rig.ma'];assert max(a['rootDelta'],a['switchAtBind'],a['restore'])<.005 and a['fkDisplacement']>5
assert max(g['reset'],g['stationaryBoot'],-g['soleMin'])<.01 and all(x[2]-x[0]<.01 for x in g['seams'].values()),g['seams']
if n==6:assert abs(g['landing'])<.01 and g['winchDegrees']>150
for f in ('A.jpg','B.jpg','Motion.webp','Detail.jpg','Check.jpg'):assert (d/f).stat().st_size>30000
print(d.name,a['bones'],a['skin'],a['maxInfluences'],r['Baked.fbx']['maxPointDelta'],'validated')
if len(sys.argv)>3:
 dest=Path('ArtSource/HarborV3/Rigging')/d.name
 assert not dest.exists()
 dest.mkdir(parents=True)
 for f in d.iterdir():
  if f.is_file():shutil.copyfile(f,dest/f.name)
 for f in ('harbor.py','verify.py','preview.py','audit.py','gate.py'):
  shutil.copyfile(w.parent/f,dest/f)
 (dest/'source.sha256').write_text(check(src/(d.name+'.ma'))+'  '+d.name+'.ma\n')

