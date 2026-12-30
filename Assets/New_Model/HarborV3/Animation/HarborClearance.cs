using UnityEngine;
using System.Linq;
using System.Collections.Generic;
// Preview-only swing about the shoulder. Work in world space to preserve rigid accessories.
public sealed class HarborClearance : MonoBehaviour {
 Transform chest,spine,pelvis;
 Transform[] arms,elbows,items,levers;
 bool wheel;
 // Work with actual skinned gear vertices at the extremities. Keep the arm rigid.
 readonly List<Vector3> cloud=new List<Vector3>();
 Mesh baked;
 SkinnedMeshRenderer[] shells;
 void OnDestroy(){if(baked)Destroy(baked);}
 void Edge(Transform arm,SkinnedMeshRenderer shell,Vector3 outward,Vector3 top,Vector3 bottom,Vector3 axis,Vector3 across){
  if(!shell)return;
  shell.BakeMesh(baked);baked.GetVertices(cloud);var m=shell.localToWorldMatrix;
  var origin=arm.position;
  for(int j=0;j<cloud.Count;j++)cloud[j]=m.MultiplyPoint3x4(cloud[j])-origin;
  var rot=Quaternion.identity;
  float span=(top-bottom).magnitude;
  for(int pass=0;pass<5;pass++){
   float worst=0;Vector3 delta=Vector3.zero,v=Vector3.zero;
   for(int j=0;j<cloud.Count;j+=3){
    var x=rot*cloud[j];var r=origin+x-bottom;
    float h=Mathf.Clamp(Vector3.Dot(r,axis),0,span);
    var d=r-axis*h;
    var u=d-across*(Vector3.Dot(d,across)*.29f);
    float amount=(wheel?.163f:.134f)-u.magnitude;
    if(amount>worst){worst=amount;delta=u;v=x;}
   }
   if(worst<.001f)break;
   var move=(delta+outward*.044f).normalized*worst;
   rot=Quaternion.RotateTowards(Quaternion.identity,Quaternion.FromToRotation(v,v+move)*rot,18);
  }
  arm.rotation=rot*arm.rotation;
 }
 void Awake(){
  var bones=GetComponentsInChildren<Transform>().GroupBy(x=>x.name).ToDictionary(x=>x.Key,x=>x.First());
  Transform J(string n)=>bones["J_"+n];
  wheel=bones.ContainsKey("J_rotor_L");
  chest=J("chest");spine=J("spine");pelvis=J("pelvis");
  arms=new[]{J("shoulder_L"),J("shoulder_R")};elbows=new[]{J("elbow_L"),J("elbow_R")};
  items=wheel?new[]{J("rotor_L"),J("rotor_R")}:new[]{J("blue_drum_L"),J("red_drum_R")};
  baked=new Mesh();
  var skins=GetComponentsInChildren<SkinnedMeshRenderer>();
  shells=new[]{skins.First(x=>x.name.EndsWith(wheel?"_brake_L":"_blue_drum_L")&&!x.name.Contains("heel")),wheel?null:skins.First(x=>x.name.EndsWith("_red_drum_R"))};
  levers=wheel?new[]{J("brake_L"),J("rotor_R")}:items;
 }
 public void Solve(string key,float frame){
  Vector3 top=chest.position,bottom=spine.position,axis=(top-bottom).normalized;
  Vector3 across=Vector3.ProjectOnPlane(arms[0].position-arms[1].position,axis).normalized;
  top+=axis*(wheel?.08f:.06f);bottom=Vector3.Lerp(bottom,pelvis.position,.43f);
  float span=Vector3.Distance(top,bottom);
  for(int i=0;i<2;i++){
   Vector3 start=arms[i].position,side=across*(i==0?1:-1);
   Vector3 item=items[i].position-start, extra=levers[i].position-start;
   Quaternion swing=Quaternion.identity;
   for(int k=0;k<9;k++){
    Vector3 p=start+swing*item, e=start+swing*extra;
    float Pen(Vector3 x,float rad,out Vector3 push){
     float t=Mathf.Clamp(Vector3.Dot(x-bottom,axis),0,span);
     Vector3 d=x-(bottom+t*axis);
     float east=Vector3.Dot(d,across);
     d-=across*.33f*east;
     float depth=(wheel?.17f:.125f)+rad-d.magnitude;
     push=(d+side*.065f).normalized;
     return depth;
    }
    float a=Pen(p,wheel?.13f:.135f,out var n);float b=Pen(e,.118f,out var m);
    if(b>a){p=e;n=m;a=b;}
    if(a<.0002f)break;
    Vector3 v=p-start;
    if(v.sqrMagnitude<1e-6f)break;
    var q=Quaternion.FromToRotation(v,v+n*Mathf.Min(.055f,a*.88f));
    swing=Quaternion.RotateTowards(Quaternion.identity,q*swing,42);
   }
   if(wheel&&swing!=Quaternion.identity){
    // Keep the carried wheel off the deck in prone and falling positions.
    for(int step=0;step<4;step++){
     var e=start+swing*item;
     float deficit=Mathf.Min(.17f,items[i].position.y+.022f)-e.y;
     if(deficit<.0001f)break;
     swing=Quaternion.FromToRotation(e-start,e-start+Vector3.up*deficit)*swing;
    }
   }
   arms[i].rotation=swing*arms[i].rotation;
   if(shells[i]&&Vector3.Distance(levers[i].position,bottom+axis*Mathf.Clamp(Vector3.Dot(levers[i].position-bottom,axis),0,span))<.49f)
    Edge(arms[i],shells[i],side,top,bottom,axis,across);
  }

  // Actor-space offsets found from the sweep against the jacket. Ease into and out of contact.
  void Adjust(int i,float a,float b,float deg,Vector3 axis){
   var f=frame+1;
   float w=Mathf.SmoothStep(0,1,1-Mathf.Max(a-f,f-b)/3f);
   if(w==0)return;
   var joint=wheel?arms[i]:elbows[i];
   joint.rotation=Quaternion.AngleAxis(w*deg,transform.TransformDirection(axis))*joint.rotation;
  }
  if(key=="11_ShuangPai_77") Adjust(1,6f,8.5f,6f,new Vector3(-1,1,-1));
  if(key=="11_ShuangPai_A04") Adjust(1,5.5f,7f,6f,new Vector3(0,1,0));
  if(key=="11_ShuangPai_A11") Adjust(0,6.5f,10f,15f,new Vector3(0,0,1));
  if(key=="11_ShuangPai_B05") Adjust(1,14f,18.5f,6f,new Vector3(0,1,-1));
  if(key=="11_ShuangPai_B17") Adjust(1,15f,15.5f,3f,new Vector3(0,1,0));
  if(key=="11_ShuangPai_27") Adjust(1,12f,12f,3f,new Vector3(-1,0,-1));
  if(key=="11_ShuangPai_28") Adjust(1,18.5f,19f,3f,new Vector3(0,1,-1));
  if(key=="11_ShuangPai_43") Adjust(1,21f,21f,3f,new Vector3(-1,1,0));
  if(key=="11_ShuangPai_47") Adjust(1,23.5f,24f,3f,new Vector3(-1,1,-1));
  if(key=="11_ShuangPai_63") Adjust(1,2.5f,3f,3f,new Vector3(-1,0,-1));
  if(key=="11_ShuangPai_64") Adjust(0,3f,5.5f,9f,new Vector3(1,1,1));
  if(key=="11_ShuangPai_84") Adjust(0,7.5f,9.5f,12f,new Vector3(0,0,1));
  if(key=="11_ShuangPai_88") Adjust(1,54f,57.5f,6f,new Vector3(0,1,-1));
  if(key=="11_ShuangPai_C51") Adjust(0,32f,33f,6f,new Vector3(-1,0,1));
  if(key=="11_ShuangPai_AS09") Adjust(0,54f,54.5f,3f,new Vector3(-1,0,1));
  if(key=="11_ShuangPai_S14") Adjust(0,1f,1.5f,6f,new Vector3(-1,0,0));
  if(key=="11_ShuangPai_S14") Adjust(0,35.5f,36f,3f,new Vector3(-1,0,0));
  if(key=="11_ShuangPai_S14") Adjust(1,37f,38f,3f,new Vector3(-1,-1,-1));
  if(key=="11_ShuangPai_S19") Adjust(0,7.5f,10f,6f,new Vector3(-1,0,0));
  if(key=="10_ChiLun_A14") Adjust(1,11.5f,11.5f,3f,new Vector3(-1,-1,0));
  if(key=="10_ChiLun_A15") Adjust(0,14.5f,14.5f,3f,new Vector3(-1,0,1));
  if(key=="10_ChiLun_80") Adjust(0,17.5f,17.5f,3f,new Vector3(-1,0,-1));
 }
}
