from skin import *
exec((D/'extended.py').read_text().split("args=[np.ascontiguousarray")[0])
m=bind['matrices'].reshape(121,len(names),4,4);pos=m[:,:,3,:3];mat=m[:,:,:3,:3].transpose(0,1,3,2)
rows=[dict(id=t+1,name='Stress',start=t,total=1) for t in range(121)]
sys.argv=['','StressFinal']
exec("args=[np.ascontiguousarray"+(D/'extended.py').read_text().split('args=[np.ascontiguousarray')[1])
skin.__globals__.update(mat=mat,pos=pos)
print('reproduced',max(np.abs(skin(i)-p).max() for i,p in enumerate(bind['points'])))
