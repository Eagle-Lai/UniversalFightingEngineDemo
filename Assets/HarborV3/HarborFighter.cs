using UnityEngine;
using UFE3D;
using FPLibrary;
using System;
using System.Linq;
using System.Collections.Generic;

// Per-player state. Created only for the Harbor fighters in side-on matches.
public sealed class HarborFighter:MonoBehaviour {
 static readonly string[] names={"LanShan","TingYu","ZhuOu","MoChao","ChiLun","ShuangPai","Ellen"};
 public static int Slot(string name)=>Array.IndexOf(names,name);
 public int slot;
 public ControlsScript player;
 public int stock,heat;
 long cool,nearUntil,farUntil;
 Fix64 near,far;
 bool redirected,glide,borrow,earned,precise;
 int hits,grabSide;
 MoveInfo active,counterSource,counterFollow;
 long counterInputFrame=-1;
 string activeCode;
 int last=-1;
 readonly Queue<(int d,long f)> history=new();
 int previous=5;
 // Flux retains MoveInfo instances and copies their simulation fields in place.
 // Preserve those identities for counter and attack checks, but own the input queue.
 public sealed class Frame {
  readonly int slot,stock,heat,hits,grabSide,last,previous,ropeDirection;
  readonly long cool,nearUntil,farUntil,counterInputFrame;
  readonly Fix64 near,far,ropeEnd,vaultSpan,vaultX,vaultY,glideDistance;
  readonly bool redirected,glide,borrow,earned,precise,storedBeat,ropeActive;
  readonly FPVector beat;
  readonly MoveInfo active,counterSource,counterFollow;
  readonly string activeCode;
  readonly (int d,long f)[] history;
  internal Frame(HarborFighter h){
   slot=h.slot;stock=h.stock;heat=h.heat;hits=h.hits;grabSide=h.grabSide;
   last=h.last;previous=h.previous;ropeDirection=h.ropeDirection;
   cool=h.cool;nearUntil=h.nearUntil;farUntil=h.farUntil;counterInputFrame=h.counterInputFrame;
   near=h.near;far=h.far;ropeEnd=h.ropeEnd;glideDistance=h.glideDistance;
   vaultSpan=h.vaultSpan;vaultX=h.vaultX;vaultY=h.vaultY;
   redirected=h.redirected;glide=h.glide;borrow=h.borrow;earned=h.earned;
   precise=h.precise;storedBeat=h.storedBeat;ropeActive=h.ropeActive;beat=h.beat;
   active=h.active;counterSource=h.counterSource;counterFollow=h.counterFollow;
   activeCode=h.activeCode;history=h.history.ToArray();
  }
  internal void Restore(HarborFighter h){
   if(h.slot!=slot)return;
   h.stock=stock;h.heat=heat;h.hits=hits;h.grabSide=grabSide;
   h.last=last;h.previous=previous;h.ropeDirection=ropeDirection;
   h.cool=cool;h.nearUntil=nearUntil;h.farUntil=farUntil;h.counterInputFrame=counterInputFrame;
   h.near=near;h.far=far;h.ropeEnd=ropeEnd;h.glideDistance=glideDistance;
   h.vaultSpan=vaultSpan;h.vaultX=vaultX;h.vaultY=vaultY;
   h.redirected=redirected;h.glide=glide;h.borrow=borrow;h.earned=earned;
   h.precise=precise;h.storedBeat=storedBeat;h.ropeActive=ropeActive;h.beat=beat;
   h.active=active;h.counterSource=counterSource;h.counterFollow=counterFollow;
   h.activeCode=activeCode;h.history.Clear();
   foreach(var direction in history)h.history.Enqueue(direction);
  }
 }
 public string Summary=>slot==6?"闪":new[]{"结","滴","风","标","档","拍"}[slot]+" "+(slot==3?((Near?1:0)+(Far?1:0)):stock)+(slot==4?"  热 "+heat:"");
 bool Near=>nearUntil>UFE.currentFrame;
 bool Far=>farUntil>UFE.currentFrame;
 public static void AddReceiver(HitBoxesScript h){
  var existing=h.hitBoxes.FirstOrDefault(b=>b.collisionType==CollisionType.throwCollider);
  if(existing!=null){
   // This legacy slot has a negative-size rectangle and no baked body part.
   // Keep valid shapes intact. Use the instance's mapped chest for this slot.
   if(existing.bodyPart!=BodyPart.none||existing.shape!=HitBoxShape.rectangle||
      existing._rect.width>0&&existing._rect.height>0)return;
   var chest=h.hitBoxes.FirstOrDefault(b=>b.bodyPart==BodyPart.upperTorso&&b.position);
   if(chest==null)return;
   existing.bodyPart=chest.bodyPart;existing.position=chest.position;
   existing.shape=chest.shape;existing._radius=chest._radius;existing._rect=chest._rect;existing._offSet=chest._offSet;
   return;
  }
  var torso=h.hitBoxes.FirstOrDefault(b=>b.bodyPart==BodyPart.upperTorso&&b.position);
  if(torso==null)return;
  h.hitBoxes=h.hitBoxes.Append(new HitBox{position=torso.position,bodyPart=torso.bodyPart,collisionType=CollisionType.throwCollider,_radius=torso._radius,_offSet=torso._offSet}).ToArray();
 }
 public bool Receive(ControlsScript attacker,MoveInfo m,OpponentOverride options){
  var bank=GetComponent<HarborReactions>();
  if(!bank)return false;
  string code=attacker.harbor?"V"+(attacker.harbor.slot==6?"02":(6+attacker.harbor.slot).ToString("00"))+Code(m):"V06C21";
  var reaction=bank.Reaction(code);
  if(reaction==null)return false;
  player.MoveSet.AttachAnimation(reaction.animData.clip,reaction.id,1,reaction.wrapMode,reaction.animData.length);
  if(attacker.harbor){
   // Start the paired clip at the override sample. The two players have
   // different logic counters within the tick, but share one animation update.
   var paired=player.MoveSet.InstantiateMove(reaction);
   paired.overrideStartupFrame=Math.Max(0,Math.Min(paired.totalFrames-1,options.castingFrame));
   player.SetMove(paired);
  }else player.CastMove(reaction,true);
  player.currentMove.hitAnimationOverride=true;player.currentMove.standUpOptions=StandUpOptions.DefaultClip;
  return true;
 }
 public void Setup(ControlsScript p,int s){
  player=p;slot=s;ResetRound(0);UFE.OnRoundBegins+=ResetRound;
 }
 Transform discJoint;
 LineRenderer nearFlag,farFlag;
 Material flagMaterial;
 // Wall clearance for the outer wing blades. Only rotate the two
 // existing hinges, leaving the body, hit boxes and controls untouched.
 Transform[] outerWings;
 readonly Quaternion[] wingPose=new Quaternion[2],folded=new Quaternion[2];
 void ClearWings(){
  if(outerWings==null){
   var joints=GetComponentsInChildren<Transform>(true);
   outerWings=new[]{joints.FirstOrDefault(j=>j.name=="J_wing01_L"),joints.FirstOrDefault(j=>j.name=="J_wing01_R")};
  }
  var stage=UFE.config.selectedStage;
  if(stage==null)return;
  float x=player.transform.position.x-(float)stage.position.x;
  float gap=Mathf.Min(x-(float)stage.leftBoundary,(float)stage.rightBoundary-x);
  float weight=Mathf.SmoothStep(0f,1f,1f-gap);
  for(int i=0;i<2;i++){
   var joint=outerWings[i];if(!joint)continue;
   var pose=joint.localRotation;
   if(pose==folded[i])pose=wingPose[i];
   wingPose[i]=pose;
   folded[i]=Quaternion.AngleAxis((i==0?11f:-11f)*weight,Vector3.up)*pose;
   joint.localRotation=folded[i];
  }
 }
 void LateUpdate(){
  if(!player)return;
  if(slot==2)ClearWings();
  if(slot==3){
   if(!discJoint)discJoint=GetComponentsInChildren<Transform>(true).FirstOrDefault(t=>t.name=="J_disc");
   var projectile=Disc();
   if(discJoint&&projectile){
    discJoint.position=projectile.fpPos.ToVector();
    discJoint.rotation=Quaternion.Euler(0,(float)(UFE.currentFrame%60)*15,18);
   }
  }
  if(slot==0||slot==2||slot==3)ShowFlag(ref nearFlag,Near,near);
  if(slot==3)ShowFlag(ref farFlag,Far,far);
 }
 void ShowFlag(ref LineRenderer line,bool on,Fix64 x){
  if(!on){if(line)line.enabled=false;return;}
  if(!line){
   if(!flagMaterial)flagMaterial=new Material(Shader.Find("Sprites/Default"));
   line=new GameObject("Harbor marker").AddComponent<LineRenderer>();
   line.transform.SetParent(transform,false);
   line.sharedMaterial=flagMaterial;line.useWorldSpace=true;
   line.startColor=line.endColor=player.playerNum==1?new Color(.14f,.86f,.94f):new Color(1,.52f,.12f);
   line.startWidth=.085f;line.endWidth=.035f;line.positionCount=4;
  }
  var p=new Vector3((float)x,.05f,-.3f);line.enabled=true;
  line.SetPosition(0,p);line.SetPosition(1,p+Vector3.up*1.05f);
  line.SetPosition(2,p+new Vector3(.48f,.83f,0));line.SetPosition(3,p+Vector3.up*.62f);
 }
 void OnDestroy(){UFE.OnRoundBegins-=ResetRound;if(flagMaterial)Destroy(flagMaterial);}
 void ResetRound(int round){
  storedBeat=ropeActive=false;
  counterSource=counterFollow=null;counterInputFrame=-1;
  stock=slot==2?1:0;heat=0;nearUntil=farUntil=cool=0;active=null;previous=5;history.Clear();glide=borrow=redirected=false;
 }
 static string Code(MoveInfo m){
  if(m==null)return "";
  var n=m.name;int i=n.LastIndexOf('_')+1,j=n.IndexOf('(');
  return n.Substring(i,(j<0?n.Length:j)-i);
 }
 static int Number(string s)=>int.TryParse(s,out int n)?n:0;
 ProjectileMoveScript Disc()=>player.projectiles.FirstOrDefault(p=>p&&p.IsActive()&&p.totalHits>0);
 int Cost(int n)=>slot switch{
  0=>n==52?2:n==61?1:0,1 or 5=>n==52||n==61?1:0,
  2=>n==52||n==61||n==65||n==74?1:0,4=>n==52?2:n==41||n==61||n==65?1:0,_=>0};
 public bool CanUse(MoveInfo m){
  string code=Code(m);int n=Number(code);
  if(stock<Cost(n))return false;
  // Shared lockout across all four light shots, including cross-stance cancels.
  if(slot==6&&m.projectiles.Length!=0&&(UFE.currentFrame<cool||Disc()))return false;
  if(slot==0&&(n==63||n==64)&&!Near)return false;
  if(slot==2&&(n==48&&!Near||n==57&&borrow||n==65&&glide))return false;
  if(slot==3){
   if((n==52||n==41||n==74)&&!Near&&!Far)return false;
   if(n==70&&(!Near||!Far))return false;
   if(n==41||n==61||Redirect(n))return Disc()&&!redirected;
   if(m.projectiles.Length>0&&Disc())return false;
  }
  if(slot==4&&(heat>=4||UFE.currentFrame<cool&&(n==35||n==41||n==48||n==59||n==61||n==65)))return false;
  return true;
 }
 public bool Redirect(int n)=>slot==3&&(n==67||n==68||n==70||n==71||n==73||n==74);
 public bool Redirect(MoveInfo m)=>Redirect(Number(Code(m)));
 public bool RedirectShot(MoveInfo m,Projectile shot){
  if(slot!=3)return false;
  int n=Number(Code(m));
  if(!Redirect(n)){redirected=false;return false;}
  var disc=Disc();if(!disc||redirected)return true;
  redirected=true;var dir=disc.movement.x<0?-1:1;
  Fix64 speed=shot.speed;
  if(n==70&&near!=far)dir=FPMath.Abs(disc.fpPos.x-near)<=FPMath.Abs(disc.fpPos.x-far)?(near<far?1:-1):(near<far?-1:1);
  if(n==73||n==74)dir=disc.fpPos.x<player.worldTransform.position.x?1:-1;
  if(n==74){var pos=disc.fpPos;pos.y=shot.castingOffSet.y;disc.fpPos=pos;}
  Fix64 angle=(Fix64)shot.directionAngle*FPMath.Pi/180;
  disc.movement=new FPVector(dir*FPMath.Cos(angle)*speed,FPMath.Sin(angle)*speed,0);
  disc.hit.hitType=shot.hitInfo.hitType;
  disc.hit.hitStunOnHit=shot.hitInfo.hitStunOnHit;
  disc.hit.hitStunOnBlock=shot.hitInfo.hitStunOnBlock;
  disc.hit.meterAdjustmentsOnHit=shot.hitInfo.meterAdjustmentsOnHit;
  return true;
 }
 // Standing starters cannot play the neutral crouch animation mid-attack.
 // Only the authored cancel and a down+button command can start the crouching attack.
 public MoveInfo ParseInput(MoveInfo requested){
  var src=player.currentMove;
  if(src==null||!requested.description.StartsWith("蹲")||player.currentState!=PossibleStates.Stand||
     !player.Physics.IsGrounded()||player.Physics.isTakingOff||player.myInfo.customControls.disableCrouch||
     !player.MoveSet.basicMoves.crouchEnabled||player.isBlocking||player.blockStunned||
     player.currentSubState==SubStates.Stunned||player.dizzyTime>0||
     !src.frameLinks.Any(w=>w.cancelable&&src.currentFrame>=w.activeFramesBegins&&src.currentFrame<=w.activeFramesEnds&&
       w.linkableMoves.Any(m=>m!=null&&m.id==requested.id)))
   return player.MoveSet.HarborInput(requested,src);
  var original=player.currentState;
  MoveInfo parsed=null;
  try{
   player.currentState=PossibleStates.Crouch;
   parsed=player.MoveSet.HarborInput(requested,src);
   if(parsed!=null)player.isCrouching=true;
   return parsed;
  }finally{if(parsed==null)player.currentState=original;}
 }
 public MoveInfo Read(IDictionary<InputReferences,InputEvents> prev,IDictionary<InputReferences,InputEvents> now){
  if(player.Physics.IsGrounded()&&player.currentMove==null&&player.stunTime<=0)borrow=glide=false;
  if(player.currentState==PossibleStates.Down&&(slot==0||slot==2))nearUntil=0;
  if(slot==0&&Near&&FPMath.Abs(near-player.worldTransform.position.x)>RopeLimit)nearUntil=0;
  int x=0,y=0,mask=0,pressed=0;bool down=false;
  foreach(var pair in now){
   var r=pair.Key;var v=pair.Value;
   if(r.inputType==InputType.HorizontalAxis)x=Math.Sign((float)v.axisRaw)*-player.mirror;
   else if(r.inputType==InputType.VerticalAxis)y=Math.Sign((float)v.axisRaw);
   else if(r.inputType==InputType.Button&&v.button){
    int k=r.engineRelatedButton-ButtonPress.Button1;
    if(k>=0&&k<6){mask|=1<<k;if(!prev.TryGetValue(r,out var old)||!old.button){down=true;pressed|=1<<k;}}
   }
  }
  int dir=5+x+y*3;bool changed=dir!=previous;previous=dir;
  long frame=UFE.currentFrame;
  while(history.Count>0&&frame-history.Peek().f>(long)(player.myInfo._executionTiming*60))history.Dequeue();
  if(changed)history.Enqueue((dir,frame));
  if(!down&&(!changed||dir!=4&&dir!=6))return null;
  // UFE increments currentFrame at the end of ReadMove. The incoming
  // edge belongs to the new frame, before its links have been evaluated.
  var origin=player.currentMove;
  if(origin!=null)foreach(var link in origin.frameLinks){
   if(origin.currentFrame<link.activeFramesBegins||origin.currentFrame>link.activeFramesEnds){link.cancelable=false;continue;}
   if(link.linkType==LinkType.NoConditions)link.cancelable=true;
   if(link.linkType==LinkType.HitConfirm)link.cancelable=origin.hitConfirmOnStrike&&link.onStrike||
      origin.hitConfirmOnBlock&&link.onBlock||origin.hitConfirmOnParry&&link.onParry;
  }
  string sequence=string.Concat(history.Select(t=>t.d));
  string cmd=null;
  if(!down){
   if(mask==0&&(sequence.EndsWith("656")||sequence.EndsWith("454")))cmd=dir==6?"前前":"后后";
  }else{
   string key=mask switch{1=>"1",2=>"2",4=>"3",8=>"4",16=>"5",32=>"6",3=>"合",5 when slot==6=>"跑",10 when slot==6=>"转",12 when slot==6=>"闪",_=>""};
   // A chord of fresh branch inputs resolves once, within the authored window.
   // Held buttons and the 1+2 command must not turn into branch inputs.
   if(origin!=null && mask==pressed && (mask==9||mask==33||mask==40||mask==41)){
    bool Open(string prefix)=>origin.frameLinks.Any(w=>
     origin.currentFrame>=w.activeFramesBegins && origin.currentFrame<=w.activeFramesEnds &&
     (w.cancelable||w.linkType==LinkType.CounterMove) &&
     w.linkableMoves.Any(m=>m!=null&&m.description.StartsWith(prefix)));
    if((mask&1)!=0&&Open("接1 "))key="1";
    else if((mask&8)!=0&&Open("接4 "))key="4";
    else if((mask&32)!=0&&Open("接6 "))key="6";
   }
   if(key=="")return null;
   bool air=!player.Physics.IsGrounded();
   var src=player.currentMove;
   // Full super commands take priority over a single-button follow-up.
   bool doubleMotion=slot==6&&sequence.Replace("5","").EndsWith("236236")&&key=="1";
   if(src!=null&&!doubleMotion){
    foreach(var w in src.frameLinks){
     if(src.currentFrame<w.activeFramesBegins||src.currentFrame>w.activeFramesEnds)continue;
     foreach(var dest in w.linkableMoves)if(dest.description.StartsWith("接"+key+" ")){
      if(!w.cancelable){
       // Resolve only if the incoming hit actually triggers this counter
       // during the same simulation tick. Do not buffer into future ticks.
       if(w.linkType==LinkType.CounterMove){
        counterSource=src;counterFollow=dest;counterInputFrame=UFE.currentFrame;
       }
       return null;
      }
      precise=Math.Abs(2*src.currentFrame-w.activeFramesBegins-w.activeFramesEnds)<=1;
      return CanUse(dest)?dest:null;
     }
    }
   }
   var clean=sequence.Replace("5","");
   if(slot==6&&!air&&(key=="跑"||key=="转"||key=="闪"))cmd=key;else if(air&&slot==2&&clean.EndsWith("236236")&&(key=="3"||key=="合"))cmd="双前"+key;
   else if(air&&slot==2&&clean.EndsWith("623")&&key=="合")cmd="623合";
   else if(air)cmd=(clean.EndsWith("236")?"空前":clean.EndsWith("214")?"空后":"跳")+key;
   else if(clean.EndsWith("236236"))cmd="双前"+key;
   else if(clean.EndsWith("214214"))cmd="双后"+key;
   else{
    var motion=clean.EndsWith("623")?"623":clean.EndsWith("236")?"236":clean.EndsWith("214")?"214":sequence.EndsWith("252")?"22":null;
    if(motion!=null)cmd=motion+(key=="合"?"":"/")+key;
    else cmd=(key=="合"?(x<0?"后":""):y<0?"蹲":x>0?"前":x<0?"后":"站")+key;
   }
  }
  if(cmd==null)return null;
  history.Clear();
  foreach(var move in player.MoveSet.attackMoves)
   if(move.description.StartsWith(cmd+" ")){
    if(!CanUse(move))return null;
    return move;
   }
  return null;
 }
 void Gain(){if(!earned){stock=Math.Min(slot==2?2:3,stock+1);earned=true;}}
 // Both animation roots stay on the ground while the skinned bodies move.
 // Hold the wide shot through the receiver's landing, even across a side switch.
 public bool FramingVault => slot==2 && active!=null && active==player.currentMove &&
   (activeCode=="61"||activeCode=="76"||activeCode=="87");
 public bool FramingThrow => active!=null && active==player.currentMove && activeCode!=null &&
   ((activeCode.Length==3 && activeCode[0]=='C') ||
    (activeCode.Length==6 && activeCode[0]=='V' && activeCode[3]=='C'));
 public void Begin(MoveInfo m){
  if(slot==5&&(activeCode!="61"||Code(m)!="76"))storedBeat=false;
  if(slot==6&&m.projectiles.Length!=0)cool=UFE.currentFrame+78;
  active=m;activeCode=Code(m);grabSide=-player.mirror;last=-1;hits=0;earned=false;
  // The heel drop needs ten frames of hang time after the heavy aerial confirm.
  if(slot==6&&activeCode=="58"&&!player.Physics.IsGrounded()&&player.opControlsScript&&player.opControlsScript.comboHits>0&&player.Physics.activeForces.y<0){
   player.Physics.ResetForces(false,true);
   player.Physics.AddForce(new FPVector(0,3,0),grabSide,true);
  }
  if(activeCode.Length==3&&activeCode[0]=='C'&&player.opControlsScript&&player.opControlsScript.harbor){
   // At a wall, make space for the receiver's equipment before the first override.
   var stage=UFE.config.selectedStage;
   var from=player.worldTransform.position;var to=player.opControlsScript.worldTransform.position;
   Fix64 inset=player.opControlsScript.harbor.slot==2?(Fix64).65:(Fix64).45;
   var dx=FPMath.Clamp(to.x,stage.leftBoundary+inset,stage.rightBoundary-inset)-to.x;
   if(dx!=0&&from.x+dx>=stage.leftBoundary&&from.x+dx<=stage.rightBoundary){
    from.x+=dx;to.x+=dx;
    player.worldTransform.position=from;player.opControlsScript.worldTransform.position=to;
   }
  }
  int n=Number(activeCode);
  if(slot==0&&n==63){
   ropeEnd=near;
   ropeDirection=ropeEnd<player.worldTransform.position.x?-1:1;
   ropeActive=Near&&(ropeDirection==grabSide||player.MoveSet.currentCombatStance==CombatStances.Stance2);
  }
  stock=Math.Max(0,stock-Cost(n));
  if(slot==2){if(n==57)borrow=true;if(n==65)glide=true;if(n==76)StartVault(m);}
  if(slot==3&&n==52){
   if(Near&&(!Far||FPMath.Abs(near-player.worldTransform.position.x)<=FPMath.Abs(far-player.worldTransform.position.x)))nearUntil=0;
   else farUntil=0;
  }
  if(slot==4){
   StartDrive(n);
   if(n==68||n==69||n==61)heat++;
   if(n==44||n==60||n==63||n==67||n==72||n==79)heat=Math.Max(0,heat-1);
   if(n==62||activeCode=="C51")heat=Math.Max(0,heat-2);
   if(n==83||n==86)heat=0;
  }
 }
 // Resolve a stored beat and a grounded rope in simulation space.
 // All other attacks use the original UFE volumes, as does the first beat.
 FPVector beat;
 bool storedBeat,ropeActive;
 Fix64 ropeEnd;
 int ropeDirection;
 public void SaveBeat(FPVector contact){
  if(slot!=5||activeCode!="61"||storedBeat)return;
  beat=contact;storedBeat=true;
 }
 public void PlaceAttack(MoveInfo m,Hit hit,List<HurtBox> boxes){
  if(m!=active||boxes.Count==0)return;
  if(slot==5&&activeCode=="76"&&m.hits.Length>1&&hit==m.hits[1]){
   var original=boxes[0];
   boxes.Clear();
   if(storedBeat){
    original.position=beat;
    boxes.Add(original);
   }
  }
  if(slot!=0||activeCode!="63")return;
  var foot=player.worldTransform.position;
  var sample=boxes[0];
  boxes.Clear();
  if(!ropeActive||!Near)return;
  Fix64 length=(ropeEnd-foot.x)*ropeDirection;
  if(length<=0||length>RopeLimit)return;
  Fix64 radius=sample._radius;
  if(radius<=0)return;
  sample._radius=FPMath.Min(radius,length/2);
  foot.y+=sample._radius;
  Fix64 end=length-sample._radius;
  for(Fix64 dx=sample._radius;;dx=FPMath.Min(end,dx+radius)){
   var segment=(HurtBox)sample.Clone();
   var pos=foot;pos.x+=dx*ropeDirection;
   segment.position=pos;boxes.Add(segment);
   if(dx>=end)break;
  }
 }
 static Fix64 RopeLimit=>(Fix64)(2.4*1.8);
 public bool LandingContact(MoveInfo m,ControlsScript target,out FPVector point){
  point=FPVector.zero;
  if(m!=active||activeCode.Length!=3||activeCode[0]!='C'||target!=player.opControlsScript||target.stunTime<=0)return false;
  if(target.harbor){
   if(target.currentMove==null||!target.currentMove.hitAnimationOverride)return false;
   point=target.HitBoxes.GetPosition(UFE3D.BodyPart.lowerTorso);
  }else{
   var boxes=target.HitBoxes.hitBoxes;
   var torso=boxes.FirstOrDefault(b=>!b.hide&&b.bodyPart==BodyPart.upperTorso&&b.collisionType!=CollisionType.throwCollider)
       ??boxes.FirstOrDefault(b=>!b.hide&&b.collisionType==CollisionType.bodyCollider)
       ??boxes.FirstOrDefault(b=>!b.hide&&b.collisionType==CollisionType.hitCollider);
   if(torso==null)return false;
   point=torso.mappedPosition;
   if(torso.shape==HitBoxShape.rectangle){
    var rect=torso._rect;
    point.x+=rect.x+rect.width/2; // GenerateHitBoxes already mirrors the rectangle.
    point.y+=rect.y+rect.height/2;
   }
  }
  return true;
 }
 public void EndMove(){
  if(slot==5&&activeCode=="76")storedBeat=false;
  // When a paired reaction releases, hand the authored landing X to
  // the simulation once. Only the skeleton travelled during the hold.
  if(active!=null&&active==player.currentMove&&active.hitAnimationOverride&&
     active.name.Contains("_V")&&active.currentFrame>=active.totalFrames-2){
   var pos=player.worldTransform.position;
   var stage=UFE.config.selectedStage;
   pos.x=FPMath.Clamp(player.HitBoxes.GetPosition(UFE3D.BodyPart.lowerTorso).x,stage.leftBoundary,stage.rightBoundary);
   player.worldTransform.position=pos;
   // The receiver has already stood up in the paired clip. Drop its local
   // root offset on the same tick that the world position takes it over.
   if(player.opControlsScript&&player.opControlsScript.harbor&&player.stunTime<=0&&
      player.currentState==PossibleStates.Stand&&player.Physics.IsGrounded()&&
      !player.MoveSet.basicMoves.idle.useMoveFile)
    player.MoveSet.PlayBasicMove(player.MoveSet.basicMoves.idle,0,(Fix64)0,true);
  }
  if(slot==4&&heat>=4){heat=2;stock=0;cool=UFE.currentFrame+48;player.MoveSet.ChangeMoveStances(CombatStances.Stance1);}
 }
 Fix64 Mark(double spans){
  var stage=UFE.config.selectedStage;
  return FPMath.Clamp(player.worldTransform.position.x-(Fix64)(spans*1.8)*player.mirror,stage.leftBoundary,stage.rightBoundary);
 }
 // Reserve room for the authored front landing. Move both fighters together
 // during the lift, keeping the original hold distance and the stage limits.
 void MakeLandingRoom(int frame){
  if(frame<3||frame>13||activeCode.Length!=3||activeCode[0]!='C')return;
  if(activeCode=="C22"||(activeCode=="C52"&&slot!=3))return;
  var other=player.opControlsScript;
  if(!other||!other.harbor||other.currentMove==null||!other.currentMove.hitAnimationOverride)return;
  var stage=UFE.config.selectedStage;
  var from=player.worldTransform.position;var to=other.worldTransform.position;
  bool longThrow=(activeCode=="C21"&&slot==2)||(activeCode=="C51"&&slot==3);
  Fix64 space=(Fix64)(longThrow?10.7:activeCode=="C21"?8.3:7.2);
  Fix64 limit=grabSide>0?stage.rightBoundary-space:stage.leftBoundary+space;
  Fix64 delta=limit-from.x;
  if(delta*grabSide>=0)return;
  Fix64 shift=delta/(14-frame);
  if(from.x+shift<stage.leftBoundary||from.x+shift>stage.rightBoundary||
     to.x+shift<stage.leftBoundary||to.x+shift>stage.rightBoundary)return;
  from.x+=shift;to.x+=shift;
  player.worldTransform.position=from;other.worldTransform.position=to;
 }
 // Relative to the current flight. Keep normal gravity, push boxes and hit stop.
 // Only a confirmed take-off can carry the fighter over the shoulder.
 Fix64 vaultSpan,vaultX,vaultY;
 void StartVault(MoveInfo move){
  vaultSpan=vaultX=vaultY=0;
  var target=player.opControlsScript;
  if(!target||target.stunTime<=0||player.Physics.IsGrounded()||target.Physics.IsGrounded())return;
  var stage=UFE.config.selectedStage;
  var from=player.worldTransform.position;
  Fix64 span=(target.worldTransform.position.x-from.x)*2;
  Fix64 dest=from.x+span;
  // Stay on the original side unless the landing has room for both wing tips.
  if(span*grabSide<=0||dest<stage.leftBoundary+2||dest>stage.rightBoundary-2)return;
  vaultSpan=span;
  move.autoCorrectRotation=true;
  move.frameWindowRotation=6;
 }
 void StepVault(int frame){
  if(vaultSpan==0||frame<1||frame>6)return;
  var stage=UFE.config.selectedStage;
  Fix64 t=(Fix64)frame/6;
  Fix64 x=vaultSpan*t*t*(3-2*t);
  Fix64 y=24*t*(1-t);
  var p=player.worldTransform.position;
  p.x=FPMath.Clamp(p.x+x-vaultX,stage.leftBoundary,stage.rightBoundary);
  p.y=FPMath.Max(0,p.y+y-vaultY);
  player.worldTransform.position=p;
  vaultX=x;vaultY=y;
  if(frame==6)vaultSpan=0;
 }
 // T79 / T69. As in Mark and RopeLimit, one body length is 1.8 world units.
 // Cache the starting gear before the award on frame 3. Move only on new
 // simulation frames. Cancelled and blocked travel is never paid out later.
 Fix64 glideDistance;
 void StartDrive(int code){
  bool fly=player.MoveSet.currentCombatStance==CombatStances.Stance2;
  if(code==35){
   Fix64 span=2;
   if(fly)span=FPMath.Min((Fix64)2.4,span+stock*(Fix64).25);
   glideDistance=span*(Fix64)1.8;
  }else if(code==67)glideDistance=fly?(Fix64).36:0;
 }
 void StepDrive(int code,int frame){
  if(code!=35&&code!=67||glideDistance<=0||!player.Physics.IsGrounded())return;
  int duration=code==35?14:4;
  int step=frame-(code==35?2:0);
  if(step<=0||step>duration)return;
  var other=player.opControlsScript;
  if(!other)return;
  var stage=UFE.config.selectedStage;
  var pos=player.worldTransform.position;
  // Stop before the leading wheel would enter a standing guard. Never pull a close opponent backwards.
  Fix64 free=(other.worldTransform.position.x-pos.x)*grabSide-(Fix64)4.5;
  if(free<=0)return;
  // Trapezoidal speed profile on take-off, eased deceleration on release.
  Fix64 increment=code==35?(Fix64)Math.Min(3,Math.Min(step,duration+1-step))/36:
   (Fix64)(duration+1-step)/10;
  pos.x=FPMath.Clamp(pos.x+grabSide*FPMath.Min(free,glideDistance*increment),stage.leftBoundary,stage.rightBoundary);
  player.worldTransform.position=pos;
 }
 public void Tick(MoveInfo m){
  if(active!=m||m.currentFrame<=last)return;
  int f=m.currentFrame;int n=Number(activeCode);last=f;
  MakeLandingRoom(f);
  // Only close the gap on the confirmed B-stance or dash pursuit. Never move the opponent.
  if(slot==6&&((n>=70&&n<=72&&player.MoveSet.currentCombatStance==CombatStances.Stance2)||(n>=76&&n<=78))&&f<5&&player.opControlsScript){
   var here=player.worldTransform.position;
   var gap=(player.opControlsScript.worldTransform.position.x-here.x)*grabSide;
   if(gap>(Fix64)2.78){
    here.x+=grabSide*FPMath.Min((Fix64).62,gap-(Fix64)2.78);
    player.worldTransform.position=here;
   }
  }
  // Carry the first confirmed punch into the shorter right hand. No advance on block.
  if(slot==6&&n==83&&m.hitConfirmOnStrike&&f>=9&&f<15&&player.opControlsScript){
   var here=player.worldTransform.position;
   var free=(player.opControlsScript.worldTransform.position.x-here.x)*grabSide-(Fix64)3.4;
   if(free>0){
    here.x+=grabSide*FPMath.Min((Fix64).34,free);
    player.worldTransform.position=here;
   }
  }
  if(slot==6&&n==62&&f>=3&&f<=8&&player.opControlsScript){
   var here=player.worldTransform.position;
   var gap=(player.opControlsScript.worldTransform.position.x-here.x)*grabSide;
   if(gap>(Fix64)3.1){
    here.x+=grabSide*FPMath.Min((Fix64).68,gap-(Fix64)3.1);
    player.worldTransform.position=here;
   }
  }
  if(slot==4)StepDrive(n,f);
  if(slot==2&&n==76)StepVault(f);
  if(slot==5&&n==76&&m.hits.Length>1&&f>m.hits[1].activeFramesEnds)storedBeat=false;
  if(slot==1&&n==75&&f==5)Gain();
  if(slot==3&&f==m.totalFrames-1&&(n==41||n==61)&&!redirected){
   var disc=Disc();
   if(disc){
    Fix64 x=n==61?player.worldTransform.position.x:Near&&(!Far||FPMath.Abs(near-disc.fpPos.x)<=FPMath.Abs(far-disc.fpPos.x))?near:far;
    disc.movement=new FPVector(x<disc.fpPos.x?-disc.data.speed:disc.data.speed,0,0);
    redirected=true;
   }
  }
  if(slot==0&&n==62&&f==6){near=Mark(1.6);nearUntil=UFE.currentFrame+240;}
  if(slot==0&&n==64&&f==1)nearUntil=0;
  if(slot==1&&n==62&&f==18)Gain();
  if(slot==2&&n==40&&f==1){near=Mark(0);nearUntil=UFE.currentFrame+180;}
  if(slot==2&&n==48&&f==1)nearUntil=0;
  if(slot==3&&(n==40&&f==10||n==48&&f==12||n==62&&f==12||n==65&&f==6||n==64&&f==6||n==75&&f==4)){
   if(n==40||n==62||n==65){near=Mark(n==40?2:0);nearUntil=UFE.currentFrame+300;}
   if(n==48){far=Mark(4);farUntil=UFE.currentFrame+300;}
   if(n==75&&Near)nearUntil=UFE.currentFrame+300;
   if(n==64||n==75){var p=Disc();if(p)UFE.DestroyGameObject(p.gameObject);}
  }
  if(slot==4&&n==35&&f==3)Gain();
  if(f>=m.totalFrames-1){
   if(slot==2&&n==63||slot==4&&n==48||slot==5&&n==48)Gain();
   if(slot==4&&n==48&&f==m.totalFrames-1)heat++;
  }
 }
 public void Strike(MoveInfo m){
  if(m!=active)return;
  int n=Number(activeCode);hits++;
  var other=player.opControlsScript;
  if(activeCode.StartsWith("C")&&!other.harbor){
   // Legacy actors keep their own fall and get-up animations.
   bool cross=activeCode=="C22"||activeCode=="C52"&&slot!=3;
   double landing=activeCode=="C21"&&slot==2||activeCode=="C51"&&slot==3||activeCode=="C52"&&slot!=3?8.24:
    activeCode=="C51"||activeCode=="C52"?4.8:5.84;
   var dest=other.worldTransform.position;
   var stage=UFE.config.selectedStage;
   dest.x=FPMath.Clamp(player.worldTransform.position.x+(Fix64)landing*grabSide*(cross?-1:1),stage.leftBoundary,stage.rightBoundary);
   other.worldTransform.position=dest;
  }
  if(slot==0&&(n==35||n==38||activeCode=="C51")||slot==1&&n==37&&hits==m.hits.Length||
     slot==2&&(n==35||n==53)||slot==4&&n==76||slot==5&&n>=67&&n<=75&&precise)Gain();
 }
 public void ConfirmCounter(FrameLink link){
  if(counterInputFrame!=UFE.currentFrame||counterSource!=player.currentMove||
     counterFollow==null||!link.linkableMoves.Contains(counterFollow))return;
  counterInputFrame=-1;
  var parsed=player.MoveSet.HarborInput(counterFollow,player.currentMove);
  if(parsed==null)return;
  player.storedMove=parsed;
  player.storedMoveTime=(Fix64)UFE.config.executionBufferTime/UFE.config.fps;
 }
 public bool Counter(Hit h,ControlsScript attacker){
  if(earned||attacker.isAssist||attacker.worldTransform.position.x*player.mirror>player.worldTransform.position.x*player.mirror||h.hitConfirmType==HitConfirmType.Throw)return false;
  bool projectile=h.hurtBoxes.Any(v=>v.type==HurtBoxType.projectile);
  // Some legacy projectiles have physical hurt boxes. Match the actual hit
  // object, including the last impact after the projectile spent its charge.
  if(slot==1&&!projectile)
   projectile=attacker.projectiles.Any(p=>p&&ReferenceEquals(p.hit,h));
  bool low=h.hitType==HitType.Sweep||h.hitType==HitType.Low;
  bool ok=slot==0?!projectile&&attacker.Physics.IsGrounded()&&h.hitType==HitType.Mid:
   activeCode=="47"?projectile:!projectile&&(activeCode=="41"?low:!low);
  if(ok){if(slot==1)Gain();else earned=true;}return ok;
 }
}
