from skin import *
prev=json.load(open(D/'Round06/weights.json'));new=json.load(open(D/'weights07Full.json'))
for k in ['trousers_L','trousers_R']:
 y=v[part(k)][:,1:2]
 amt=1-(1-float(sys.argv[1]))*np.clip((y-53)/6,0,1)
 amt*=np.clip((74.5-y)/10,0,1)
 a=np.array(prev[k][1]);b=np.array(new[k][1]);w=a+(b-a)*amt
 assert (w>0).sum(1).max()<=2
 new[k][1]=w.tolist()
json.dump(new,open(D/'weights.json','w'))
