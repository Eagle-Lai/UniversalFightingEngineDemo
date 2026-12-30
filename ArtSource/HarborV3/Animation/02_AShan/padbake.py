from pathlib import Path
import sys
exec(Path(__file__).with_name('bake.py').read_text(encoding='utf8').split("if sys.argv[1]=='make'")[0])
c.file(str(D/'Motion.ma'),o=True,f=True,executeScriptNodes=False)
c.currentUnit(time='ntscf')
rows=json.load(open('clips.json',encoding='utf8'))['rows']
for node in c.ls(type=['animCurveTL','animCurveTA']):
 fn=oma.MFnAnimCurve(om.MSelectionList().add(node).getDependNode(0))
 if fn.numKeys!=len(data):continue
 for r in rows:
  t=r['start'];fn.setValue(t-1,fn.value(t))
c.currentTime(1);c.select('J_root')
c.file(rename=str(D/'Motion.ma'));c.file(save=True,type='mayaAscii',force=True)
export('Motion.fbx')
st.uninitialize()
