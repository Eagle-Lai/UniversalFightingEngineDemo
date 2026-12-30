from pathlib import Path
import csv,hashlib,re
def read(f):return list(csv.reader(open(f+'.csv',encoding='utf-8-sig')))[1:]
def md(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
d=Path('../../../../../Assets/New_Model/HarborV3/02_AShan/Moves02')
for f,k in [('Skin','AShan'),('Motion','Motion')]:assert md(f+'.fbx')==md(d/(k+'.fbx'))
a=read('Review197');assert len(a)==len({x[0]for x in a})==197
for f in ['Readback197','Unity197','FBX197','Final22','trousers_QA','arm_QA']:
 rows=read(f);assert [x[0]for x in rows]==[x[0]for x in a],f
 if f.endswith('_QA'):assert all(float(x[3])<float(x[4]) and float(x[6])>float(x[7]) for x in rows)
for f in ['LiveCapture','FinalBake']:
 q=list(csv.reader(open(f+'.csv',encoding='utf-8-sig')));assert len(q)==197 and all(x[-2:]==['True','41651'] for x in q)
for f in ['Input121','Pairs24','Long172','Links87']:
 q=read(f);print(f,len(q),{k:sum(x[1]==k for x in q)for k in set(x[1] for x in q)})
 assert len(q)==int(re.search(r'\d+',f)[0])
 for x in q:
  if x[2]:assert (Path(x[2].split('/')[0])/'trace.csv').is_file()
for f in ['index','Battle','Deep']:
 s=Path(f+'.html').read_text(encoding='utf8')
 missing=[x for x in re.findall(r'(?:href|src|poster)="([^"]+)"',s)if not Path(x).is_file()]
 print(f,'missing',len(missing),missing[:3])
print('height min',min(float(x[-1])for x in read('Between')))
print('max mm',max(float(x[2])for x in read('Unity197')))
print('Maya',max(float(x[4])for x in read('Readback197')))
print('FBX',max(float(x[2])for x in read('FBX197')))
print('projectile concurrent',max(int(r[3][4])for r in csv.reader(open('Pressure/trace.csv'))if r[3].startswith('live')))
print('shots',[(r[1],r[2]) for r in csv.reader(open('Pressure/trace.csv'))if r[3].startswith('live')and r[6]=='0' and r[1]!='19'])
