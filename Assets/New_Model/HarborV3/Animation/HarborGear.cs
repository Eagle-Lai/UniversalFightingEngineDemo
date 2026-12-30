using UnityEngine;
using System.Linq;
using System.Collections.Generic;

// Preview-only deformation and cues. No asset or prefab is edited.
public sealed class HarborGear:MonoBehaviour {
 class Skin {
  SkinnedMeshRenderer renderer;
  public Skin(SkinnedMeshRenderer r){renderer=r;}
  public void Set(float[] a,float f){
   int k=Mathf.FloorToInt(f);float w=a==null||k>=a.Length?0:Mathf.Lerp(a[k],a[Mathf.Min(k+1,a.Length-1)],f-k);
   if(renderer.sharedMesh.blendShapeCount>0)renderer.SetBlendShapeWeight(0,100*w);
  }
 }
 Skin red,blue;
 SkinnedMeshRenderer disc;
 Transform lamp,pen,axis,lever,hub;
 readonly LineRenderer[] cells=new LineRenderer[3];
 public bool contactExample;
 public int initialDrops;
 public int Drops{get;private set;}
 GameObject flying;
 Mesh discMesh;
 LineRenderer marker;
 static readonly Dictionary<string,int> Releases=new Dictionary<string,int>{
  {"35",12},{"36",9},{"47",11},{"53",9},{"41",1},{"61",1},{"64",1},{"67",1},{"68",1},{"69",1},{"70",1},{"71",1},{"72",1},{"73",1},{"74",1},{"75",1},{"80",8},{"82",7},{"84",10},{"85",9}
 };
 public void Place(HarborMotionDesk.Row r,float f){
  if(!disc)return;
  bool active=Releases.TryGetValue(r.id,out var release)&&f+1>=release&&!(r.id=="64"&&f>=21);
  bool lost=r.id=="75"&&f>=3;
  disc.enabled=!active&&!lost;
  if(active&&!lost){
   if(!flying){
    flying=new GameObject("Preview • 墨盘");
    discMesh=new Mesh();disc.BakeMesh(discMesh);
    var v=discMesh.vertices;
    for(int i=0;i<v.Length;i++)v[i]=Quaternion.Inverse(axis.rotation)*(disc.transform.TransformPoint(v[i])-axis.position);
    discMesh.vertices=v;discMesh.RecalculateNormals();discMesh.RecalculateBounds();
    flying.AddComponent<MeshFilter>().sharedMesh=discMesh;
    flying.AddComponent<MeshRenderer>().sharedMaterials=disc.sharedMaterials;
   }
   flying.transform.SetPositionAndRotation(axis.position,axis.rotation);
  }
  if(flying)flying.SetActive(active&&!lost);
  bool mark=r.id=="35"||r.id=="67"||r.id=="40"||r.id=="48"||r.id=="62"||r.id=="65"||r.id=="41"||r.id=="72";
  marker.enabled=mark&&(r.id=="35"||r.id=="67"||r.id=="41"||r.id=="72"||r.at.Length>0&&f+1>=r.at[0]);
  if(marker.enabled){
   float direction=Mathf.Sign(transform.forward.z);
   // Fixed world cue during approach. A preview side change reflects the entire stage.
   var p=new Vector3(0,.035f,(r.id=="48"?2.4f:r.id=="62"||r.id=="65"?0:1.2f)*direction);
   marker.SetPosition(0,p);marker.SetPosition(1,p+Vector3.up*.29f);
   marker.SetPosition(2,p+Vector3.up*.24f+Vector3.forward*(.13f*direction));
   marker.SetPosition(3,p+Vector3.up*.17f);
  }
 }

