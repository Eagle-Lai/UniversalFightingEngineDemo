using System;
using System.Linq;
using System.Collections.Generic;
using UnityEngine;
using UFE3D;
using FPLibrary;
using GameConfig;

// Resource on the fighter prefab. Build an independent UFE graph at roster load.
// The template supplies common UFE controls, physics, gauge rules and throw transitions.
public sealed class AShanCombat : MonoBehaviour {
 // Unity 2022 also applies the quality cap to BakeMesh. Scope it to active fighters.
 static int users;
 static SkinWeights previous;
 bool acquired;
 void OnEnable(){
  if(!Application.isPlaying||acquired)return;
  acquired=true;
  if(users++==0){previous=QualitySettings.skinWeights;QualitySettings.skinWeights=SkinWeights.FourBones;}
 }
 void OnDisable(){
  if(!acquired)return;
  acquired=false;
  if(--users==0&&QualitySettings.skinWeights==SkinWeights.FourBones)QualitySettings.skinWeights=previous;
 }
 public AnimationClip[] clips;
 public TextAsset catalog;
 [Serializable] public class Row {
  public string id,key,name,input,kind,body;
  public int total,first,damage,guard,lo,hi;
  public int[] at;
  public string[] bones,links;
 }
 [Serializable] class Data { public Row[] rows=Array.Empty<Row>(); }
 static string Id(string key)=>Hash128.Compute("Harbor/AShan/"+key).ToString();
 static string Code(string key)=>key.Substring(key.LastIndexOf('_')+1);
 // Copy public UFE configuration data, preserving shared subobjects and cyclic throw links.
 sealed class Graph {
  readonly Dictionary<object,object> copies=new();
  public T Copy<T>(T source)=>(T)Visit(source);
  object Visit(object o){
   if(o==null||o is string||o is UnityEngine.Object||o.GetType().IsValueType)return o;
   if(copies.TryGetValue(o,out var existing))return existing;
   if(o is Array arr){
    var dst=(Array)arr.Clone();copies[o]=dst;
    for(int i=0;i<arr.Length;i++)dst.SetValue(Visit(arr.GetValue(i)),i);
    return dst;
   }
   var t=o.GetType();
   if(t.Namespace!="UFE3D" && !(o is ConfigRecord))return o;
   var result=Activator.CreateInstance(t);copies[o]=result;
   foreach(var field in t.GetFields(System.Reflection.BindingFlags.Public|System.Reflection.BindingFlags.Instance))
    if(!field.IsInitOnly)field.SetValue(result,Visit(field.GetValue(o)));
   if(o is ConfigRecord rec && result is ConfigRecord target){
    target.name=rec.name;target.guid=Id(rec.name);
   }
   return result;
  }
 }
 public static void Register(ModelStore db){
  var actor=db.Records.OfType<UFE3D.CharacterInfo>().Single(c=>c.characterName=="Ellen");
  if(actor.prefabResourcePath=="AShan21")return;
  var template=db.Records.OfType<UFE3D.CharacterInfo>().Single(c=>c.characterName=="LanShan");
  var asset=Resources.Load<AShanCombat>("AShan21");
  if(!asset)throw new InvalidOperationException("Missing AShan21 resource");
  var clips=asset.clips.ToDictionary(c=>Code(c.name));
  var rows=JsonUtility.FromJson<Data>(asset.catalog.text).rows.ToDictionary(r=>r.id);
  if(clips.Count!=197||rows.Keys.Except(clips.Keys).Any())throw new InvalidOperationException("Incomplete AShan library");
  var graph=new Graph();
  var sets=new[]{"A","B"}.Select(s=>graph.Copy(db.MoveSet("_2DFighter/LanShan/"+s))).ToArray();
  var fire=new Graph().Copy(db.MoveSet(actor.moveSetReferences[0].resourcePath).attackMoves.First(m=>m.projectiles.Length>0).projectiles[0]);
  var src=sets.SelectMany(s=>s.attackMoves).Distinct().ToDictionary(m=>Code(m.name));
  var attack=new Graph().Copy(src["A01"].hits[0]);var types=src.Values.SelectMany(m=>m.hits).Where(h=>h.hitConfirmType!=HitConfirmType.Throw&&h.GetDamageOnHit()>0).GroupBy(h=>h.hitType).ToDictionary(g=>g.Key,g=>new Graph().Copy(g.First()));
  
  for(int j=0;j<2;j++){
   var stance=j==0?"A":"B";var set=sets[j];
   set.name="AShan_"+stance;set.guid=Id("set/"+stance);set.ResourcePath="_2DFighter/AShan/"+stance;
   foreach(var field in typeof(BasicMoves).GetFields()){
    if(!(field.GetValue(set.basicMoves) is BasicMoveInfo basic))continue;
    foreach(var anim in basic.animData){
     if(anim==null||!anim.clip)continue;
     var code=Code(anim.clip.name);anim.clip=clips[code];anim.length=(Fix64)anim.clip.length;anim.id=Id("basic/"+stance+"/"+field.Name+"/"+code);
    }
   }
   if(j==1){
    var alt=new Graph().Copy(src["38"]);alt.name="AShan_B38";src.Add("B38",alt);
    set.attackMoves=set.attackMoves.Select(m=>m==src["38"]?alt:m).ToArray();
   }
   for(int i=0;i<3;i++){
    var key=stance+"X"+i;var move=new Graph().Copy(src[i==0?"19":"20"]);
    move.name="AShan_"+key;
    if(i!=0)move.appliedForces=Array.Empty<AppliedForce>();
    src.Add(key,move);set.attackMoves=set.attackMoves.Append(move).ToArray();
   }
  }
  src["62"].meterSettings=graph.Copy(src["79"].meterSettings);
  src["62"].selfConditions.meterRequirements=graph.Copy(src["79"].selfConditions.meterRequirements);
  foreach(var pair in src){
   var id=pair.Key;var m=pair.Value;var r=rows[id];
   m.name="AShan_"+id;m.guid=Id(m.name);m.moveName=r.name;
   var input=id.Length==3&&id[1]=='X'?new[]{"跑","转","闪"}[id[2]-'0']:r.input;
   m.description=input+" "+r.body;
   m.animData.clip=clips[id];m.animData.id=m.id;m.animData.length=(Fix64)clips[id].length;
   m._animationSpeed=1;m.totalFrames=r.total;
   m.startUpFrames=Math.Max(0,r.first-1);m.activeFrames=r.at.Length==0?0:r.at.Last()-r.first+(id=="B38"?4:3);
   m.recoveryFrames=Math.Max(0,m.totalFrames-m.startUpFrames-m.activeFrames);
   m.projectiles=Array.Empty<Projectile>();
   if(id=="41"){
    m.frameLinks[0].activeFramesBegins=r.lo;m.frameLinks[0].activeFramesEnds=r.hi;
    m.frameLinks[0].linkableMoves=r.links.Select(k=>src[k]).ToArray();
   }else{
    m.frameLinks=r.links.Length==0?Array.Empty<FrameLink>():new[]{new FrameLink{
     activeFramesBegins=r.lo,activeFramesEnds=r.hi,linkType=LinkType.HitConfirm,onStrike=true,onBlock=false,onParry=false,
     ignorePlayerConditions=true,linkableMoves=r.links.SelectMany(k=>k=="38"?new[]{src["38"],src["B38"]}:new[]{src[k]}).ToArray()}};
   }
   if(id=="67"||id=="68"||id=="69")m.previousMoves=new[]{src["41"]};
   if(id=="76"||id=="77"||id=="78")m.previousMoves=new[]{src["62"]};
   if(id=="70"||id=="71"||id=="72")m.previousMoves=new[]{src["38"],src["B38"]};
   if(m.stanceChanges.Length!=0)m.stanceChanges[0].castingFrame=r.first;
   if(r.kind=="投"||r.kind=="确认"){
    var h=m.hits[0];h.activeFramesBegin=r.first;h.activeFramesEnds=r.first+2;
    if(r.kind=="投")h.hurtBoxes[0].bodyPart=Enum.Parse<BodyPart>(r.bones[0]);
   }else if(r.kind.StartsWith("弹")){
    var shot=new Graph().Copy(fire);shot.castingFrame=r.first;shot.bodyPart=Enum.Parse<BodyPart>(r.bones[0]);
    shot.speed=id=="35"?10:id=="36"?18:14;shot.castingOffSet=FPVector.zero;
    shot.moveLinkOnHit=shot.moveLinkOnBlock=shot.moveLinkOnParry=null;
    shot.limitMultiCasting=true;shot.onScreenLimit=1;shot.limitOnlyThis=false;
    shot.hitInfo.hitStunType=HitStunType.Frames;shot.hitInfo.hitStunOnBlock=8;shot.hitInfo.hitStunOnHit=16;
    Damage(shot.hitInfo,r.damage);m.projectiles=new[]{shot};m.hits=Array.Empty<Hit>();
   }else if(r.damage>0){
    var hitType=r.kind[0] switch{'上'=>HitType.High,'低'=>HitType.Low,'扫'=>HitType.Sweep,'浮'=>HitType.Launcher,'倒'=>HitType.HighKnockdown,_=>HitType.Mid};
    m.hits=r.at.Select((f,i)=>{
     bool last=i==r.at.Length-1;
     var h=new Graph().Copy(types[last?hitType:HitType.Mid]);
     h.hurtBoxes=new[]{new Graph().Copy(attack.hurtBoxes[0])};
     h.hurtBoxes[0].bodyPart=Enum.Parse<BodyPart>(r.bones[i]);
     // B38 finishes its longer step one tick later against a low stagger.
     h.hurtBoxes[0]._radius=id=="B38"?(Fix64).66:(Fix64).58;
     h.activeFramesBegin=f;h.activeFramesEnds=Math.Min(f+(id=="B38"?3:2),r.total-1);
     h.hitStunType=HitStunType.Frames;
     h.hitStunOnHit=last?Math.Max(16,r.total-f+4):r.at[i+1]-f+6;
     // Keep the last legal cancel into the forward palm inside hit stun.
     if(last&&(id=="A02"||id=="B02"))h.hitStunOnHit=FPMath.Max((Fix64)21,h.hitStunOnHit);
     h.hitStunOnBlock=Math.Max(2,r.total-f+r.guard);
     if(!last||r.links.Length>0&&hitType!=HitType.Launcher)h.pushForce=new FPVector((Fix64).25,0,0);
     // The knee relaunches only an already airborne opponent for 74 > 85.
     if(id=="74"){h.applyDifferentAirForce=true;h.pushForceAir=new FPVector((Fix64).25,12,0);}
     Damage(h,r.damage/r.at.Length+(last?r.damage%r.at.Length:0));
     return h;
    }).ToArray();
   }else m.hits=Array.Empty<Hit>();
   if(m.blockableArea!=null){
    m.blockableArea.activeFramesBegin=Math.Max(0,r.first-2);
    m.blockableArea.activeFramesEnds=r.at.Length>0?r.at.Last()+(id=="B38"?3:2):0;
   }
  }
  foreach(var set in sets)db.Add(set);
  foreach(var m in src.Values)db.Add(m);
  actor.moveSetReferences=sets.Select(s=>new MoveSetEntry{storageType=template.moveSetReferences[0].storageType,resourcePath=s.ResourcePath}).ToArray();
  actor.characterPrefabStorage=template.characterPrefabStorage;actor.prefabResourcePath="AShan21";actor.characterPrefab=null;
  actor.animationType=template.animationType;actor.animationFlow=template.animationFlow;actor.avatar=asset.GetComponent<Animator>().avatar;
  actor.useScaleFlip=template.useScaleFlip;actor.initialScale=template.initialScale;actor.initialRotation=template.initialRotation;
  actor.useAnimationMaps=false;actor.applyRootMotion=false;actor.height=174;actor.normalizeAnimationFrames=template.normalizeAnimationFrames;
  actor._executionTiming=template._executionTiming;actor._blendingTime=template._blendingTime;
  actor.physics=graph.Copy(template.physics);actor.gaugeOptions=graph.Copy(template.gaugeOptions);
 }
 static void Damage(Hit hit,int value){
  foreach(var meter in hit.meterAdjustmentsOnHit)
   if(meter.targetCharacter==TargetCharacter.Opponent&&meter.lifeAdjustmentType==LifeAdjustmentType.Damage)meter.deltaAdjustment=value;
 }
}
