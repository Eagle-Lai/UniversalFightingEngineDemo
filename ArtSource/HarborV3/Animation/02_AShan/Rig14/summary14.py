from skin import *
L=D/'JointPlay'
z=np.load(D/'UnityFull.npz');m=z['metrics'];l=z['labels'].tolist()
p=list(csv.DictReader(open(D/'JointQA.csv',encoding='utf-8-sig')))
q=list(csv.DictReader(open(D/'UnityFull.csv',encoding='utf-8-sig')))
assert len(p)==len(q)==len(rows)
data={}
for k in ['arm_Lmid','arm_Rmid','trousers_Lmid','trousers_Rmid','arm_L','arm_R','trousers_Llow','trousers_Rlow']:
 data[k]=[m[:,[i for i,g in enumerate(l)if g.startswith(k) and g.endswith('.min')]].min(),m[:,[i for i,g in enumerate(l)if g.startswith(k) and g.endswith('.max')]].max()]
for k in ['bonesCm','unitySurfaceCm','outside','missing','footMotionCm']:data[k]=max(float(x[k]) for x in p)
data['frames']=sum(int(x['frames'])for x in p);data['floorCm']=min(float(x['floor'])for x in q);data['collisions']=sum(1 for x in q if x['intersections']);data['flip']=sum(int(float(x['reverse'])) for x in q)
files=list(L.glob('Ground*.csv'))
if files:
 a=[x for file in files for x in csv.reader(open(file,encoding='utf-8-sig'))]
 data['subframes']=len(a);data['subfloor']=min(a,key=lambda x:float(x[2]));data['below1mm']=sum(float(x[2])<-.1 for x in a)
data['fullMotion']={r['id']:r['total'] for r in rows if (L/(r['id']+'F001.jpg')).is_file()}
print(data)
json.dump(data,open(D/'PlaySummary.json','w'),indent=2)
