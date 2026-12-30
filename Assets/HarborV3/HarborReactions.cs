using System;
using UnityEngine;
using UFE3D;
using FPLibrary;
using System.Linq;
using System.Collections.Generic;
public sealed class HarborReactions:MonoBehaviour {
 public AnimationClip[] victims;
 [Serializable] public class Correction {
  public AnimationClip clip;
  public Quaternion[] rotations;
  public float[] red,blue;
 }
 public Correction[] samples;
 public Transform[] limbs;
 public SkinnedMeshRenderer red,blue;
 readonly Dictionary<AnimationClip,Correction> corrections=new();
 readonly List<AnimatorClipInfo> clips=new();
 Animator animator;
 void Awake(){
  animator=GetComponent<Animator>();
  if(samples!=null)foreach(var s in samples)corrections[s.clip]=s;
 }
 public MoveInfo Reaction(string code){
  var clip=victims.FirstOrDefault(x=>x.name.EndsWith("_"+code,StringComparison.Ordinal));
  if(!clip)return null;
  return new MoveInfo{guid=Hash128.Compute("receive/"+clip.name).ToString(),name=clip.name,moveName="受投",totalFrames=Mathf.RoundToInt(clip.length*60),
   animData=new SerializedAnimationData{clip=clip,id=clip.name,length=(Fix64)clip.length},
   armorOptions=new ArmorOptions(),moveClassification=new MoveClassification(),wrapMode=WrapMode.ClampForever};
 }
 void LateUpdate(){
  if(corrections.Count==0||!animator||!animator.runtimeAnimatorController)return;
  animator.GetCurrentAnimatorClipInfo(0,clips);
  if(clips.Count==0)return;
  var playing=clips[0].clip;
  if(!corrections.TryGetValue(playing,out var sample)){
   // UFE clones imported clips when attaching them to Mecanim.
   string key=playing.name;
   while(key.EndsWith("(Clone)",StringComparison.Ordinal))key=key.Substring(0,key.Length-7);
   foreach(var item in samples)if(item.clip&&item.clip.name==key){sample=item;break;}
   corrections[playing]=sample;
  }
  if(sample==null)return;
  var state=animator.GetCurrentAnimatorStateInfo(0);
  float p=state.loop?Mathf.Repeat(state.normalizedTime,1):Mathf.Clamp01(state.normalizedTime);
  float f=p*(sample.rotations.Length/4-1);
  int a=(int)f,b=Mathf.Min(a+1,sample.rotations.Length/4-1);
  for(int k=0;k<4;k++)limbs[k].localRotation=Quaternion.Slerp(sample.rotations[a*4+k],sample.rotations[b*4+k],f-a);
  float Weight(float[] curve)=>curve==null||curve.Length==0?0:100*Mathf.Lerp(curve[Math.Min(curve.Length-1,a/2)],curve[Math.Min(curve.Length-1,a/2+1)],f/2-a/2);
  if(red)red.SetBlendShapeWeight(0,Weight(sample.red));
  if(blue)blue.SetBlendShapeWeight(0,Weight(sample.blue));
 }
}
