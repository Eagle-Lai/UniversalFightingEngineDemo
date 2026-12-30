import threading,os,sys,json,urllib.request,urllib.parse
from pathlib import Path
import maya.standalone as st
st.initialize(name='python')
import maya.cmds as c
from dcc_mcp_maya.headless import serve_headless
D=Path(__file__).resolve().parent
ev=threading.Event()
c.file(str(D/'Motion.ma'),o=True,f=True,executeScriptNodes=False,prompt=False)
c.currentTime(159)
def client(url):
 try:
  assert urllib.parse.urlparse(url).hostname in ['localhost','127.0.0.1','::1']
  headers={'Content-Type':'application/json','Accept':'application/json, text/event-stream'}
  def rpc(method,params={},idx=1):
   record={'jsonrpc':'2.0','method':method,'params':params}
   if idx:record['id']=idx
   resp=urllib.request.urlopen(urllib.request.Request(url,data=json.dumps(record).encode(),headers=headers),timeout=14)
   if resp.headers.get('Mcp-Session-Id'):headers['Mcp-Session-Id']=resp.headers['Mcp-Session-Id']
   raw=resp.read().decode()
   if not idx:return
   if raw.startswith('event:') or raw.startswith('data:'):raw=next(x[5:].strip() for x in raw.splitlines()if x.startswith('data:'))
   return json.loads(raw)
  info=rpc('initialize',dict(protocolVersion='2025-03-26',capabilities={},clientInfo={'name':'AShanRebuild15','version':'1'}))
  rpc('notifications/initialized',{},0)
  items=rpc('tools/list',idx=2)['result']['tools']
  names=[x['name']for x in items];print('MCP tools',len(items),names[14:],flush=True)
  nd='get_scene_context'
  if nd:
   q=rpc('tools/call',dict(name=nd,arguments={}),3)
   print('MCP tools',nd,not q.get('isError'),len(str(q)),flush=True)
   text=q['result']['content'][0]['text'];print('MCP tools path correct', 'Motion.ma' in text,flush=True)
   if q['result'].get('isError'):print('MCP tools',text[:110],flush=True)
   obj=json.loads(text);print('MCP tools schema',list(obj.keys())[:12],flush=True)
   (D/'MayaMCP15.json').write_text(text,encoding='utf8')
  else:print([(x['name'],list(x.get('inputSchema',{}).get('properties',{}))) for x in items if 'invoke'in x['name'] or 'dispatch'in x['name']or 'call'in x['name']],flush=True)
 except Exception as exc:print(type(exc).__name__,str(exc)[:100]if not isinstance(exc,urllib.error.HTTPError)else exc.code,flush=True)
 finally:ev.set()
try:
 serve_headless(port=0,gateway_port=0,registry_dir=str(Path(os.environ['MAYA_APP_DIR'])/'mcp15'),stop_event=ev,on_started=lambda s:threading.Thread(target=client,args=(s.mcp_url,),daemon=True).start())
finally:st.uninitialize()
