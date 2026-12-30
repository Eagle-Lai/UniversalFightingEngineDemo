
from pathlib import Path
from PIL import Image,ImageDraw,ImageFont
import numpy as np,moderngl as gl,sys,math,json
W=Path(sys.argv[2]);N=int(sys.argv[1]);D=next(W.glob('%02d_*'%N+'/weights.json')).parent;key=D.name
a=np.load(W/(key+'.npz'));b=np.load(W/(key+'_mesh.npz'));v=a['points'];names=a['names'].tolist()
tri=b['tri'];uv=b['uv'];bounds=b['bounds']
ctx=gl.create_standalone_context(require=330)
pr=ctx.program(vertex_shader="""#version 330
in vec3 pos;in vec2 uv;out vec2 tex;out vec3 point;
uniform mat3 basis;uniform vec3 center;uniform float halfSize;
void main(){point=basis*(pos-center);tex=uv;gl_Position=vec4(point.xy/halfSize,-point.z/320.,1.);}
""",fragment_shader="""#version 330
in vec2 tex;in vec3 point;uniform sampler2D base;out vec4 Frag;
void main(){vec3 n=normalize(cross(dFdx(point),dFdy(point)));vec3 al=texture(base,tex).rgb;
float l=max(0.,dot(n,normalize(vec3(-.35,.74,.65))));float rim=pow(1.-abs(n.z),3.);
Frag=vec4(al*(.66+.52*l)+vec3(.08,.13,.15)*rim,1.);}
""")
tex=ctx.texture((2048,2048),3,Image.open(D/(key+'_BaseColor.png')).convert('RGB').transpose(Image.Transpose.FLIP_TOP_BOTTOM).tobytes());tex.use()
buf=ctx.buffer(reserve=tri.size*20);vao=ctx.vertex_array(pr,[(buf,'3f 2f','pos','uv')]);ctx.enable(gl.DEPTH_TEST)
size=760;fb=ctx.simple_framebuffer((size,size));fb.use()
extent=max(103.,float(v[:,:,1].max()*.5+8),float(np.linalg.norm(v[:,:,[0,2]],axis=2).max()+6))
def paint(t,angle,center=None,half=None,data=v):
 p=data[t-1];rad=np.radians(angle);s,c=np.sin(rad),np.cos(rad)
 pr['center'].value=tuple(center if center is not None else [0,v[:,:,1].max()*.5,0]);pr['halfSize'].value=half or (extent)
 pr['basis'].write(np.array([[c,0,s],[0,1,0],[-s,0,c]],'f').tobytes())
 buf.write(np.column_stack([p[tri.ravel()],uv]).astype('f').tobytes())
 fb.clear(.84,.885,.91,1);vao.render()
 return Image.frombytes('RGB',(size,size),fb.read()).transpose(Image.Transpose.FLIP_TOP_BOTTOM)
def mesh(n,p=v):
 i=names.index(n);return p[:,bounds[i]:bounds[i+1]]
def label(im,txt):
 dr=ImageDraw.Draw(im);dr.rounded_rectangle((10,10,11+len(txt)*10,40),6,'#113444');dr.text((16,13),txt,'#bcf1dc',font=ImageFont.truetype('C:/Windows/Fonts/consola.ttf',17))
def sheet(ts,angles,out,width):
 m=Image.new('RGB',(width*len(ts),width*len(angles)))
 for j,r in enumerate(angles):
  for i,t in enumerate(ts):
   im=paint(t,r).resize((width,width),Image.Resampling.LANCZOS);label(im,'%03d / %d'%(t,r));m.paste(im,(i*width,j*width))
 m.save(D/out,quality=92)
sheet([1,11,21,31,41,51],[0,45,90,180],'A.jpg',480)
sheet([61,71,81,91,101,111],[0,45,90,180],'B.jpg',480)
sheet([1,11,21,31,51,61,91,101],[32,145],'Check.jpg',215)
m=Image.new('RGB',(4*400,3*400))
for j,(part,angle,r) in enumerate([('glove_L',48,17),('knee_guard_L' if N!=7 else 'trousers_L',95,42),(['winch_barrel','parasol_handle_L','wing01_L','roll_case','rotor_R','blue_drum_L'][N-6],[-125,45,165,147,-81,5][N-6],65)]):
 for i,t in enumerate([[1,21,41,91],[1,51,59,61],[11,21,91,101]][j]):
  im=paint(t,angle,mesh(part)[t-1].mean(0),r).resize((400,400));label(im,'%03d / %s'%(t,part));m.paste(im,(i*400,j*400))
m.save(D/'Detail.jpg',quality=94)
frames=[paint(t,37).resize((464,464),Image.Resampling.LANCZOS) for t in range(1,122,2)]
frames[0].save(D/'Motion.webp',append_images=frames[1:],save_all=True,quality=86,duration=67,loop=0,method=2)
print('rendered',flush=True)

