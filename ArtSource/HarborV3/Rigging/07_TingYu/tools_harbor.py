"""Maya 2025. Load with runpy.run_path, then call the desired function explicitly."""
from pathlib import Path
import maya.cmds as cmds
import maya.api.OpenMaya as om, maya.api.OpenMayaAnim as oma
import json,math

def reset(namespace=''):
    """Return unlocked controls to rest. Do not remove animation."""
    controls=cmds.ls(namespace+'CTL_*',type='transform')
    if not controls:raise RuntimeError('No Harbor controls')
    cmds.undoInfo(openChunk=True)
    try:
        for ctrl in controls:
            for attr in cmds.listAttr(ctrl,keyable=True,unlocked=True) or []:
                plug=ctrl+'.'+attr
                if cmds.listConnections(plug,s=True,d=False):continue
                value=cmds.attributeQuery(attr,node=ctrl,listDefault=True)
                if value:cmds.setAttr(plug,*value)
    finally:cmds.undoInfo(closeChunk=True)

def restore_weights(folder=None,namespace=''):
    """Identical mesh vertex order only. Explicit call replaces skin weights."""
    directory=Path(folder) if folder else Path(__file__).resolve().parent
    pre=namespace+'C'+directory.name[:2]+'_'
    data=json.loads((directory/'weights.json').read_text())
    plan=[]
    for name,(labels,rows) in data.items():
        mesh=pre+name
        shape=cmds.listRelatives(mesh,s=True,ni=True,f=True)[0]
        path=om.MSelectionList().add(shape).getDagPath(0)
        hist=cmds.listHistory(mesh)
        skin=next(n for n in hist if cmds.nodeType(n)=='skinCluster')
        fn=oma.MFnSkinCluster(om.MSelectionList().add(skin).getDependNode(0))
        influences=[p.fullPathName().split('|')[-1].split(':')[-1][2:] for p in fn.influenceObjects()]
        if set(labels)!=set(influences) or len(rows)!=om.MFnMesh(path).numVertices:raise ValueError(name)
        order=[labels.index(n) for n in influences]
        assert all(len(r)==len(order) and abs(sum(r)-1)<1e-6 and all(math.isfinite(x) and x>=0 for x in r) for r in rows)
        co=om.MFnSingleIndexedComponent()
        ob=co.create(om.MFn.kMeshVertComponent)
        co.setCompleteData(len(rows))
        plan.append((fn,path,ob,om.MIntArray(range(len(order))),om.MDoubleArray([r[i] for r in rows for i in order])))
    for fn,path,ob,indices,values in plan:fn.setWeights(path,ob,indices,values,False)
    return len(plan)

