using System;
using System.Linq;
using System.Collections.Generic;
using UnityEngine;
using UFE3D;

public sealed partial class MobileHome
{
    class Entry
    {
        public MoveInfo move;
        public MoveInputs command;
        public int group;
        public string name, requirement;
    }
    readonly List<Entry> entries=new(), rows=new();
    readonly List<int> groups=new();
    int group;
    float scroll,dragY;
    static readonly string[] Categories={"常用","特殊技","投技","空中","专属分支","能量"};
    static string MoveName(MoveInfo move)=>move.moveName switch {
        "Light Punch"=>"轻拳","Heavy Punch"=>"重拳","Medium Punch"=>"中拳","Standing Light Kick"=>"轻腿",
        "Heavy Kick"=>"重腿","Standing Medium Kick"=>"中腿","Throw Attempt"=>"抛投","Power Hit"=>"满能量强击",
        "Fire Ball Light"=>"轻飞弹","Fire Ball Heavy"=>"重飞弹","Fire Ball Medium"=>"中飞弹","Launcher"=>"挑空踢",
        "Wall Launcher"=>"击墙","Focus Start"=>"蓄力起手","Focus Light"=>"蓄力轻击","Focus Medium"=>"蓄力中击",
        "Focus Heavy"=>"蓄力重击","Focus Unblockable"=>"蓄力破防","Assist Call"=>"援助",
        "Dash_FF"=>"前冲","Dash_BB"=>"后撤",_=>string.IsNullOrWhiteSpace(move.moveName)?move.name:move.moveName};
    static int ButtonNumber(ButtonPress b)
    {
        int n=(int)b-(int)ButtonPress.Button1+1;
        return n>=1 && n<=12?n:0;
    }
    string Translate(ButtonPress b)
    {
        int n=ButtonNumber(b);
        if(n!=0)return n<=6?Label(n):n==10 && mode==3?"轻拳":null;
        bool chase=mode==2;
        return b switch
        {
            ButtonPress.Forward=>chase?"上":"前",ButtonPress.Back=>chase?"下":"后",
            ButtonPress.Down=>chase?"右":"下",ButtonPress.Up=>chase?"左":"上",
            ButtonPress.DownForward=>chase?"右上":"斜前下",ButtonPress.DownBack=>chase?"右下":"斜后下",
            ButtonPress.UpForward=>chase?"左上":"斜前上",ButtonPress.UpBack=>chase?"左下":"斜后上",_=>null
        };
    }
    string AssistReason()
    {
        if(!me || stance==null)return null;
        foreach(var p in me.assists)if(p && p.GetActive())return "援助角色已在场";
        var a=Array.Find(stance,m=>m!=null && m.characterAssist.Length>0 && m.defaultInputs.buttonExecution.Contains(ButtonPress.Button4));
        if(a==null)return "当前架势无援助";
        if(!me.MoveSet.CheckMeterRequirements(a.selfConditions.meterRequirements,me))return "援助能量不足";
        if(!me.MoveSet.ValidateMoveStances(a.selfConditions,me))return "当前姿态不能援助";
        return null;
    }
    string Conditions(MoveInfo m)
    {
        var parts=new List<string>();
        var states=m.selfConditions.possibleMoveStates;
        string State(PossibleStates s)=>s switch{PossibleStates.Stand=>"站立",PossibleStates.Crouch=>"蹲下",PossibleStates.Down=>"倒地",_=>"空中"};
        if(states.Length>0)
        {
            string st=string.Join("/",states.Select(x=>State(x.possibleState)).Distinct());
            if(!states.Any(x=>x.possibleState==me.currentState))st="需"+st;
            parts.Add(st);
        }
        if(m.previousMoves.Length>0)
            parts.Add("接 "+string.Join("/",m.previousMoves.Where(x=>x!=null).Select(MoveName)));
        foreach(var need in m.selfConditions.meterRequirements)
        {
            string suffix=need.deltaValueType.ToString()=="Percentage"?"%":"";
            parts.Add((me.MoveSet.CheckMeterRequirements(new[]{need},me)?"能量":"能量不足，需")+
                ((float)need.valueRequired).ToString("0.#")+suffix);
        }
        if(m.IsThrow(true)||m.IsThrow(false))parts.Add("近身可投");
        if(!me.MoveSet.ValidateMoveStances(m.opponentConditions,foe) ||
            !me.MoveSet.CheckMeterRequirements(m.opponentConditions.meterRequirements,foe))parts.Add("目标状态不符");
        if(states.Length>0 && states.All(x=>100*(float)me.normalizedDistance>x.proximityRangeEnds))parts.Add("距离过远");
        if(m.characterAssist.Length>0 && AssistReason() is string why)parts.Add(why);
        if(m.defaultInputs.chargeMove)parts.Add("按住 "+((float)m.defaultInputs._chargeTiming).ToString("0.##")+" 秒");
        if((P1>=6||mode==0&&P1==2))
            foreach(var pre in m.previousMoves)
                foreach(var w in pre.frameLinks.Where(w=>w.linkableMoves.Any(t=>t.id==m.id)))
                    parts.Add(w.activeFramesBegins+"-"+w.activeFramesEnds+"帧");
        return string.Join(" · ",parts);
    }
    void OpenMoves()
    {
        entries.Clear();groups.Clear();
        foreach(var move in me.MoveSet.attackMoves)
        {
            if(move==null || move.moveName.Contains("Throw Reaction") || move.moveName=="Throw Confirm")continue;
            foreach(var cmd in new[]{move.defaultInputs,move.altInputs})
            {
                if(cmd==null || cmd.buttonExecution.Length==0 || !cmd.onPressExecution && !cmd.onReleaseExecution ||
                    cmd.buttonSequence.Concat(cmd.buttonExecution).Any(b=>Translate(b)==null))continue;
                int g=move.IsThrow(true)||move.IsThrow(false)?2:
                    cmd.buttonSequence.Length>0 || cmd.chargeMove || cmd.onReleaseExecution ||
                    move.selfConditions.meterRequirements.Length>0 || move.characterAssist.Length>0?1:0;
                if((P1>=6||mode==0&&P1==2)){
                    if(move.previousMoves.Length>0)g=4;
                    else if(move.selfConditions.meterRequirements.Length>0)g=5;
                    else if(move.selfConditions.possibleMoveStates.Any(st=>st.possibleState==PossibleStates.NeutralJump))g=3;
                }
                entries.Add(new Entry{move=move,command=cmd,group=g,name=MoveName(move),requirement=Conditions(move)});
            }
        }
        for(int i=0;i<Categories.Length;i++)if(entries.Exists(x=>x.group==i))groups.Add(i);
        SetGroup(groups.Count==0?0:groups[0]); Go(Page.Moves);
    }
    void SetGroup(int id)
    {
        group=id;scroll=0;rows.Clear();rows.AddRange(entries.Where(e=>e.group==id).OrderBy(e=>e.command.buttonSequence.Length));
    }
    void Scroll(float dy)
    {
        if(dy==0)return;
        painted=-1;
        scroll=Mathf.Clamp(scroll+dy,0,Mathf.Max(0,rows.Count-5)*88);
    }
    void Command(Entry e,float x,float y)
    {
        var cmd=e.command;
        string prefix=cmd.onReleaseExecution?"按住后松开":cmd.chargeMove || e.move.moveName=="Focus Start"?"按住":"";
        int count=cmd.buttonExecution.Length+cmd.buttonSequence.Length;
        float s=Mathf.Min(1,359f/(count*94+(cmd.buttonExecution.Length-1)*27+prefix.Length*20));
        if(prefix.Length>0)
        {
            TextAt(prefix,x,y,18*s,K,0);x+=prefix.Length*20*s;
        }
        void Key(ButtonPress key)
        {
            string label=Translate(key);bool act=ButtonNumber(key)>0;
            float w=(act?84:label.Length>2?89:60)*s;
            Box(x,y-21,w,43,act?Y:K,1,5);
            if(act)Art("icon"+Sign(label),x+20*s,y,.57f*s,0,K);
            TextAt(label,x+w*.5f+(act?12:1)*s,y,20*s,act?K:P,.5f,w-(act?28:6)*s);
            x+=w+9*s;
        }
        foreach(var b in cmd.buttonSequence)Key(b);
        for(int i=0;i<cmd.buttonExecution.Length;i++)
        {
            if(i>0){TextAt("+",x+9*s,y,24*s,K);x+=27*s;}
            Key(cmd.buttonExecution[i]);
        }
    }
    void MovePage()
    {
        PanelFace(P1,0,0,354,720,47); Art("moves");BackButton();
        Chip(Modes[mode],57,471,147,C,35); En(HarborRoster.Names[P1],54,531,52,P,0,247);
        Button(50,597,235,65,"返回暂停",Back,0,"back");
        // Keep the six tabs clear of the live battle HUD behind the book.
        if(mode==0 && (P1>=6||mode==0&&P1==2) && groups.Count>3) Box(402,42,840,67,0x222131);
        for(int i=0;i<groups.Count;i++)
        {
            int id=groups[i];Tab(groups.Count>3?408+i*139:441+i*171,46,groups.Count>3?130:160,58,Categories[id],id==group,()=>SetGroup(id));
        }
        Hot(393,120,846,462,null,(p,begin)=>{if(!begin)Scroll(dragY-p.y);dragY=p.y;});
        int firstRow=Mathf.RoundToInt(scroll/88);
        for(int n=0;n<5 && n+firstRow<rows.Count;n++)
        {
            int x=421-n*5,y=134+n*88;
            var row=rows[n+firstRow];var m=row.move;
            Box(x,y,788,77,P,1,9);Box(x,y,9,77,n<2?C:V,1,8);
            Heavy(row.name,x+26,y+37,23,K,126,0);
            Command(row,x+158,y+38);
            Box(x+530,y+16,1,45,K,.36f);
            TextAt(row.requirement,x+551,y+24,18,K,0,225);
            TextAt("起手 "+m.startUpFrames+"   有效 "+m.activeFrames+"   恢复 "+m.recoveryFrames,x+551,y+52,16,0x524662,0,224);
        }
        if(rows.Count>5)
        {
            float h=440f*5/rows.Count;
            Box(1231,134,5,440,M,.32f);Box(1231,134+(440-h)*scroll/((rows.Count-5)*88),5,h,Y);
        }
    }
    void ExplainInput(int down)
    {
        foreach(var m in stance)
        {
            if(m==null || m.defaultInputs.buttonExecution.Length==0)continue;
            var cmd=m.defaultInputs;
            int mask=0;
            foreach(var b in cmd.buttonExecution){int n=ButtonNumber(b);if(n!=0)mask|=1<<(n-1);}
            if((mask&down)==0 || (mask&sentMask)!=mask)continue;
            if(cmd.buttonSequence.Length>0)
            {
                var recent=me.MoveSet.lastButtonPresses;
                if(recent.Count<cmd.buttonSequence.Length){if(mask==3)reason="方向缺失"; continue;}
            }
            if(!me.MoveSet.CheckMeterRequirements(m.selfConditions.meterRequirements,me)){reason="能量不足";return;}
            if(m.IsThrow(true)||m.IsThrow(false))
            {
                if(m.selfConditions.possibleMoveStates.All(s=>100*(float)me.normalizedDistance>s.proximityRangeEnds) &&
                   m.selfConditions.possibleMoveStates.Length>0)reason="距离不够";
            }
            if(me.currentMove!=null && me.currentMove.frameLinks.Length==0)reason="时机不符";
        }
    }
}