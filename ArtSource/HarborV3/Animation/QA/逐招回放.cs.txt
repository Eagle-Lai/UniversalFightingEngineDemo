using System;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using System.Linq;
[InitializeOnLoad]
public static class ReviewJob {
 const string Flag="HarborReviewJob";
 static ReviewJob(){EditorApplication.update+=Tick;}
 public static void Launch(){
  if(!Application.isBatchMode)throw new Exception();
  HarborMotionImport.Batch();
  EditorSceneManager.OpenScene(HarborMotionImport.scene);
  SessionState.SetBool(Flag,true);
  EditorApplication.EnterPlaymode();
 }
 static string Arg(string name)=>Environment.GetCommandLineArgs().SkipWhile(x=>x!=name).Skip(1).First();
 static void Tick(){
  if(!Application.isBatchMode||!SessionState.GetBool(Flag,false)||!EditorApplication.isPlaying||Time.frameCount<3)return;
  var desk=UnityEngine.Object.FindObjectOfType<HarborMotionDesk>();if(!desk)return;
  if(desk.auditState=="idle"){
   desk.mask=Arg("-reviewUnits");desk.Audit(Arg("-reviewDir"));Debug.Log("Harbor review start "+desk.rows.Length);
  }else if(desk.auditState=="done"){
   SessionState.SetBool(Flag,false);Debug.Log("Harbor review complete");EditorApplication.Exit(0);
  }
 }
}
