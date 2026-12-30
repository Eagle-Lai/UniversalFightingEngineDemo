from view18 import *
import skin18 as mod
A=np.load('Before/Final19.npz');labels=A['labels'];ids=[i for i,l in enumerate(labels) if l.startswith('trousers_') and l.endswith('.min')]
old=np.load('Before/sculpt18.npy');new=v.copy()
mod.weights=json.load(open('Before/weights18.json'));prev=mod.skinprep()
out=Path('Focus40');out.mkdir(exist_ok=True)
records=[]
font=ImageFont.truetype("C:/Windows/Fonts/msyh.ttc",15)
for r,row in zip(rows,list(csv.reader(open('trousers_QA.csv',encoding='utf-8-sig')))[1:]):
 if float(row[3])>=float(row[2]):continue
 st=r['start'];sl=A['metrics'][st:st+r['total'],:][:,ids];a,c=np.unravel_index(sl.argmin(),sl.shape);t=st+a;k=labels[ids[c]][:10];s=part(k)
 v[:]=old;mod.influences=prev;p=skin(t);v[:]=new;mod.influences=influences;q=skin(t)
 tt=tri[(tri[:,0]>=s.start)&(tri[:,0]<s.stop)];i,h=np.vstack([tt[:,[0,1]],tt[:,[1,2]],tt[:,[0,2]]]).T
 norm=lambda u:np.linalg.norm(u[i]-u[h],axis=1)
 ratio=norm(p)/norm(old);g=ratio.argmin();m,n=i[g],h[g]
 assert abs(ratio[g]-float(row[3]))<.0002,(k,ratio[g],row)
 center=(p[m]+p[n])/2;side=k[-2:];hip=pos[t,names.index('hip'+side)];kn=pos[t,names.index('knee'+side)]
 z=vec(center-(hip if old[m,1]>65 else kn));x=vec(np.cross(hip-kn,z));y=vec(np.cross(z,x))
 pic=Image.new('RGB',(576,324),'#0c1927');dr=ImageDraw.Draw(pic)
 for j,u in enumerate((p,q)):
  update(u);im=view(knee[int(side=='_L')],288,center,14,[x,y,z]);pic.paste(im,(288*j,36))
  f=(u[m]+u[n])/2-center;cx=144+288*j+f@x*144/14;cy=180-f@y*144/14
  dr.ellipse((cx-21,cy-21,cx+21,cy+21),outline='#ffc871' if not j else '#66f9da',width=2)
  dr.text((8+288*j,6),f"{r['id']} {row[1][:4]}  F{a+1}  {side[-1]}   V{19+j}  {norm(u)[g]/norm((old,new)[j])[g]:.3f}",font=font)
 pic.save(out/(r['id']+'.jpg'),quality=96)
 records.append([r['id'],row[1],a+1,k,m-s.start,n-s.start,ratio[g],norm(q)[g]/norm(new)[g],row[4]])
print(len(records));assert len(records)==40
with open('Focus40.csv','w',newline='',encoding='utf-8-sig') as f:
 w=csv.writer(f);w.writerow('编号 动作 V19最短帧 部件 点1 点2 旧边长比 同边新比 新全段最短比'.split());w.writerows(records)
for j in range(4):
 im=Image.new('RGB',(900,5*253))
 for l,r in enumerate(records[j*10:j*10+10]):im.paste(Image.open(out/(r[0]+'.jpg')).resize((450,253)),(450*(l%2),253*(l//2)))
 im.save('Pair%d.jpg'%j,quality=93)
