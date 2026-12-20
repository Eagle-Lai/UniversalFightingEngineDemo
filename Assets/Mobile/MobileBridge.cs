using UnityEngine;
using UFE3D;

public partial class UFE
{
    void StartMobileMatch()
    {
        // UFE.Awake has built a private config. Keep the original desktop FullInterface branch
        // for CPU selection in _StartGame, but never invoke the original menu stack.
        standaloneInputModule.enabled=false;
        p1Controller.Initialize(config.player1_Inputs);
        p2Controller.Initialize(config.player2_Inputs);
        SetCPU(1,false);
        SetCPU(2,gameMode==GameMode.VersusMode);
        if(GetCPU(2) && (!IsAiAddonInstalled || !p2FuzzyAI || config.aiOptions.engine!=AIEngine.FuzzyAI))
        {
            MobileHome.Active.NoOpponent();
            return;
        }
        timeScale=config._gameSpeed;
        currentFrame=0;
        _StartGame(0);
        if(GetCPU(2) && (!(p2Controller.cpuController is RuleBasedAI cpu) || !cpu.HasInstructions))
            MobileHome.Active.NoOpponent();
    }

    internal static void CloseMobile()
    {
        if(musicAudioSource) musicAudioSource.Stop();
        if(soundsAudioSource) soundsAudioSource.Stop();
        gameRunning=false;
        ClearAllActions();
        instantiatedObjects.Clear();
        p1TeamControlsScripts.Clear(); p2TeamControlsScripts.Clear();
        p1ControlsScript=p2ControlsScript=null;
        if(GameEngine) GameEngine.SetActive(false);
        if(canvasGroup) canvasGroup.gameObject.SetActive(false);
        if(NetworkManager) NetworkManager.SetActive(false);
        if(battleGUI) battleGUI.OnHide();
        battleGUI=currentScreen=null;
        freezePhysics=freeCamera=newRoundCasted=pauseTimer=false;
        normalizedCam=true;
        gameMode=GameMode.None;
        timeScale=1;
        MatchManager=null; CameraScript=null;
        GameEngine=SpawnPool=null;
        p1Controller=p2Controller=localPlayerController=remotePlayerController=null;
        p1SimpleAI=p2SimpleAI=null; p1FuzzyAI=p2FuzzyAI=null; p1RandomAI=p2RandomAI=null;
        GameManager=null; FluxCapacitor=null; ReplayMode=null;
        memoryDump.Clear();
        // Only the mobile scene owns these engine objects. SceneManager unloads their
        // GameObjects, while static references must not keep a previous match alive.
        musicAudioSource=soundsAudioSource=null;
        UFEInstance=null; UIManager=null; eventSystem=null;
        canvas=null; canvasGroup=null; graphicRaycaster=null; standaloneInputModule=null;
        NetworkManager=LANManager=null;
        lanMultiplayerAPI=bluetoothMultiplayerAPI=onlineMultiplayerAPI=null;
        config=null;
    }
}