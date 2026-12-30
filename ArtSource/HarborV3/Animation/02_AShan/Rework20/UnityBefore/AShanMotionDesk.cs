using System;
using System.Linq;
using UnityEngine;
public sealed class AShanMotionDesk:MonoBehaviour {
 [Serializable] public class Row {public string id,key,name,stance,input,kind,body,condition,follow,landing;public int total,start,first;public int[] at;public bool loop; public float travelCm;}
 [Serializable] public class Data {public Row[] rows;}
 [Serializable] public class Slot {public string stance,slot,key;}
 [Serializable] public class Slots {public Slot[] slots;}
 public TextAsset catalog,bindings;
 public Slot[] links;
 public string Resolve(string stance,string slot)=>Array.Find(links,x=>x.stance==stance&&x.slot==slot)?.key;
 public Animator actor,receiver;
 public Camera lens;
 public Row[] rows;
 public int index,mode;
 public float frame=1,speed=.5f;
 public bool reverse,paused,testing;
 string query="36",status="";
 Transform beam,lamp;
 MaterialPropertyBlock lightBlock;
 SkinnedMeshRenderer skin;
 // This preview uses up to four weights at each elbow and knee.
 SkinWeights previousWeights;
 bool raisedWeights;
 void OnEnable(){
  previousWeights=QualitySettings.skinWeights;
  raisedWeights=previousWeights!=SkinWeights.FourBones;
  if(raisedWeights)QualitySettings.skinWeights=SkinWeights.FourBones;
 }
 void OnDisable(){
  if(raisedWeights && QualitySettings.skinWeights==SkinWeights.FourBones)
   QualitySettings.skinWeights=previousWeights;
  raisedWeights=false;
 }
 void Awake(){
 links=JsonUtility.FromJson<Slots>(bindings.text).slots;
 rows=JsonUtility.FromJson<Data>(catalog.text).rows;
 foreach(var a in new[]{actor,receiver}){a.cullingMode=AnimatorCullingMode.AlwaysAnimate;a.applyRootMotion=false;a.speed=0;}
 var all=actor.GetComponentsInChildren<Transform>();
 beam=all.First(x=>x.name=="J_beam_R");lamp=all.First(x=>x.name=="J_lamp_R");
 skin=actor.GetComponent<SkinnedMeshRenderer>();lightBlock=new MaterialPropertyBlock();
 index=Array.FindIndex(rows,x=>x.id=="AS00");Draw();
 }
 public void Sample(Animator a,Row r,float t){
 a.Play("Base Layer."+r.key,0,Mathf.Clamp01((t-1)/r.total));a.Update(0);
 }
 public void Draw(){
 var r=rows[index];int d=reverse?-1:1;
 actor.transform.rotation=Quaternion.Euler(0,d*90,0);
 actor.transform.position=Vector3.zero;
 Sample(actor,r,frame);
 bool pair=mode!=0;receiver.gameObject.SetActive(pair);
 float f=r.first;bool hit=f>0&&frame>=f;
 if(pair){
 bool confirm=r.id.StartsWith("C");bool grab=r.kind.StartsWith("投");
 string code="BS00";float t=frame;
 if(mode==2){code=hit?"S02":"S00";if(hit)t=frame-f+1;}
 if(mode==1&&confirm)code="V02"+r.id;
 else if(mode==1&&hit){code=grab?"S07":r.kind.StartsWith("低")?"S10":r.kind.StartsWith("浮")?"S12":r.kind.StartsWith("倒")?"S18":"S06";t=frame-f+1;}
 var v=rows.First(x=>x.id==code);
 receiver.transform.rotation=Quaternion.Euler(0,-d*90,0);
 float dist=mode==3?2.15f:confirm ? .57f:.88f+Mathf.Max(0,r.travelCm*.008f);
 if(confirm&&mode==1){
 float u=Mathf.SmoothStep(0,1,Mathf.InverseLerp(f,r.total,frame));
 dist=Mathf.Lerp(.57f,r.landing.Contains("换")?-1.4f:1.52f,u);}
 receiver.transform.position=new Vector3(d*dist,0,0);
 Sample(receiver,v,Mathf.Min(v.total,t));
 }
 float pulse=(r.kind.StartsWith("弹")||r.id=="87")?Mathf.Clamp01(1-Mathf.Abs(frame-r.first)*.47f):0;
 lightBlock.SetFloat("_Pulse",.32f+2.6f*pulse);
 lightBlock.SetFloat("_Left",r.id=="41"&&frame>=4&&frame<=8?1.9f:.32f+pulse);
 lightBlock.SetFloat("_Right",r.id=="62"&&frame>=3&&frame<8?1.6f:.32f+pulse);
 skin.SetPropertyBlock(lightBlock);
 lens.orthographicSize=pair?Mathf.Max(1.48f,1.88f/lens.aspect):Mathf.Max(1.41f,1.32f/lens.aspect);
 var target=new Vector3(pair ? .54f*d:d*r.travelCm*.005f,1.12f,0);
 lens.transform.position=target+new Vector3(.7f,.18f,-5);lens.transform.LookAt(target);
 }
 void Update(){
 if(testing)return;
 if(!paused){frame+=Time.unscaledDeltaTime*speed*60;var r=rows[index];if(frame>r.total+1)frame=1+Mathf.Repeat(frame-1,r.total);}
 Draw();
 }
 void Pick(int i){index=(i+rows.Length)%rows.Length;frame=1;status="";Draw();}
 void OnGUI(){
 if(testing)return;
 var r=rows[index];

 GUI.matrix=Matrix4x4.Scale(Vector3.one*Mathf.Clamp(Screen.width/1030f,.6f,1.65f));
 GUILayout.BeginArea(new Rect(10,10,1004,106),GUI.skin.box);
 GUILayout.BeginHorizontal();
 if(GUILayout.Button("上一招"))Pick(index-1);
 query=GUILayout.TextField(query,GUILayout.Width(110));
 if(GUILayout.Button("查编号 / 招名")){int i=Array.FindIndex(rows,x=>x.id.Equals(query.Trim(),StringComparison.OrdinalIgnoreCase)||x.name==query.Trim());if(i>=0)Pick(i);else status="未找到";}
 if(GUILayout.Button("下一招"))Pick(index+1);
 if(GUILayout.Button(reverse?"朝左":"朝右"))reverse=!reverse;
 mode=GUILayout.Toolbar(mode,new[]{"单人","命中示意","防御示意","落空示意"});
 if(GUILayout.Button(paused?"继续":"暂停"))paused=!paused;
 if(GUILayout.Button("−1")){paused=true;frame=Mathf.Max(1,Mathf.Floor(frame)-1);}
 if(GUILayout.Button("+1")){paused=true;frame=Mathf.Min(r.total,Mathf.Floor(frame)+1);}
 GUILayout.EndHorizontal();
 GUILayout.Label($"{index+1} / {rows.Length}     {r.id}  {r.name}     {r.input}   {r.kind}     F{Mathf.FloorToInt(frame)} / {r.total}    {r.body}     {status}");
 GUILayout.BeginHorizontal();GUILayout.Label("速度 "+speed.ToString("F2"),GUILayout.Width(88));speed=GUILayout.HorizontalSlider(speed,.05f,1.25f,GUILayout.Width(125));
 float t=GUILayout.HorizontalSlider(frame,1,r.total,GUILayout.Width(450));if(Mathf.Abs(t-frame)>.01f&&frame<=r.total){frame=t;paused=true;}
 foreach(var f in r.at)if(GUILayout.Button("F"+f)){frame=f;paused=true;}
 GUILayout.EndHorizontal();
 GUILayout.Label(r.condition+"   "+r.follow+"   "+r.landing+"      投技配对用 C21 / C22 / C51 / C52。示意不进行 UFE 判定。");
 GUILayout.EndArea();
 }
}
