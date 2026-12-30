from pathlib import Path
import sys
exec(Path(__file__).with_name('bake.py').read_text(encoding='utf8').split("if sys.argv[1]=='make'")[0])
c.file(str(D/'Motion.ma'),o=True,f=True,executeScriptNodes=False)
rows=json.load(open('clips.json',encoding='utf8'))['rows']
fns=[om.MFnMesh(shape(k)) for k in sorted(json.load(open('weights.json')))]
with open(D/'MayaMesh.bin','wb') as f:
 for r in rows:
  t=r['start']+max(1,r['first'])-1
  c.currentTime(t)
  a=np.concatenate([np.array(fn.getPoints(om.MSpace.kWorld))[:,:3] for fn in fns])
  a.astype('f').tofile(f)
print(len(rows),a.shape,flush=True)
st.uninitialize()
