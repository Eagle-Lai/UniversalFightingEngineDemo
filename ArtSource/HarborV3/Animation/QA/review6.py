from pathlib import Path
import json,sys,csv,math,collections,hashlib
import numpy as np
A=Path('ArtSource/HarborV3/Animation')
U=Path('Assets/New_Model/HarborV3/Animation')
T=Path(sys.argv[1])
QA=A/'QA'
def read(f):return json.loads(f.read_bytes())
def save(f,d):f.write_text(json.dumps(d,ensure_ascii=False,indent=1),encoding='utf8')
def out(f,rows):
 with f.open('w',encoding='utf-8-sig',newline='') as o:csv.writer(o).writerows(rows)
catalog=read(A/'catalog.json')
records={};meta={};stamps={}
for f in sorted(A.glob('*/clips.json')):
 src=f.parent.name
 d=read(f);tests=read(f.parent/'readback.json')
 assert max(v['peakCM'] for v in tests.values())<.001
 for fn in (f.parent/'Motion.ma',U/(src+'.fbx')):
  stamps[fn.as_posix()]=[hashlib.sha256(fn.read_bytes()).hexdigest(),tests[next(k for k in tests if k.endswith(fn.suffix))]['peakCM']]
 for r in d['rows']:
  records[r['key']]=r
  meta[r['key']]=src
assert len(records)==996
before=read(T/'range3.json');after=read(T/'range5.json')
assert set(records)==set(after)
boards=read(T/'boards.json');book=collections.defaultdict(list)
for b in boards:book[b['key']].append(b)
def getcsv(f):
 with f.open(encoding='utf-8-sig') as h:return list(csv.reader(h))
def data(folder,name):
 d=collections.defaultdict(list)
 for x in getcsv(folder/(name+'.csv'))[1:]:d[x[0]].append(list(map(float,x[1:])))
 return {k:np.array(v) for k,v in d.items()}
old={}
for v in ('passA','passB','passC','passD'):old.update(data(T/v,'play'))
probes=[];pairedSamples=[]
summary=[];photos=0;routes=[];index=[];snapshots=[]
live=data(T/'live6','play')
assert set(live)==set(records)
prev=collections.defaultdict(list)
for name in ['passA','passB','passC','passD']:
 for x in (T/name).glob('*_0_*.jpg'):
  k,side,t=x.stem.rsplit('_',2)
  if side=='0':prev[k].append(int(t))
updated=set(data(T/'pair5','play'))
assert len(updated)==72
tuned=set(data(T/'retime','play'))
assert len(tuned)==16
for v in ['testA','testB','testC','pair5','retime']:
 folder=T/v
 p=data(folder,'play');e=data(folder,'detail')
 for x in getcsv(folder/'probes.csv')[1:]:
  k=x[0]
  if v!='retime' and (k in tuned or v!='pair5' and k in updated):continue
  if x[1]=='0' and float(x[2]) in records[k]['at']:
   probes.append(x)
   if float(x[-1])>=0:pairedSamples.append(x)
 routes+=getcsv(folder/'routes.csv')[1:]
 for k,z in p.items():
  if v!='retime' and (k in tuned or v!='pair5' and k in updated):continue
  row=records[k];n=row['total'];a,b=z[z[:,0]==0],z[z[:,0]==1];d=e[k]
  assert a.shape==b.shape and len(a)==2*n+1 and (a[:,1]==np.arange(1,n+1.25,.5)).all()
  assert np.isfinite(z).all() and np.isfinite(d).all() and z[:,-1].min()>1000 and np.all(z[:,-1]==live[k][0,-1])
  err=float(abs(a[:,[5,6,8]]+b[:,[5,6,8]]).max())
  first=np.argmin(a[:,2]);lo=a[first,2]*100;whole=a[::2,2].min()*100
  gap=d[:,6].min()*100;paired=d[:,-1].min()*100
  f0=old[k][:,2].min()*100
  q=live[k];expected=z[np.isin(z[:,1],[1,n+1]+row['at'])]
  assert np.all(q[:,:2]==expected[:,:2]),k
  delta=float(abs(q[:,2:-1]-expected[:,2:-1]).max()*100)
  frames=[i for i in range(1,n+2) if (folder/(k+'_0_%03d.jpg'%i)).exists()]
  assert prev[k]
  assert set([1,n+1]+row['at']+[x['f'] for x in book[k]])<=set(frames),k
  for i in frames:assert (folder/(k+'_1_%03d.jpg'%i)).stat().st_size>1000
  photos+=2*len(frames)
  issue=[]
  if lo<-1:issue.append('最低点低于地面超过1cm')
  if after[k]['peak']>55:issue.append('骨点单帧跨越55cm以上')
  if delta>.1:issue.append('本工程与副本采样差异')
  if err>.001:issue.append('换边偏差')
  # Movement when a foot is among the lowest 1 cm of its own Y trajectory.
  travel=[]
  for i in [2,3]:
   h=d[:len(a),i+2];x=d[:len(a),i];near=(h<h.min()+.01)
   travel.append(round(float(np.max(np.abs(np.diff(x))*near[:-1]*near[1:])*100),2))
  info=dict(k=k,folder=v,was='pass'+{6:'A',8:'A',10:'B',7:'C',9:'C',11:'D'}[int(k[:2])],previous=sorted(prev[k]),frames=frames,board=book[k],low=round(float(lo),2),at=float(a[first,1]),peak=round(after[k]['peak'],1),bone=after[k]['bone'],notes=issue,src=meta[k],old=round(float(f0),2))
  index.append(dict(**row,qa=info))
  summary.append([k,n,len(z),len(q),int(z[0,-1]),round(f0,3),round(lo,3),a[first,1],round(whole,3),round(paired,3) if paired<9000 else '',round(gap,2) if gap>0 else '',round(d[:,7].min(),3),round(d[:,8].min(),3),*travel,round(before[k]['peak'],2),round(after[k]['peak'],2),after[k]['bone'],round(err*100,5),round(delta,5),'、'.join(issue)])
  for f in row['at']:
   snapshots.append([k,f,*[round(float(x*100),3) for x in a[(f-1)*2,2:-1]]])
