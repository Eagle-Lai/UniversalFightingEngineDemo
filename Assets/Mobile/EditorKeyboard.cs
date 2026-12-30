#if UNITY_EDITOR
using System;
using UnityEngine;

public sealed partial class MobileHome
{
    // Touch IDs are nonnegative. -1 and -2 belong to the trace and mouse.
    const int KeyboardStick=-100;
    static readonly KeyCode[] ActionKeys={
        KeyCode.None,KeyCode.T,KeyCode.Y,KeyCode.U,KeyCode.G,KeyCode.H,KeyCode.J,KeyCode.F
    };
    static readonly string[] KeyNames=Array.ConvertAll(ActionKeys,k=>k.ToString());
    static readonly KeyCode[] DirectionKeys={
        KeyCode.A,KeyCode.D,KeyCode.W,KeyCode.S,
        KeyCode.LeftArrow,KeyCode.RightArrow,KeyCode.UpArrow,KeyCode.DownArrow
    };
    int keyboardDirections;
    bool showKeycaps=true;

    void ReadEditorKeyboard()
    {
        if(Input.GetKeyDown(KeyCode.Tab)) {showKeycaps=!showKeycaps; painted=-1;}
        bool enter=Input.GetKeyDown(KeyCode.Return) || Input.GetKeyDown(KeyCode.KeypadEnter);
        if(Playing)
        {
            if(enter && Live) {Pause();return;}
            ReadCombatKeys();
            return;
        }

        int dx=Pressed(1)-Pressed(0),dy=Pressed(3)-Pressed(2);
        if(page==Page.Roster && mode==0 && (Input.GetKeyDown(KeyCode.PageUp)||Input.GetKeyDown(KeyCode.PageDown))){SwitchRosterPage();return;}
        if(dx==0 && dy==0 && !enter)return;
        painted=-1;
        switch(page)
        {
            case Page.Home:
                mode=(mode+dx+4)%4;
                if(enter)SelectMode(mode);
                break;
            case Page.Setup:
                if(dx!=0)practice=dx>0;
                if(!practice)difficulty=Mathf.Clamp(difficulty+dy,0,Levels.Length-1);
                if(enter)ConfirmSetup();
                break;
            case Page.Roster:
                var pool=Pools[mode];
                int i=Array.IndexOf(pool,locked?P2:P1);
                int size=Math.Min(6,pool.Length),columns=Math.Min(3,size),rows=(size+columns-1)/columns;
                i%=size;
                int col=(i%columns+dx+columns)%columns,row=(i/columns+dy+rows)%rows;
                int fighter=pool[6*RosterPage+Math.Min(size-1,row*columns+col)];
                if(locked)P2=fighter;else P1=fighter;
                if(enter)ConfirmRoster();
                break;
            case Page.Guide:
                guide=(guide+dx+4)%4;
                if(enter)Back();
                break;
            case Page.Pause:
                if(enter)Go(Page.Resume);
                break;
            case Page.Result:
                if(enter)StartRequest(true);
                break;
        }
    }
    static int Pressed(int i)=>
        Input.GetKeyDown(DirectionKeys[i]) || Input.GetKeyDown(DirectionKeys[i+4]) ? 1 : 0;

    void ReadCombatKeys()
    {
        // Require a new press after a focus loss, pause or page change. Keep
        // each physical key independent when WASD and arrow keys overlap.
        for(int i=0;i<DirectionKeys.Length;i++)
        {
            var key=DirectionKeys[i];
            if(Input.GetKeyDown(key) && Allowed(0))keyboardDirections|=1<<i;
            else if(!Input.GetKey(key))keyboardDirections&=~(1<<i);
        }
        int directions=(keyboardDirections | (keyboardDirections>>4)) & 15;
        int dx=((directions>>1)&1)-(directions&1);
        int dy=((directions>>3)&1)-((directions>>2)&1);
        if((dx==0 && dy==0) || !Allowed(0))Release(KeyboardStick);
        else if(!StickHeld || fingers.ContainsKey(KeyboardStick))
        {
            if(!StickHeld)Capture(KeyboardStick,0);
            stick=Center(0,deck);
            StickTo(stick+new Vector2(dx,dy).normalized*HitRadius(0,deck));
        }

        // Acquire the whole chord before releasing old keys. In particular
        // T+Y -> F must not manufacture another press of B1 or B2.
        for(int k=1;k<ActionKeys.Length;k++)
            if(Input.GetKeyDown(ActionKeys[k]) && Allowed(k) && Label(k)!=null)
                Capture(KeyboardStick-k,k);
        for(int k=1;k<ActionKeys.Length;k++)
            if(!Input.GetKey(ActionKeys[k]) || !Allowed(k) || Label(k)==null)
                Release(KeyboardStick-k);
    }

    void Keycap(string label,float x,float y,float s,bool down)
    {
        if(!showKeycaps)return;
        float w=(label.Length==1?26:42)*s;
        float left=x-w*.5f-1.5f*s;
        Box(left-2*s,y-14*s,w+4*s,29*s,K,1,3*s);
        Box(left,y-12*s,w,24*s,down?Y:P,1,3*s);
        En(label,x,y,19*s,K,.5f,w-6*s);
    }
    void StickKeycaps(float x,float y,float s,bool down)
    {
        float r=110*s;
        Keycap("W",x,y-r,s,down && current.y>0);
        Keycap("S",x,y+r,s,down && current.y<0);
        Keycap("A",x-r,y,s,down && current.x<0);
        Keycap("D",x+r,y,s,down && current.x>0);
    }
}
#endif
