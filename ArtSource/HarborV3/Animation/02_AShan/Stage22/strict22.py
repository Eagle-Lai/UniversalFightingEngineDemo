from summary22 import *
from collections import Counter
plans='25-79 26-40 27-45-73-87 27-45-74-85 27-45-75 27-45-81 27-45-87 28-83 29-38-70-83 29-38-71 29-38-72 29-38-79 29-38-83 30-45-73-87 30-45-74-85 30-45-75 30-45-81 30-45-87 31-45-73-87 31-45-74-85 31-45-75 31-45-81 31-45-87 32-40 33-38-70-83 33-38-71 33-38-72 33-38-79 33-38-83 41-67-79 41-68-83 41-69 42-79 62-76-79 62-77 62-78 62-83 A01-A02-23-38-70-83 A01-A02-23-38-71 A01-A02-23-38-72 A01-A02-23-38-79 A01-A02-23-38-83 A01-A02-23-45-73-87 A01-A02-23-45-74-85 A01-A02-23-45-75 A01-A02-23-45-81 A01-A02-23-45-87 A01-A02-38-70-83 A01-A02-38-71 A01-A02-38-72 A01-A02-38-79 A01-A02-38-83 A01-A08-38-70-83 A01-A08-38-71 A01-A08-38-72 A01-A08-38-79 A01-A08-38-83 A01-A08-45-73-87 A01-A08-45-74-85 A01-A08-45-75 A01-A08-45-81 A01-A08-45-87 A03-45-73-87 A03-45-74-85 A03-45-75 A03-45-81 A03-45-87 A04-A05-35 A04-A05-39-88 A06-39-88 A07-A08-38-70-83 A07-A08-38-71 A07-A08-38-72 A07-A08-38-79 A07-A08-38-83 A07-A08-45-73-87 A07-A08-45-74-85 A07-A08-45-75 A07-A08-45-81 A07-A08-45-87 A09-45-73-87 A09-45-74-85 A09-45-75 A09-45-81 A09-45-87 A10-A11-24-38-70-83 A10-A11-24-38-71 A10-A11-24-38-72 A10-A11-24-38-79 A10-A11-24-38-83 A10-A11-24-45-73-87 A10-A11-24-45-74-85 A10-A11-24-45-75 A10-A11-24-45-81 A10-A11-24-45-87 A10-A11-40 A13-53 A14-54 A15-55 A16-56 A17-57 A18-58 B01-B02-23-B38-70-83 B01-B02-23-B38-71 B01-B02-23-B38-72 B01-B02-23-B38-79 B01-B02-23-B38-83 B01-B02-23-45-73-87 B01-B02-23-45-74-85 B01-B02-23-45-75 B01-B02-23-45-81 B01-B02-23-45-87 B01-B02-B38-70-83 B01-B02-B38-71 B01-B02-B38-72 B01-B02-B38-79 B01-B02-B38-83 B01-B08-B38-70-83 B01-B08-B38-71 B01-B08-B38-72 B01-B08-B38-79 B01-B08-B38-83 B01-B08-45-73-87 B01-B08-45-74-85 B01-B08-45-75 B01-B08-45-81 B01-B08-45-87 B03-45-73-87 B03-45-74-85 B03-45-75 B03-45-81 B03-45-87 B04-B05-35 B04-B05-39-88 B06-39-88 B07-B08-B38-70-83 B07-B08-B38-71 B07-B08-B38-72 B07-B08-B38-79 B07-B08-B38-83 B07-B08-45-73-87 B07-B08-45-74-85 B07-B08-45-75 B07-B08-45-81 B07-B08-45-87 B09-45-73-87 B09-45-74-85 B09-45-75 B09-45-81 B09-45-87 B10-B11-24-B38-70-83 B10-B11-24-B38-71 B10-B11-24-B38-72 B10-B11-24-B38-79 B10-B11-24-B38-83 B10-B11-24-45-73-87 B10-B11-24-45-74-85 B10-B11-24-45-75 B10-B11-24-45-81 B10-B11-24-45-87 B10-B11-40 B13-53 B14-54 B15-55 B16-56 B17-57 B18-58 B38-70-83 B38-71 B38-72 B38-79 B38-83'.split()
best={}
for path in sorted(Path().glob('*/trace.csv'),key=lambda p:p.stat().st_mtime):
 d=path.parent.name
 for id,m,h,r in runs(d):
  if id not in plans or r[-1][3]!='end':continue
  if ('B38' in id or '83' in id) and not d.startswith('FinalKeys'):continue
  steps=id.split('-');off=int(steps[0]=='41')
  if off and not any('A10' in row[8] for row in r):continue
  target=[x for x in steps[off:] if x!='69']
  actual=[];last=0
  for t,n in h:
   if last and n!=last+1:break
   last=n
   if not actual or actual[-1]!=t:actual.append(t)
  success=m==steps and actual==target and [n for _,n in h]==list(range(1,len(h)+1)) and ('83' not in steps or sum(k=='83' for k,_ in h)==3)
  rank=(int(success),len(actual),len(m),last)
  if id not in best or rank>=best[id][0]:best[id]=(rank,d+'/'+r[0][0],m,h)
fail=[];stats=Counter();reasons=Counter()
with open('Long172.csv','w',encoding='utf-8-sig',newline='')as f:
 w=csv.writer(f);w.writerow(['从起手到终结','状态','证据','实际动作','命中及计数'])
 for id in plans:
  if id not in best:stats['未测']+=1;fail.append(id);w.writerow([id,'未测','','','']);continue
  rank,p,m,h=best[id];result='通过' if rank[0] else '未连成'
  stats[result]+=1
  if not rank[0]:
   fail.append(id);st=id.split('-');j=next((i for i,t in enumerate(st) if i>=len(m) or t!=m[i]),len(st));reasons['-'.join(st[max(0,j-1):j+1]) if j<len(st) else '命中断开 '+st[-1]]+=1
  w.writerow([id,result,p,' '.join(m),' '.join(t+'('+str(n)+')' for t,n in h)])
print(stats,reasons.most_common(9))
print(' '.join(fail[:10]))
Path('retry.txt').write_text(' '.join(fail))
