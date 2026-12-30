from skin import *
import shutil
if not (D/'GroundPass1.csv').exists():shutil.copyfile(D/'JointPlay/Ground0.csv',D/'GroundPass1.csv')
file=D/'Support14.csv'
if not (D/'SupportPass1.csv').exists():shutil.copyfile(file,D/'SupportPass1.csv')
a={(i,float(t)):float(x) for i,t,x in list(csv.reader(open(D/'SupportPass1.csv')))[1:]}
for i,t,h,j in csv.reader(open(D/'GroundPass1.csv',encoding='utf-8-sig')):
 t=float(t)
 if float(h)<-.028:
  a[i,t]=round(a.get((i,t),0)-float(h)+.018,6)
print(len(a))
with open(file,'w',newline='') as f:
 w=csv.writer(f);w.writerow(['id','time','lift']);w.writerows([[i,t,q]for (i,t),q in sorted(a.items())])
