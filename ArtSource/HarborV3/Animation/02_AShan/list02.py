import sys,zipfile,glob,xml.etree.ElementTree as E
root=E.fromstring(zipfile.ZipFile(glob.glob(sys.argv[1]+'/*V2*.docx')[0]).read('word/document.xml'))
t=[[[''.join(k.text or '' for k in c.iterfind('.//{*}t')) for c in row.findall('{*}tc')] for row in tb.findall('{*}tr')] for tb in root.iterfind('.//{*}tbl')]
from pathlib import Path
import re,csv,json
D=Path(__file__).resolve().parent
rows=[];maps=[];offset=1
num=lambda x:list(map(int,re.findall('[0-9]+',x)))
def add(i,n,L,page,body,hit=[],inp='',kind='',follow='',land='',st='*',block='',loop=False):
 global offset
 key='02_AShan_'+i
 pre=next((a+' '+b for a,b,*tail in t[50][1:] if any(k.startswith(i+' ') for k in tail)),'')
 if i=='62':pre='消耗一格，F3～8 冲刺，F9 停在半身外'
 fx='J_lamp_R → J_beam_R' if i in ['35','36','37','61','87'] else 'J_lens_L/R' if i in ('41','59','60','62') else 'J_pouch / J_zip_L/R'
 rows.append(dict(id=i,key=key,name=n,total=L,start=offset,page=page,stance=st,input=inp,kind=kind,body=body,at=hit,first=hit[0] if hit else 0,recovery=L-hit[-1] if hit else 0,block=block,condition=pre,follow=follow,landing=land,socket=fx,loop=loop,file='Motion.fbx#'+key))
 for s in 'AB':
  if st in (s,'*'):maps.append([s,'游闪' if s=='A' else '突闪','38' if i=='B38' else i,key,L])
 offset+=L+3
for j in range(52,57):
 for i,n,inp,timing,k,b,body,f in t[j][1:]:
  h,L=timing.split('/');add(i,n,int(L),j-17,body,num(h),inp,k,f,'',i[0] if i[0] in 'AB' else 'A' if i=='38' else '*',b)
  if i=='38':add('B38',n+'·突闪',30,37,body+' 多进0.28身',num(h),inp,k,f,'','B',b)
for parent,dist,c,h,e,land in t[51][1:]:
 i=parent[:2];hit,L,_=num(h)
 add('C'+i,c[4:8],L,34,c[8:],[hit],parent+' 距离'+dist,'确认','',land)
 add('E'+i,re.sub('[0-9]+帧','',e[4:]),num(e)[1],34,e[4:],[],parent,'拆投')
for s in 'AB':
 for j,(_,n,L,a,b) in enumerate(t[65][1:]):add(s+'S%02d'%j,n,int(L),44,a if s=='A' else b,st=s,loop=j<4)
 for j,n in enumerate(['跑步','转身','侧闪']):add(s+'X'+str(j),n,[30,20,24][j],'扩展',n,st=s,loop=j==0)
j=0
for _,v,desc in t[66][1:]:
 for n,L in re.findall(r'([^\s0-9]+)([0-9]+)',v):
  add('S%02d'%j,n,int(L),44,desc,loop=j in [0,1,20,21]);j+=1
assert j==24
for r in rows.copy():
 if r['id'].startswith('C'):add('V02'+r['id'],'受投·'+r['name'],r['total'],34,r['body'],r['at'],kind='受投',land=r['landing'])
for unit,i,n,L,h,land,_ in list(csv.reader(open(D.parent/'受投.csv',encoding='utf-8-sig')))[1:]:
 add('V'+unit[:2]+i,'受投·'+n,int(L),'V3',unit,[int(h)],kind='受投',land=land)
assert len(set(r['id'] for r in rows))==197
def save():
 for f,data in [('清单',[list(rows[0])]+[list(r.values()) for r in rows]),('映射',[['架势','名称','输入编号','资源','逻辑帧']]+maps)]:
  with open(D/(f+'.csv'),'w',encoding='utf-8-sig',newline='') as o:csv.writer(o).writerows(data)
 (D/'clips.json').write_text(json.dumps(dict(rows=rows),ensure_ascii=False,indent=1),encoding='utf8')
 print(len(rows),len(maps),offset,sum(r['total'] for r in rows))
if __name__=='__main__':
 (D/'V2.json').write_text(json.dumps(t[48:69],ensure_ascii=False,indent=1),encoding='utf8')
 save()
