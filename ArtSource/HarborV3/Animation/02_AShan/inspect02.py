import maya.standalone as st,sys,time,os
st.initialize()
from maya import cmds as c
c.file(os.path.abspath(sys.argv[2]),o=True,force=True)
print(os.getpid(),c.about(v=True),len(c.ls('J_*',type='joint')),flush=True)
c.loadPlugin(sys.argv[1]+'/plug-ins/dcc_mcp_maya_plugin.py')
import maya.utils
for i in range(1800):
 maya.utils.processIdleEvents()
 time.sleep(.2)
st.uninitialize()
