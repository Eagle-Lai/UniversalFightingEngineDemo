from pathlib import Path
import json,csv,re,collections,numpy as np
W=Path(__file__).resolve().parent
A=Path('Assets/New_Model/HarborV3')
def read(p):return json.loads(p.read_text('utf-8-sig'))
def rows(p):return list(csv.reader((W/p).open(encoding='utf-8-sig')))[1:]
D={};b=read(W/'book.json');n=0
for f in [*(A/'Animation').glob('??_*.json'),A/'02_AShan/Moves02/clips.json']:
 for r in read(f)['rows']:
  if re.fullmatch(r'(V\d\d)?C\d\d',r['id']):D[int(r['key'][:2]),r['id']]=(r,f.name)
for k,g in b.items():
 a=np.fromfile(W/'Tracks05'/('%02d.bin'%int(k)),'<i2').reshape(-1,57)
 assert len(g)==len(set(r['id'] for r in g))
 n+=len(a);t=0
 for r in g:
  assert r['start']==t+1
  t+=r['total'];assert np.array_equal(a[t-1],a[t]);t+=1
  D[int(k),r['id']]=(r,'Tracks05')
 assert t==len(a)
assert len(rows('ledger.csv'))==len(rows('Review05.csv'))==1190 and len(rows('routes.csv'))==144
cases=[]
for v,i,id,h,d,old,s,_ in rows('pairs.csv'):
 r,x=D[int(i),id[-3:]]
 if (int(v),id) in D:u,y=D[int(v),id]
 else:
  y=Path(old).name
  m=re.search(r'name: \w+_'+id+r'\s.*?firstFrame: (\d+).*?lastFrame: (\d+)',Path(old).read_text('utf-8-sig'),re.S)
  u=dict(at=[None],total=int(m[2])-int(m[1]))
 ok=r['at'][0]==u['at'][0]==int(h) and r['total']==u['total']==int(d)
 cases.append([v,i,id,s,x,r['at'][0],r['total'],y,u['at'][0],u['total'],'一致' if ok else ('仅时长相符' if u['at']==[None] and r['total']==u['total'] else '差异'),'未测'])
assert len(set(tuple(r[:4]) for r in cases))==1152
print(n,collections.Counter(r[-2] for r in cases),[r for r in cases if r[-2]=='差异'][:3])
with (W/'sync06.csv').open('x',encoding='utf-8-sig',newline='') as f:
 z=csv.writer(f);z.writerow('受方 攻方 编号 方向 攻来源 攻扣血帧 攻时长 受来源 受扣血帧 受时长 标注对照 实战'.split());z.writerows(cases)

