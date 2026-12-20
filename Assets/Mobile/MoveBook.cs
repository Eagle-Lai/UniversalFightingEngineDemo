using System;
using System.Linq;
using System.Collections.Generic;
using UnityEngine;
using UFE3D;

public sealed partial class MobileHome
{
    static string MoveName(MoveInfo move)=>move.moveName switch {
        "Light Punch"=>"轻拳","Heavy Punch"=>"重拳","Medium Punch"=>"中拳","Standing Light Kick"=>"轻腿",
        "Heavy Kick"=>"重腿","Standing Medium Kick"=>"中腿","Throw Attempt"=>"抛投","Power Hit"=>"满能量强击",
        "Fire Ball Light"=>"轻飞弹","Fire Ball Heavy"=>"重飞弹","Fire Ball Medium"=>"中飞弹","Launcher"=>"挑空踢",
        "Wall Launcher"=>"击墙","Focus Start"=>"蓄力起手","Focus Light"=>"蓄力轻击","Focus Medium"=>"蓄力中击",
        "Focus Heavy"=>"蓄力重击","Focus Unblockable"=>"蓄力破防","Assist Call"=>"援助",
        "Dash_FF"=>"前冲","Dash_BB"=>"后撤",_=>string.IsNullOrWhiteSpace(move.moveName)?move.name:move.moveName};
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
}