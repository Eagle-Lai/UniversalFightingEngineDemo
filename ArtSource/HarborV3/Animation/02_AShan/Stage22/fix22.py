from pathlib import Path
import shutil
for name in ['Assets/Mobile/MobileBattle.cs','Assets/New_Model/HarborV3/Animation/Editor/AShanKey22.cs','Assets/HarborV3/AShanCombat.cs','Assets/HarborV3/HarborFighter.cs']:
 p=Path(name);dest=Path('ArtSource/HarborV3/Animation/02_AShan/Stage22/backup')/(p.name+'.r1')
 assert not dest.exists()
 shutil.copyfile(p,dest);assert p.read_bytes()==dest.read_bytes()
 s=p.read_bytes();crlf=b'\r\n' in s;s=s.replace(b'\r\n',b'\n')
 def sub(a,b):
  global s
  assert s.count(a.encode())==1,a
  s=s.replace(a.encode(),b.encode())
 if p.name=='MobileBattle.cs':
  sub('    void Partner(out Vector2 axes,out int mask)', '''#if UNITY_EDITOR
    // Opt-in local keyboard partner for repeatable practicing of techs and counters.
    public static bool keyboardPartner22;
#endif
    void Partner(out Vector2 axes,out int mask)''')
  sub('        if(page==Page.Practice && guarding)', '''#if UNITY_EDITOR
        if(keyboardPartner22 && page==Page.Practice && mode==0)
        {
            if(Input.GetKey(KeyCode.I))axes.y=1;
            if(Input.GetKey(KeyCode.K))axes.y=-1;
            if(Input.GetKey(KeyCode.L))mask=8;
            if(Input.GetKey(KeyCode.O))mask=3;
            if(Input.GetKey(KeyCode.P))axes.x=foe.mirror;
            if(axes!=default || mask!=0)return;
        }
#endif
        if(page==Page.Practice && guarding)''')
 if p.name=='AShanKey22.cs':
  s=s.replace(b'ADWSTYUGHJF',b'ADWSTYUGHJFIKLOP')
 if p.name=='AShanCombat.cs':
  sub('h.hitStunOnBlock=Math.Max', '''// Keep the last legal cancel into the forward palm inside hit stun.
     if(last&&(id=="A02"||id=="B02"))h.hitStunOnHit=Math.Max(21,h.hitStunOnHit);
     h.hitStunOnBlock=Math.Max''')
 if p.name=='HarborFighter.cs':
  sub('   if(src!=null){\n    foreach(var w in src.frameLinks){', '''   // Full super commands take priority over a single-button follow-up.
   bool doubleMotion=slot==6&&sequence.Replace("5","").EndsWith("236236")&&key=="1";
   if(src!=null&&!doubleMotion){
    foreach(var w in src.frameLinks){''')
  sub('n==70&&player.MoveSet.currentCombatStance==CombatStances.Stance2&&f<5','(n==70||n==71||n==72)&&player.MoveSet.currentCombatStance==CombatStances.Stance2&&f<5')
  sub('gap>(Fix64)3.03','gap>(Fix64)2.78')
  sub('FPMath.Min((Fix64).37,gap-(Fix64)3.03)','FPMath.Min((Fix64).51,gap-(Fix64)2.78)')
 p.write_bytes(s.replace(b'\n',b'\r\n') if crlf else s)

