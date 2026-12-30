from skin import *
from PIL import Image,ImageFont,ImageDraw
import time,subprocess
import moderngl as gl
T=time.time()
J=D/'JointPlay';rev=None
uv=np.load(base/'02_AShan_mesh.npz')['uv'].reshape(-1,2).astype('f')
flat=tri.reshape(-1).astype('i');assert len(uv)==len(flat)
ctx=gl.create_standalone_context(require=330)
pr=ctx.program(vertex_shader="""#version 330
in vec3 p; in vec3 n; in vec2 u; out vec3 normal; out vec2 coord;
uniform mat3 basis; uniform vec3 focus;uniform float extent;
void main(){vec3 q=basis*(p-focus);normal=basis*n;coord=u;gl_Position=vec4(q.xy/extent,-q.z/300.,1.);}
""",fragment_shader="""#version 330
in vec3 normal;in vec2 coord;out vec4 frag;uniform sampler2D base;
void main(){vec3 n=normalize(normal);if(n.z<0.)n=-n;
vec3 c=texture(base,coord).rgb;
float k=max(0.,dot(n,normalize(vec3(-.48,.71,.68))));
float f=max(0.,dot(n,normalize(vec3(.66,.25,.7))));
vec3 light=vec3(.48,.52,.61)+k*vec3(.55,.53,.48)+f*vec3(.12,.11,.1);
frag=vec4(c*light+vec3(.12,.17,.19)*pow(1.-n.z,3.),1.);}
""")
im=Image.open(D/'02_AShan_BaseColor.png').convert('RGB').transpose(Image.Transpose.FLIP_TOP_BOTTOM)
tex=ctx.texture(im.size,3,im.tobytes());tex.build_mipmaps();tex.use(0);pr['base'].value=0
# Attribute index per Unity surface vertex and UV, remapped through the reimported rest pose.
pairs,idx0=np.unique(np.column_stack((flat,uv)),axis=0,return_inverse=True);idx0=idx0.flatten().astype('i')
vid=pairs[:,0].astype('i')
uvbuf=ctx.buffer(pairs[:,1:].astype('f').tobytes())
vb=ctx.buffer(reserve=len(pairs)*24)
def drawlist(items):
 loc=np.ones(len(tri),bool) if not items else np.zeros(len(tri),bool)
 for k in items:loc|=(tri[:,0]>=part(k).start)&(tri[:,0]<part(k).stop)
 ib=ctx.buffer(idx0.reshape(-1,3)[loc].tobytes())
 return ctx.vertex_array(pr,[(vb,'3f 3f','p','n'),(uvbuf,'2f','u')],ib)
allgeo=drawlist([])
arm=[drawlist([x+s for x in ['arm','cuff','glove','lamp_case','lamp_glass','shoulder_cap','index','middle','ringFinger','thumb','little']])for s in ['_R','_L']]
knee=[drawlist(['trousers'+s,'sock'+s,'sneaker'+s,'sole'+s,'laces'+s]) for s in ['_R','_L']]
ctx.enable(gl.DEPTH_TEST);fbs={n:ctx.simple_framebuffer((n,n)) for n in [600,288]}
def vec(a):return a/np.maximum(1.e-7,np.linalg.norm(a))
def view(model,n,focus,extent,axis):
 fb=fbs[n];fb.use();fb.clear(.133,.182,.248,1)
 pr['focus'].value=focus;pr['extent'].value=extent;pr['basis'].write(np.asarray(axis,dtype='f').T.copy().tobytes());model.render()
 return Image.frombytes('RGB',(n,n),fb.read()).transpose(Image.Transpose.FLIP_TOP_BOTTOM)

def update(p):
 p0,p1,p2=p[tri].transpose(1,0,2);fn=np.cross(p1-p0,p2-p0)
 norms=np.stack([np.bincount(flat,np.repeat(q,3),len(v))for q in fn.T],1)
 norms/=np.linalg.norm(norms,axis=1)[:,None].clip(1.e-9)
 vb.write(np.column_stack([p[vid],norms[vid]]).astype('f').tobytes())
def rigline(model,h,p,ax,extent,cent):
 pic=view(model,600,cent,extent,ax)
 if h:
  def project(pt):return tuple(np.round((np.array(ax)@(pt-cent))[:2]*[300/extent,-300/extent]+300).astype(int))
  ink=ImageDraw.Draw(pic)
  for a,b in zip(p[:2],p[1:]):
   ink.line([project(a),project(b)],fill='#faedb0',width=2)
  for j in p:
   x,y=project(j);ink.ellipse((x-6,y-6,x+6,y+6),fill='#ffe774',outline='black')
 return pic
