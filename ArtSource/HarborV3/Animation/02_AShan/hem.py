from skin import *
weights=json.load(open(D/'Round08Weights.json'))
for side in ['_L','_R']:
 k='trousers'+side;s=part(k);w=np.array(weights[k][1]);y=v[s][:,1]
 factor=np.clip((46-y)/11,0,1)**1.7
 delta=w[:,1]*factor*.89
 w[:,0]+=delta;w[:,1]-=delta;weights[k][1]=w.tolist()
 assert (w>0).sum(1).max()<=2
json.dump(weights,open(D/'weights.json','w'))
