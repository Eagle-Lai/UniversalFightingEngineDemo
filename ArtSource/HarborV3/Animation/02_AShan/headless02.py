import maya.standalone as st,sys,time,os,threading
st.initialize()
from maya import cmds as c
from dcc_mcp_maya.headless import serve_headless
c.file(os.path.abspath(sys.argv[1]),o=True,force=True)
stop=threading.Event()
threading.Timer(580,stop.set).start()
print(os.getpid(),c.about(v=True),len(c.ls('J_*',type='joint')),flush=True)
serve_headless(port=17483,stop_event=stop)
st.uninitialize()
