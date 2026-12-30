from skin import *
# Revert only C51 to the validated wider two-hand hold. It avoids the strap lift caused by the narrower pose.
old=np.load(D/'Pass1/keys.npz')
r=next(x for x in rows if x['id']=='C51')
s=slice(r['start'],r['start']+r['total']+3)
data=Z['data']
for k,a in [('data',data),('mat',mat),('pos',pos)]:a[s]=old[k][s]
np.savez(D/'keys.npz',names=names,data=data,pos=pos,mat=mat)
