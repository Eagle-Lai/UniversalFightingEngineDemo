using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;
using UnityEngine.SceneManagement;
using UFE3D;
using GameConfig;
using Fighter = UFE3D.CharacterInfo;

// Scene owner for S00–S18. A desktop Demo opened directly never creates this object.
[DefaultExecutionOrder(-500)]
public sealed partial class MobileHome : MonoBehaviour
{
    public static MobileHome Active { get; private set; }
    public static float ShakeScale => !Active ? 1 : Active.options.shake * .5f;
    enum Page { Boot, Home, Setup, Roster, Loading, Guide, Lesson, Battle, Practice, Dummy,
        Pause, Resume, Moves, Settings, Layout, Confirm, Round, Result, Error, Returning }
    Page page, guideSource, layoutSource, returnPage;
    static readonly string[] Modes = { "2D 横版格斗", "3D 广角格斗", "3D 第三人称", "3D 竞技场" };
    static readonly string[] Short = { "2D FIGHTER", "3D FIGHTER 1", "3D FIGHTER 2", "3D ARENA" };
    static readonly string[] Levels = { "简单", "普通", "困难" };
    static readonly string[] Scenes = { "Demo 2D Fighter", "Demo 3D Fighter (Type 1)", "Demo 3D Fighter (Type 2)", "Demo 3D Arena" };
    static readonly string[] ConfigIds = {
        "4120f6edaf1b99241ada749c9cad9205", "ac4cefb9aebe4804d95758e685976738",
        "a2ccf44f26f118f4393b4ea73b4ababa", "6658258e2d94bac4c843b490f9e1492b" };
    static readonly string[] Names = { "Robot Kyle", "Ethan", "Ellen", "Mecanim Bot", "Mike", "Suzan", "LanShan", "TingYu", "ZhuOu", "MoChao", "ChiLun", "ShuangPai" };
    static readonly int[][] Pools = { new[]{0,3,2,4,5,1,6,7,8,9,10,11}, new[]{0,1}, new[]{0}, new[]{0} };
    readonly bool[] enabledModes = new bool[4];
    readonly int[] first = new int[4], second = {1,1,0,0};
    int mode, difficulty=1, guide, bootStep, generation, loadingGeneration;
    bool practice, locked, restart, loaded, lesson, unavailable, focused=true;
    int P1 { get=>first[mode]; set=>first[mode]=value; }
    int P2 { get=>second[mode]; set=>second[mode]=value; }
    string NameOf(int index) => mode==3 ? "Robot Kyle Arena" : Names[index];
    string StageLabel => mode==0 ? "训练室" : "格斗场";
    string Rules => practice ? "木桩陪练" : Levels[difficulty];
    string error, toast;
    float progress, lastProgress, entered, toastEnd;
    float elapsed => Time.unscaledTime-entered;
    AsyncOperation operation;
    bool homePending, requestQueued;
    UFE owner;
    ControlsScript me, foe;
    Camera battleCamera;
    struct Request
    {
        public string config, left, right, scene;
        public AIDifficultyLevel level;
        public int number;
        public bool training, tutorial;
    }
    Request request;
    [Serializable] class Options
    {
        public float music=.55f, sound=.8f;
        public int vibration=1, shake=1, opacity=1, floating, tutorial;
        public Options Copy() => (Options)MemberwiseClone();
        public void Validate()
        {
            music=Mathf.Clamp01(music); sound=Mathf.Clamp01(sound);
            vibration=Mathf.Clamp(vibration,0,2); shake=Mathf.Clamp(shake,0,2);
            opacity=Mathf.Clamp(opacity,0,2); floating=Mathf.Clamp(floating,0,1);
            tutorial=Mathf.Clamp(tutorial,0,2);
        }
    }
    Options options=new Options(), draft;
    const string Prefix="Fight11.";
    void Awake()
    {
        if (Active && Active!=this) { Destroy(gameObject); return; }
        Active=this;
        DontDestroyOnLoad(gameObject);
        Screen.autorotateToPortrait=Screen.autorotateToPortraitUpsideDown=false;
        Screen.autorotateToLandscapeLeft=Screen.autorotateToLandscapeRight=true;
        Screen.orientation=ScreenOrientation.AutoRotation;
        Input.multiTouchEnabled=true;
        Application.targetFrameRate=60;
        Time.fixedDeltaTime=1f/60;
        InitArt();
        Go(Page.Boot);
    }
    void OnDestroy()
    {
        if (Active!=this) return;
        Listen(false);
        Active=null;
    }
    void Go(Page next)
    {
        page=next; entered=Time.unscaledTime; revision++;
        pressed.Clear();
        ClearTouches();
    }
    void Tip(string s) { toast=s; toastEnd=Time.unscaledTime+2; }
    void Boot()
    {
        if (bootStep==0)
        {
            try
            {
                options=new Options();
                if(PlayerPrefs.HasKey(Prefix+"options"))JsonUtility.FromJsonOverwrite(PlayerPrefs.GetString(Prefix+"options"),options);
            }
            catch { options=new Options(); }
            options.Validate();
            mode=Mathf.Clamp(PlayerPrefs.GetInt(Prefix+"mode"),0,3);
            if (GameTables.Current==null) GameTables.Initialize();
        }
        else if (bootStep<=4)
        {
            int i=bootStep-1;
            enabledModes[i]=false;
            try
            {
                GlobalInfo g=GameTables.Models.Get<GlobalInfo>(ConfigIds[i]);
                var pool=Pools[i];
                enabledModes[i]=Application.CanStreamedLevelBeLoaded(Scenes[i]) &&
                    g.stages.Length>0 && g.stages[0].prefab && pool.All(k=>g.characters.Any(f=>f!=null && f.characterName==(i==3?"Robot Kyle Arena":Names[k])));
                int a=PlayerPrefs.GetInt(Prefix+"left"+i,0), b=PlayerPrefs.GetInt(Prefix+"right"+i,i==0?1:pool.Last());
                first[i]=pool.Contains(a)?a:0; second[i]=pool.Contains(b)?b:i==0?1:pool.Last();
            }
            catch(Exception ex) { Debug.LogWarning(ex.Message); }
        }
        else
        {
            if(!enabledModes.Any(x=>x)) { error="无法读取对战配置"; Go(Page.Error); return; }
            if(!enabledModes[mode]) mode=Array.IndexOf(enabledModes,true);
            Go(Page.Home); return;
        }
        progress=++bootStep/5f;
    }
    void SelectMode(int i)
    {
        if(!enabledModes[i]) { Tip("此模式资源不可用"); return; }
        mode=i; PlayerPrefs.SetInt(Prefix+"mode",mode); PlayerPrefs.Save();
        Go(Page.Setup);
    }
    void StartRequest(bool repeat=false)
    {
        if(page==Page.Loading || page==Page.Returning) return;
        unavailable=false; error=null;
        lesson=!repeat && (options.tutorial==1 || options.tutorial==0 && PlayerPrefs.GetInt(Prefix+"lesson"+mode)==0);
        PlayerPrefs.SetInt(Prefix+"left"+mode,P1); PlayerPrefs.SetInt(Prefix+"right"+mode,P2); PlayerPrefs.Save();
        try
        {
            var g=GameTables.Models.Get<GlobalInfo>(ConfigIds[mode]);
            var left=g.characters.First(x=>x.characterName==NameOf(P1));
            var right=g.characters.First(x=>x.characterName==NameOf(P2));
            var level=new[]{AIDifficultyLevel.Easy,AIDifficultyLevel.Normal,AIDifficultyLevel.Hard}[difficulty];
            request=new Request { number=++generation,config=g.id,scene=Scenes[mode],left=left.id,right=right.id,
                training=practice,tutorial=lesson,level=level };
            if(!practice && (!right.aiInstructionsSet.Any(ai=>ai.aiInfo!=null) ||
                !g.aiOptions.difficultySettings.Any(d=>d.difficultyLevel==level)))
            { unavailable=true; LoadFailed(null); return; }
            ReleaseMatch();
            LoadLayout();
            ResetStats();
            Go(Page.Loading);
            progress=0; lastProgress=Time.unscaledTime; requestQueued=true;
        }
        catch(Exception ex) { LoadFailed(ex); }
    }
    void ReleaseMatch()
    {
        loaded=false;
        Listen(false);
        ClearTouches();
        if(owner) { owner.enabled=false; UFE.CloseMobile(); }
        owner=null; me=foe=null; battleCamera=null;
    }
    void ReturnTo(Page target)
    {
        generation++; requestQueued=false; ReleaseMatch();
        locked=false; returnPage=target;
        Go(Page.Returning);
    }
    void AdvanceLoad()
    {
        // Unity scene operations cannot be aborted. Drain a cancelled operation before
        // admitting another request. A stale UFE.Awake is rejected by Accept().
        if(operation!=null)
        {
            if(!operation.isDone)
            {
                if(page==Page.Loading && loadingGeneration==generation) Progress(operation.progress*.9f);
            }
            else { operation=null; homePending=false; }
        }
        if(page==Page.Returning || page==Page.Error)
        {
            if(operation!=null) return;
            if(SceneManager.GetActiveScene().name!="MobileHome")
            {
                if(!homePending) { homePending=true; operation=SceneManager.LoadSceneAsync("MobileHome"); }
                return;
            }
            if(page==Page.Returning) Go(returnPage);
            return;
        }
        if(page!=Page.Loading) return;
        if(requestQueued && operation==null)
        {
            requestQueued=false; loadingGeneration=request.number;
            operation=SceneManager.LoadSceneAsync(request.scene,LoadSceneMode.Single);
            if(operation==null) throw new InvalidOperationException(request.scene);
        }
        if(loaded && operation==null && me && foe && battleCamera && UFE.MatchManager)
        {
            Progress(1); Go(Page.Round);
            if(!focused) Pause();
        }
        else if(Time.unscaledTime-lastProgress>=15) LoadFailed(null);
    }
    void Progress(float p)
    {
        if(p<=progress) return;
        progress=p; lastProgress=Time.unscaledTime;
    }
    internal bool Accept(UFE candidate)
    {
        if(page!=Page.Loading || owner || loadingGeneration!=generation || request.number!=generation ||
            candidate.gameObject.scene.name!=request.scene || candidate.UFE_ConfigId!=request.config) return false;
        owner=candidate; Progress(.85f);
        return true;
    }
    internal void LoadFailed(Exception ex)
    {
        if(ex!=null) Debug.LogException(ex);
        error=unavailable?"对手暂不可用":"未能载入"+StageLabel;
        generation++; requestQueued=false; ReleaseMatch(); Go(Page.Error);
    }
    internal void Configure(GlobalInfo g)
    {
        g.SelectedMatchType=MatchType.Singles;
        g.selectedStage=g.stages[0];
        // Preserve the 16:9 horizontal view for side-on fights on narrower screens.
        const float designAspect=16f/9f;
        float aspect=(float)Screen.width/Mathf.Max(1,Screen.height);
        if(mode==0 && aspect>0 && aspect<designAspect)
        {
            float horizontal=Camera.VerticalToHorizontalFieldOfView(g.cameraOptions.initialFieldOfView,designAspect);
            g.cameraOptions.initialFieldOfView=Camera.HorizontalToVerticalFieldOfView(horizontal,aspect);
        }
        Fighter Pick(string id)
        {
            var copy=ModelStore.Clone(g.characters.First(x=>x.id==id),false);
            if(mode==1 && copy.characterName=="Ethan")
            {
                copy.customControls.crouchButton=ButtonPress.Button5;
                copy.customControls.jumpButton=ButtonPress.Button6;
            }
            return copy;
        }
        g.player1Character=Pick(request.left); g.player2Character=Pick(request.right);
        if(mode==3)
        {
            var light=new InputReferences { inputType=InputType.Button,engineRelatedButton=ButtonPress.Button10,inputButtonName="MobileLight" };
            g.player1_Inputs=g.player1_Inputs.Concat(new[]{light}).ToArray();
            var dummyLight=new InputReferences {inputType=InputType.Button,engineRelatedButton=ButtonPress.Button10,inputButtonName="PartnerLight"};
            g.player2_Inputs=g.player2_Inputs.Concat(new[]{dummyLight}).ToArray();
        }
        g.roundOptions.allowMovementStart=false;
        g.roundOptions.allowMovementEnd=false;
        g.roundOptions.allowFinishingMove=false;
        g.roundOptions.resetLifePoints=g.roundOptions.resetPositions=true;
        g.debugOptions.debugMode=false;
        g.gameGUI.replayTools=null;
        g.networkOptions.applyFrameDelayOffline=false;
        g.trainingModeOptions.freezeTime=true;
        g.aiOptions.selectedDifficultyLevel=request.level;
        g.aiOptions.selectedDifficulty=g.aiOptions.difficultySettings.FirstOrDefault(x=>x.difficultyLevel==request.level);
        g.aiOptions.multiCoreSupport=false;
        g.music=g.soundfx=true;
        g.musicVolume=options.music; g.soundfxVolume=options.sound;
        UFE.gameMode=request.training || request.tutorial ? GameMode.TrainingMode : GameMode.VersusMode;
        Listen(true);
        Progress(.9f);
    }
    internal void NoOpponent() { unavailable=true; LoadFailed(null); }
    void Listen(bool on)
    {
        UFE.OnGameBegin-=Begin; UFE.OnRoundBegins-=NewRound; UFE.OnRoundEnds-=RoundEnd;
        UFE.OnGameEnds-=GameEnd; UFE.OnHit-=HitEvent; UFE.OnBlock-=BlockEvent; UFE.OnMove-=MoveEvent;
        if(!on)return;
        UFE.OnGameBegin+=Begin; UFE.OnRoundBegins+=NewRound; UFE.OnRoundEnds+=RoundEnd;
        UFE.OnGameEnds+=GameEnd; UFE.OnHit+=HitEvent; UFE.OnBlock+=BlockEvent; UFE.OnMove+=MoveEvent;
    }
    void Begin(ControlsScript p,ControlsScript q,StageOptions stage)
    {
        if(generation!=request.number)return;
        me=p; foe=q; battleCamera=Camera.main;
        if(UFE.gameMode==GameMode.TrainingMode)
        {
            foreach(var player in new[]{p,q})
            {
                player.lifeInfo.meterState=MeterStates.Normal;
                player.lifeInfo.minPercentage=1;
                player.lifeInfo.maxPercentage=100;
                player.lifeInfo.currentValue=player.lifeInfo.maxValue;
            }
        }
        if(stage.music) UFE.PlayMusic(stage.music);
        loaded=true; Progress(.98f);
    }
    void Update()
    {
        try
        {
            if(page==Page.Boot) Boot();
            else if(page==Page.Loading || page==Page.Returning || page==Page.Error) AdvanceLoad();
        }
        catch(Exception ex)
        {
            if(page==Page.Boot) { error="无法读取对战配置"; Go(Page.Error); Debug.LogException(ex); }
            else LoadFailed(ex);
        }
        UpdateBattle();
        if(Input.GetKeyDown(KeyCode.Escape)) Back();
        else if(focused)
        {
#if UNITY_EDITOR
            ReadEditorKeyboard();
#endif
            ReadPointers();
        }
    }
    int painted=-1;
    Rect lastSafe;
    Vector2 lastScreen;
    bool toastVisible;
    void LateUpdate()
    {
        // Retain the current canvas between menu interactions. Live feedback, intro,
        // progress and transitions have their own changing state.
        bool animated=Playing || page==Page.Boot || page==Page.Loading || page==Page.Round || page==Page.Resume;
        bool show=Time.unscaledTime<toastEnd;
        Vector2 screen=new Vector2(Screen.width,Screen.height);
        if(!animated && painted==revision && lastSafe==Screen.safeArea && screen==lastScreen &&
           show==toastVisible && pressed.Count==0 && dragging==-1)return;
        DrawPage();
        painted=pressed.Count>0 || dragging!=-1?-1:revision;
        lastSafe=Screen.safeArea; lastScreen=screen; toastVisible=show;
    }
    void OnApplicationFocus(bool value) => Focus(value);
    void OnApplicationPause(bool value) => Focus(!value);
    void Focus(bool value)
    {
        focused=value;
        if(value || !Active)return;
        pressed.Clear(); ClearTouches();
        if(dragging!=-1 && page==Page.Layout) {edit.centers[selectedKey]=original;dragging=-1;}
        if(page==Page.Lesson) UFE.PauseGame(true);
        else if(page==Page.Resume || Live || page==Page.Round && !finished) Pause();
    }
    bool Live => page==Page.Battle || page==Page.Practice;
    void Back()
    {
        switch(page)
        {
            case Page.Home: Application.Quit(); break;
            case Page.Setup: Go(Page.Home); break;
            case Page.Roster: if(locked) {locked=false; Go(Page.Roster);} else Go(Page.Setup); break;
            case Page.Loading: ReturnTo(Page.Setup); break;
            case Page.Guide: Go(guideSource); break;
            case Page.Lesson: FinishLesson(false); break;
            case Page.Battle: case Page.Practice: Pause(); break;
            case Page.Dummy: CloseDummy(false); break;
            case Page.Pause: Go(Page.Resume); break;
            case Page.Resume: case Page.Moves: case Page.Confirm: Go(Page.Pause); break;
            case Page.Settings: Go(Page.Home); break;
            case Page.Layout: Go(layoutSource); break;
            case Page.Result: ReturnTo(Page.Home); break;
            case Page.Error: if(error=="无法读取对战配置")Application.Quit(); else ReturnTo(Page.Home); break;
        }
    }
}