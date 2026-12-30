using UnityEngine;
using System;

public sealed partial class MobileHome
{
    void DrawPage()
    {
        Measure();
        targets.Clear();lastSheet=-99;layerIndex=0;alpha=1;
        bool inGame=me && page!=Page.Result;
        if(!inGame || page==Page.Moves)
        {
            Wash(K);
            Art("background",-extra,-bottom,1+extra/640,1+bottom/360);
        }
        if(inGame && page!=Page.Layout && page!=Page.Moves && page!=Page.Round)
            Hud();
        switch(page)
        {
            case Page.Boot:
                Cover(); Art("emblem"); Heavy("正在准备对战大厅",61,615,21,P,480,0);
                En(Mathf.RoundToInt(progress*100)+"%",1213,613,33,Y,1); Meter(60,649,1160,progress,Y); break;
            case Page.Home: Lobby(); break;
            case Page.Setup: Setup(); break;
            case Page.Roster: Roster(); break;
            case Page.Loading: Versus(); break;
            case Page.Guide: GuidePage(); break;
            case Page.Settings: SettingsPage(); break;
            case Page.Layout: LayoutPage(); break;
            case Page.Moves: MovePage(); break;
            case Page.Pause: PausePage(false); break;
            case Page.Resume: Wash(K,.62f);Art("resume"+Mathf.Clamp(3-(int)elapsed,1,3));break;
            case Page.Dummy: DummyPage(); break;
            case Page.Confirm: PausePage(true);Dialog(false);break;
            case Page.Error:
                if(error=="无法读取对战配置"){Cover();Art("emblem");}else Versus();
                Dialog(true);break;
            case Page.Round: RoundPage(); break;
            case Page.Result: ResultPage();break;
            case Page.Returning: Heavy("正在返回",640,360,32,Y);break;
        }
        if(Time.unscaledTime<toastEnd)
        {
            Box(377,216,526,51,K,.94f,11);TextAt(toast,640,241,21,Y,.5f,496);
        }
        for(int i=layerIndex;i<layers.Count && layers[i].enabled;i++)layers[i].enabled=false;
    }
    void ShowGuide() { guideSource=page; guide=mode; Go(Page.Guide); }
    void Lobby()
    {
        Art("home");
        Button(878,40,182,56,"操作指南",ShowGuide,0,"book");
        Button(1074,40,150,56,"设置",()=>{draft=options.Copy();Go(Page.Settings);},0,"gear");
        for(int i=0;i<4;i++)
        {
            int n=i; float x=34+295*i;
            bool down=Hot(x,133,280,493,()=>SelectMode(n),null,42);
            alpha=enabledModes[i]?1:.4f;
            Poster(i,x); Art("number"+i); Art("title"+i); Art("trait"+i); Art("ribbon"+i);
            if(down)Box(x,133,280,493,Y,.18f,42);
            Outline(x,133,280,493,42,down?Y:mode==i?P:0x817988,down?6:mode==i?3:1);
            alpha=1;
            if(!enabledModes[i])Chip("资源不可用",x+75,356,155,M);
        }
    }
    static readonly string[] Descriptions={"后拉防御，上推起跳","上下移动纵深，后拉防御","上推接近对手，向两侧绕行","自由走位，按住防御键格挡"};
    void Setup()
    {
        Preparation(); BackButton();
        TextAt(Descriptions[mode],63,613,22,P,0,378);
        Tab(630,153,285,80,"人机对战",!practice,()=>practice=false,"vs");
        Tab(930,153,285,80,"自由练习",practice,()=>practice=true,"target");
        if(!practice)
        {
            Art("difficulty");Art("rules");
            for(int i=0;i<3;i++){int n=i;Tab(630+199*i,326,187,66,Levels[i],i==difficulty,()=>difficulty=n);}
        }
        else
        {
            Chip("02",631,289,42,Y); Heavy("木桩陪练",683,289,23,P,350,0);
            TextAt(StageLabel+"     /     不限时间     /     可随时重置",635,358,22,P,0);
            Box(630,430,582,1,P,.26f);
        }
        TextAt(mode>=2?HarborRoster.Names[0]+"    镜像对战":"下一步选择双方角色",638,523,22,M,0);
        Button(606,589,216,77,"操作指南",ShowGuide,0,"book");
        Button(832,589,385,77,mode<2?"选择角色":practice?"开始练习":"开始对战",ConfirmSetup,1);
    }
    void ConfirmSetup()
    {
        locked=false;
        if(mode<2)Go(Page.Roster); else StartRequest();
    }
    int RosterPage => mode==0 && (locked?P2:P1)>=6 ? 1 : 0;
    void SwitchRosterPage()
    {
        int target=Pools[0][6*(1-RosterPage)];
        if(locked)P2=target;else P1=target;
        painted=-1;
    }
    void Roster()
    {
        Preview(P1); Preview(P2,true); Art("roster");BackButton();
        En(HarborRoster.Names[P1],51,546,53,P,0,300);
        En(HarborRoster.Names[P2],960,546,53,P,0,300);
        Heavy(locked?practice?"正在选择木桩角色":"正在选择电脑对手":"正在选择我方角色",640,138,25);
        var pool=Pools[mode];
        if(mode==0) Button(514,579,252,41,RosterPage==0?"新阵容  2/2":"原阵容  1/2",SwitchRosterPage,0);
        for(int j=0;j<Math.Min(6,pool.Length);j++)
        {
            int id=pool[j+6*RosterPage],x=429+j%3*145+(mode==1?72:0),y=186+j/3*168+(mode==1?84:0);
            bool down=Hot(x,y,136,154,()=>{if(locked)P2=id;else P1=id;});
            PanelFace(id,x,y,126,154,9);
            Box(x,y+121,126,33,K,.91f,2);
            Heavy(HarborRoster.Names[id],x+64,y+137,21);
            bool a=P1==id,b=locked && P2==id;
            if(a)Chip("P1",x+9,y+16,50,C,29);
            if(b)Chip("CPU",x+(a?67:9),y+16,58,R,29);
            Outline(x,y,126,154,9,down?Y:b?R:a?C:0x746c77,a||b?4:1.5f);
        }
        TextAt(locked?"点击头像更换对手":"点击头像选择我方",640,547,20,M);
        if(locked)Button(54,607,241,62,"重选我方",Back,0,"refresh");
        Button(916,604,306,65,locked?practice?"开始练习":"开始对战":"确定我方",ConfirmRoster,1);
        TextAt(StageLabel+"    /    "+Rules,639,634,20);
    }
    void ConfirmRoster()
    {
        if(!locked){locked=true;Go(Page.Roster);}else StartRequest();
    }
    void Versus()
    {
        PanelFace(P1,0,0,575,720,88); PanelFace(P2,623,0,575,720,88,true); Art("divider");
        En(HarborRoster.Names[P1],53,534,81,P,0,500);
        En(HarborRoster.Names[P2],1219,534,81,P,1,500);
        TextAt(Modes[mode]+"     /     "+StageLabel+"     /     "+Rules,59,616,21,P,0);
        TextAt("正在加载",1069,616,19,P,1); En(Mathf.RoundToInt(progress*100)+"%",1212,611,39,Y,1);
        Meter(61,651,1153,progress,Y);
    }
    void GuidePage()
    {
        Art("guide");BackButton();
        for(int i=0;i<4;i++){int n=i;Tab(56+295*i,134,282,60,Modes[i],guide==i,()=>guide=n);}
        int fighter=guideSource==Page.Setup && guide==mode?P1:0;
        DrawStick(288,404,1,guide,false);
        for(int k=1;k<8;k++)
        {
            string label=Buttons(guide,fighter)[k]; if(label==null)continue;
            var p=deckDefault.centers[k];DrawKey(k,label,p.x-120,p.y-146,1,false);
        }
        string[] help={"后拉防御，斜后下蹲防。","上下移动纵深，后拉防御。","下拉防御。轻飞弹    右  上  轻拳","按住防御键，后退不能格挡。"};
        TextAt(help[guide],285,564,20,P,.5f,477);
        TextAt("以 "+HarborRoster.Names[fighter]+" 为例，换人后键名随招式变化。",910,564,20,P,.5f,587);
        Button(967,613,249,58,"知道了",Back,1);
    }
    void PausePage(bool backdrop)
    {
        Wash(K,.62f);Art("pause");
        TextAt(Modes[mode]+"     /     "+(practice?"自由练习":"第 "+round+" 回合"),84,201,21,M,0);
        Button(99,245,373,67,practice?"继续练习":"继续对战",()=>Go(Page.Resume),1,"play");
        Button(89,329,373,67,"查看招式",OpenMoves,0,"book");
        Button(79,413,373,67,"调整键位",OpenLayout,0,"controls");
        Button(69,497,373,67,practice?"重置练习":"重新对战",()=>Confirm(true),0,"refresh");
        Button(59,581,373,67,"返回首页",()=>Confirm(false),0,"home");
        if(backdrop)targets.Clear();
    }
    void Confirm(bool again)
    {
        restart=again;
        if(!practice)Go(Page.Confirm);
        else if(again)StartRequest(true);else ReturnTo(Page.Home);
    }
    void Dialog(bool failed)
    {
        bool boot=failed && error=="无法读取对战配置";
        Wash(K,.82f);Art(failed?"dialog1":"dialog0");
        Heavy(failed?"加载中断":restart?"重新对战":"离开对战",411,195,36,K,355,0);
        Heavy(failed?error:restart?"确认重新对战吗？":"确认返回首页吗？",641,312,43,K,607);
        TextAt(failed?boot?"请重新读取对战配置。":unavailable?"可以改为自由练习或返回首页。":"已保留双方角色和对战设置，可重新加载。":
            "本场比分将被清除，已保存的键位不会改变。",640,380,23,0x211F2B,.5f,601);
        Button(340,455,278,71,failed?boot?"退出":"返回首页":"取消",Back);
        Button(631,455,288,71,failed?unavailable?"自由练习":"重试":restart?"重开":"离开",()=>{
            if(boot){bootStep=0;progress=0;Go(Page.Boot);}
            else if(failed){if(unavailable)practice=true;StartRequest(!lesson);}
            else if(restart)StartRequest(true);else ReturnTo(Page.Home);
        },failed?1:2,failed?"refresh":null);
    }
    void ResultPage()
    {
        Award();
        En(HarborRoster.Names[P1],135,650,26,P,0,385);
        Chip(Modes[mode],773,84,164,won?Y:0xDAA4FF,40);
        En(leftScore.ToString(),904,292,74);En(rightScore.ToString(),1059,292,74);
        TextAt("第 "+round+" 回合    /    "+(timeout?"时间耗尽":won?"击倒获胜":"被击倒"),792,385,21,M,0,389);
        Button(704,430,503,73,"再战一场",()=>StartRequest(true),1,"refresh");
        Button(688,521,248,63,mode<2?"重选角色":"对战准备",()=>ReturnTo(mode<2?Page.Roster:Page.Setup),0,"swap");
        Button(943,521,249,63,"自由练习",()=>{practice=true;StartRequest(true);},0,"target");
        Button(672,602,504,60,"返回首页",Back,0,"home");
    }
    void DummyPage()
    {
        Art("drawer");
        Tab(715,224,240,67,"站立",!guardDraft,()=>guardDraft=false);
        Tab(967,224,243,67,"持续防御",guardDraft,()=>guardDraft=true);
        Art(healDraft?"toggle1":"toggle0",1070,337);Hot(1020,325,195,72,()=>healDraft=!healDraft);
        Art(historyDraft?"toggle1":"toggle0",1070,430);Hot(1020,418,195,72,()=>historyDraft=!historyDraft);
        Button(686,590,526,78,"应用并返回",()=>CloseDummy(true),1);
        Hot(0,0,556,720,Back);
    }
    void Option(float x,float y,string value,int index,int count,Action<int> set)
    {
        TextAt(value,x+375,y,21,P,.5f,180);
        Hot(x+224,y-34,150,68,()=>set((index+count-1)%count));
        Hot(x+374,y-34,155,68,()=>set((index+1)%count));
    }
    void Volume(int y,bool music)
    {
        float f=music?draft.music:draft.sound;
        Meter(249,y-6,221,f,C);En(Mathf.RoundToInt(100*f)+"%",573,y,25,P,1);
        Hot(215,y-33,305,66,null,(v,_)=>{
            float z=Mathf.Clamp01((v.x-249)/221); if(music)draft.music=z;else draft.sound=z;
        });
    }
    void SettingsPage()
    {
        Art("settings");BackButton();
        Button(1007,35,212,54,"恢复默认",()=>draft=new Options(),0,"refresh");
        Volume(251,true);Volume(331,false);
        Option(65,411,new[]{"关闭","低","高"}[draft.vibration],draft.vibration,3,n=>draft.vibration=n);
        Option(65,491,new[]{"关闭","弱","标准"}[draft.shake],draft.shake,3,n=>draft.shake=n);
        TextAt(Modes[mode],1020,251,21);Hot(873,218,322,66,OpenLayout);
        Option(657,331,(50+draft.opacity*25)+"%",draft.opacity,3,n=>draft.opacity=n);
        Option(657,411,draft.floating==0?"固定":"浮动",draft.floating,2,n=>draft.floating=n);
        Option(657,491,new[]{"首次显示","每次显示","关闭"}[draft.tutorial],draft.tutorial,3,n=>draft.tutorial=n);
        Button(869,587,345,78,"保存",()=>{
            options=draft;PlayerPrefs.SetString(Prefix+"options",JsonUtility.ToJson(options));PlayerPrefs.Save();Back();
        },1);
    }
    void LayoutPage()
    {
        Wash(K,.6f);
        // Retain the illustrated header. Draw the guide and bounds from the
        // same geometry used for validation, including a swapped deck.
        var t=tiles["grid"];
        float h=100-t.y;
        var uv=t.uv;
        uv.yMin=uv.yMax-uv.height*h/t.h;
        Sheet(t.page).Add(Pixel(t.x,t.y),Pixel(t.x+t.w,t.y),Pixel(t.x+t.w,100),Pixel(t.x,100),uv,Color.white);
        BackButton();
        for(float x=53-extra;x<1227+extra;x+=36)Box(x,138,1,534+bottom,P,.11f);
        for(float y=138;y<672+bottom;y+=36)Box(53-extra,y,1174+2*extra,1,P,.11f);
        Outline(53-extra,138,1174+2*extra,534+bottom,0,M,1.5f);
        float left=ViewLeft(edit);
        Box(left,234+bottom,388,300,K,.44f);Outline(left,234+bottom,388,300,0,M,1.5f);
        TextAt("角色可视区",left+194,384+bottom,24);
        Box(520,161,375,58,K,1,13);TextAt("大小",569,190,19,P,0);
        TextAt("−",642,188,32,Y);TextAt("+",857,188,31,Y);
        En(HarborRoster.Names[P1]+"    /    "+Short[mode],314,62,22,M,0,533);
        Button(69,162,199,56,"恢复默认",()=>{if(dragging==-1)edit=new Deck();},0,"refresh");
        Button(280,162,201,56,"左右互换",Swap,0,"swap");
        Button(967,162,233,56,"保存",SaveLayout,1);
        Hot(601,148,90,83,()=>ChangeSize(-.05f));Hot(811,148,90,83,()=>ChangeSize(.05f));
        TextAt(Mathf.RoundToInt(edit.sizes[selectedKey]*100)+"%",737,189,23);
        DrawDeck(edit,true);
        Vector2 p=Center(selectedKey,edit);float r=HitRadius(selectedKey,edit);
        Art("halo",p.x,p.y,r/135);
        Chip(selectedKey==0?"方向盘":Label(selectedKey),p.x-56,p.y-r-36,111,Y,35);
        TextAt("拖动调位，松手后检查边距",edit.swapped?740:540,624+bottom,19,P,.5f,305);
    }
}