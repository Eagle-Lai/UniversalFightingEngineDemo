from view18 import *
import maya.standalone as st
st.initialize()
import maya.cmds as c,maya.api.OpenMaya as om
c.evaluationManager(mode='off');c.undoInfo(state=False)
c.file(str(D/'Motion.ma'),o=True,f=True,executeScriptNodes=False,prompt=False)
limbs=['arm_L','arm_R','trousers_L','trousers_R']
fn={k:om.MFnMesh(om.MSelectionList().add(c.listRelatives('C02_'+k,s=True,ni=True,f=True)[0]).getDagPath(0)) for k in limbs}
proc=subprocess.Popen(['ffmpeg','-v','error','-f','rawvideo','-pix_fmt','rgb24','-s','1176x600','-r','30','-i','-','-c:v','libx264','-preset','veryfast','-crf','18','-pix_fmt','yuv420p','-movflags','+faststart','Review22.mp4'],stdin=subprocess.PIPE)
font=ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',18)
out=open('Readback197.csv','w',newline='',encoding='utf-8-sig');writer=csv.writer(out);writer.writerow(['编号','动作','视频起始帧从0计','帧数','最大坐标误差厘米','所在帧'])
count=0;folder=D/'poses';folder.mkdir(exist_ok=True)
for i,r in enumerate(rows):
 err=[];start=count;len0=r['total']
 for f in range(r['total']):
  t=r['start']+f;c.currentTime(t);p=skin(t);e=0
  for k in limbs:
   q=np.array(fn[k].getPoints(om.MSpace.kWorld))[:,:3];e=max(e,np.max(abs(q-p[part(k)])));p[part(k)]=q
  err.append(e);update(p)
  center=(p.min(0)+p.max(0))*.5
  pic=Image.new('RGB',(1176,600),'#152333');pic.paste(view(allgeo,600,center,109,[[.8,0,-.6],[0,1,0],[.6,0,.8]]))
  for j in range(4):
   im=shot(t,['_L','_R'][j%2],j>=2);ImageDraw.Draw(im).text((8,8),['左肘','右肘','左膝','右膝'][j],font=font,fill='#e7ebb7')
   pic.paste(im,(600+288*(j%2),288*(j//2)))
  ImageDraw.Draw(pic).text((15,12),'%03d / 197    %s   %s    F%03d / %03d'%(i+1,r['id'],r['name'],f+1,r['total']),font=font,fill='white')
  if r['id'] in ['28','B14','S20','86'] and f+1 in [1,6,8,20]:pic.save('pose%s_%d.jpg'%(r['id'],f+1),quality=93)
  if f in [0,len0//4,len0//2,3*len0//4,len0-1,max(0,int(r['first'] or 1)-1)]:pic.crop((0,0,600,600)).resize((240,240)).save(folder/('%03d_%03d.jpg'%(i,f)),quality=94)
  proc.stdin.write(pic.tobytes());count+=1
 writer.writerow([r['id'],r['name'],start,r['total'],max(err),np.argmax(err)+1]);out.flush()
 if i%20==0:print('DONE',i,count,max(err),flush=True)
proc.stdin.close();assert proc.wait()==0;out.close();print('FRAMES',count,flush=True)
st.uninitialize()




