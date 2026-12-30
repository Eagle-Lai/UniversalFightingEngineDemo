using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;
using UFE3D;
using BodyPart=UFE3D.BodyPart;
using FPLibrary;

public static class HarborFiveImport {
 const string source="ArtSource/HarborV3/FiveV2/";
 [Serializable] public class Row { public string id; public int start,total; }
 [Serializable] public class Data { public Row[] rows; }
 static readonly string[] units={"00_ChenZhong","01_LuShu","02_AShan","03_FeiZhe","04_ZhuoYa","05_TaoXi","06_LanShan","07_TingYu","08_ZhuOu","09_MoChao","10_ChiLun","11_ShuangPai"};
 static ModelImporter Copy(string src,string dst,bool animation){
  File.Copy(src,dst,false);
  AssetDatabase.ImportAsset(dst,ImportAssetOptions.ForceSynchronousImport);
  var imp=(ModelImporter)AssetImporter.GetAtPath(dst);
  imp.animationType=ModelImporterAnimationType.Generic;
  imp.avatarSetup=ModelImporterAvatarSetup.CreateFromThisModel;
  imp.preserveHierarchy=true;imp.resampleCurves=true;imp.importAnimation=animation;
  imp.animationCompression=ModelImporterAnimationCompression.Off;
  imp.materialImportMode=ModelImporterMaterialImportMode.None;
  imp.importCameras=false;imp.importLights=false;imp.SaveAndReimport();
  return (ModelImporter)AssetImporter.GetAtPath(dst);
 }
 static void Check(bool value,string text){if(!value)throw new InvalidOperationException(text);}
 static void BuildModel(string n,string dir,AnimationClip[] clips){
  var path=dir+"/Body.fbx";
  Copy(source+"Rig04/"+n+".fbx",path,false);
  var prefab=AssetDatabase.LoadAssetAtPath<GameObject>(path);
  var texture=AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/HarborV3/"+n+"/"+n+".png");
  Check(prefab&&texture,"Model or texture "+n);
  var scene=UnityEditor.SceneManagement.EditorSceneManager.NewPreviewScene();
  try{
   var obj=(GameObject)PrefabUtility.InstantiatePrefab(prefab,scene);
   var bones=obj.GetComponentsInChildren<Transform>(true).Where(t=>t.name.StartsWith("J_")).ToDictionary(t=>t.name);
   Check(bones.ContainsKey("J_Root"),n+" root");
   var material=new Material(Shader.Find("Harbor/Night")){mainTexture=texture};
   AssetDatabase.CreateAsset(material,dir+"/Dye.mat");
   foreach(var skin in obj.GetComponentsInChildren<SkinnedMeshRenderer>(true)){
    var mat=material;
    if(skin.name.Contains("Tail_")||skin.name.Contains("Knot")){
     mat=new Material(Shader.Find("Standard"));
     mat.color=skin.name.Contains("Stripe")?new Color(.18f,.15f,.14f):skin.name.Contains("Knot")?new Color(.48f,.28f,.14f):new Color(.87f,.84f,.79f);
     AssetDatabase.CreateAsset(mat,dir+"/"+skin.name+".mat");
    }
    skin.sharedMaterials=Enumerable.Repeat(mat,skin.sharedMaterials.Length).ToArray();
   }
   foreach(var clip in clips){
    var bindings=AnimationUtility.GetCurveBindings(clip).Where(x=>x.type==typeof(Transform)&&x.path!="").ToArray();
    Check(bindings.Length>0&&bindings.All(x=>obj.transform.Find(x.path)!=null),"Path "+clip.name);
   }
   var boxes=new List<HitBox>();
   void Add(BodyPart part,string bone,double radius,bool low=false,bool body=false){
    boxes.Add(new HitBox{bodyPart=part,position=bones["J_"+bone],shape=HitBoxShape.circle,
     collisionType=body?CollisionType.bodyCollider:CollisionType.hitCollider,
     type=low?HitBoxType.low:HitBoxType.high,_radius=(Fix64)radius});
   }
   Add(BodyPart.head,"Head",.47);Add(BodyPart.upperTorso,"Chest",.69,false,true);Add(BodyPart.lowerTorso,"Hip",.62,true,true);
   foreach(bool left in new[]{true,false}){
    var s=left?"_L":"_R";
    Add(left?BodyPart.leftUpperArm:BodyPart.rightUpperArm,"Shoulder"+s,.32);
    Add(left?BodyPart.leftForearm:BodyPart.rightForearm,"Elbow"+s,.30);
    Add(left?BodyPart.leftHand:BodyPart.rightHand,"Wrist"+s,.32);
    Add(left?BodyPart.leftThigh:BodyPart.rightThigh,"Thigh"+s,.39,true);
    Add(left?BodyPart.leftCalf:BodyPart.rightCalf,"Knee"+s,.34,true);
    Add(left?BodyPart.leftFoot:BodyPart.rightFoot,"Foot"+s,.33,true);
   }
   var h=obj.AddComponent<HitBoxesScript>();h.hitBoxes=boxes.ToArray();HarborFighter.AddReceiver(h);
   var bank=obj.AddComponent<HarborReactions>();bank.victims=clips.Where(x=>x.name.Split('_').Last().StartsWith("V")).ToArray();
   Check(bank.victims.Length==48&&obj.GetComponent<Animator>(),"Receiver or animator "+n);
   PrefabUtility.SaveAsPrefabAsset(obj,dir+"/"+n+".prefab",out bool ok);Check(ok,"Save "+n);
  }finally{UnityEditor.SceneManagement.EditorSceneManager.ClosePreviewScene(scene);}
 }
 [MenuItem("Tools/Harbor/Five V2/Import new revision")]
 public static void Import(){
  Check(!EditorApplication.isPlayingOrWillChangePlaymode&&!EditorApplication.isCompiling,"Editor busy");
  var root="Assets/New_Model/HarborV3/FiveV2_"+DateTime.UtcNow.ToString("yyyyMMddHHmmss");
  Check(!Directory.Exists(root),"Revision exists");int count=0;
  foreach(var unit in units){
   string n=unit.Substring(3),dir=root+"/"+unit;bool model=File.Exists(source+"UnityMotion03/"+n+".json");
   string src=source+(model?"UnityMotion03/"+n:"Compatible01/"+unit),dst=dir+"/Motion.fbx";
   var rows=JsonUtility.FromJson<Data>(File.ReadAllText(source+"ImportData/"+unit+".json")).rows;
   Check(rows.Length==(model?210:20),unit+" count");
   Directory.CreateDirectory(dir);AssetDatabase.Refresh(ImportAssetOptions.ForceSynchronousImport);
   var imp=Copy(src+".fbx",dst,true);
   imp.clipAnimations=rows.Select(r=>{
    var x=imp.defaultClipAnimations[0];x.name=unit+"_"+r.id;x.firstFrame=r.start;x.lastFrame=r.start+r.total;
    x.keepOriginalOrientation=x.keepOriginalPositionXZ=x.keepOriginalPositionY=true;
    x.lockRootHeightY=x.lockRootPositionXZ=x.lockRootRotation=true;
    x.loopTime=r.id.Length==4&&r.id[1]=='S'&&int.Parse(r.id.Substring(2))<=3;
    return x;
   }).ToArray();
   imp.SaveAndReimport();
   var all=AssetDatabase.LoadAllAssetsAtPath(dst).OfType<AnimationClip>().ToDictionary(x=>x.name);
   var clips=rows.Select(r=>{var clip=all[unit+"_"+r.id];Check(Mathf.Abs(clip.length*60-r.total)<.02f&&Mathf.Abs(clip.frameRate-60)<.01f,clip.name);return clip;}).ToArray();
   if(model)BuildModel(n,dir,clips);
   count+=clips.Length;
  }
  Check(count==1190,"Clip count");Debug.Log("Harbor Five imported into "+root);
 }
}

