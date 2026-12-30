from skin import *
s=np.load(D/'StressKeys08.npz')
mat=s['mat'];pos=s['pos'];rows=[dict(id=t+1,name='Stress',start=t,total=1)for t in range(121)]
sys.argv=['','StressTest']
exec((D/'extended.py').read_text().split('from skin import *')[1])

