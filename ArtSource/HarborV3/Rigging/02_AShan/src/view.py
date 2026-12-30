import numpy as np,moderngl as gl,pickle,sys
from PIL import Image
from pathlib import Path
D=Path(__file__).resolve().parents[1];S=D.parents[1]/'Characters'/D.name
M,P=pickle.load(open(D/'geometry.bin','rb'))
pos=[];tri=[];uv=[];bounds=[0]
for n in sorted(M):
 p,f,u,v=M[n];u=np.array(u)
 for a,b in zip(f,v):
  for j in range(1,len(a)-1):
   for k in [0,j,j+1]:tri.append(len(pos)+a[k]);uv.append(u[b[k]])
 pos+=p;bounds.append(len(pos))
tri=np.array(tri);uv=np.array(uv);pos=np.array(pos)
ctx=gl.create_standalone_context(require=330)
pr=ctx.program(vertex_shader="""#version 330
in vec3 p;in vec2 u;in vec3 n;out vec2 tex;out vec3 N;
uniform mat3 basis;uniform vec3 center;uniform float extent;
void main(){vec3 q=basis*(p-center);N=basis*n;tex=u;gl_Position=vec4(q.xy/extent,-q.z/320.,1.);}
""",fragment_shader="""#version 330
in vec2 tex;in vec3 N;out vec4 Frag;uniform sampler2D base;uniform sampler2D orm;uniform int mode;
void main(){vec3 n=normalize(N);if(n.z<0.)n=-n;
vec3 c=texture(base,tex).rgb;vec3 m=texture(orm,tex).rgb;
vec3 L=normalize(vec3(-.46,.65,.76));float key=max(0.,dot(n,L));
float spec=pow(max(0.,dot(n,normalize(L+vec3(0,0,1)))),mix(98.,8.,m.g))*(1.-m.g);
vec3 a=c*(vec3(.57,.59,.66)+key*vec3(.58,.55,.51))*mix(.76,1.,m.r)+vec3(.09,.13,.19)*pow(1.-n.z,3.)+spec*.5;
if(mode==1)a=vec3(.08,.15,.21);if(mode==2)a=vec3(.31,.58,.7)*(1.+mod(floor(tex.x*96.)+floor(tex.y*96.),2.))*(.6+.4*key);
Frag=vec4(a,1.);}""")
for i,k in enumerate(['BaseColor','ORM']):
 im=Image.open(S/('02_AShan_'+k+'.png')).transpose(Image.Transpose.FLIP_TOP_BOTTOM)
 tex=ctx.texture(im.size,3,im.tobytes());tex.use(i);pr[['base','orm'][i]].value=i
buf=ctx.buffer(reserve=tri.size*32);vao=ctx.vertex_array(pr,[(buf,'3f 2f 3f','p','u','n')]);ctx.enable(gl.DEPTH_TEST)
size=1800;fb=ctx.simple_framebuffer((size,size));fb.use()
def paint(name,angle=0,center=(0,87,0),extent=92,mode=0,v=pos):
 a=np.radians(angle);s,c=np.sin(a),np.cos(a)
 pr['center'].value=center;pr['extent'].value=extent;pr['mode'].value=mode
 pr['basis'].write(np.array([[c,0,s],[0,1,0],[-s,0,c]] if angle!=999 else [[1,0,0],[0,0,1],[0,-1,0]],'f').tobytes())
 ii=tri.reshape(-1,3);p,q,r=v[ii].transpose(1,0,2);n=np.cross(q-p,r-p)
 nn=np.zeros_like(v);np.add.at(nn,tri,n.repeat(3,0));nn/=np.linalg.norm(nn,axis=1)[:,None].clip(1e-15)
 buf.write(np.column_stack((v[tri],uv,nn[tri])).astype('f').tobytes())
 fb.clear(.81,.855,.905,1);ctx.wireframe=mode==1;vao.render()
 im=Image.frombytes('RGB',(size,size),fb.read()).transpose(Image.Transpose.FLIP_TOP_BOTTOM)
 if extent>80:im=im.crop((320,0,1480,size))
 im.resize((im.width*2//3,1200),Image.Resampling.LANCZOS).save(S/(name+'.jpg'),quality=95)
if len(sys.argv)>1:
 a=np.load(D/'poses.npz')['points']
 for t in map(int,sys.argv[1:]):paint('F%03d'%t,54,center=(0,90,float((a[t-1,:,2].min()+a[t-1,:,2].max())/2)),extent=104,v=a[t-1])
else:
 for n,k in [('Front',0),('Side',90),('Back',180),('Hero',32)]:paint(n,k)
 paint('Top',999,extent=53);paint('Face',24,(0,157,0),19);paint('Rigging',0,mode=1);paint('Checks',0,mode=2)
 paint('Pouch',19,(0,108,12),18);paint('Wrist',119,(43,80,4),13);paint('Foot',42,(15,11,4),17)


