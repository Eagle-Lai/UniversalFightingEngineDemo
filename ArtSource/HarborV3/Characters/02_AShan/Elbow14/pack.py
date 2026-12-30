from elbow import *
from zipfile import ZipFile,ZIP_DEFLATED
from shutil import copyfile
checksource()
report=json.load(open(H/'validation.json'))
files=['02_AShan_Elbow14.ma','02_AShan_Elbow14.fbx','Elbows.html','Side.jpg','Elbows.jpg','Front.jpg','Back.jpg','Readma.json','validation.json']
for k in ['MA','FBX']:
 f=H/('02_AShan_Elbow14.'+k.lower())
 assert hashlib.sha256(f.read_bytes()).hexdigest()==report[k]['sha256']
 assert all('/' not in p and chr(92) not in p for p in report[k]['textures'])
for f in report['MA']['textures']:
 if not (H/f).is_file():copyfile(C/f,H/f)
 assert (H/f).read_bytes()==(C/f).read_bytes()
 files.append(f)
pkg=H/'AShan_Elbow14.zip'
with ZipFile(pkg,'w',ZIP_DEFLATED,compresslevel=5)as z:
 for f in files:z.write(H/f,f)
with ZipFile(pkg)as z:
 for f in files:assert z.read(f)==(H/f).read_bytes()
print(len(files),pkg.stat().st_size)
data=json.load(open(H/'Readma.json'))
print(data['arm_L']['vertices'],data['arm_L']['ringsOld'][19],data['arm_L']['ringsNew'][19],data['unrelatedMaxCm'])
