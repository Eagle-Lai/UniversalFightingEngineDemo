from skin import *
orig=np.load('Before/sculpt.npy');W=json.load(open('Before/weights.json'))
for k in ['trousers_L','trousers_R']:
 s=part(k);q=orig[s];f=np.clip((q[:,2]-3)/5,0,1);f=f*f*(3-2*f)
 v[s]=q+(v[s]-q)*f[:,None]
 ow=np.array(W[k][1]);weights[k][1]=(ow+(np.array(weights[k][1])-ow)*f[:,None]).tolist()
np.save('sculpt.npy',v);json.dump(weights,open('weights.json','w'))
