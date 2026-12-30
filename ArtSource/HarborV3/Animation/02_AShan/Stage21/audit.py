import csv,json,sys
rr={r['id']:r for r in json.load(open('combat.json',encoding='utf8'))['rows']}
c={};p=set()
for path in sys.argv[1:]:
 a=list(csv.reader(open(path+'/events.csv',encoding='utf8')))
 for r in a:
  s=r[1]
  if s.startswith('cast_'):k=s[5:];c[k]=0
  if s.startswith('play_'):p.add(s[5:])
  if s.startswith('hitP1'):c[k]+=1
print(len(c),len(p),set(c)-p);print([(k,rr[k]['kind'],v)for k,v in c.items() if v<len(rr[k]['at']) and rr[k]['kind'] not in ['势','架','移']]);print(a[-1]);print(sum(v>0 for v in c.values()))
