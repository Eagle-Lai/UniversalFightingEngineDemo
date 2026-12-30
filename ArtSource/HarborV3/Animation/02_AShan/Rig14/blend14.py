from skin import *
import shutil
if not (D/'WeightB.json').exists():shutil.copyfile(D/'weights.json',D/'WeightB.json')
orig=json.load(open(D/'WeightA.json'));opt=json.load(open(D/'WeightB.json'))
for k in ['trousers_L','trousers_R']:
 assert orig[k][0]==opt[k][0]
 h=np.clip((49-v[part(k),1:2])/6,0,1)*float(sys.argv[1])
 opt[k][1]=(np.asarray(orig[k][1])*(1-h)+np.asarray(opt[k][1])*h).tolist()
json.dump(opt,open(D/'weights.json','w'))
