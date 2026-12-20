using System;
using System.Collections.Generic;
using UnityEngine;

public sealed partial class MobileHome
{
    [Serializable] class Tile
    {
        public string name;
        public int page;
        public float x,y,w,h,u,v,ww,hh,advance;
        public Rect uv=>new Rect(u/2048,1-(v+hh)/2048,ww/2048,hh/2048);
    }
    [Serializable] class Atlas { public Tile[] tiles; }
    readonly Dictionary<string,Tile> tiles=new();
    readonly Dictionary<char,Tile> chinese=new(), latin=new();
    readonly Dictionary<int,Texture2D> textures=new();
    readonly List<FightLayer> layers=new();
    RectTransform root;
    int layerIndex, lastSheet;
    float unit,extra,bottom,minTouch,alpha=1;
    Vector2 start;
    const uint K=0x100F19,P=0xFFF7E3,Y=0xFFDA32,C=0x26DDFF,R=0xFF4936,M=0xC9C4CC,V=0xAC7DFF,White=0xffffff;
    static readonly uint[] ModeColor={Y,0xFF8132,C,0xD590FF};
    void InitArt()
    {
        var go=new GameObject("格斗对决 / Touch",typeof(RectTransform),typeof(Canvas));
        root=(RectTransform)go.transform; root.SetParent(transform,false);
        var canvas=go.GetComponent<Canvas>();canvas.renderMode=RenderMode.ScreenSpaceOverlay;canvas.sortingOrder=30000;
        foreach(var t in JsonUtility.FromJson<Atlas>(Resources.Load<TextAsset>("FightArt/atlas").text).tiles)tiles[t.name]=t;
        foreach(var t in JsonUtility.FromJson<Atlas>(Resources.Load<TextAsset>("FightArt/type").text).tiles)
            (t.name[0]=='h'?latin:chinese)[t.name[1]]=t;
        InitHarborArt();
        Measure();
    }
    void Measure()
    {
        Rect s=Screen.safeArea;
        if(s.width<1 || s.height<1)s=new Rect(0,0,Screen.width,Screen.height);
        unit=Mathf.Max(.001f,Mathf.Min(s.width/1280,s.height/720));
        start=new Vector2(s.center.x-unit*640,s.center.y+unit*360);
        extra=Mathf.Max(0,(s.width/unit-1280)*.5f);
        bottom=Mathf.Max(0,(s.height/unit-720)*.5f);
        minTouch=Mathf.Clamp(48*(Screen.dpi>0?Screen.dpi:160)/(160*unit),60,114);
        root.localScale=Vector3.one;
    }
    FightLayer Sheet(int n)
    {
        if(lastSheet==n)return layers[layerIndex-1];
        if(!textures.TryGetValue(n,out var tex) || !tex)
            textures[n]=tex=Resources.Load<Texture2D>("FightArt/"+(n<0?"type":"ink"+n));
        if(layerIndex==layers.Count)
        {
            var obj=new GameObject("Ink",typeof(RectTransform),typeof(CanvasRenderer),typeof(FightLayer));
            var rt=(RectTransform)obj.transform;rt.SetParent(root,false);rt.anchorMin=Vector2.zero;rt.anchorMax=Vector2.one;
            rt.pivot=rt.offsetMin=rt.offsetMax=Vector2.zero;
            var item=obj.GetComponent<FightLayer>();item.raycastTarget=false;layers.Add(item);
        }
        var layer=layers[layerIndex++]; if(!layer.enabled)layer.enabled=true;
        layer.Begin(tex); lastSheet=n;return layer;
    }
    Vector2 Pixel(float x,float y)=>new(start.x+x*unit,start.y-y*unit);
    static Color Tint(uint c,float a=1)=>new Color32((byte)(c>>16),(byte)(c>>8),(byte)c,(byte)(255*Mathf.Clamp01(a)));
    void Blit(Tile t,float x,float y,float w,float h,uint color=White,float opacity=1,float slant=0,float turn=0,float ox=0,float oy=0)
    {
        if(w==0||h==0 || opacity<=0)return;
        Vector2 Project(float X,float B)
        {
            if(turn==0)return Pixel(X,B);
            float cos=Mathf.Cos(turn),sin=Mathf.Sin(turn);
            return Pixel(ox+(X-ox)*cos-(B-oy)*sin,oy+(X-ox)*sin+(B-oy)*cos);
        }
        Sheet(t.page).Add(Project(x+slant,y),Project(x+w+slant,y),Project(x+w,y+h),Project(x,y+h),t.uv,Tint(color,opacity*alpha));
    }
    void Art(string id,float x=0,float y=0,float sx=1,float sy=0,uint color=White,float opacity=1,float turn=0)
    {
        var t=tiles[id]; if(sy==0)sy=sx;
        Blit(t,x+t.x*sx,y+t.y*sy,t.w*sx,t.h*sy,color,opacity,0,turn,x,y);
    }
    void Box(float x,float y,float w,float h,uint c,float a=1,float skew=0)
        =>Blit(tiles["white"],x,y,w,h,c,a,skew);
    void Wash(uint c,float a=1)=>Box(-start.x/unit,(start.y-Screen.height)/unit,Screen.width/unit,Screen.height/unit,c,a);
    void Outline(float x,float y,float w,float h,float skew,uint color,float thick)
    {
        Box(x+skew,y,w,thick,color); Box(x,y+h-thick,w,thick,color);
        Box(x,y,thick,h,color,1,skew);Box(x+w-thick,y,thick,h,color,1,skew);
    }
    void TextAt(string str,float x,float y,float size=21,uint color=P,float align=.5f,float max=1400,bool head=false,float skew=0)
    {
        if(string.IsNullOrEmpty(str))return;
        var table=head?latin:chinese;
        Tile Get(char ch)=>table.TryGetValue(ch,out Tile tile)?tile:chinese.TryGetValue(ch,out tile)?tile:chinese['?'];
        float width=0;
        foreach(char ch in str)width+=Get(ch).advance;
        float sy=size/56, sx=Mathf.Min(sy,max/Mathf.Max(width,1));
        x-=width*sx*align;
        if(head)skew=.15f;
        foreach(char ch in str)
        {
            var t=Get(ch);
            if(ch!=' ') Blit(t,x+t.x*sx-(t.y+t.h)*sy*skew,y+t.y*sy,t.w*sx,t.h*sy,color,1,t.h*sy*skew);
            x+=t.advance*sx;
        }
    }
    void Heavy(string s,float x,float y,float size=22,uint color=P,float max=1024,float align=.5f)
        =>TextAt(s,x,y,size,color,align,max,false,.15f);
    void En(string s,float x,float y,float size=23,uint color=P,float align=.5f,float max=1300)
        =>TextAt(s,x,y,size,color,align,max,true);
    void Meter(float x,float y,float w,float f,uint color)
    {
        f=Mathf.Clamp01(f); Box(x,y,w,12,0x686576,1,4);Box(x,y,w*f,12,color,1,4);
        Box(x+w*f-5,y-3,9,18,P,1,4);Box(x+w*f-12,y-4,24,20,color,.18f,4);
    }
    void Chip(string s,float x,float y,float w,uint color,float h=32)
    {
        Box(x,y-h/2,w,h,color,1,6); Heavy(s,x+w/2+2,y,Mathf.Min(19,h*.58f),K,w-9);
    }

