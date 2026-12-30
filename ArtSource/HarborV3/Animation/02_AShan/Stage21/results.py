from pathlib import Path
import csv,json,collections
def read(path):return list(csv.reader(open(path,encoding="utf-8-sig")))
rows=json.load(open('combat.json',encoding='utf8'))['rows']
live={r[0]:r for r in read('FinalBake.csv')}
assert len(live)==197 and all(r[4]=='True' for r in live.values())
print(collections.Counter(r[1] for r in live.values()))
plays=set();hits={};sources={};events={}
for d in ['AllMoves','CheckRange','Air','Reach','Jump']:
 k=None
 for x in read(d+'/events.csv'):
  name=x[1]
  if name.startswith('cast_'):k=name[5:];count=0
  if name.startswith('play_'):plays.add(name[5:])
  if name.startswith('hitP1'):
   count+=1
   if count>hits.get(k,0):hits[k]=count;sources[k]=d;events[k]=x[0]
print(len(plays),len(hits))
with open('UFE197.csv','w',encoding='utf-8-sig',newline='') as f:
 w=csv.writer(f);w.writerow(['动作','名称','UFE类型','指令或条件','预设攻击帧','单次测试最多命中事件','事件目录','事件帧','动画回读','网格顶点数'])
 for r in rows:
  k=r['id'];v=live[r['key']]
  if v[1]=='move':assert k in plays
  if r['damage'] and hits.get(k,0)!=len(r['at']):print('hit',k,r['at'],hits.get(k,0))
  w.writerow([k,r['name'],v[1],r['input'] or r['condition'] or {'X0':'1+3','X1':'2+4','X2':'3+4'}.get(k[1:],''),' '.join(map(str,r['at'])),hits.get(k,''),sources.get(k,''),events.get(k,''),v[3],v[5]])
print([(r['id'],r['kind']) for r in rows if r['id'] in plays and not hits.get(r['id'])])

