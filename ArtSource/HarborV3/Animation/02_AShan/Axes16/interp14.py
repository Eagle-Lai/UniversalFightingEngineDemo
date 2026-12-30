from pathlib import Path
import sys,csv
exec(Path(__file__).with_name('bake.py').read_text(encoding='utf8').split("if sys.argv[1]=='make'")[0])
c.file(str(D/'Motion.ma'),o=True,f=True,executeScriptNodes=False)
clips={r['id']:r for r in json.load(open('clips.json',encoding='utf8'))['rows']}
qs=[(r['id'],float(r['time'])) for r in csv.DictReader(open('FingerSub.csv',encoding='utf-8-sig'))]
paths=[path(j) for j in joints]
out=np.empty((len(qs),len(paths),4,4))
for i,(key,t) in enumerate(qs):
 c.currentTime(clips[key]['start']+t-1)
 out[i]=np.array([list(p.inclusiveMatrix()) for p in paths]).reshape(-1,4,4)
assert np.isfinite(out).all()
np.savez('SubPose14.npz',pos=out[:,:,3,:3],mat=out[:,:,:3,:3].transpose(0,1,3,2))
print('subframes Maya',len(qs),flush=True)
st.uninitialize()
