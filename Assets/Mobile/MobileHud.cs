using UnityEngine;
using UFE3D;

public sealed partial class MobileHome
{
    readonly Deck deckDefault=new();
    static string Sign(string key)=>key switch
    {
        "蹲"=>"down","投"=>"throw","跳"=>"jump","蓄力"=>"bolt","防御"=>"guard",
        "飞弹"=>"orb","重腿"=>"boot","踢" or "轻腿" or "中腿"=>"kick",
        "重拳" or "强击" or "攻击三"=>"heavy","援助"=>"swap", _=>"punch"
    };
    void DrawKey(int n,string label,float x,float y,float s,bool down)
    {
        uint accent=down?K:n==3||n==6?Y:n<3?C:P;
        Art("pad"+n+(down?"1":"0"),x,y,s);
#if UNITY_EDITOR
        Keycap(KeyNames[n],x+33*s,y-33*s,s,down);
#endif
        if(label=="1+2"){ En(label,x,y,30*s,down?K:P);return; }
        string sign=Sign(label);
        Art(sign=="swap"?"iconswap":"sign"+sign+(down?"1":"0"),x,y-12*s,s,0,accent);
        TextAt(label,x,y+20*s,20*s,down?K:P,.5f,66*s,false,.04f);
        if(n==2 || n==5)for(int j=0;j<2;j++)Box(x+(17+5*j)*s,y-3*s,4*s,9*s,accent,1,3*s);
    }
    static readonly string[][] compass={
        new[]{"右","跳","左","蹲"},new[]{"右","远","左","近"},
        new[]{"右","进","左","退"},new[]{"右","上","左","下"}};
    void DrawStick(float x,float y,float s,int m,bool down)
    {
        Art("stick"+m,x,y,s);
        if(down && sector>=0)
        {
            float a=-sector*Mathf.PI/4;
            Art("sector",x,y,s,s,White,1,a);
            if(sector%2==0)TextAt(compass[m][sector/2],x+Mathf.Cos(a)*72*s,y+Mathf.Sin(a)*72*s,18*s,K);
        }
        var d=down?delta*s*16:Vector2.zero;
        Art(down?"cap1":"cap0",x+d.x,y+d.y,s);
#if UNITY_EDITOR
        StickKeycaps(x,y,s,down);
#endif
    }
    void DrawDeck(Deck d,bool editing=false)
    {
        float normal=alpha;
        for(int k=0;k<8;k++)
        {
            var label=Label(k); if(label==null)continue;
            Vector2 p=Center(k,d);
            float s=d.sizes[k];
            bool active=holds[k]>0 && !editing;
            float fade=active?1:Mathf.Clamp01((flash[k]-Time.unscaledTime)/.08f);
            bool teaching=page==Page.Lesson && Allowed(k);
            float inactive=editing || teaching?1:page==Page.Lesson?.28f:.5f+.25f*options.opacity;
            if(page==Page.Round)inactive=.27f;
            if(k==4 && P1==1 && !editing && AssistReason()!=null)inactive=.38f;
            alpha=normal*Mathf.Lerp(inactive,1,fade);
            if(k==0)
            {
                if(!editing && options.floating==1 && page!=Page.Lesson && !active)continue;
                if(active)p=stick;
                DrawStick(p.x,p.y,s,mode,fade>0);
            }
            else DrawKey(k,label,p.x,p.y,s,fade>0);
            if(teaching && (step!=1 || k!=0) || mode==1 && P1==1 && Live && k>=3 && k<=6 && elapsed<2)
                Art("halo",p.x,p.y,s*(k==0?1:.44f));
        }
        alpha=normal;
    }
    // Tall screens have equal space above and below the 1280 x 720 design area.
    float HudTop => -bottom;
    void Hud()
    {
        float top=HudTop;
        Art("hud",0,top);
        for(int i=0;i<2;i++)
        {
            var cs=i==0?me:foe; int id=i==0?P1:P2;
            int dir=i==0?1:-1; float x=i==0?55:1225;
            uint co=i==0?C:R;
            float f=Mathf.Clamp01((float)(cs.lifeInfo.currentValue/cs.lifeInfo.maxValue));
            if(Playing)tail[i]=Mathf.MoveTowards(Mathf.Max(f,tail[i]),f,Time.deltaTime*.19f);
            Box(x+42*dir,top+62,458*dir,39,K,1,-12*dir);
            Box(x+62*dir,top+66,431*dir,27,0x493948,1,-10*dir);
            Box(x+62*dir,top+66,431*tail[i]*dir,27,P,1,-10*dir);
            if(f>0)Art("hp"+i,x+62*(1-f)*dir,top,f*dir,1);
            Box(x,top+36,80*dir,80,Dye[id],1,8*dir);
            Face(id,x,top+36,80*dir,8*dir);
            Art("bars"+i,x,top,dir,1);
            int bar=0;
            foreach(var g in cs.gaugeInfos)
            {
                if(!g.visible || g.maxValue<=0)continue;
                float yy=top+103+14*bar;
                float fill=Mathf.Clamp01((float)(g.currentValue/g.maxValue));
                Box(x+83*dir,yy,238*dir,10,K,1,-3*dir);
                if(fill>0)Box(x+83*dir,yy,238*dir*fill,10,bar==0?Y:co,1,-3*dir);
                for(int k=1;k<4;k++)Box(x+(83+59*k)*dir,yy,2*dir,10,K,1,-3*dir);
                bar++;
            }
            if(!practice && !lesson)
                for(int j=0;j<2;j++)
                {
                    float cx=x+(459+j*27)*dir;
                    Blit(tiles["white"],cx-8,top+103,16,16,P,1,0,.7854f,cx,top+111);
                    Blit(tiles["white"],cx-6,top+105,12,12,cs.roundsWon>j?Y:K,1,0,.7854f,cx,top+111);
                }
            Chip(i==0?"P1":practice||lesson?"木桩":"CPU",i==0?149:1084,top+45,i==0?43:60,co,25);
            En(HarborRoster.Names[id],i==0?204:1073,top+44,24,P,i,319);
            if(cs.harbor)TextAt((cs.MoveSet.currentCombatStance==CombatStances.Stance1?"A  ":"B  ")+cs.harbor.Summary,i==0?405:875,top+44,18,Y);
            if(mode!=0) Marker(cs,i);
        }
        if(practice || lesson)Heavy(lesson?"教学":"练习",640,top+73,32,Y);
        else
        {
            En(Mathf.CeilToInt((float)UFE.timer).ToString(),640,top+69,61,P,.5f,126);
            Chip("第 "+round+" 回合",583,top+113,114,Y,28);
        }
        if(!lesson)
        {
            Art("stop",600,top+136);
#if UNITY_EDITOR
            if(Live)Keycap("ESC",679,top+186,.9f,false);
#endif
            if(Live)Hot(640-Mathf.Max(72,minTouch)/2,top+169-Mathf.Max(60,minTouch)/2,
                Mathf.Max(72,minTouch),Mathf.Max(60,minTouch),Pause);
        }
        if(page==Page.Lesson) LessonPanel();
        DrawDeck(deck);
        if(practice && !lesson)TrainingPanel();
        else if(!lesson && mode!=2)
        {
            float center=deck.swapped?722:558;
            Box(center-135,640+bottom,271,41,K,.79f,7); En(Short[mode],center,659+bottom,19);
        }
        if(!lesson && chain>1 && Time.unscaledTime<chainUntil)
        {
            alpha=Mathf.Clamp01((chainUntil-Time.unscaledTime)*4);
            int x=chainSide==0?0:1000;
            Art("combo",x);En(chain.ToString(),x+86,237,84,Y,.5f,73);alpha=1;
        }
        if(Live && Time.unscaledTime<startFlash)
        {
            Box(520,276,228,80,K,.9f,17);Heavy("开 始",640,316,50,Y);
        }
    }
    void Marker(ControlsScript c,int n)
    {
        Vector3 p=c.transform.position;
        Vector3 foot=battleCamera.WorldToScreenPoint(p);
        if(foot.z<=0)return;
        Vector3 head=battleCamera.WorldToScreenPoint(p+Vector3.up*2.5f);
        float x=(foot.x-start.x)/unit,y=(start.y-foot.y)/unit;
        float width=Mathf.Clamp((head.y-foot.y)/unit*.32f,42,142);
        Art("foot"+n,x,y,width/96);
        float hx=Mathf.Clamp((head.x-start.x)/unit,89-extra,1191+extra);
        float hy=Mathf.Clamp((start.y-head.y)/unit-18,HudTop+155,632+bottom);
        if(Mathf.Abs(hx-640)<(page==Page.Practice?246:80))hy=Mathf.Max(hy,HudTop+220);
        if(practice && !lesson && history && Mathf.Abs(hx-HistoryX)<232)
            hy=Mathf.Min(hy,HistoryY-72);
        Art("flag"+n,hx,hy);
    }
    void LessonPanel()
    {
        Art("lesson");
        Button(1015,146,204,52,"跳过教学",()=>FinishLesson(false));
        Chip((step+1)+"  /  3",82,174,92,Y);
        string attack=Label(mode==3?7:1);
        string title=step==0?mode==3?"先横向走位":"先靠近对手":step==1?"命中对手":"防住一次攻击";
        string toward=mode==2?"上":mode==3?"左或右":me.mirror<0?"右":"左";
        string back=mode==2?"下":me.mirror<0?"左":"右";
        string body=step==0?"左拇指向"+toward+"推，迈出一步。":step==1?"靠近后，点按"+attack+"。":
            mode==3?"按住防御键，挡住来拳。":"向"+back+"拉住方向盘，挡住来拳。";
        Heavy(title,76,235,41,P,330,0);TextAt(body,79,296,22,P,0,321);
        TextAt(step<2?"对手不会主动攻击":nextStrike-UFE.currentFrame<40?"注意来拳！":"即将出拳，准备防御",562,544,20,Y,.5f,296);
    }
    float HistoryX => deck.swapped?732:542;
    float HistoryY => 606+bottom;
    void TrainingPanel()
    {
        if(page==Page.Practice)
        {
            bool wide=mode==0 && ((me && me.harbor) || (foe && foe.harbor));
            Button(wide?145:440,HudTop+133,134,48,"重置位置",()=>StartRequest(true));
            Button(wide?1001:706,HudTop+133,134,48,"木桩设置",OpenDummy);
        }
        if(!history)return;
        float x=HistoryX,y=HistoryY;
        Art("tips",x-193,y-38,1,1.15f);
        if(log.Count>0)
        {
            float w=342f/log.Count;
            for(int i=0;i<log.Count;i++)Chip(log[i],x-174+i*w,y-12,w-8,i==log.Count-1?Y:P,27);
        }
        TextAt((string.IsNullOrEmpty(reason)?lastMove:reason)+"    /    "+hits+" 次命中    "+Mathf.RoundToInt(damage)+" 伤害",x,y+22,18,P,.5f,349);
        string frames=(lastAttack<0?"":"按下 F"+lastAttack)+(lastHit<0?"":"   命中 F"+lastHit);
        TextAt(frames,x,y+48,16,Y);
    }
    void RoundPage()
    {
        if(!me)return;
        if(!ending && UFE.MatchManager.matchState==MatchState.RoundEnd)return;
        if(lesson || practice)
        {
            Art("hud",0,HudTop); Heavy(lesson?"教学":"练习",640,HudTop+73,32,Y);
            DrawDeck(deck);
            return;
        }
        Wash(K,ending?.47f:.375f);
        if(!ending)DrawDeck(deck);
        Art(ending?"stamp1":"stamp0");
        if(ending)
        {
            if(!timeout && !draw)Art("ko");
            else Heavy(draw?"平 局":"时间到",640,316,132,Y,590);
            Heavy(draw?"平局，再战一回合":"第 "+round+" 回合"+(roundWon?"获胜":"失利")+"     "+leftScore+"  /  "+rightScore,640,506,29,P,392);
        }
        else
        {
            if(round<10)Art("digit"+round,864,305);
            else En(round.ToString(),862,306,151,Y,.5f,160);
            Heavy("准 备",640,506,37);
        }
    }
}