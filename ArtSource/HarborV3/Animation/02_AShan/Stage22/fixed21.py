s=open('four.py',encoding='utf-8-sig').read().replace('AShan20Four','AShan21Fixed')
exec(s[:s.index('rs=')]+"""rem=np.load('Before/unityMap.npy')
"""+s[s.index('W=np.zeros'):s.index('uw=np.fromfile')]+s[s.index('i=np.argsort'):])


