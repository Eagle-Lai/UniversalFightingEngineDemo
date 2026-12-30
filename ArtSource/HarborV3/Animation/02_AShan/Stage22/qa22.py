from skin18 import *
x=np.load(sys.argv[1]+'.npz');A=x['metrics'];labels=x['labels'];rpt=list(csv.reader(open('Before/Review197.csv',encoding='utf-8-sig')))[1:]
for g,base0 in [('arm_',5),('trousers_',17)]:
 ids=[j for j,l in enumerate(labels)if l.startswith(g) and l.endswith('.min')]
 lines=[]
 for r,rec in zip(rows,rpt):
  sl=A[r['start']:r['start']+r['total']];q=sl[:,ids].min(1);h=sl[:,np.array(ids)+1].max(1)
  l18,l19=[min(float(rec[j]),float(rec[j+6])) for j in [base0,base0+1]];h19=max(float(rec[base0+3]),float(rec[base0+9]))
  lines.append([r['id'],r['name'],l18,l19,q.min(),q.argmin()+1,h19,h.max(),h.argmax()+1])
 with open(g+'QA.csv','w',encoding='utf-8-sig',newline='')as f:
  wr=csv.writer(f);wr.writerow(['编号','动作','20最短','21最短','22最短','最短帧','21最长','22最长','最长帧']);wr.writerows(lines)
 print(g,'min/max',min(r[4]for r in lines),max(r[7]for r in lines),'vs18/19',*[sum(r[4]>r[i] for r in lines)for i in [2,3]],sum(r[7]<r[6]for r in lines))
 print('target misses',[(r[0],round(r[4]-r[2],5),r[5])for r in lines if r[3]<r[2] and r[4]<=r[2]])
 print('other misses',sorted([(round(r[4]-r[3],5),r[0],r[5])for r in lines])[:6])
print('bad',[(r['id'],r['reverse'],r['intersections'])for r in csv.DictReader(open(sys.argv[1]+'.csv',encoding='utf-8-sig'))if float(r['reverse'])or r['intersections']][:12])

