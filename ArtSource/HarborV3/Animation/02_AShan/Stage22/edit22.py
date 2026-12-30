from pathlib import Path
P=Path.cwd().parents[4]/'Assets'
def edit(path,changes):
 f=P/path
 s=f.read_text(encoding="utf-8-sig")
 assert s==(Path('backup')/f.name).read_text(encoding='utf-8-sig')
 for old,new in changes:
  assert old in s,old
  s=s.replace(old,new)
 f.write_text(s,encoding='utf8')
edit('Mobile/TouchDeck.cs',[('m==0&&i>=6','m==0&&(i==2||i>=6)')])
edit('Mobile/MoveBook.cs',[('P1>=6','(P1>=6||mode==0&&P1==2)')])
edit('HarborV3/HarborFighter.cs',[
 ('(slot==6?"02":"06")','"02"'),
 ('if(stock<Cost(n))return false;','''if(stock<Cost(n))return false;
  // Shared lockout across all four light shots, including cross-stance cancels.
  if(slot==6&&m.projectiles.Length!=0&&(UFE.currentFrame<cool||Disc()))return false;'''),
 ('active=m;activeCode=Code(m);','''if(slot==6&&m.projectiles.Length!=0)cool=UFE.currentFrame+78;
  active=m;activeCode=Code(m);'''),
 ('  if(slot==6&&n==62', '''  // Only close the gap on the confirmed B-stance pursuit. Never move the opponent.
  if(slot==6&&n==70&&player.MoveSet.currentCombatStance==CombatStances.Stance2&&f<5&&player.opControlsScript){
   var here=player.worldTransform.position;
   var gap=(player.opControlsScript.worldTransform.position.x-here.x)*grabSide;
   if(gap>(Fix64)3.03){
    here.x+=grabSide*FPMath.Min((Fix64).37,gap-(Fix64)3.03);
    player.worldTransform.position=here;
   }
  }
  if(slot==6&&n==62''')])
edit('HarborV3/AShanCombat.cs',[('Damage(shot.hitInfo,r.damage);','''shot.limitMultiCasting=true;shot.onScreenLimit=1;shot.limitOnlyThis=false;
    shot.hitInfo.hitStunType=HitStunType.Frames;shot.hitInfo.hitStunOnBlock=8;shot.hitInfo.hitStunOnHit=16;
    Damage(shot.hitInfo,r.damage);''')])

