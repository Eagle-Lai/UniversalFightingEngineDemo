from summary22 import *
import json
from collections import defaultdict
table=json.load(open('combat.json',encoding='utf-8-sig'))['rows']
single={};hits={};pairs={};orders={};throw={};combo={};allruns=[]
for path in sorted(Path().glob('*/trace.csv'),key=lambda p:p.stat().st_mtime):
 d=path.parent.name
 for id,m,h,r in runs(d):
  if len(r)<2:continue
  proof=d+'/'+r[0][0]
  key=' '.join(x[3][4:] or '_' for x in r if x[3].startswith('send'))
  if not key:continue
  log=(proof,id,key,' '.join(m),' '.join(f'{a}({b})'for a,b in h))
  allruns.append(log)
  for t in m:single[t]=log
  for k in ['21','22','51','52']:
   if 'C'+k in m and ('C'+k,1) in h:hits[k]=log
  for a,b in h:hits[a]=log
  for a,b in zip(m,m[1:]):
   orders[a,b]=log
   for k,((x,u),(y,v)) in enumerate(zip(h,h[1:])):
    if (a,b)==(x,y) and v==u+1:pairs[a,b]=log
   if a=='41' and b in ['67','68','69'] and any('A10' in x[8] for x in r) and (b=='69' or any(t[0]==b for t in h)):pairs[a,b]=log
  for x in r:
   if x[3].startswith('hit1') and 'V02C' in x[8] and 'V02C' in x[11]:throw[x[11].split('(')[0]]=log
  if len(m)>=5 and [a for a,b in h]==m and [b for a,b in h]==list(range(1,len(m)+1)):combo[id]=log
links=[(x['id'],('B38' if k=='38' and x['id'].startswith('B') else k))for x in table for k in x['links']]
moves=[x['id'] for x in table if not x['id'].startswith(('V','AS','BS','S'))]
print('missing',len(moves),set(moves)-single.keys(),'victims',len(throw),'combo',combo.keys())
print('no hit',','.join(k for k in moves if k not in hits))
print('absent',len(links),' '.join('-'.join(t)for t in links if t not in orders))
print('dropped',' '.join('-'.join(t)for t in links if t in orders and t not in pairs))
if 'write' in sys.argv:
 def out(file,rows):
  with open(file+'.csv','w',newline='',encoding='utf-8-sig')as f:
   w=csv.writer(f);w.writerow(['目标','结论','目录/序号','计划','键位变化','实际动作','命中(连段数)']);w.writerows(rows)
 empty=['']*5
 out('Input121',[(k,'命中' if k in hits else '启动' if k in single else '未触发',*hits.get(k,single.get(k,empty)))for k in moves])
 out('Links87',[('-'.join(t),'脱离' if t in pairs and t[1]=='69' else '架招反击' if t in pairs and t[0]=='41' else '连续命中' if t in pairs else '仅转招' if t in orders else '未触发',*pairs.get(t,orders.get(t,empty)))for t in links])
 out('Pairs24',[(k,'实战受投',*v)for k,v in sorted(throw.items())])
 out('Commands',[(i,'实测',*v)for i,v in enumerate(allruns)])
