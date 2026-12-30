from pathlib import Path
import pickle
exec(Path(__file__).with_name('contact.py').read_text().split("out['hits']")[0])
mesh,_=pickle.load(open(D/'geometry.bin','rb'))
A=Z['matrices'].reshape(121,-1,4,4);A=np.linalg.inv(A[0])@A
def sample(n,bone):
 p,faces,*_=mesh[n];tri=np.array([[row[0],row[j],row[j+1]] for row in faces for j in range(1,len(row)-1)])
 return (np.c_[p,np.ones(len(p))]@A[:,Z['joints'].tolist().index('J_'+bone),:,:3])[:,tri]
a=sample('hood_welt','hood');b1=sample('collar_lip','chest');b2=sample('collar','chest')
for b3 in [b1,b2]:
 h=[hit(x,y)for x,y in zip(a,b3)];print(max(h),[i+1 for i,k in enumerate(h) if k])
