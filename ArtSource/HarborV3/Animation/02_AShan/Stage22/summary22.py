import csv,sys,itertools,re
from pathlib import Path
def runs(d):
 for i,rs in itertools.groupby(csv.reader(open(Path(d)/'trace.csv')),key=lambda r:r[0]):
  rows=list(rs)
  if len(rows[-1])<13 or i=='-1':continue
  ID=rows[0][1]
  moves=list(dict.fromkeys(r[5][6:].split('(')[0] for r in rows if r[5]))
  hits=[(r[3][11:].split('(')[0],int(r[7])) for r in rows if r[3].startswith('hit1')]
  yield (ID,moves,hits,rows)
if __name__=='__main__':
 for d in sys.argv[1:]:
  print(d)
  for id,m,h,r in runs(d):
   if '-'.join(m).startswith(id) and ('-' not in id or h and h[-1][0]==id.split('-')[-1] and h[-1][1]>=len(id.split('-'))):continue
   print(id,'>'.join(m),''.join(str(x[1]) for x in h))
  print('last',id,r[-1][3])
