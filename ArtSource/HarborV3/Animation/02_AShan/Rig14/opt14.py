from skin import *
# Include every stress sample and extrema in the original clip set.
st=np.load(D/'StressKeys08.npz')
mat=np.concatenate([mat,st['mat']]);pos=np.concatenate([pos,st['pos']])
code=(D.parent/'weights07.py').read_text().split('from skin import *')[1]
code=code.replace('JointFinal.npz','JointFinal.npz').replace('0,len(pos),93','0,len(pos),83').replace('np.arange(0,len(pos),83)','np.arange(0,len(pos),83),np.arange(len(pos)-121,len(pos))')
code=code.replace('range(11)','range(6)').replace("for k in ['arm_L','arm_R','trousers_L','trousers_R']:optimize(k)","for k in ['trousers_L','trousers_R','index_L','index_R','little_L','little_R','middle_L','middle_R','ringFinger_L','ringFinger_R']:optimize(k)")
code=code.replace('.075','.079').replace('1.42','1.48').replace('.55','.51')
import shutil
shutil.copyfile(D/'weights.json',D/'WeightA.json')
code=code.replace(".11*((x-x0)",".04*((x-x0)").replace("g+.11*","g+.04*")
exec(code)

