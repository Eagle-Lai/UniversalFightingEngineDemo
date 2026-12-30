def specials():
 bone('hood',P['head'],'head',r=12)
 bone('pouch',P['pouch_front']-[0,0,7],'spine',r=9,move=True)
 for s in ['_L','_R']:
  for n,b in [('lens','hood'),('lamp','wrist'+s),('beam','lamp'+s),('zip','pouch'),('heel','ankle'+s),('ball','toe'+s)]:bone(n+s,P[n+s],b,r=1.7)
 for n,v in V.items():
  s=n[-2:];b=n[:-2];x,y,z=v.T
  if n.startswith(('hood','goggle')):Wt[n]='hood'
  if n=='nose_tape':Wt[n]='head'
  if b=='amber_lens':Wt[n]='lens'+s
  if b in ('lamp_case','lamp_glass'):Wt[n]='lamp'+s
  if b=='cuff':Wt[n]='wrist'+s
  if b=='shoulder_cap':Wt[n]='shoulder'+s
  if n in ['pocket','pouch','pouch_zip']:Wt[n]='pouch'
  if b=='pull':Wt[n]='zip'+s
  if b=='adjuster' or n.startswith('strap'):Wt[n]='spine'
  if n=='thigh_tab':Wt[n]=basic('trousers_R',v)
  if n=='draw_loop':Wt[n]='pelvis'
  if b in ('sole','sneaker','laces','shoe_mark'):Wt[n]=basic('boot'+s,v)
  if b=='sock':Wt[n]=mix(y,['ankle'+s,'knee'+s],[9,18])
  if n.startswith(('zip_edge','zipper','armhole','collar')):Wt[n]=basic('jacket',v)
  if n=='pants_seat':
   r=np.clip((93-y)/15,0,1)*np.clip(abs(x)/9,0,1)
   Wt[n]={'pelvis':1-r,'hipCushion_L':r*(x>0),'hipCushion_R':r*(x<=0)}
def model():
 import pickle
 M,marks=pickle.load(open(D/'geometry.bin','rb'))
 os.chdir(S);c.workspace(dir=str(S));c.file(new=True,f=True)
 mat=c.shadingNode('blinn',asShader=True,n=pre+'Shell')
 sg=c.sets(renderable=True,noSurfaceShader=True,empty=True,name=pre+'SG')
 c.connectAttr(mat+'.outColor',sg+'.surfaceShader')
 for label in ['BaseColor','ORM','Lights','Normal']:
  node=c.shadingNode('file',asTexture=True,n=pre+label)
  c.setAttr(node+'.fileTextureName',key+'_'+label+'.png',type='string')
  if label!='BaseColor':c.setAttr(node+'.colorSpace','Raw',type='string')
 c.connectAttr(pre+'BaseColor.outColor',mat+'.color')
 c.setAttr(mat+'.diffuse',1);c.setAttr(mat+'.specularColor',.16,.16,.16)
 c.connectAttr(pre+'ORM.outColorB',mat+'.reflectivity')
 bump=c.shadingNode('bump2d',asUtility=True,n='FabricDetail')
 c.setAttr(bump+'.bumpInterp',1);c.connectAttr(pre+'Normal.outAlpha',bump+'.bumpValue')
 c.connectAttr(bump+'.outNormal',mat+'.normalCamera')
 g=c.group(em=True,n=pre+'Landmarks');c.hide(g)
 for k,p in marks.items():
  a=c.spaceLocator(n=pre+'LOC_'+k)[0];place(a,p);c.parent(a,g)
 root=c.group(em=True,n='AShan_GEO')
 for n,(p,f,u,uf) in M.items():
  node=c.createNode('transform',n=pre+n,p=root)
  fnm=om.MFnMesh();counts=list(map(len,f));obj=fnm.create([om.MPoint(*v) for v in p],counts,sumflat(f),parent=path(node).node())
  fnm.setUVs(*list(zip(*u)));fnm.assignUVs(counts,sumflat(uf));fnm.updateSurface()
  c.rename(c.listRelatives(node,s=True)[0],node+'Shape');c.sets(node,e=True,forceElement=sg)
 c.select(cl=True);c.file(rename=str(src));c.file(save=True,type='mayaAscii',force=True)