assert len(summary)==996
assert len(set((x[0],x[2]) for x in probes))==len(snapshots)
print('whole',min(r[8] for r in summary),'pair',min(r[9] for r in summary if r[9]!=''),'mirror',max(r[-3] for r in summary),'flags',sum(bool(r[-1]) for r in summary),'MA/FBX',max(x[1] for x in stamps.values()))
print('pair minimums',len(pairedSamples))
routecount=set((x[0],x[1]) for x in routes)
assert len(index)==len(set(a['key'] for a in index))==996
assert sorted(getcsv(T/'live6/routes.csv')[1:])==sorted(routes)
assert len(routecount)==43 and all(int(x[-1])>0 for x in routes)
print('stats',len(index),sum(r[2] for r in summary),sum(r[3] for r in summary),photos,len(routes),len(snapshots),min(r[6] for r in summary),max(r[-2] for r in summary))
print('review',collections.Counter(x for r in index for x in r['qa']['notes']))
print('worst',sorted([(r[6],r[0],r[7]) for r in summary])[:8])
if '--write' not in sys.argv:sys.exit()
QA.mkdir(exist_ok=True)
out(QA/'受投首帧.csv',[['动作','修复前最低cm','修复后最低cm','误差绝对值cm']]+[[k,round(float(old[k][0,2]*100),5),round(float(live[k][0,2]*100),5),round(abs(float(live[k][0,2]*100)),5)] for k in sorted(updated) if '_V' in k])
out(QA/'分镜核查.csv',[['资源键','帧','原文','设计动作','Unity侧视','Unity反向']]+[[b['key'],b['f'],b['label'],b['goal']]+[(T/next(x['qa']['folder'] for x in index if x['key']==b['key'])/(b['key']+f"_{side}_{b['f']:03d}.jpg")).as_uri() for side in range(2)] for b in boards])
out(QA/'全量采样.csv',[['资源键','逻辑帧','副本采样数','本工程采样数','蒙皮顶点','上版最低cm','本版最低cm','最低帧','整帧最低cm','配对最低cm','鼓心最近cm','红鼓最小Z比例','蓝鼓最小Z比例','左踝低位半帧最大前移绝对cm','右踝低位半帧最大前移绝对cm','上版最大骨点位移cm','本版最大骨点位移cm','骨点','换边残差cm','主副本最大差cm','筛查提醒']]+sorted(summary))
out(QA/'骨点.csv',[['资源键','朝向','帧','骨点','X厘米','Y厘米','Z厘米','至配对网格最近顶点厘米，无配对为-1']]+probes)
out(QA/'时点.csv',[['资源键','帧','最低cm','最高cm','骨盆Y','左腕Z','右腕Z','锚或盘或头Y','锚或盘或头Z']]+sorted(snapshots))
out(QA/'串联.csv',[['角色','路线','步骤从0','招式','截断','朝向','顶点']]+routes)
out(QA/'文件核对.csv',[['文件','SHA256','Maya重开最大骨点误差cm']]+[[k,*d] for k,d in stamps.items()])
save(T/'index.json',index)
(T/'index.html').write_text((T/'page6.tpl').read_text(encoding='utf-8-sig').replace('__DATA__',json.dumps(index,ensure_ascii=False)),encoding='utf8')
lookup={x['key']:x['qa'] for x in index}
for r in catalog:
 k=r['key'];r.update(source='已烘焙',readback='MA及FBX已重开',play='双向半帧及本工程关键帧',visual=('分镜抽检·' if book[k] else '已留图待细审·')+('、'.join(lookup[k]['notes']) or '待验收'))
save(A/'catalog.json',catalog)
out(A/'清单.csv',[list(catalog[0])]+[list(r.values()) for r in catalog])
pairs=getcsv(A/'受投.csv')
for r in pairs[1:]:
 receiver=next(k for k in records if k.endswith('_V'+r[0][:2]+r[1]))
 r[-1]=receiver+' 双向已采样，待逐帧精修'
out(A/'受投.csv',pairs)
for f in A.glob('*/clips.json'):
 d=read(f)
 for r in d['rows']:
  for attr in ('source','visual','readback','play'):r.pop(attr,None)
 save(f,d);save(U/(f.parent.name+'.json'),d)

