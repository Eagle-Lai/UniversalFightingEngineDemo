using System;
using System.Linq;
using System.Runtime.InteropServices;
using System.Collections.Generic;
using UnityEngine;
using UnityEditor;
using UFE3D;
using System.IO;

// Editor-only QA. Deliver keyboard events only to the running game's own Game view.
public static class AShanKey22 {
 [DllImport("user32.dll")]static extern IntPtr GetFocus();
 [DllImport("user32.dll")]static extern bool PostMessageW(IntPtr window,uint msg,IntPtr key,IntPtr arg);
 [DllImport("user32.dll")]static extern uint MapVirtualKeyW(uint code,uint map);
 public static EditorWindow view;
 public static string held="";
 public static int mode;
 public static string Focus(){
  view=EditorWindow.GetWindow(typeof(EditorWindow).Assembly.GetType("UnityEditor.GameView"));view.Focus();return view.titleContent.text+" "+GetFocus();
 }
 public static void Send(string keys){
  if(!Application.isPlaying||!view||EditorWindow.focusedWindow!=view)throw new Exception("Game view not focused");
  foreach(char ch in "ADWSTYUGHJFIKLOP"){
   bool down=keys.Contains(ch.ToString());if(down==held.Contains(ch.ToString()))continue;
   if(mode==0){
    var target=GetFocus();if(target==IntPtr.Zero)throw new Exception("No focus");
    int mask=(int)(MapVirtualKeyW(ch,0)<<16)|1;
    if(!down)mask|=unchecked((int)0xc0000000);
    if(!PostMessageW(target,down?256u:257u,(IntPtr)ch,(IntPtr)mask))throw new Exception("post failed");
   }else view.SendEvent(new Event{keyCode=(KeyCode)char.ToLowerInvariant(ch),type=down?EventType.KeyDown:EventType.KeyUp});
  }
  held=keys;
 }
 public static string Raw()=>new string("ADWSTYUGHJFIKLOP".Where(k=>Input.GetKey((KeyCode)char.ToLowerInvariant(k))).ToArray());
 public static string Probe(int method){
  var focus=Focus();mode=method;
  int start=Time.frameCount;string last="";string file="ArtSource/HarborV3/Animation/02_AShan/Stage22/keyProbe"+method+".txt";
  EditorApplication.CallbackFunction cb=null;cb=()=>{
   int f=Time.frameCount-start;if(!Application.isPlaying||f>65){EditorApplication.update-=cb;return;}
   string keys=f<6?"":f<12?"T":f<36?"":f<41?"G":"";
   if(held!=keys)Send(keys);
   var p=UFE.GetControlsScript(1);string row=held+" / "+Raw()+" / "+p?.currentMove?.name;
   if(row!=last){last=row;File.AppendAllText(file,UFE.currentFrame+" "+row+"\n");}
  };EditorApplication.update+=cb;return focus;
 }
}
