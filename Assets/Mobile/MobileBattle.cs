using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;
using UFE3D;

public sealed partial class MobileHome
{
    bool finished, ending, timeout, won, draw, roundWon, lessonDone;
    bool guarding, heal=true, history=true, guardDraft, healDraft, historyDraft;
    int round, leftScore, rightScore, step, hits, chain, chainSide;
    long lastAttack=-1, lastHit=-1, nextStrike;
    float chainUntil, startFlash, recover, damage, initialDistance;
    Vector3 origin;
    string lastMove, reason;
    Page pausedPage;
    readonly float[] tail={1,1};
    readonly List<string> log=new();
    float Distance => Vector3.Distance(me.transform.position,foe.transform.position);
    void ResetStats()
    {
        finished=ending=timeout=won=draw=roundWon=lessonDone=false;
        step=leftScore=rightScore=0; round=1;
        chain=0; startFlash=chainUntil=0;
        groundForward=Vector2.zero; cursor=0;
        ResetTraining();
    }
    void ResetTraining()
    {
        log.Clear(); lastMove=reason=""; lastAttack=lastHit=-1; hits=0; recover=damage=0;
    }
    void NewRound(int n)
    {
        if(finished)return;
        round=n; ending=timeout=draw=false; tail[0]=tail[1]=1;
        if(page!=Page.Loading)Go(Page.Round);
    }
    internal void FightStarted()
    {
        if(!me || finished)return;
        if(page==Page.Loading)Progress(1);
        if(lesson) {origin=me.transform.position; initialDistance=Distance;}
        Go(lesson?Page.Lesson:practice?Page.Practice:Page.Battle);
        startFlash=Time.unscaledTime+.6f;
        if(mode==1 && P1==1 && round==1) Tip("广角 炉叔    攻击三  /  援助  /  蹲  /  跳");
        if(!focused) {if(lesson) UFE.PauseGame(true); else Pause();}
    }
    void GameEnd(ControlsScript winner,ControlsScript loser)
    {
        if(finished || practice || lesson || !winner)return;
        finished=true; won=winner==me;
        RoundEnd(winner,loser);
    }
    void RoundEnd(ControlsScript winner,ControlsScript loser)
    {
        if(ending || practice || lesson || !me)return;
        ending=true; timeout=UFE.timer<=0; draw=!winner; roundWon=winner==me;
        leftScore=me.roundsWon; rightScore=foe.roundsWon;
        Go(Page.Round);
    }
    void HitEvent(HitBox _,MoveInfo move,Hit hit,ControlsScript player)
    {
        if(!me || !player)return;
        bool mine=player.playerNum==1;
        chainSide=mine?0:1; chain=(mine?foe:me).comboHits;
        chainUntil=Time.unscaledTime+1.15f;
        if(mine)
        {
            hits++; lastHit=UFE.currentFrame; recover=0;
            if(move!=null)lastMove=MoveName(move);
            if(page==Page.Lesson && step==1)
            {
                step=2; nextStrike=UFE.currentFrame+105;
                ClearTouches();
            }
        }
        if(options.vibration>0 && (options.vibration==2 || !mine)) Vibrate();
    }
    static void Vibrate()
    {
#if UNITY_ANDROID && !UNITY_EDITOR
        try
        {
            using var unity=new AndroidJavaClass("com.unity3d.player.UnityPlayer");
            using var activity=unity.GetStatic<AndroidJavaObject>("currentActivity");
            using var service=activity.Call<AndroidJavaObject>("getSystemService","vibrator");
            service.Call("vibrate",25L);
        }
        catch(AndroidJavaException) { Handheld.Vibrate(); }
#elif UNITY_IOS && !UNITY_EDITOR
        Handheld.Vibrate();
#endif
    }
    void BlockEvent(HitBox _,MoveInfo move,Hit hit,ControlsScript defender)
    {
        if(page==Page.Lesson && step==2 && defender==me)lessonDone=true;
        if(defender==foe)recover=0;
    }
    void MoveEvent(MoveInfo move,ControlsScript player)
    {
        if(player==me && move!=null) {lastMove=MoveName(move);reason="";}
    }
    void Pause()
    {
        if(!me || finished || ending)return;
        if(page!=Page.Resume)pausedPage=page;
        UFE.PauseGame(true); Go(Page.Pause);
    }
    void OpenDummy()
    {
        guardDraft=guarding; healDraft=heal; historyDraft=history;
        UFE.PauseGame(true); Go(Page.Dummy);
    }
    void CloseDummy(bool apply)
    {
        if(apply) {guarding=guardDraft; heal=healDraft; history=historyDraft;}
        Go(Page.Practice); UFE.PauseGame(false);
    }
    void FinishLesson(bool complete)
    {
        PlayerPrefs.SetInt(Prefix+"lesson"+mode,complete?1:2); PlayerPrefs.Save();
        // Recreate both fighters, meters, AI and intro, with no carried inputs or training state.
        StartRequest(true);
    }
    void UpdateBattle()
    {
        if(!me)return;
        RefreshStance();
        if(page==Page.Round && finished && elapsed>1.65f)
        { UFE.PauseGame(true); Go(Page.Result); return; }
        if(page==Page.Resume && elapsed>=3 && focused)
        { Go(pausedPage); UFE.PauseGame(false); return; }
        if(!Playing || !focused)return;
        if(page==Page.Lesson && UFE.IsPaused())UFE.PauseGame(false);
        if(UFE.MatchManager.matchState==MatchState.RoundEnd && !ending)
        {
            Go(Page.Round); return;
        }
        if(page==Page.Lesson)
        {
            if(lessonDone) {FinishLesson(true);return;}
            if(step==0 && (mode==3?Mathf.Abs(Vector3.Dot(me.transform.position-origin,battleCamera.transform.right))>.55f:
                Distance<initialDistance-.6f))step=1;
        }
        if(page==Page.Practice)
        {
            damage=(float)(foe.lifeInfo.maxValue-foe.lifeInfo.currentValue);
            if(foe.currentSubState==SubStates.Stunned || foe.blockStunned)recover=0;
            else if(heal && (damage>0 || hits>0) && (recover+=Time.deltaTime)>=3)
            {
                foe.lifeInfo.currentValue=foe.lifeInfo.maxValue;
                UFE.FireLifePoints(foe.lifeInfo.currentValue,foe);
                ResetTraining();
            }
        }
    }
#if UNITY_EDITOR
    // Opt-in local keyboard partner for repeatable practicing of techs and counters.
    public static bool keyboardPartner22;
#endif
    void Partner(out Vector2 axes,out int mask)
    {
        axes=default; mask=0;
#if UNITY_EDITOR
        if(keyboardPartner22 && page==Page.Practice && mode==0)
        {
            if(Input.GetKey(KeyCode.I))axes.y=1;
            if(Input.GetKey(KeyCode.K))axes.y=-1;
            if(Input.GetKey(KeyCode.L))mask=8;
            if(Input.GetKey(KeyCode.O))mask=3;
            if(Input.GetKey(KeyCode.P))axes.x=foe.mirror;
            if(axes!=default || mask!=0)return;
        }
#endif
        if(page==Page.Practice && guarding)
        {
            if(mode==3)mask=4;
            else axes.x=foe.mirror;
        }
        if(page!=Page.Lesson || step!=2)return;
        if(Distance>1.5f)
        {
            if(mode==3)
            {
                var d=me.transform.position-foe.transform.position;
                axes=new Vector2(d.x,d.z).normalized;
            }
            else axes.x=-foe.mirror;
        }
        if(UFE.currentFrame>=nextStrike && Distance<2.2f && !foe.isDead && foe.currentMove==null &&
            foe.currentSubState!=SubStates.Stunned)
        {
            axes=default; mask=mode==3?512:1;
            nextStrike=UFE.currentFrame+102;
        }
    }
    static string DirectionName(Vector2Int v)
    {
        return (v.x<0?"左":v.x>0?"右":"")+(v.y<0?"下":v.y>0?"上":"");
    }
    void Record(Vector2Int before,int previous)
    {
        if(!practice && !lesson)return;
        int down=sentMask&~previous, up=previous&~sentMask;
        string entry=before!=sampled?DirectionName(sampled):"";
        if(down!=0) {lastAttack=UFE.currentFrame;reason="";}
        for(int k=1;k<=10;k++)
        {
            int bit=1<<(k-1);
            if(((down|up)&bit)==0)continue;
            string key=Label(k==10?7:k);
            if(key==null)continue;
            if(entry!="") entry+="+";
            entry+=((up&bit)!=0?"松":"")+key;
        }
        if(!string.IsNullOrEmpty(entry))
        {
            log.Add(entry); if(log.Count>4)log.RemoveAt(0);
        }
        if(down!=0 && stance!=null) ExplainInput(down);
    }
}