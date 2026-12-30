from extract import *
from itertools import chain
def shader(label,tex=None,col=None):
 m=c.shadingNode('blinn',asShader=True,name=label);sg=c.sets(renderable=True,noSurfaceShader=True,empty=True,name=m+'SG')
 c.connectAttr(m+'.outColor',sg+'.surfaceShader')
 c.setAttr(m+'.specularColor',.095,.088,.085);c.setAttr(m+'.eccentricity',.42)
 if tex:
  f=c.shadingNode('file',asTexture=True,name='Dye');c.setAttr(f+'.fileTextureName',tex,type='string')
  c.connectAttr(f+'.outColor',m+'.color')
 else:c.setAttr(m+'.color',*col)
 return sg
def label(k):return k.replace('/','_')
def build(i,out):
 n,h=roles[i];c.currentUnit(l='cm',time='ntscf');root=c.group(em=True,n=n+'_Model')
 data=json.loads((W/(n+'.parts3')).read_text());tex=Path('Assets/HarborV3').resolve()/n/(n+'.png');assert tex.exists()
 sg=shader(n+'_Dye',tex.as_posix())
 for k,d in data['meshes'].items():
  parent='CHR_'+k.split('/')[0]
  if not c.objExists(parent):c.group(em=True,n=parent,p=root)
  t=c.createNode('transform',n=label(k),p=parent)
  fn=om.MFnMesh();fn.create([om.MPoint(*p) for p in d['p']],list(map(len,d['f'])),list(chain.from_iterable(d['f'])),parent=dag(t).node())
  fn.setUVs(*zip(*d['uv']));fn.assignUVs(list(map(len,d['ids'])),list(chain.from_iterable(d['ids'])))
  c.rename(c.listRelatives(t,s=True)[0],t+'Shape')
  c.sets(t,e=True,forceElement=shader('MAT_'+t,col=d['color']) if 'color' in d else sg)
  if k=='Head/Face':
   y0={1:178,3:163.6,4:183.3,5:154.7}[i]
   for name,dx,dy,rx,ry in [('Brow',3.6,2,2.8,1),('Eye',3.6,0,2.3,1.2),('Nose',0,-2.5,2,2),('Mouth',0,-5,3.4,1.35)]:
    for s in ([1,-1] if dx else [1]):
     ids=[t+'.vtx[%d]'%j for j,(x,y,z) in enumerate(d['p']) if z>0 and abs(x-s*dx)<rx and abs(y-y0-dy)<ry]
     if ids:c.sets(ids,n='FACE_'+name+(('_L' if s>0 else '_R') if dx else ''))
  if i==1 and k=='Body/Torso':
   c.sets([t+'.vtx[%d]'%j for j,p in enumerate(d['p']) if p[1]>158],name='CHR_Neck')
 c.select(clear=True)
 for cam in ['front','side']:
  c.setAttr(cam+'.ty',h/2);c.setAttr(cam+'Shape.orthographicWidth',h*1.25)
 c.setAttr('persp.t',125,h*.61,395);c.setAttr('persp.r',-3,17,0);c.setAttr('perspShape.centerOfInterest',414)
 assert not out.exists()
 c.file(rename=out.as_posix());c.file(save=True,type='mayaAscii')
def verify(i,out):
 n,h=roles[i];c.file(out.as_posix(),o=True,f=True,executeScriptNodes=False)
 sh=c.ls(type='mesh',ni=True,l=True);bb=c.exactWorldBoundingBox(sh)
 faults={k:len(c.polyInfo(sh,**{k:True}) or []) for k in ('nonManifoldEdges','nonManifoldVertices','laminaFaces')}
 assert abs(bb[4]-h)<.002 and abs(bb[1])<.002 and Path(c.getAttr('Dye.fileTextureName')).is_file()
 assert all(c.objExists('CHR_'+k) for k in 'Head Neck Body Arm_L Arm_R Hand_L Hand_R Leg_L Leg_R Foot_L Foot_R'.split())
 stats=dict(name=n,bbox=bb,meshes=len(sh),tris=c.polyEvaluate(sh,t=True),uv=c.polyEvaluate(sh,uv=True),faults=faults)
 print(stats,flush=True)
 return stats
if __name__=='__main__':
 dest=W/sys.argv[1];dest.mkdir();log=[]
 for i,(n,h) in roles.items():
  out=dest/(n+'.ma');build(i,out);log.append(verify(i,out));c.file(new=True,f=True)
 (dest/'check.json').write_text(json.dumps(log,indent=1))
 ms.uninitialize()


