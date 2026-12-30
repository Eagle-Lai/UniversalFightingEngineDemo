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
   ink.line([project(a),project(b)],fill='#fff1ad',width=3)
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
  y=-vec(u+d);z=vec(np.cross(u,d));x=vec(np.cross(y,z));focus=b-14*x
 return rigline((knee if leg else arm)[int(s=='_L')],guide,[a,b,c],[x,y,z],47 if leg else 38,focus)
def points(q,wg,t):
 out=np.zeros_like(v);m=q["mat"][t];x=q["pos"][t]
 for k,(js,w) in wg.items():
  a=part(k)
  for label,amount in zip(js,np.asarray(w).T):
   j=names.index(label);out[a]+=(((v[a]-P[j])@m[j].T)+x[j])*amount[:,None]
 return out
if __name__=='__main__':
 ex=np.load(D/'StressKeys08.npz')
 first=np.argmax(np.linalg.norm(ex['pos'][:,names.index('wrist_R')]-ex['pos'][:,names.index('shoulder_R')],axis=1)*-1)
 print(first)
 shot=Image.new('RGB',(2400,1200))
 for i,(q,t,k) in enumerate([(Z,frame('AS00',1),0),(ex,first,0),(Z,frame('27',12),1),(Z,frame('BS00',1),1)]):
  for j,data in enumerate([json.load(open(D.parent/'Rebuild15/weights.json')),weights]):
   pic=one(points(q,data,t),q['pos'][t],'_R',k,False);shot.paste(pic,(600*i,600*j))
 shot.save(D/'ShapeD.jpg',quality=96)
