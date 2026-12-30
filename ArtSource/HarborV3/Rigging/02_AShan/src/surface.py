from harbor3d import *
grid0,add0=Scene.grid,Scene.add
spec=[]
def grid(self,p,c,m='cloth',loop=True,wrap=False,flip=False,n=None,uv=None):
 self.patch=(loop,wrap)
 return grid0(self,p,c,m,loop,wrap,flip,n,uv)
def add(self,p,t,c,m='cloth',n=None,flip=False,uv=None):
 spec.append((p.shape,getattr(self,'patch',None),flip,self._part,m))
 self.patch=None
 return add0(self,p,t,c,m,n,flip,uv)
Scene.grid=grid;Scene.add=add
