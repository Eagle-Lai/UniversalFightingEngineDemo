from skin import *
from PIL import Image,ImageFont,ImageDraw
import time,subprocess
import moderngl as gl
T=time.time()
J=D/'JointPlay';rev=np.load(D/'rev.npy')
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
frames={};meta=[]
for file in sorted(J.glob('play*.csv')):
 n=int(file.stem[4:]);cursor=0
 raw=np.memmap(D.parents[4]/('Temp/AShanHinge16Full%d.bin'%n),dtype='f',mode='r').reshape(-1,40571,3)
 for j,row in enumerate(csv.reader(open(file,encoding='utf-8-sig'))):
  r=rows[n+j];assert r['id']==row[0];h=r['total'];frames[r['id']]=raw[cursor:cursor+h];cursor+=h
assert len(frames)==197
fonts=[ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',s)for s in [18,21,27]]
def text(dr,xy,x,n=0,c='#e1e9f6'):dr.text(xy,x,font=fonts[n],fill=c,anchor='lm')
def smooth(x):
 x=np.asarray(x);return np.array([x[max(0,i-3):i+4].mean(0) for i in range(len(x))])
preview='--test' in sys.argv;count=0
if not preview:
 enc=subprocess.Popen(['ffmpeg','-hide_banner','-loglevel','error','-y','-f','rawvideo','-pix_fmt','rgb24','-s','1280x720','-r','30','-i','-','-an','-c:v','libx264','-threads','4','-g','30','-preset','veryfast','-crf','16','-pix_fmt','yuv420p','-movflags','+faststart',str(D/'All197.mp4')],stdin=subprocess.PIPE)
for index,r in enumerate(rows):
 key=r['id'];n=r['total'];f=r['start']
 if preview and key not in ['A07','A08','AS00','88','36','40','61']:continue
 meta.append((key,r['name'],round(count/30,5),n))
 pix=Image.new('RGB',(1280,720),'#101923');dr=ImageDraw.Draw(pix)
 text(dr,(25,29),'阿闪   /   16      '+key+'   '+r['name'],2,'#cbf788')
 text(dr,(650,29),'右肘',1);text(dr,(960,29),'左肘',1)
 text(dr,(650,362),'右膝',1);text(dr,(960,362),'左膝',1)
 text(dr,(25,685),'Unity Play  ·  蒙皮顶点离线重绘     /     0.5×     /     '+str(index+1).zfill(3)+'  ·  197',0,'#a5bace')
 text(dr,(650,685),'浅黄线为实际骨轴，视角跟随屈曲平面',0,'#a5bace')
 hero=np.array([[.366,0,.931],[0,1,0],[-.931,0,.366]])
 seq=frames[key];lo=seq.min(1)*[-100,100,100];hi=seq.max(1)*[-100,100,100]
 cen=smooth((lo+hi)/2);cen[:,1]=np.maximum(cen[:,1],75)
 size=max(103,np.max(hi[:,1]-cen[:,1])+9,np.max(cen[:,1]-lo[:,1])+9,np.max((hi[:,2]-lo[:,2])*.49+abs(hi[:,0]-lo[:,0])*.19)+9)
 for i in (sorted(set([0,max(0,r['first']-1),min(n-1,39)])) if preview else range(n)):
  p=seq[i,rev]*np.array([-100,100,100],dtype='f');p0,p1,p2=p[tri].transpose(1,0,2);fn=np.cross(p1-p0,p2-p0)
  norms=np.stack([np.bincount(flat,np.repeat(q,3),len(v))for q in fn.T],1)
  norms/=np.linalg.norm(norms,axis=1)[:,None].clip(1.e-9)
  vb.write(np.column_stack([p[vid],norms[vid]]).astype('f').tobytes())
  im=pix.copy();dr=ImageDraw.Draw(im);text(dr,(395,30),'F '+str(i+1).zfill(3)+'  /  '+str(n).zfill(3),1)
  im.paste(view(allgeo,600,cen[i],size,hero),(24,57))
  for j,s in enumerate(('_R','_L')):
   for a0,chain0 in enumerate([['shoulder','elbow','wrist'],['hip','knee','ankle']]):
    a,b,c=[pos[f+i,names.index(k+s)]for k in chain0]
    u=vec(b-a);d=vec(c-b)
    if a0==0:
     x=vec(u+d);y=vec(d-u);z=vec(np.cross(x,y));y=vec(np.cross(z,x));focus=b+10*y+4*x
    else:
     y=-vec(u+d);z=vec(np.cross(u,d));x=vec(np.cross(y,z));focus=(2*b+a+c)/4
     if np.linalg.norm(z)<.001:x,y,z=hero
    im.paste(view((arm if not a0 else knee)[j],288,focus,39 if not a0 else 51,[x,y,z]),(650+j*310,52+a0*332))
    def mark(pt):
     v0=(pt-focus)@np.array([x,y,z]).T
     return (794+j*310+144*v0[0]/(51 if a0 else 39),196+a0*332-144*v0[1]/(51 if a0 else 39))
    for m0,m1 in [(a,b),(b,c)]:dr.line([mark(m0),mark(m1)],fill='#fff2a6',width=2)
    for tip in [a,b,c]:
     dx,dy=mark(tip);dr.ellipse((dx-3,dy-3,dx+3,dy+3),fill='#ffe17a',outline='#161c22')
  if key=='88' and i==39 and not preview:im.save(D/'Poster16.jpg',quality=96)
  if preview:im.save(D/('Sample_'+key+'_'+str(i+1)+'.jpg'),quality=94)
  else:enc.stdin.write(im.tobytes())
  count+=1
 if index%25==0:print(index,count,round(time.time()-T,1),flush=True)
if not preview:
 enc.stdin.close();assert enc.wait()==0 and count==7036
 with open(D/'Chapters.csv','w',encoding='utf-8-sig',newline='')as fh:
  w=csv.writer(fh);w.writerow(['id','name','seconds','frames']);w.writerows(meta)
print('done',count,round(time.time()-T,1))
