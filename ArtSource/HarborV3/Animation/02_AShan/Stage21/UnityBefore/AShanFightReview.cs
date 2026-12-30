#if UNITY_EDITOR
using System;
using System.Linq;
using System.IO;
using UnityEngine;
using UnityEditor;
using UFE3D;
using FPLibrary;

// Opt-in play-mode presentation test. Keep Ellen's original simulation, hit boxes and move set.
[DefaultExecutionOrder(9500)]
public sealed class AShanFightReview : MonoBehaviour
{
    const string Root="Assets/New_Model/HarborV3/02_AShan/Moves02/";
    const string Output="ArtSource/HarborV3/Animation/02_AShan/Rework20/";
    ControlsScript fighter;
    SpriteRenderer sprite;
    Animator actor;
    Transform hip;
    SkinWeights previous;
    bool wasVisible;
    System.Collections.Generic.Dictionary<string,AShanMotionDesk.Row> clips;
    string last="";
    long began;
    int serial;
    public string run;
    public string state;
    public int hits, received, blocked;
    public bool capture;
    public string folder;
    bool pending;
    string label;
    [MenuItem("Tools/Harbor/Show AShan in live Ellen match",true)]
    static bool Ready()=>Application.isPlaying && UFE.gameRunning;
    [MenuItem("Tools/Harbor/Show AShan in live Ellen match")]
    static void Show(){Install("Manual",false);}
    public static string Install(string name,bool record)
    {
        if(string.IsNullOrEmpty(name)||name.Any(c=>!char.IsLetterOrDigit(c)))return "Use a plain run name";
        if(!Application.isPlaying || !UFE.gameRunning)return "No running match";
        var p=UFE.GetControlsScript(1);
        if(!p||p.myInfo.characterName!="Ellen"||!p.mySpriteRenderer)return "Select Ellen for P1";
        if(p.GetComponent<AShanFightReview>())return "Already installed";
        var prefab=AssetDatabase.LoadAssetAtPath<GameObject>(Root+"AShan.prefab");
        if(!prefab)return "Missing prefab";
        var view=p.gameObject.AddComponent<AShanFightReview>();
        view.clips=JsonUtility.FromJson<AShanMotionDesk.Data>(AssetDatabase.LoadAssetAtPath<TextAsset>(Root+"clips.json").text).rows.ToDictionary(r=>r.key);
        view.fighter=p;view.run=name;view.capture=record;
        view.folder=Output+name+"/";
        if(record)Directory.CreateDirectory(view.folder);
        view.sprite=p.mySpriteRenderer;view.wasVisible=view.sprite.enabled;
        view.previous=QualitySettings.skinWeights;
        QualitySettings.skinWeights=SkinWeights.FourBones;
        var model=Instantiate(prefab);model.name="AShan Combat Review";
        view.actor=model.GetComponent<Animator>();view.actor.applyRootMotion=false;
        view.actor.cullingMode=AnimatorCullingMode.AlwaysAnimate;view.actor.speed=0;
        view.hip=model.GetComponentsInChildren<Transform>().First(t=>t.name=="J_root");
        model.transform.localScale=Vector3.one*3.5f;
        view.sprite.enabled=false;
        UFE.OnHit+=view.Hit;UFE.OnBlock+=view.Block;
        view.Log("attached");
        return "attached";
    }
    void OnDestroy(){
        UFE.OnHit-=Hit;UFE.OnBlock-=Block;
        if(sprite)sprite.enabled=wasVisible;
        if(actor)Destroy(actor.gameObject);
        if(QualitySettings.skinWeights==SkinWeights.FourBones)QualitySettings.skinWeights=previous;
    }
    void Log(string msg){
        if(!capture||!fighter)return;
        var q=UFE.GetControlsScript(2);
        File.AppendAllText(folder+"events.csv",UFE.currentFrame+","+msg+","+fighter.lifeInfo.currentValue+","+(q?q.lifeInfo.currentValue.ToString():"")+","+state+"\n");
    }
    void Hit(HitBox box,MoveInfo move,Hit hit,ControlsScript source){
        if(!source)return;
        if(source==fighter)hits++;else received++;
        label="hitP"+source.playerNum;pending=true;Log(label+"_"+(move==null?"projectile":move.moveName));
    }
    void Block(HitBox box,MoveInfo move,Hit hit,ControlsScript defender){
        if(!defender)return;
        blocked++;label="guardP"+defender.playerNum;pending=true;Log(label+"_"+(move==null?"projectile":move.moveName));
    }
    static string Stance(string key){
        if(key.StartsWith("StandUp"))return "S22";
        if(key.StartsWith("FallDown"))return "S18";
        if(key.StartsWith("Blocking"))return key.Contains("Crouch")?"S01":"S00";
        if(key.StartsWith("Hit"))return key switch{
            "HitStandingHigh"=>"S04","HitStandingLow"=>"S10","HitCrouching"=>"S11",
            "HitAirJuggle"=>"S12","HitKnockBack"=>"S13",_=>"S06"};
        return key switch{"MoveForward"=>"AS02","MoveBack"=>"AS03","Crouching"=>"AS04",
            "TakeOff"=>"AS05","Landing"=>"AS06","JumpStraight"=>"AS07","JumpForward"=>"AS08",
            "JumpBack"=>"AS09","FallStraight"=>"AS10","FallForward"=>"AS11","FallBack"=>"AS10",_=>"AS00"};
    }
    void LateUpdate(){
        if(!fighter||!actor||!UFE.gameRunning)return;
        var m=fighter.currentMove;
        string key=m==null?Stance(fighter.currentBasicMoveReference.ToString()):m.moveName switch{
            "Stand_N1"=>"A01","Stand_N2"=>"A02","Fireball_DF2"=>"36",_=>"AS00"};
        if(fighter.isBlocking)key=fighter.currentBasicMoveReference.ToString().Contains("Hit")?"S02":"S00";
        if(last!=key){began=UFE.currentFrame;last=key;}
        var code="02_AShan_"+key;
        if(!clips.ContainsKey(code))code="02_AShan_AS00";
        float f=m!=null?Mathf.Clamp01((m.currentFrame-1f)/Math.Max(1,m.totalFrames)):0;
        var elapsed=UFE.currentFrame-began;
        if(m==null){
            var clip=clips[code];
            f=elapsed/Mathf.Max(1f,clip.total);
            f=clip.loop?Mathf.Repeat(f,1):Mathf.Clamp01(f);
        }
        actor.transform.SetPositionAndRotation(fighter.transform.position,Quaternion.Euler(0,-90*fighter.mirror,0));
        actor.Play("Base Layer."+code,0,f);actor.Update(0);
        // Locomotion is owned by the simulation.
        var p=hip.localPosition;hip.localPosition=new Vector3(0,p.y,0);
        state=code+"_"+Mathf.RoundToInt(f*100);
        sprite.enabled=false;
        if(capture&&pending&&serial<32){pending=false;Photo(label);}
    }
    public void Photo(string note){
        var src=Camera.main;if(!src)src=Camera.allCameras.FirstOrDefault();if(!src)return;
        var cameraObj=new GameObject("AShan evidence");var cam=cameraObj.AddComponent<Camera>();
        cam.CopyFrom(src);cam.enabled=false;cam.transform.SetPositionAndRotation(src.transform.position,src.transform.rotation);
        var rt=RenderTexture.GetTemporary(960,540,24);var old=RenderTexture.active;var img=new Texture2D(960,540,TextureFormat.RGB24,false);
        try{
            cam.targetTexture=rt;cam.Render();RenderTexture.active=rt;img.ReadPixels(new Rect(0,0,960,540),0,0);img.Apply();
            var id=(serial++).ToString("00")+"_"+note+"_"+UFE.currentFrame;
            File.WriteAllBytes(folder+id+".jpg",img.EncodeToJPG(94));Log(id);
        }finally{cam.targetTexture=null;RenderTexture.active=old;RenderTexture.ReleaseTemporary(rt);Destroy(img);Destroy(cameraObj);}
    }
}
#endif