    struct Target
    {
        public Rect rect;
        public float skew;
        public int version,index;
        public Action action;
        public Action<Vector2,bool> drag;
        public bool Inside(Vector2 v)
        {
            v.x-=skew*(1-Mathf.InverseLerp(rect.yMin,rect.yMax,v.y));
            return rect.Contains(v);
        }
    }
    readonly List<Target> targets=new();
    readonly Dictionary<int,Target> pressed=new();
    int revision;
    bool Hot(float x,float y,float w,float h,Action click,Action<Vector2,bool> drag=null,float skew=0)
    {
        var t=new Target{rect=new Rect(x,y,w,h),index=targets.Count,version=revision,action=click,drag=drag,skew=skew};
        targets.Add(t);
        foreach(var value in pressed.Values)if(value.version==revision && value.index==t.index)return true;
        return false;
    }
    void Button(float x,float y,float w,float h,string title,Action click,int style=0,string icon=null)
    {
        float hh=Mathf.Max(h,Mathf.Min(72,minTouch));
        bool down=Hot(x+1,y-(hh-h)/2,w-11,hh,click,null,10);
        if(down)y+=3;
        Art("btn"+style,x,y,w/320,h/70,White,down?.72f:1);
        uint text=style==1?K:P;
        if(icon!=null) Art("icon"+icon,x+39,y+h/2,.73f,0,text);
        Heavy(title,x+w/2+(icon==null?0:11),y+h/2-1,h>60?26:21,text,w-(icon==null?40:80));
    }
    void Tab(float x,float y,float w,float h,string title,bool on,Action click,string icon=null)
    {
        bool press=Hot(x,y,w,h,click);
        Art(on?"tab1":"tab0",x,y,w/240,h/66,White,press?.7f:1);
        if(icon!=null)Art("icon"+icon,x+35,y+h/2,.72f,0,on?K:P);
        Heavy(title,x+w*.5f+(icon!=null?10:on?-7:0),y+h*.5f-1,22,on?K:P,w-(icon!=null?70:48));
    }
    void BackButton()
    {
        if(Hot(40,24,96,77,Back))Box(52,36,68,52,P,.45f,10);
    }
    void Pointer(int id,Vector2 pos,TouchPhase phase)
    {
        painted=-1;
        var point=new Vector2((pos.x-start.x)/unit,(start.y-pos.y)/unit);
        if(Playing) Trace(id,phase,point,heldMask);
        if(phase==TouchPhase.Began)
        {
            for(int i=targets.Count-1;i>=0;i--)
            {
                var t=targets[i];if(t.version!=revision || !t.Inside(point))continue;
                if(t.action==Pause) {Pause();return;}
                pressed[id]=t;t.drag?.Invoke(point,true);return;
            }
            DeckDown(id,point);
        }
        else
        {
            bool up=phase==TouchPhase.Ended, cancel=phase==TouchPhase.Canceled;
            if(pressed.TryGetValue(id,out var t))
            {
                if(up||cancel)pressed.Remove(id);
                if(t.version!=revision || cancel)return;
                t.drag?.Invoke(point,false);
                if(up && t.Inside(point)) t.action?.Invoke();
            }
            else DeckDrag(id,point,up,cancel);
        }
    }
    void ReadPointers()
    {
        int count=Input.touchCount, atStart=revision;
        for(int i=0;i<count && atStart==revision;i++)
        {
            var touch=Input.GetTouch(i);
            Pointer(touch.fingerId,touch.position,touch.phase);
        }
#if UNITY_EDITOR || UNITY_STANDALONE
        if(count==0)
        {
            if(Input.GetMouseButtonDown(0))Pointer(-2,Input.mousePosition,TouchPhase.Began);
            else if(Input.GetMouseButtonUp(0))Pointer(-2,Input.mousePosition,TouchPhase.Ended);
            else if(Input.GetMouseButton(0))Pointer(-2,Input.mousePosition,TouchPhase.Moved);
            if(page==Page.Moves)Scroll(-Input.mouseScrollDelta.y*52);
        }
#endif
    }
}