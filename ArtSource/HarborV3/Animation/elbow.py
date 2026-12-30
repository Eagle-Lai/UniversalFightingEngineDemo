# Keys selected from the first trajectory review. Preserve the ends of the clip.
difficult={
6:{'A02L': 7, 'A08R': 6, 'A14L': 5, '19R': 2, 'B01L': 2, 'B01R': 4, 'B06L': 15, 'B06R': 16, 'B09L': 11, 'B09R': 16, 'B14L': 9, 'B16R': 8, '23L': 6, '23R': 8, '28R': 20, '30R': 8, '33R': 19, '34L': 14, '38L': 9, '39R': 16, '43R': 12, '46L': 10, '50R': 23, '53R': 10, '54L': 11, '56L': 10, '56R': 17, '57L': 7, '57R': 8, '58R': 10, '59L': 4, '67R': 4, '70R': 3, '74R': 3, '75L': 11, '76L': 8, '79R': 14, '83L': 14, '87R': 38, 'AS05L': 3, 'AS05R': 3, 'AS11R': 15, 'BS05L': 3, 'BS05R': 3, 'S09R': 2, 'S16R': 12},
7:{'A02R': 6},
8:{'20R': 1, '33L': 12, '43R': 13, '66L': 1, '66R': 1, '76R': 10, '77L': 2, '86L': 33, '88L': 42, 'C51R': 17, 'AS05L': 3, 'S09L': 6},
9:{'A08R': 2, '50R': 10, '75R': 1, 'S08R': 3},
10:{'35R': 5, '68L': 13, '68R': 4, '41L': 3, '87L': 12, '87R': 47, 'A01R': 5, 'A02R': 8, 'A03L': 13, 'A06R': 19, 'A16L': 4, 'A18R': 11, 'B03L': 23, 'B03R': 19, 'B05R': 12, 'B13L': 3, 'B13R': 4, 'B15R': 14, 'B18L': 9, '33L': 8, '33R': 14, '36L': 16, '36R': 8, '39R': 13, '43L': 22, '49L': 7, '50L': 23, '50R': 14, '53R': 5, '70R': 4, '76L': 14, '83R': 20, '86R': 14, '88R': 12, 'C52L': 23},
11:{},
}
def ease_retraction():
 for r in index:
  for s in ('L','R'):
   t=difficult[N].get(r['id']+s)
   if not t:continue
   a='CTL_IK_Arm_'+s+'.tz'
   changes=[]
   for f in range(max(1,t-4),min(r['total']+1,t+5)+1):
    tm=r['start']+f-1;c.currentTime(tm)
    wrist=mat('CTL_IK_Arm_'+s)[3,:3]
    shoulder=mat('J_shoulder_'+s)[3,:3]
    dx,dy,dz=wrist-shoulder
    blend=min(1,(f-1)/2,(r['total']+1-f)/2,(5.5-abs(f-t-.5))/2.5)
    forward=max(0,min(38,25-dz))*max(0,min(1,(62-math.hypot(dx,dy))/25))
    changes.append((tm,c.getAttr(a),blend*forward))
   for i,(tm,value,extra) in enumerate(changes):
    offset=.5*extra+.25*(changes[max(i-1,0)][2]+changes[min(i+1,len(changes)-1)][2])
    if tm in (r['start'],r['start']+r['total']):offset=0
    c.setKeyframe(a,t=tm,v=value+offset,itt='auto',ott='auto')
ease_retraction()