 LineRenderer trace;
 Material ink;
 void Awake(){
  foreach(var sk in GetComponentsInChildren<SkinnedMeshRenderer>()){
   if(sk.name=="C09_disc_L")disc=sk;
   if(sk.name=="C11_red_drum_R_heart")red=new Skin(sk);
   if(sk.name=="C11_blue_drum_L_heart")blue=new Skin(sk);
  }
  foreach(var x in GetComponentsInChildren<Transform>()){
   if(x.name=="J_brake_L")lever=x;
   if(x.name=="J_rotor_L")hub=x;
   if(x.name=="J_lamp")lamp=x;
   if(x.name=="J_disc")axis=x;
   if(x.name=="J_pen")pen=x;
  }
  if(lamp||pen||lever){
   trace=new GameObject("Preview cue").AddComponent<LineRenderer>();trace.transform.SetParent(transform,false);
   trace.useWorldSpace=true;trace.widthMultiplier=.022f;trace.numCapVertices=5;
   ink=new Material(Shader.Find("Sprites/Default"));trace.sharedMaterial=ink;
   if(pen){marker=Instantiate(trace,transform);marker.positionCount=4;marker.enabled=false;}
   ink.color=lever?new Color(.14f,.08f,.035f):lamp?new Color(1,.8f,.15f):new Color(0,.93f,.8f);
   if(lamp){
    for(int i=0;i<3;i++){
     cells[i]=i==0?trace:Instantiate(trace,transform);
     cells[i].transform.SetParent(lamp,false);cells[i].useWorldSpace=false;
     cells[i].widthMultiplier=.023f;cells[i].positionCount=2;
     cells[i].SetPosition(0,new Vector3(-.026f,.03f*(i-1),.035f));
     cells[i].SetPosition(1,new Vector3(.026f,.03f*(i-1),.035f));
    }
   }
   if(lever){
    trace.transform.SetParent(lever,false);trace.useWorldSpace=false;
    trace.widthMultiplier=.009f;trace.positionCount=9;
   }
  }
 }
 // Five rain paths converge on the metal end of the closed umbrella.
 LineRenderer[] drops;
 SkinnedMeshRenderer shaft;
 Mesh shaftMesh;
 Material rainInk;
 void RainTip(HarborMotionDesk.Row r,float f){
  bool on=r.id=="87"&&f>=43&&f<55;
  if(!on){if(drops!=null)foreach(var line in drops)line.enabled=false;return;}
  if(drops==null){
   shaft=GetComponentsInChildren<SkinnedMeshRenderer>().First(x=>x.name.EndsWith("parasol_handle_L"));
   shaftMesh=new Mesh();rainInk=new Material(Shader.Find("Sprites/Default"));
   drops=new LineRenderer[5];
   for(int i=0;i<5;i++){
    var l=drops[i]=new GameObject("Preview Rain "+i).AddComponent<LineRenderer>();l.transform.SetParent(transform,false);
    l.sharedMaterial=rainInk;l.useWorldSpace=true;l.numCapVertices=4;l.positionCount=5;
    l.startColor=new Color(.09f,.67f,1,.4f);l.endColor=new Color(.7f,1,1,1);
   }
  }
  shaft.BakeMesh(shaftMesh);
  var apex=GetComponentsInChildren<Transform>().First(x=>x.name=="J_umbrella").position;
  var tip=shaftMesh.vertices.Select(v=>shaft.transform.TransformPoint(v)).OrderByDescending(x=>(x-apex).sqrMagnitude).First();
  var side=transform.right;var fwd=transform.forward;
  var a=Mathf.SmoothStep(0,1,(f-43)/7);var fade=1-Mathf.Clamp01((f-50)/5);
  for(int i=0;i<5;i++){
   var l=drops[i];l.enabled=true;l.startWidth=.006f*fade;l.endWidth=.032f*fade;
   float theta=i*2*Mathf.PI/5;
   for(int j=0;j<5;j++){
    float t=j*.25f;float v=(1-a*t)*fade;
    l.SetPosition(j,tip+v*((Mathf.Cos(theta)*Vector3.up+Mathf.Sin(theta)*side)*.33f-fwd*.69f));
   }
  }
 }
 public void Apply(HarborMotionDesk.Row r,float f){
  red?.Set(r.red_drum_R,f);blue?.Set(r.blue_drum_L,f);
  if(disc)disc.enabled=r.id!="75"||f<3;
  if(!trace)return;
  trace.enabled=false;
  if(lever){
   trace.enabled=true;
   var end=lever.InverseTransformPoint(hub.position);
   var start=new Vector3(0,-.046f,.028f);
   for(int i=0;i<=8;i++){
    float t=i/8f;
    trace.SetPosition(i,Vector3.Lerp(start,end,t)+new Vector3(0,-.046f,.035f)*(4*t*(1-t)));
   }
  }
  if(lamp){
   RainTip(r,f);int delta=0;
   if(r.id=="62"&&f>=17)delta=1;
   if(contactExample){
    if((r.id=="35"||r.id=="41"||r.id=="47")&&f>=r.at[0]-1)delta=1;
    if(r.id=="37"&&r.at.Length!=0&&f>=r.at.Last()-1)delta=1;
    if(r.id=="75")delta=2;
    else if(r.id.Length==2&&int.TryParse(r.id,out var code)&&code>=67&&code<=74)delta=1;
   }
   if((r.id=="61"||r.id=="52")&&r.at.Length>0&&f>=r.at[0]-1)delta=-1;
   Drops=Mathf.Clamp(initialDrops+delta,0,3);
   for(int i=0;i<3;i++)cells[i].enabled=i<Drops;
  }
  if(pen&&r.id=="87"&&f>=7&&f<46){
   var pts=new[]{new Vector3(0,1.08f,.85f),new Vector3(0,1.54f,1.08f),new Vector3(0,1.87f,.62f)};
   trace.enabled=true;trace.positionCount=f<14?2:f<25?3:4;
   for(int i=0;i<trace.positionCount;i++)trace.SetPosition(i,i==trace.positionCount-1&&f<42?pen.position:transform.TransformPoint(pts[i%3]));
  }
 }
 public void ResetGear(){if(drops!=null)foreach(var l in drops)l.enabled=false;if(flying)flying.SetActive(false);if(marker)marker.enabled=false;if(disc)disc.enabled=true;if(trace)trace.enabled=false;red?.Set(null,0);blue?.Set(null,0);}
 void OnDestroy(){if(shaftMesh)Destroy(shaftMesh);if(rainInk)Destroy(rainInk);if(ink)Destroy(ink);if(flying)Destroy(flying);if(discMesh)Destroy(discMesh);}
}