def sumflat(a):return [x for row in a for x in row]
def animate():
 # Frame, center drop, yaw, forward lean, right wrist target, left wrist target, left knee lift, finger curl
 A0=None
 frames=[
 (1,0,0,0,A0,A0,0,0),
 (6,8,-18,8,[-24,136,34],[24,130,22],0,.7),
 (11,12,24,17,[-25,122,23],[21,124,41],0,.25),
 (16,34,-4,21,[-25,106,37],[25,107,35],0,.86),
 (20,9,-12,8,[-27,122,24],[21,128,29],0,.6),
 (23,10,-21,8,[-21,140,32],[22,123,27],0,.37),
 (28,10,20,9,[-15,129,59],[24,119,23],0,-.32),
 (30,10,9,8,[-20,133,43],[24,119,23],0,.06),
 (40,8,-9,9,[-24,130,32],[23,128,34],0,.65),
 (42,18,27,21,[-14,116,45],[30,109,24],0,.89),
 (50,14,-38,12,[-26,133,23],[12,124,33],0,.87),
 (61,8,-22,7,[-27,132,32],[22,134,27],24,.78),
 (80,5,3,5,[-28,143,26],[28,142,29],44,.93),
 (90,7,13,10,[-21,127,36],[24,139,27],0,.65),
 (100,-17,-9,-6,[-35,155,34],[37,155,34],14,.66),
 (106,28,6,25,[-28,118,29],[28,118,29],0,.5),
 (110,6,-18,-18,[-38,119,19],[39,127,19],0,.1),
 (115,10,28,10,[-11,126,58],[25,132,26],0,-.37),
 (121,0,0,0,A0,A0,0,0)]
 for t,low,yaw,lean,R,L,lift,curlval in frames:
  def setv(n,v,k='r'):
   for a,x in zip('xyz',v):c.setKeyframe(C[n]+'.'+k+a,t=t,v=float(x),itt='linear',ott='linear')
  zero=[0,0,0];setv('COG',[0,-low,-max(0,low)*.42],'t')
  setv('spine',[lean*.54,yaw*.42,0]);setv('chest',[lean*.46,yaw*.58,0]);setv('head',[-lean*.65,-yaw*.67,0])
  setv('jaw',[7 if t==110 else 0,0,0]);setv('pouch',[-lift*.17,0,0]);setv('pouch',[0,lift*.117,lift*.055],'t')
  for g,s,target in [(1,'_L',L),(-1,'_R',R)]:
   setv('IK_Arm'+s,target-P['wrist'+s] if target else zero,'t')
   setv('PV_Arm'+s,A([g*52,87-low,-14])-pos('Zero_PV_Arm'+s) if target else zero,'t')
   aim=om.MVector(*(P['beam'+s]-P['lamp'+s])).rotateTo(om.MVector(0,0,1)).asEulerRotation()
   setv('IK_Arm'+s,(np.degrees(list(aim)[:3]) if t==28 and g<0 else [-93,-g*17,65*g if t==115 else -g*22]) if target else zero)
   k=lift if g>0 else 0
   step=(13 if g<0 else -12) if t in (6,42,50) else (-11 if g<0 else 15) if t in (11,16) else 0
   setv('IK_Leg'+s,[0,k+max(-low,0),k*.72+step],'t')
   setv('PV_Leg'+s,[0,k,0],'t');setv('IK_Leg'+s,[-k*.46,0,0])
   setv('zip'+s,[lean*.4,0,yaw*.43]);setv('lens'+s,[-5 if t in (23,28,30) else 0,0,0])
   for j,axis in curl.items():
    if j.endswith(s):setv(j,rot(axis,curlval*([27,46,34][int(j[-3])-1] if not j.startswith('thumb') else 11)))
 for t,z in [(1,0),(40,0),(42,11),(46,28),(50,30),(80,30),(90,30),(100,8),(106,0),(121,0)]:c.setKeyframe(C['root']+'.tz',t=t,v=z,itt='linear',ott='linear')
 # Footfall tracks in world space. Subtract travelling root to pin the contact shoe.
 travel=[(1,0),(40,0),(42,11),(46,28),(50,30),(90,30),(100,8),(106,0),(121,0)]
 for side,track in [('_R',[(1,0,0),(3,7,4),(5,13,0),(8,13,0),(10,1,6),(12,-11,0),(16,-11,0),(17,-5,4),(18,0,0),(40,0,0),(43,19,8),(46,38,0),(90,38,0),(100,8,17),(106,0,0),(121,0,0)]),
                     ('_L',[(1,0,0),(4,0,0),(5,-6,3),(6,-12,0),(7,0,6),(8,15,0),(18,15,0),(19,7,5),(20,0,0),(44,0,0),(47,14,6),(50,22,0),(61,47,24),(80,92,44),(90,30,0),(100,18,31),(106,0,0),(121,0,0)])]:
  for t in range(1,122):
   nt,z,y=zip(*track);dz=np.interp(t,nt,z)-np.interp(t,*zip(*travel))
   for axis,val in [('z',dz),('y',np.interp(t,nt,y))]:c.setKeyframe(C['IK_Leg'+side]+'.t'+axis,t=t,v=float(val),itt='linear',ott='linear')
 if (D/'wristAngles.json').exists():
  for side,angles in json.loads((D/'wristAngles.json').read_text()).items():
   for t,rs in enumerate(angles,1):
    for axis,val in zip('xyz',rs):c.setKeyframe(C['IK_Arm'+side]+'.r'+axis,t=t,v=val,itt='linear',ott='linear')
 c.currentTime(1);save('Motion.ma')


