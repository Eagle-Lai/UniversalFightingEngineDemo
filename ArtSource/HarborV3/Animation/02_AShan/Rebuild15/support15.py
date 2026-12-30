from skin import *
a=list(csv.DictReader(open(D/'Subframes.csv',encoding='utf-8-sig')))
with open(D/'Support14.csv','w',newline='') as g:
 w=csv.writer(g);w.writerow(['id','time','lift']);count=0
 for row in a:
  h=float(row['floor'])
  if h<-.018:
   w.writerow([row['id'],row['time'],round(-h+.008,6)]);count+=1
print('keys',count,'floor',min(float(q['floor'])for q in a))

