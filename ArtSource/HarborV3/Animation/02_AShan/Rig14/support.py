from skin import *
old={(r[0],float(r[1])):float(r[2]) for f in (D.parent/'JointPlay').glob('Ground*.csv') for r in csv.reader(open(f,encoding='utf-8-sig'))}
out=[]
for x in csv.DictReader(open(D/'Subframes.csv',encoding='utf-8-sig')):
 i=x['id'];t=float(x['time']);floor=float(x['floor']);prev=old.get((i,t),0.)
 lift=max(0,-floor,-prev)
 if lift>.038:out.append([i,t,round(lift+.004,6)])
with open(D/'Support14.csv','w',newline='')as fh:
 w=csv.writer(fh);w.writerow(['id','time','lift']);w.writerows(out)
print('support',len(out))
