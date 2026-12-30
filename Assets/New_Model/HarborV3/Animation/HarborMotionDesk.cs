using System;
using System.Linq;
using System.IO;
using System.Collections;
using System.Collections.Generic;
using UnityEngine;
public class HarborMotionDesk : MonoBehaviour {
 [Serializable] public class Row { public string unit,id,name,key,body,kind,landing,window,follow,input,stance; public int total,start; public int[] at; public AnimationClip clip; public GameObject model;
  public float[] red_drum_R,blue_drum_L;
  public string Group=>id.StartsWith("V")?"受投":id.StartsWith("C")?"投技确认":id.StartsWith("E")?"拆投":
   id.StartsWith("AS")?"A 基础":id.StartsWith("BS")?"B 基础":id.StartsWith("S")?"公共基础":
   id.StartsWith("A")?"A 普通技":id.StartsWith("B")?"B 普通技":kind.StartsWith("投")?"投技":
   int.Parse(id)>=87?"终结技":int.Parse(id)<35?"共通普通技":int.Parse(id)<61?"特殊技":"派生技";
  public string Label=>id+"  "+name.Replace(".","·");
  public int Hash=>Animator.StringToHash("Base Layer."+Group+"."+Label);
 }
 [Serializable] public class ListData { public Row[] rows; }
 [Serializable] public class Route {public string title,unit;public string[] ids;public int[] cut;}
 [Serializable] public class Routes {public Route[] routes;}
 public Route[] routes;
 public Row[] rows;
 public Camera eye;
 public int current;
 public float frame,rate=.5f,yaw=75;
 public bool manual,reverse,paired=true;
 bool guides;
 readonly string[] probeNames={"palm_L","palm_R","elbow_L","elbow_R","knee_L","knee_R","toe_L","toe_R","disc","pen","umbrella","anchor","hook_R","rotor_L","rotor_R","blue_drum_L","red_drum_R"};
 void Guide(float scale){
  var old=GUI.color;
  var p=eye.WorldToScreenPoint(Vector3.zero);
  float y=(Screen.height-p.y)/scale;
  GUI.color=new Color(.18f,.35f,.44f,.67f);
  GUI.DrawTexture(new Rect(0,y,Screen.width/scale,1),Texture2D.whiteTexture);
  for(int i=-4;i<=7;i++){
   var a=eye.WorldToScreenPoint(new Vector3(0,0,(offset+.6f*i)*(reverse?-1:1)));
   GUI.DrawTexture(new Rect(a.x/scale,(Screen.height-a.y)/scale,2,7),Texture2D.whiteTexture);
  }
  foreach(var b in Model.GetComponentsInChildren<Transform>()){
   if(!b.name.StartsWith("J_")||!probeNames.Contains(b.name.Substring(2)))continue;
   var a=eye.WorldToScreenPoint(b.position);
   GUI.color=row.at.Contains(Mathf.FloorToInt(frame)+1)?new Color(1,.42f,.12f):new Color(.05f,.72f,.8f);
   GUI.DrawTexture(new Rect(a.x/scale-3,(Screen.height-a.y)/scale-3,6,6),Texture2D.whiteTexture);
  }
  GUI.color=old;
 }
 public bool storyboard;
 bool staging;
 string Shot=>row.unit.Substring(0,2)+row.id;
 bool Stageable()=>row.id=="87"||new[]{"0735","0768","0853","0873","0935","0967","1035","1067","1135","1168"}.Contains(Shot);
 // TingYu guards with an open canopy extending past the hands.
 float DriveGuardSpace()=>other.action.unit.StartsWith("07")?1.54f:1.125f;
 void Partner(float f,float sign){
  float t=f+1;
  int last=Array.FindLastIndex(row.at,k=>k<=t);
  float elapsed=last<0?0:t-row.at[last];
  float space=.99f,height=0;
  float Arc(float a,float b,float y){float x=Mathf.Clamp01((t-a)/(b-a));return 4*x*(1-x)*y;}
  string id=last<0?"AS00":"S07";
  switch(Shot){
   case "0687":space=1.24f-.18f*Mathf.SmoothStep(0,1,t/8);height=Arc(21,39,.62f);break;
   case "0735":space=1.29f;id="A01";elapsed=Mathf.Min(f,10);break;
   case "0768":space=1.40f;height=Arc(4,34,.75f);break;
   case "0787":space=1.50f;height=Arc(32,56,.49f);break;
   case "0853":space=1.37f;break;
   case "0873":space=.98f;break;
   case "0887":height=Arc(6,49,.65f);space=1.04f;break;
   case "0935":space=2.14f;id="S00";break;
   case "0967":space=2.09f;height=Arc(6,26,.42f);break;
   case "0987":space=1.08f;height=Arc(26,46,.44f);break;
   case "1035":space=DriveGuardSpace()+.51f;id="S00";break;
   case "1067":space=DriveGuardSpace();id="A01";elapsed=Mathf.Min(f+2,12);break;
   case "1087":space=.94f;break;
   case "1135":space=1.06f;id="S02";break;
   case "1168":space=1.03f;id=last<0?"AS00":"S11";break;
   case "1187":space=1.05f;break;
  }
  if(height>.02f)id="S17";
  if(row.id=="87"&&last>=0){
   space+=.085f*Arc(row.at[last]-1,row.at[last]+6,1);
   if(last==row.at.Length-1&&height<.02f)id="S13";
  }
  if(row.id=="87"&&last==row.at.Length-1)space+=.72f*Mathf.SmoothStep(0,1,elapsed/12);
  if(other.action.id!=id)other.action=rows.First(r=>r.unit==other.go.name&&r.id==id);
  other.Sample(Mathf.Min(elapsed+(last>=0&&id.StartsWith("S")&&id!="S00"?2:0),other.action.total-1));
  other.go.transform.SetPositionAndRotation(new Vector3(0,height,(space+offset)*sign),Quaternion.Euler(0,reverse?0:180,0));
 }
 public GameObject[] cast;
 public int opponent=-1;
 int rain;
 bool simulateContact;
 bool group;
 GameObject twin;
 public GameObject Mate=>other?.go;
 public void Lineup(){
  eye.transform.position=new Vector3(0,1.85f,12);eye.transform.LookAt(Vector3.up*1.05f);
  eye.orthographicSize=Mathf.Max(2,8.3f/eye.aspect);
 }
 class Actor {
  public GameObject go;
  Animator animator;
  public Row action;
  public HarborGear gear;
  public Transform pelvis;
  public HarborClearance clearance;
  public Actor(Row r,GameObject instance){
   action=r;go=instance;go.SetActive(true);
   animator=go.GetComponent<Animator>();animator.cullingMode=AnimatorCullingMode.AlwaysAnimate;
   animator.speed=0;animator.Rebind();
   gear=go.GetComponent<HarborGear>()??go.AddComponent<HarborGear>();
   if(r.unit.StartsWith("10")||r.unit.StartsWith("11"))clearance=go.GetComponent<HarborClearance>()??go.AddComponent<HarborClearance>();
   pelvis=go.GetComponentsInChildren<Transform>().First(x=>x.name=="J_pelvis");
  }
  public void Sample(float f){
   animator.Play(action.Hash,0,Mathf.Clamp01(f/action.total));animator.Update(0);
   if(clearance&&action.key!="11_ShuangPai_41")clearance.Solve(action.key,f);
   gear.Apply(action,f);
  }
  public void Close(){if(go){gear.ResetGear();go.SetActive(false);}}
 }
 Actor main,other;
 Row row=>rows[current];
 public GameObject Model=>main.go;
 // Rebind records the current values for channels omitted by a clip.
 // Restore the original skeleton first, including the chart and finger joints.
 readonly Dictionary<GameObject,Joint[]> restPose = new Dictionary<GameObject,Joint[]>();
 void Start(){
  foreach(var o in cast){
   restPose[o]=o.GetComponentsInChildren<Transform>(true)
    .Where(t=>t.name.StartsWith("J_")).Select(t=>new Joint(t,t)).ToArray();
   o.SetActive(false);
  }
  Choose(Array.FindIndex(rows,x=>x.id=="AS00"));
 }
 Actor OpenActor(Row action,GameObject model){
  foreach(var j in restPose[model]){
   j.joint.localPosition=j.p;
   j.joint.localRotation=j.q;
  }
  return new Actor(action,model);
 }
 void LateUpdate(){if(main!=null&&!group)Show(frame);}
 void All(){
  chainStart=-1;chainPhase=0;route=-1;group=true;manual=true;main?.Close();other?.Close();other=null;
  for(int j=0;j<cast.Length;j++){
   var o=cast[j];o.SetActive(true);
   var act=OpenActor(rows.First(x=>x.unit==o.name&&x.id=="AS00"),o);act.Sample(0);
   o.transform.SetPositionAndRotation(new Vector3((j-2.5f)*2.65f,0,0),Quaternion.Euler(0,12,0));
  }
  Lineup();
 }
 int route=-1,link;
 float offset,entryY,blend;
 struct Joint {
  public Transform joint; public Quaternion q; public Vector3 p;
  public Joint(Transform old,Transform next){joint=next;q=old.localRotation;p=old.localPosition;}
 }
 Joint[] sourcePose;
 void Awake(){
  var extra=new List<Route>(routes);
  foreach(string u in rows.Select(x=>x.unit).Distinct()){
   string[] parts=new Dictionary<string,string>{
    {"06","51 8 C51"},{"07","35 5 68"},{"08","53 9 73"},
    {"09","35 15 67"},{"10","35 9 67"},{"11","35 18 68"}
   }[u.Substring(0,2)].Split(' ');
   extra.Add(new Route{title="分镜 "+parts[0]+"→"+parts[2],unit=u,ids=new[]{parts[0],parts[2]},cut=new[]{int.Parse(parts[1])}});
   if(u.StartsWith("09"))extra.Add(new Route{title="盘后接近",unit=u,ids=new[]{"41","72"},cut=new[]{11}});
  }
  routes=extra.ToArray();
 }
 string filter="";
 int chainStart=-1,chainPhase;
 float chainZ; bool faceBack;
 public void Chain(int index,bool tech){
  if(rows[index].kind?.StartsWith("投")!=true)throw new ArgumentException();
  paired=true;Choose(index);chainStart=index;chainPhase=tech?-1:1;manual=false;
 }
 public void Advance(float step){
  float next=frame+step;
  var grab=rows[chainStart];bool tech=chainPhase<0;
  float end=Mathf.Abs(chainPhase)==1?grab.at[0]:chainPhase==3?other.action.total:row.total;
  if(next<end){Show(next);return;}
  Show(end-1);float rest=next-end;
  if(Mathf.Abs(chainPhase)==1){
   chainPhase=tech?-2:2;
   Select(Array.FindIndex(rows,x=>x.unit==grab.unit&&x.id==(tech?"E":"C")+grab.id));
  }else if(chainPhase==2){
   var victim=other.go;
   chainZ=other.pelvis.position.z*(reverse?-1:1);faceBack=chainZ<0;
   bool prone=Vector3.Dot(other.pelvis.forward,Vector3.up)<0;
   other.Close();other=OpenActor(rows.Single(x=>x.unit==victim.name&&x.id==(prone?"S23":"S22")),victim);
   main.Close();main=OpenActor(rows.Single(x=>x.unit==grab.unit&&x.id=="AS00"),cast.Single(x=>x.name==grab.unit));
   chainPhase=3;
  }else{chainPhase=tech?-1:1;Select(chainStart);}
  Show(Mathf.Min(1,rest));
 }
 public void Choose(int i){chainStart=-1;chainPhase=0;route=-1;offset=0;sourcePose=null;Select(i);}
 void Select(int i){
  main?.Close();other?.Close();other=null;
  if(group)foreach(var o in cast)o.SetActive(false);
  group=false;current=(i+rows.Length)%rows.Length;frame=0;
  var hero=cast.First(x=>x.name==row.unit);
  main=OpenActor(row,hero);
  staging=paired&&storyboard&&Stageable();
  if(staging){
   int slot=opponent>=0?opponent:(Array.IndexOf(cast,hero)+3)%6;
   if(cast[slot]==hero)slot=(slot+1)%6;
   var partner=cast[slot];other=OpenActor(rows.First(x=>x.unit==partner.name&&x.id=="AS00"),partner);
  }
  else if(paired && (row.id.StartsWith("E")||row.id.StartsWith("C")||row.kind?.StartsWith("投")==true)){
   string id="V"+row.unit.Substring(0,2)+(row.id.StartsWith("C")?row.id:"C"+row.id);
   int n=opponent<0?new[]{3,4,5,0,1,2}[int.Parse(row.unit.Substring(0,2))-6]:opponent;
   if(row.id.StartsWith("E"))id=row.id;
   var victim=cast[n];var v=rows.Single(r=>r.id==id&&r.unit==victim.name);
   if(victim==hero){
    if(twin&&twin.name!=hero.name){Destroy(twin);twin=null;}
    if(!twin){twin=Instantiate(row.model);foreach(var sk in twin.GetComponentsInChildren<SkinnedMeshRenderer>().Where(x=>x.name.EndsWith("_heart")))sk.sharedMesh=hero.GetComponentsInChildren<SkinnedMeshRenderer>().Single(x=>x.name==sk.name).sharedMesh;twin.name=hero.name;var ta=twin.GetComponent<Animator>()??twin.AddComponent<Animator>();var ha=hero.GetComponent<Animator>();ta.avatar=ha.avatar;ta.runtimeAnimatorController=ha.runtimeAnimatorController;ta.applyRootMotion=false;}
    victim=twin;
   }
   other=OpenActor(v,victim);
  }
  Show(0);
 }
 public void Show(float f){
  if(group)return;frame=f;
  if(chainPhase==3){
   float dir=reverse?-1:1;
   main.Sample(f);other.Sample(f);
   main.go.transform.SetPositionAndRotation(Vector3.zero,Quaternion.Euler(0,reverse^faceBack?180:0,0));
   other.go.transform.SetPositionAndRotation(new Vector3(0,0,chainZ*dir),Quaternion.Euler(0,reverse^faceBack?0:180,0));
   var mid=new Vector3(0,1.07f,chainZ*dir*.5f);
   eye.transform.position=mid+Quaternion.Euler(0,yaw,0)*new Vector3(0,.6f,5);
   eye.transform.LookAt(mid);eye.orthographicSize=2.04f;return;
  }
  float sign=reverse?-1:1;
  main.go.transform.rotation=Quaternion.Euler(0,reverse?180:0,0);
  main.gear.initialDrops=rain;main.gear.contactExample=simulateContact||route>=0||staging;
  main.Sample(f);
  float p=Mathf.Clamp01(f/row.total),dz=0,up=0;
  bool air=(row.input??"").StartsWith("跳")||(row.input??"").StartsWith("空")||row.unit.StartsWith("08")&&new[]{"67","68","69","70","71","72","73","74","75","76","77","78"}.Contains(row.id);
  bool lift=row.unit.StartsWith("08")&&new[]{"35","45","61","87","88"}.Contains(row.id);
  if(air)up=.42f+.49f*Mathf.Sin(p*Mathf.PI);
  if(lift)up=.91f*Mathf.Sin(Mathf.PI*Mathf.Clamp01((f-row.at[0]+1)/(row.at.Last()+12f)));
  if(row.id.Length==4&&row.id[1]=='S'){
   int m=int.Parse(row.id.Substring(2));
   if(m>=7&&m<=9){up=3.6f*p*(1-p);dz=m==8?p*.9f:m==9?-p*.72f:0;}
   if(m>=10){up=.82f*(1-p*p);dz=m==11?.48f*p:0;}
   if(m==2||m==3)dz=(m==2?1:-1)*.69f*(p-.5f);
  }
  if(row.id=="19"||row.id=="20")dz=(row.id=="19"?.6f:-.3f)*Mathf.SmoothStep(0,1,Mathf.Min(1,p*1.55f));
  if(row.unit.StartsWith("10")&&row.id=="35"){
   // Use StepDrive's fourteen weighted steps. In paired storyboards, stop
   // at the following 67 setup so the resting partner keeps its position.
   float travel=0;
   for(int step=1;step<=14;step++)
    travel+=Mathf.Min(3,Mathf.Min(step,15-step))*Mathf.Clamp01(f-step)/36f;
   dz=staging?Mathf.Min(.51f,1.2f*travel):1.2f*travel;
  }
  if(row.unit.StartsWith("09")&&row.id=="72")dz=.71f*Mathf.SmoothStep(0,1,Mathf.Min(1,f/6));
  if(row.unit.StartsWith("09")&&row.id=="69")dz=-.38f*Mathf.SmoothStep(0,1,Mathf.Min(1,f/8));
  if(row.unit.StartsWith("08")&&row.id=="73")dz=-.88f*Mathf.SmoothStep(0,1,Mathf.Clamp01((f-4)/15));
  if(row.unit.StartsWith("08")&&row.id=="53"){dz=.78f*p;up=.55f+.46f*Mathf.Pow(2*p-1,2);}
  if(row.unit.StartsWith("08")&&row.id=="66")up=.91f*(1-p);
  if(sourcePose!=null&&f<blend){
   float w=Mathf.SmoothStep(0,1,f/blend);
   foreach(var j in sourcePose){
    j.joint.localPosition=Vector3.Lerp(j.p,j.joint.localPosition,w);
    j.joint.localRotation=Quaternion.Slerp(j.q,j.joint.localRotation,w);
   }
   up=Mathf.Lerp(entryY,up,w);
  }
  main.go.transform.position=new Vector3(0,up,(offset+dz)*sign);
  if(row.unit.StartsWith("09")&&(row.id=="69"||row.id=="72")){
   var disc=main.go.GetComponentsInChildren<Transform>().First(x=>x.name=="J_disc");disc.position-=Vector3.forward*dz*sign;
  }

  main.gear.Place(row,f);
  if(staging)Partner(f,sign);
  else if(other!=null){
   bool confirm=row.id.StartsWith("C"),tech=row.id.StartsWith("E");
   other.Sample(confirm||tech?f:0);
   int a=int.Parse(row.unit.Substring(0,2))-6,b=int.Parse(other.go.name.Substring(0,2))-6;
   float space=.86f+new[]{.04f,-.045f,-.03f,.01f,.015f,-.045f}[b]+new[]{.035f,-.025f,-.06f,-.035f,-.02f,-.06f}[a];
   if((a==3&&row.id.EndsWith("22"))||(a==1&&row.id.EndsWith("51")))space-=b==3?.065f:.037f;
   if(confirm)space=Mathf.Lerp(space,.86f,Mathf.SmoothStep(0,1,f/9));
   if(tech)space+=.52f*Mathf.SmoothStep(0,1,p);
   other.go.transform.SetPositionAndRotation(Vector3.forward*(space+offset)*sign,Quaternion.Euler(0,reverse?0:180,0));
   if(!tech)Reach(f,confirm);
  }
  float d=row.unit.StartsWith("09")&&!row.id.StartsWith("V")?1.1f:.4f;
  bool wide=other!=null||row.id.StartsWith("V");
  if(wide)d=row.landing?.Contains("换边")==true?-.43f:.63f;
  if(row.unit.StartsWith("09")&&new[]{"68","36","41","61","70","71","73","74","84","85"}.Contains(row.id))d=1.82f;
  Vector3 aim=new Vector3(0,wide?1.45f:1.12f+up*.52f,(d+offset)*sign);
  if(wide){
   var center=(other==null?main:other).pelvis.position;
   aim.z=other==null?center.z:Mathf.Lerp(main.pelvis.position.z,center.z,.52f);
   aim.y=Mathf.Max(1.18f,center.y*.65f+.37f);
  }
  eye.transform.position=aim+Quaternion.Euler(0,yaw,0)*new Vector3(0,.6f,5);
  eye.transform.LookAt(aim);eye.orthographicSize=staging?1.77f:wide?2.04f:d>1.6f?2.25f:1.52f+up*.56f;
 }
 // Solve a two-bone reach after sampling both actors. Keep the bend plane and
 // the hand orientation. Fade the correction as the victim leaves the hands.
 Mesh contactMesh;
 readonly List<Vector3> contactPoints=new List<Vector3>();
 void Reach(float f,bool confirm){
  float w=confirm?Mathf.Clamp01(1-f/5):Mathf.Clamp01(1-Mathf.Max(0,Mathf.Abs(f-row.at[0]) -1)/3);
  if(w<=0)return;
  if(!contactMesh)contactMesh=new Mesh();
  var all=main.go.GetComponentsInChildren<Transform>();
  Transform bone(string n)=>all.First(x=>x.name=="J_"+n);
  var left=bone("palm_L");var right=bone("palm_R");
  var lp=left.position;var rp=right.position;var l=lp;var r=rp;float dl=999,dr=999;
  foreach(var sk in other.go.GetComponentsInChildren<SkinnedMeshRenderer>()){
   string n=sk.name;
   if(!(n.Contains("jacket")||n.EndsWith("belt")||n.Contains("tunic")||n.Contains("coat")||n.Contains("bib")||n.Contains("vest")||n.Contains("suit")))continue;
   sk.BakeMesh(contactMesh);contactMesh.GetVertices(contactPoints);
   var mat=sk.localToWorldMatrix;
   foreach(var q in contactPoints){
    var p=mat.MultiplyPoint3x4(q);float a=(p-lp).sqrMagnitude,b=(p-rp).sqrMagnitude;
    if(a<dl){dl=a;l=p;}if(b<dr){dr=b;r=p;}
   }
  }
  bool useL=dl<dr&&!row.unit.StartsWith("07");
  var palm=useL?left:right;string s=useL?"_L":"_R";
  var change=(useL?l:r)-palm.position;
  if(change.magnitude<.024f)return;
  var shoulder=bone("shoulder"+s);var elbow=bone("elbow"+s);var wrist=bone("wrist"+s);
  Vector3 start=shoulder.position,a0=elbow.position-start,a1=wrist.position-elbow.position;
  var goal=wrist.position+Vector3.ClampMagnitude(change,.20f)*Mathf.SmoothStep(0,.94f,w);
  var rot=wrist.rotation;
  float dist=Mathf.Clamp(Vector3.Distance(start,goal),Mathf.Abs(a0.magnitude-a1.magnitude)+.001f,a0.magnitude+a1.magnitude-.0001f);
  var axis=(goal-start).normalized;var plane=Vector3.ProjectOnPlane(a0,axis).normalized;
  if(plane.sqrMagnitude<.9f)return;
  float z=(dist*dist+a0.sqrMagnitude-a1.sqrMagnitude)/(2*dist);
  var reach=axis*z+plane*Mathf.Sqrt(Mathf.Max(0,a0.sqrMagnitude-z*z));
  shoulder.rotation=Quaternion.FromToRotation(a0,reach)*shoulder.rotation;
  elbow.rotation=Quaternion.FromToRotation(wrist.position-elbow.position,start+axis*dist-elbow.position)*elbow.rotation;
  // For the close waist lock let the palm follow part of the elbow
  // adjustment, so the left glove does not fold through the cable cuff.
  wrist.rotation=row.key=="06_LanShan_C51" && useL
   ? Quaternion.Slerp(rot,wrist.rotation,0.45f)
   : rot;
 }
 void RouteStep(int n){
  var path=routes[route];link=n%path.ids.Length;
  var old=main.go;
  sourcePose=null;
  offset=link==0?0:old.transform.position.z*(reverse?-1:1);
  entryY=old.transform.position.y;
  var saved=old.GetComponentsInChildren<Transform>(true).Where(x=>x.name.StartsWith("J_")).Select(x=>new Joint(x,x)).ToArray();
  Select(Array.FindIndex(rows,r=>r.unit==path.unit&&r.id==path.ids[link]));
  if(link!=0){
   sourcePose=saved;
   blend=Mathf.Min(4,row.at.Length==0?4:row.at[0]-1);
   Show(0);
  }
 }
 void Update(){if(group)return;
  if(manual)return;
  if(chainStart>=0){Advance(Mathf.Min(3,Time.unscaledDeltaTime*60*rate));return;}
  float f=frame+Time.unscaledDeltaTime*60*rate;
  if(route>=0){
   var path=routes[route];
   int end=link<path.cut.Length?path.cut[link]:row.total;
   if(f>=end){Show(end-1);RouteStep(link+1);Show(Mathf.Min(f-end,row.total-1));return;}
  }
  Show(f%row.total);
 }
 void OnGUI(){
  if(rows==null||main==null)return;
  float scale=Mathf.Min(1f,Screen.width/1040f,Screen.height/450f);
  var matrix=GUI.matrix;GUI.matrix=Matrix4x4.Scale(new Vector3(scale,scale,1));
  var r=chainPhase==3?other.action:row;
  if(group){
   GUILayout.BeginArea(new Rect(15,15,960,80));GUILayout.BeginHorizontal();
   foreach(var o in cast)if(GUILayout.Button(o.name)){Choose(Array.FindIndex(rows,x=>x.unit==o.name&&x.id=="AS00"));manual=false;}
   GUILayout.EndHorizontal();GUILayout.EndArea();GUI.matrix=matrix;return;
  }
  if(guides)Guide(scale);
  GUI.Box(new Rect(10,10,Mathf.Min(Screen.width/scale-20,780),100),"");
  GUILayout.BeginArea(new Rect(20,14,Screen.width/scale-40,98));
  GUILayout.BeginHorizontal();
  if(GUILayout.Button("◀",GUILayout.Width(45)))Choose(current-1);
  if(GUILayout.Button("▶",GUILayout.Width(45)))Choose(current+1);
  if(GUILayout.Button(manual?"播放":"暂停",GUILayout.Width(70)))manual=!manual;
  if(GUILayout.Button("逐帧",GUILayout.Width(70))){manual=true;if(chainStart>=0)Advance(1);else Show((Mathf.Floor(frame)+1)%r.total);}
  if(GUILayout.Button("换边",GUILayout.Width(70))){reverse=!reverse;Show(frame);}
  if(GUILayout.Button("视角",GUILayout.Width(70))){yaw=(yaw+45)%360;Show(frame);}
  if(GUILayout.Button(rate+" ×",GUILayout.Width(70)))rate=rate==1?.25f:rate*2;
  if(GUILayout.Button(paired?"配对":"单人",GUILayout.Width(70))){paired=!paired;Choose(current);}
  if(GUILayout.Button(guides?"隐藏点":"骨点",GUILayout.Width(70)))guides=!guides;
  foreach(int t in r.at)if(GUILayout.Button("F"+t,GUILayout.Width(46))){manual=true;Show(t-1);}
  GUILayout.EndHorizontal();
  GUILayout.Label($"{r.unit}    {r.id}   {r.name}    {r.input}    F{Mathf.FloorToInt(frame)+1} / {r.total}    生效 {string.Join(" · ",r.at)}    {r.body}");
  float v=GUILayout.HorizontalSlider(frame,0,r.total-.001f,GUILayout.Width(Mathf.Min(720,Screen.width/scale-60)));
  if(Mathf.Abs(frame-v)>.001f){manual=true;Show(v);}
  GUILayout.Label("可接 "+r.follow+"   "+r.window);
  GUILayout.EndArea();
  GUILayout.BeginArea(new Rect(16,Screen.height/scale-106,Screen.width/scale-32,105));GUILayout.BeginHorizontal();
  if(GUILayout.Button("全员",GUILayout.Width(64)))All();
  if(GUILayout.Button(opponent<0?"对手 自动":"对手 "+cast[opponent].name,GUILayout.Width(155))){opponent=(opponent+2)%7-1;paired=true;Choose(current);}
  for(int i=0;i<rows.Length;i++)if(i==0||rows[i].unit!=rows[i-1].unit)if(GUILayout.Button(rows[i].unit,GUILayout.Width(125)))Choose(i);
  GUILayout.EndHorizontal();GUILayout.BeginHorizontal();
  GUILayout.Label("编号 / 招名",GUILayout.Width(80));
  filter=GUILayout.TextField(filter,GUILayout.Width(120));
  if(GUILayout.Button("定位",GUILayout.Width(64)) && filter.Length>0){
   int k=Array.FindIndex(rows,x=>x.unit==row.unit&&(x.id==filter.ToUpperInvariant()||x.name.Contains(filter)));
   if(k>=0)Choose(k);
  }
  if(Stageable()&&GUILayout.Button(storyboard?"关闭分镜":"分镜对练",GUILayout.Width(85))){storyboard=!storyboard;paired=true;Choose(current);}
  if(row.unit.StartsWith("07")&&row.kind?.StartsWith("投")!=true&&chainStart<0){
   if(GUILayout.Button("起始 "+rain+" 滴",GUILayout.Width(82)))rain=(rain+1)%4;
   if(GUILayout.Button(simulateContact?"模拟接触":"模拟挥空",GUILayout.Width(80)))simulateContact=!simulateContact;
  }
  if(chainStart>=0&&GUILayout.Button("退出连播",GUILayout.Width(92)))Choose(chainStart);
  else if(row.kind?.StartsWith("投")==true&&GUILayout.Button("投至起身",GUILayout.Width(90)))Chain(current,false);
  if(row.kind?.StartsWith("投")==true&&GUILayout.Button("拆投",GUILayout.Width(56)))Chain(current,true);
  foreach(var id in new[]{"AS00","BS00","A01","B01","S00","87","88"}){
   if(GUILayout.Button(id,GUILayout.Width(58))){
    int k=Array.FindIndex(rows,x=>x.unit==row.unit&&x.id==id);if(k>=0)Choose(k);
   }
  }
  GUILayout.EndHorizontal();GUILayout.BeginHorizontal();
  for(int i=0;i<routes.Length;i++)if(routes[i].unit==row.unit&&GUILayout.Button((route==i?"■ ":"▷ ")+routes[i].title,GUILayout.Width(120))){
   if(route==i)Choose(current);else{chainPhase=0;chainStart=-1;route=i;manual=false;RouteStep(0);}
  }
  GUILayout.EndHorizontal();GUILayout.EndArea();GUI.matrix=matrix;
 }
#if UNITY_EDITOR
 static bool Board(string unit,string id,int f){
  switch(unit.Substring(0,2)+id){
   case "0651":return f==3||f==8;
   case "06C51":return f==14||f==26;
   case "0735":return f==2||f==5;
   case "0768":return f==6||f==24;
   case "0853":return f==2||f==7;
   case "0873":return f==5||f==22;
   case "0935":return f==4||f==12;
   case "0967":return f==4||f==12;
   case "1035":return f==3||f==9;
   case "1067":return f==2||f==14;
   case "1135":return f==7||f==13;
   case "1168":return f==2||f==8;
  }
  return false;
 }
 public bool brief;
 static bool wideSample(string id)=>id.StartsWith("V")||id.StartsWith("C")||id=="87"||id=="88"||id=="41"||id=="35";
 public string mask="060708091011";
 public string auditState="idle";
 public void Audit(string folder){StartCoroutine(Inspect(folder));}
 IEnumerator Inspect(string folder){
  manual=true;paired=true;Directory.CreateDirectory(folder);var mesh=new Mesh();
  var probes=new List<string>{"key,side,frame,bone,xCM,yCM,zCM,partnerVertexCM"};
  var extra=new List<string>{"key,side,frame,leftZ,rightZ,leftY,rightY,equipmentDistance,redScale,blueScale,pairedMinY"};
  var v=new List<Vector3>();var lines=new List<string>{"key,side,frame,minY,maxY,pelvisY,leftHandZ,rightHandZ,propY,propZ,vertices"};
  for(int i=0;i<rows.Length;i++){
   if(!mask.Contains(rows[i].unit.Substring(0,2)))continue;
   if(i%10==0)File.WriteAllText(Path.Combine(folder,"progress.txt"),rows[i].key);
   Choose(i);var animator=Model.GetComponent<Animator>();
   if(!animator.avatar||!animator.avatar.isValid||animator.GetCurrentAnimatorStateInfo(0).fullPathHash!=row.Hash||animator.GetCurrentAnimatorClipInfo(0).Single().clip!=row.clip)throw new Exception("Playback "+row.key);
   var all=Model.GetComponentsInChildren<Transform>().GroupBy(n=>n.name).ToDictionary(g=>g.Key,g=>g.First());
   var parts=Model.GetComponentsInChildren<SkinnedMeshRenderer>();
   Transform prop=all.ContainsKey("J_disc")?all["J_disc"]:all.ContainsKey("J_anchor")?all["J_anchor"]:all["J_head"];
   var mate=other?.go.GetComponentsInChildren<SkinnedMeshRenderer>();
   var probe=probeNames.Select(n=>"J_"+n).Where(n=>all.ContainsKey(n)).Select(n=>all[n]).ToArray();
   for(int side=0;side<2;side++){
    reverse=side!=0;
    for(int j=0;j<=row.total*2;j++){
     if(brief&&j!=0&&j!=row.total*2&&!(j%2==0&&row.at.Contains(j/2+1)))continue;
     float f=j*.5f;auditState=row.key+" "+side+" "+f;
     yaw=side==0?90:140;Show(f);
     float lo=999,hi=-999;int count=0;
     foreach(var part in parts){
      part.BakeMesh(mesh);mesh.GetVertices(v);var m=part.localToWorldMatrix;
      if(m.m10==0&&m.m12==0&&m.m11>0){
       float low=999,high=-999;
       for(int z=0;z<v.Count;z++){float y=v[z].y;if(y<low)low=y;if(y>high)high=y;}
       lo=Mathf.Min(lo,low*m.m11+m.m13);hi=Mathf.Max(hi,high*m.m11+m.m13);
      }else foreach(Vector3 a in v){float h=m.MultiplyPoint3x4(a).y;lo=Mathf.Min(lo,h);hi=Mathf.Max(hi,h);}
      count+=v.Count;
     }
     float pairedMin=999;
     bool nearEvent=row.at.Any(t=>Mathf.Abs(t-f-1)<=.5f);
     var contact=nearEvent&&mate!=null?new List<Vector3>():null;
     if(mate!=null)foreach(var part in mate){part.BakeMesh(mesh);mesh.GetVertices(v);var m=part.localToWorldMatrix;foreach(var a in v){var pt=m.MultiplyPoint3x4(a);pairedMin=Mathf.Min(pairedMin,pt.y);contact?.Add(pt);}}
     if(nearEvent)foreach(var bone in probe){
      var pt=bone.position;float nearest=-1;
      if(contact!=null){
       float sq=9999;
       foreach(var a in contact)sq=Mathf.Min(sq,(a-pt).sqrMagnitude);
       nearest=Mathf.Sqrt(sq)*100;
      }
      probes.Add(FormattableString.Invariant($"{row.key},{side},{f+1},{bone.name},{pt.x*100},{pt.y*100},{pt.z*100},{nearest}"));
     }
     var l=all["J_ankle_L"].position;var r=all["J_ankle_R"].position;
     var red=all.ContainsKey("J_red_drum_R")?all["J_red_drum_R"]:null;
     var blue=red?all["J_blue_drum_L"]:null;
     var gap=red?Vector3.Distance(red.position,blue.position):-1;
     extra.Add(FormattableString.Invariant($"{row.key},{side},{f+1},{l.z},{r.z},{l.y},{r.y},{gap},{(red?red.localScale.z:1)},{(red?blue.localScale.z:1)},{pairedMin}"));
     lines.Add(FormattableString.Invariant($"{row.key},{side},{f+1},{lo},{hi},{all["J_pelvis"].position.y},{all["J_wrist_L"].position.z},{all["J_wrist_R"].position.z},{prop.position.y},{prop.position.z},{count}"));
     if(!brief&&(j%((wideSample(row.id))?8:18)==0||row.at.Contains(j/2+1)&&j%2==0||j==row.total*2||j%2==0&&Board(row.unit,row.id,j/2+1))){
      yield return null;
      var old=RenderTexture.active;var tex=RenderTexture.GetTemporary(480,344,24);
      eye.targetTexture=tex;eye.Render();RenderTexture.active=tex;
      var img=new Texture2D(480,344,TextureFormat.RGB24,false);img.ReadPixels(new Rect(0,0,480,344),0,0);img.Apply();
      File.WriteAllBytes(Path.Combine(folder,row.key+"_"+side+"_"+(j/2+1).ToString("D3")+".jpg"),img.EncodeToJPG(91));
      Destroy(img);eye.targetTexture=null;RenderTexture.active=old;RenderTexture.ReleaseTemporary(tex);
     }
     if(side==0&&j==0&&i%5==0)yield return null;
    }
   }
  }
  var checks=new List<string>{"unit,route,step,id,cut,side,vertices"};
  for(int k=0;k<routes.Length;k++){
   var path=routes[k];if(!mask.Contains(path.unit.Substring(0,2)))continue;
   route=k;
   for(int side=0;side<2;side++){
    reverse=side!=0;
    for(int h=0;h<path.ids.Length;h++){
     RouteStep(h);int end=h<path.cut.Length?path.cut[h]:row.total;
     var skin=Model.GetComponentsInChildren<SkinnedMeshRenderer>();
     int count=0;
     for(int f=0;f<end;f++){
      Show(f);count=0;
      foreach(var sk in skin){sk.BakeMesh(mesh);count+=mesh.vertexCount;}
     }
     checks.Add($"{path.unit},{path.title},{h},{row.id},{end},{side},{count}");
     yield return null;
    }
   }
  }
  File.WriteAllLines(Path.Combine(folder,"probes.csv"),probes);
  File.WriteAllLines(Path.Combine(folder,"detail.csv"),extra);
  route=-1;File.WriteAllLines(Path.Combine(folder,"routes.csv"),checks);
  File.WriteAllLines(Path.Combine(folder,"play.csv"),lines);Destroy(mesh);auditState="done";
 }
#endif
}
