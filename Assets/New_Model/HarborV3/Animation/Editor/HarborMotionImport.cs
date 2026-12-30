using UnityEditor.Animations;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;
using System.IO;
using System.Linq;
using System.Collections.Generic;
public static class HarborMotionImport {
 const string root="Assets/New_Model/HarborV3/";
 const string dir=root+"Animation/";
 public const string scene=dir+"HarborMotion.unity";
 public static string Build(){
  if(EditorApplication.isPlayingOrWillChangePlaymode||SceneManager.GetSceneByPath(scene).isDirty)throw new System.Exception("Finish edits before rebuilding");
  var list=new List<HarborMotionDesk.Row>();
  foreach(var file in Directory.GetFiles(dir,"*.json").OrderBy(x=>x)){
   var rows=JsonUtility.FromJson<HarborMotionDesk.ListData>(File.ReadAllText(file)).rows;
   var unit=rows[0].unit;
   var path=Path.ChangeExtension(file,".fbx").Replace('\\','/');
   var imp=(ModelImporter)AssetImporter.GetAtPath(path);
   imp.animationType=ModelImporterAnimationType.Generic;
   imp.avatarSetup=ModelImporterAvatarSetup.CreateFromThisModel;
   imp.animationCompression=ModelImporterAnimationCompression.Off;
   imp.importAnimation=true;imp.preserveHierarchy=true;imp.resampleCurves=true;
   imp.clipAnimations=rows.Select(r=>{
    var x=imp.defaultClipAnimations[0];x.name=r.key;x.firstFrame=r.start;x.lastFrame=r.start+r.total;
    x.keepOriginalOrientation=true;x.keepOriginalPositionXZ=true;x.keepOriginalPositionY=true;
    x.lockRootHeightY=true;x.lockRootPositionXZ=true;x.lockRootRotation=true;
    x.loopTime=false;return x;
   }).ToArray();
   imp.SaveAndReimport();
   var clips=AssetDatabase.LoadAllAssetsAtPath(path).OfType<AnimationClip>().ToDictionary(c=>c.name);
   foreach(var r in rows){
    r.model=AssetDatabase.LoadAssetAtPath<GameObject>(root+unit+"/"+unit+".prefab");
    r.clip=clips[r.key];
    if(!r.model||Mathf.Abs(r.clip.length*60-r.total)>.02f||Mathf.Abs(r.clip.frameRate-60)>.01f)throw new System.Exception(r.key+" import "+r.clip.length+" "+r.clip.frameRate);
    list.Add(r);
   }
  }
  if(list.Count!=1116||list.Select(r=>r.key).Distinct().Count()!=list.Count)throw new System.Exception("Incomplete catalog");
  var old=SceneManager.GetActiveScene();
  var s=SceneManager.GetSceneByPath(scene);
  bool opened=!s.isLoaded;
  if(opened)s=EditorSceneManager.OpenScene(scene,OpenSceneMode.Additive);
  try{
   if(s.isDirty||Application.isPlaying)throw new System.Exception("Preview is busy");
   SceneManager.SetActiveScene(s);
   var desk=s.GetRootGameObjects().SelectMany(o=>o.GetComponentsInChildren<HarborMotionDesk>(true)).Single();
   var models=new List<GameObject>();
   foreach(var g in list.GroupBy(r=>r.unit)){
    string path=dir+g.Key+"_All.controller";
    var ctrl=AssetDatabase.LoadAssetAtPath<AnimatorController>(path);
    if(!ctrl)ctrl=AnimatorController.CreateAnimatorControllerAtPath(path);
    var rootSM=ctrl.layers[0].stateMachine;
    int h=0;
    foreach(var group in g.GroupBy(r=>r.Group)){
     var sm=rootSM.stateMachines.Select(x=>x.stateMachine).SingleOrDefault(x=>x.name==group.Key);
     if(!sm)sm=rootSM.AddStateMachine(group.Key,new Vector3(360+270*(h%3),30+85*(h/3)));
     h++;int j=0;
     foreach(var r in group.OrderBy(r=>r.id)){
      var st=sm.states.Select(x=>x.state).SingleOrDefault(x=>x.name==r.Label);
      if(!st)st=sm.AddState(r.Label,new Vector3(330+270*(j%4),20+68*(j/4)));
      st.motion=r.clip;st.writeDefaultValues=true;EditorUtility.SetDirty(st);j++;
      if(r.id=="AS00"){sm.defaultState=st;rootSM.defaultState=st;}
     }
    }
    EditorUtility.SetDirty(ctrl);AssetDatabase.SaveAssetIfDirty(ctrl);
    if(ctrl.animationClips.Distinct().Count()!=g.Count())throw new System.Exception(g.Key+" states");
    var go=(desk.cast??new GameObject[0]).SingleOrDefault(o=>o&&PrefabUtility.GetCorrespondingObjectFromSource(o)==g.First().model);
    if(!go){
     go=(GameObject)PrefabUtility.InstantiatePrefab(g.First().model,s);
     go.transform.SetPositionAndRotation(new Vector3((models.Count-2.5f)*2.65f,0,0),Quaternion.Euler(0,12,0));
     PrefabUtility.RecordPrefabInstancePropertyModifications(go.transform);
    }
    if(g.Key.StartsWith("11"))foreach(var sk in go.GetComponentsInChildren<SkinnedMeshRenderer>().Where(x=>x.name.EndsWith("_heart"))){
     var file=dir+sk.name+".asset";var mesh=AssetDatabase.LoadAssetAtPath<Mesh>(file);
     if(!mesh){
      mesh=Object.Instantiate(sk.sharedMesh);mesh.name=sk.name;
      var v=mesh.vertices;var c=Vector3.zero;foreach(var pt in v)c+=pt;c/=v.Length;
      float max=v.Max(pt=>new Vector2(pt.x-c.x,pt.y-c.y).sqrMagnitude);
      var delta=v.Select(pt=>Vector3.back*(.04f*(1-new Vector2(pt.x-c.x,pt.y-c.y).sqrMagnitude/max))).ToArray();
      mesh.AddBlendShapeFrame("Membrane",100,delta,null,null);
      AssetDatabase.CreateAsset(mesh,file);
     }
     sk.sharedMesh=mesh;PrefabUtility.RecordPrefabInstancePropertyModifications(sk);
    }
    var a=go.GetComponent<Animator>()??go.AddComponent<Animator>();
    a.runtimeAnimatorController=ctrl;a.applyRootMotion=false;
    if(!a.avatar||!a.avatar.isValid)a.avatar=AssetDatabase.LoadAllAssetsAtPath(root+g.Key+"/"+g.Key+".fbx").OfType<Avatar>().FirstOrDefault();
    if(!a.avatar||!a.avatar.isValid)a.avatar=AssetDatabase.LoadAllAssetsAtPath(dir+g.Key+".fbx").OfType<Avatar>().First();
    PrefabUtility.RecordPrefabInstancePropertyModifications(a);models.Add(go);
   }
   desk.cast=models.ToArray();desk.rows=list.ToArray();
   desk.routes=JsonUtility.FromJson<HarborMotionDesk.Routes>(File.ReadAllText(dir+"Routes.txt")).routes;
   desk.Lineup();EditorSceneManager.MarkSceneDirty(s);
   if(!EditorSceneManager.SaveScene(s,scene))throw new System.Exception(scene);
  } finally{if(old.isLoaded)SceneManager.SetActiveScene(old);if(opened)EditorSceneManager.CloseScene(s,true);}
  return "HarborMotion "+list.Count;
 }
 public static void Batch(){
  if(!Application.isBatchMode)throw new System.Exception("Batch only");
  EditorSceneManager.OpenScene(root+"HarborV3_Review.unity",OpenSceneMode.Single);
  Build();
 }
}