def one(p,pose,s,leg,guide=False):
 update(p)
 a,b,c=[pose[names.index(k+s)] for k in (['shoulder','elbow','wrist'] if not leg else ['hip','knee','ankle'])]
 u=vec(b-a);d=vec(c-b)
 if not leg:
  x=vec(u+d);y=vec(d-u);z=vec(np.cross(x,y));y=vec(np.cross(z,x));focus=b+11*y+4*x
 else:
  y=-vec(u+d);z=vec(np.cross(u,d));x=vec(np.cross(y,z));focus=b-12*x-2*y
 return rigline((knee if leg else arm)[int(s=='_L')],guide,[a,b,c],[x,y,z],51 if leg else 39,focus)
def points(q,wg,t):
 out=np.zeros_like(v);m=q["mat"][t];x=q["pos"][t]
 for k,(js,w) in wg.items():
  a=part(k)
  for label,amount in zip(js,np.asarray(w).T):
   j=names.index(label);out[a]+=(((v[a]-P[j])@m[j].T)+x[j])*amount[:,None]
 return out

def panel(fn,collection):
 im=Image.new('RGB',(1604,1188),'#111c29');dr=ImageDraw.Draw(im)
 def line(x,y,s,n=24,c='#e2edf6'):dr.text((x,y),s,font=ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',n),fill=c,anchor='lm')
 line(20,33,'阿闪   /   同一骨架姿势下的蒙皮对照',31,'#d7f2a6');line(954,33,'Unity Play 顶点重绘    ·    黄色线段标出骨轴',24)
 for col,(name,t,side,leg,title) in enumerate(collection):
  x=18+col*527
  for old,path in enumerate([D.parent/'Rebuild15',D]):
   i=next(j for j,r in enumerate(rows)if r['id']==name)
   start=max(b for b in [0,4,55,103,148] if b<=i)
   offset=sum(r['total']for r in rows[start:i])+t-1
   raw=np.memmap(D.parents[4]/f'Temp/AShan{path.name}Full{start}.bin',dtype='f',mode='r').reshape(-1,40571,3)
   p=raw[offset,np.load(path/'rev.npy')]*[-100,100,100]
   y=97+old*550
   shot=one(p,pos[frame(name,t)],side,leg,True)
   im.paste(shot.resize((511,511),Image.Resampling.LANCZOS),(x,y))
   line(x+6,y-17,('15   原蒙皮   /   'if not old else'16   新蒙皮   /   ')+title,23,'#bad1e4' if not old else '#c6f58d')
 im.save(D/fn,quality=96)
panel('AxisCompare.jpg',[('79',5,'_L',False,'79 闪穿 F05   左臂'),('28',6,'_R',True,'28 跨踢 F06   右腿'),('86',20,'_L',True,'86 星落 F20   左腿')])
panel('AxisDeep.jpg',[('AS00',1,'_R',False,'AS00 待机 F01   右臂'),('B14',10,'_R',False,'B14 雷落 F10   右臂'),('27',12,'_R',True,'27 迎膝 F12   右腿')])
raw=np.memmap(D.parents[4]/'Temp/AShanHinge16Stress.bin',dtype='f',mode='r').reshape(121,40571,3)
q=np.load(D/'StressKeys08.npz')['pos']
img=Image.new('RGB',(1548,598),'#111c29');dr=ImageDraw.Draw(img)
for j,(t,title)in enumerate([(10,'F11   右肘约 132°'),(15,'F16   右膝约 111°'),(45,'F46   侧面全身')]):
 x=16+j*512;p=raw[t,np.load(D/'revStress.npy')]*[-100,100,100]
 if j<2:pic=one(p,q[t],'_R',j==1,True).resize((496,496),Image.Resampling.LANCZOS)
 else:pic=Image.open(D/'ReviewShots/Side045.jpg').resize((496,558)).crop((0,34,496,530))
 img.paste(pic,(x,57))
 dr.text((x+4,28),title,fill='#daef9a',font=ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',27),anchor='lm')
dr.text((16,575),'AShanReview    /    Unity 实测    ·    左、中为分离网格与骨轴，右图为场景取样',fill='#b9cfdf',font=ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',21),anchor='lm')
img.save(D/'Preview16.jpg',quality=96)
