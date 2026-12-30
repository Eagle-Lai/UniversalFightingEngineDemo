using System;
using System.Linq;
using System.Collections.Generic;
using UFE3D;
using UnityEngine;

public sealed partial class MobileHome
{
    [Serializable] class Deck
    {
        public int version=1;
        public Vector2[] centers={new(180,538),new(936,479),new(1052,479),new(1168,479),
            new(936,595),new(1052,595),new(1168,595),new(820,595)};
        public float[] sizes={1,1,1,1,1,1,1,1};
        public bool swapped;
        public Deck Copy()=>new Deck{centers=(Vector2[])centers.Clone(),sizes=(float[])sizes.Clone(),swapped=swapped};
    }
    Deck deck=new Deck(), edit;
    string LayoutKey=>Prefix+"deck."+mode+"."+P1;
    int selectedKey=1, dragging=-1;
    Vector2 original, offset;
    static readonly string[][] Keys={
        new[]{"","轻拳","重拳","投","轻腿","重腿","蓄力","1+2"},
        new[]{"","轻拳","重拳","蹲","轻腿","重腿","跳","1+2"},
        new[]{"","拳","强击","防御","踢","飞弹","跳","轻拳"},
        new[]{"","轻拳","中拳","重拳","轻腿","中腿","重腿",null},
        new[]{"","攻击一","攻击二",null,null,null,null,null},
        new[]{"","攻击一","攻击二","攻击三","援助",null,null,"1+2"},
        new[]{"","攻击一","攻击二","攻击三","援助","蹲","跳","1+2"},
        new[]{"","轻拳","中拳","重拳","轻腿","中腿","重腿","1+2"}};
    static string[] Buttons(int m,int i)=>Keys[m==0&&(i==2||i>=6)?7:m==3?2:i==1?(m==1?6:5):i==2?4:i==0?(m==0?0:1):3];
    bool comboKey=true;
    MoveInfo[] stance;
    string Label(int i)=>i==7 && P1==1 && !comboKey?null:Buttons(mode,P1)[i];
    static float Radius(int k)=>k==0?123:k==7?51:54;
    float HitRadius(int k,Deck d)=>Radius(k)*d.sizes[k];
    static float ViewLeft(Deck d)=>d.swapped?521:371;
    bool Legal(Deck d,int k)
    {
        var p=d.centers[k]; float r=HitRadius(k,d);
        if(!float.IsFinite(p.x+p.y+r) || d.sizes[k]<.9f || d.sizes[k]>1.2f ||
            p.x-r<53 || p.x+r>1227 || p.y-r<230 || p.y+r>672)return false;
        float x=ViewLeft(d);
        float dx=p.x-Mathf.Clamp(p.x,x,x+388),dy=p.y-Mathf.Clamp(p.y,234,534);
        if(dx*dx+dy*dy<r*r)return false;
        for(int j=0;j<8;j++)
            if(j!=k && Buttons(mode,P1)[j]!=null && Vector2.Distance(p,d.centers[j])<r+HitRadius(j,d)+2)return false;
        return true;
    }
    void LoadLayout()
    {
        stance=null; comboKey=true;
        deck=new Deck();
        if(!PlayerPrefs.HasKey(LayoutKey))return;
        try
        {
            var loadedLayout=JsonUtility.FromJson<Deck>(PlayerPrefs.GetString(LayoutKey));
            if(loadedLayout.version!=1 || loadedLayout.centers.Length!=8 || loadedLayout.sizes.Length!=8)
                throw new ArgumentException();
            for(int k=0;k<8;k++) if(Label(k)!=null && !Legal(loadedLayout,k))throw new ArgumentException();
            deck=loadedLayout;
        }
        catch { Tip("已恢复默认键位"); PlayerPrefs.DeleteKey(LayoutKey); }
    }
    void OpenLayout()
    {
        layoutSource=page; if(page==Page.Settings)LoadLayout();
        edit=deck.Copy(); selectedKey=1; dragging=-1;
        Go(Page.Layout);
    }
    void SaveLayout()
    {
        if(dragging>=0)return;
        deck=edit.Copy(); PlayerPrefs.SetString(LayoutKey,JsonUtility.ToJson(deck)); PlayerPrefs.Save();
        Go(layoutSource);
    }
    void ChangeSize(float step)
    {
        if(dragging!=-1)return;
        int k=selectedKey;
        var d=edit.Copy(); d.sizes[k]=Mathf.Clamp(Mathf.Round((d.sizes[k]+step)*20)/20,.9f,1.2f);
        if(Legal(d,k))edit=d; else Tip("空间不足，请先移开相邻按键");
    }
    void Swap()
    {
        if(dragging!=-1)return;
        edit.swapped=!edit.swapped;
        for(int k=0;k<8;k++)edit.centers[k].x=1280-edit.centers[k].x;
    }
    Vector2 Center(int i,Deck d)
    {
        var c=d.centers[i];
        // Extra space belongs to the edges, with a continuous centre so a
        // dragged button stays under the finger, even when it crosses the screen.
        c.x+=extra*Mathf.Clamp((c.x-640)/125,-1,1);
        c.y+=bottom;
        return c;
    }

    Vector2 DesignPoint(Vector2 screen)
    {
        float x=screen.x-640;
        x=Mathf.Abs(x)<=125+extra?x*125/(125+extra):x-Mathf.Sign(x)*extra;
        return new Vector2(x+640,screen.y-bottom);
    }

    // Pointer captures are never transferred across keys, even after a drag-out.
    readonly Dictionary<int,int> fingers=new();
    readonly int[] holds=new int[8];
    readonly float[] flash=new float[8];
    // The first edge of each key shares the next tick. A second edge on an
    // already changed key closes that tick for the entire chord, not just that bit.
    struct Snapshot { public int mask; public Vector2Int axis; }
    readonly Queue<Snapshot> pending=new();
    int changes;
    const int AxisChange=1<<10;
    void Edge(int changed)
    {
        if((changes&changed)!=0)
        {
            pending.Enqueue(new Snapshot{axis=current,mask=heldMask});
            changes=0;
        }
        changes|=changed;
    }
    Vector2Int current, sampled;
    int sentMask, heldMask, sector=-1;
    Vector2 stick, delta, groundForward;
    // Read-only rolling history for the device debugger. finger -1 is the
    // actual P1 sample in engine coordinates. Other rows use design coordinates.
    public struct InputTrace
    {
        public long frame;
        public int finger,buttons;
        public Vector2 position;
        public TouchPhase phase;
        public double timestamp;
    }
    readonly InputTrace[] trace=new InputTrace[4096];
    int cursor;
    void Trace(int finger,TouchPhase phase,Vector2 position,int buttons)
    {
        trace[cursor++%trace.Length]=new InputTrace {frame=UFE.currentFrame,finger=finger,
            position=position,buttons=buttons,phase=phase,timestamp=Time.realtimeSinceStartupAsDouble};
    }
    public IEnumerable<InputTrace> ReadInputTrace()
    {
        for(int i=Mathf.Max(0,cursor-trace.Length);i<cursor;i++)yield return trace[i%trace.Length];
    }
    bool StickHeld=>holds[0]!=0;
    bool Playing=>Live || page==Page.Lesson;
    bool Allowed(int k)=>page!=Page.Lesson || (step==0?k==0:step==1?k==0 || k==(mode==3?7:1):k==(mode==3?3:0));
    int Mask(int k)=>k==7?(mode==3?512:3):1<<(k-1);
    void Hold(int k,int change)
    {
        holds[k]+=change;
        if(change<0) flash[k]=Time.unscaledTime+.08f;
        int mask=0;
        for(int j=1;j<8;j++)if(holds[j]>0)mask|=Mask(j);
        Edge(mask^heldMask);
        heldMask=mask;
    }
    void Direction(Vector2Int v)
    {
        if(v==current)return;
        Edge(AxisChange); current=v;
    }
    void StickTo(Vector2 point)
    {
        var v=(point-stick)/HitRadius(0,deck);
        delta=Vector2.ClampMagnitude(v,1);
        if(v.magnitude<(sector<0?.22f:.16f))
        {sector=-1; Direction(default); return;}
        float angle=Mathf.Atan2(-v.y,v.x)*Mathf.Rad2Deg;
        if(sector>=0 && Mathf.Abs(Mathf.DeltaAngle(angle,sector*45))<=26.5f)return;
        sector=(Mathf.RoundToInt(angle/45)+8)%8;
        Direction(Vector2Int.RoundToInt(new Vector2(Mathf.Cos(sector*Mathf.PI/4),Mathf.Sin(sector*Mathf.PI/4))));
    }
    void ClearTouches()
    {
#if UNITY_EDITOR
        keyboardDirections=0;
#endif
        fingers.Clear(); Array.Clear(holds,0,8); Array.Clear(flash,0,8);
        changes=0; pending.Clear(); current=sampled=default; delta=default; sector=-1; sentMask=heldMask=0;
        if(!me || !UFE.GetPlayer1Controller()) return;
        var p=UFE.GetPlayer1Controller();
        foreach(var r in p.inputReferences) p.inputs[r]=p.prevInputs[r]=p.humanController.inputs[r]=InputEvents.Default;
        foreach(var b in me.inputHeldDown.Keys.ToArray())me.inputHeldDown[b]=0;
        me.MoveSet.lastButtonPresses.Clear(); me.MoveSet.lastTimePress=-100; me.storedMove=null; me.storedMoveTime=0;
        me.potentialBlock=me.isHoldingBlockButton=false;
        if(me.isBlocking && !me.blockStunned)me.CheckBlocking(false);
    }
    void Release(int finger)
    {
        if(!fingers.TryGetValue(finger,out int k))return;
        fingers.Remove(finger); Hold(k,-1);
        if(k==0) {sector=-1;delta=default;Direction(default);}
    }
    float TouchRadius(int k,Deck d)
    {
        float r=HitRadius(k,d);
        if(k==0)return r;
        float max=Mathf.Min(72,Mathf.Max(r,minTouch*.5f));
        for(int j=0;j<8;j++)if(j!=k && Label(j)!=null)
            max=Mathf.Min(max,(Vector2.Distance(d.centers[k],d.centers[j])+r-HitRadius(j,d)-2)/2);
        return Mathf.Max(max,r);
    }
    void DeckDown(int id,Vector2 p)
    {
        bool editing=page==Page.Layout;
        if(!Playing && !editing)return;
        var d=editing?edit:deck;
        for(int k=7;k>=0;k--)
        {
            if(Label(k)==null || !editing && !Allowed(k)) continue;
            var center=Center(k,d);
            bool floating=k==0 && !editing && options.floating==1;
            if(floating)
            {
                float tx=d.swapped?1280+extra-p.x:p.x+extra;
                if(tx<0 || tx>365 || p.y<310+bottom)continue;
            }
            else if(Vector2.Distance(p,center)>TouchRadius(k,d))continue;
            if(editing)
            {
                if(dragging!=-1)return;
                dragging=id; selectedKey=k; original=d.centers[k]; offset=center-p; return;
            }
            if(k==0)
            {
                if(StickHeld)return;
                float r=HitRadius(0,d);
                stick=floating?new Vector2(Mathf.Clamp(p.x,d.swapped?913+extra+r:53-extra+r,
                    d.swapped?1227+extra-r:367-extra-r),Mathf.Clamp(p.y,230+bottom+r,672+bottom-r)):center;
                for(int j=1;j<8 && floating;j++)
                    if(Label(j)!=null && Vector2.Distance(stick,Center(j,d))<r+HitRadius(j,d))stick=center;
                StickTo(p);
            }
            Capture(id,k); return;
        }
    }
    void Capture(int id,int k)
    {
        if(k==4 && P1==1 && AssistReason() is string why) { Tip(why); return; }
        if(fingers.TryAdd(id,k))Hold(k,1);
    }
    void DeckDrag(int id,Vector2 p,bool up,bool cancel)
    {
        if(page==Page.Layout && id==dragging)
        {
            edit.centers[selectedKey]=DesignPoint(p+offset);
            if(up || cancel)
            {
                if(cancel || !Legal(edit,selectedKey)) {edit.centers[selectedKey]=original;Tip("请避开角色、其他按键和边界");}
                dragging=-1;
            }
            return;
        }
        if(!fingers.TryGetValue(id,out int k))return;
        if(cancel) {ClearTouches();return;}
        if(up || k>0 && Vector2.Distance(p,Center(k,deck))>TouchRadius(k,deck)+12) Release(id);
        else if(k==0)StickTo(p);
    }
    void RefreshStance()
    {
        if(!me || stance==me.MoveSet.attackMoves)return;
        stance=me.MoveSet.attackMoves;
        comboKey=stance.Any(m=>m!=null && (Pair(m.defaultInputs)||Pair(m.altInputs)));
        if(P1==1 && !comboKey)
            foreach(int id in fingers.Where(f=>f.Value==7).Select(f=>f.Key).ToArray())Release(id);
    }
    static bool Pair(MoveInputs inputs)=>inputs!=null && inputs.buttonExecution.Contains(ButtonPress.Button1)
        && inputs.buttonExecution.Contains(ButtonPress.Button2);
    internal void Sample(int side,out Vector2 axes,out int buttons)
    {
        axes=default; buttons=0;
        if(!Playing || !me || !focused || UFE.IsPaused() || UFE.MatchManager.lockInputs)return;
        if(side==2) {Partner(out axes,out buttons);return;}
        RefreshStance();
        Vector2Int before=sampled;
        int previous=sentMask;
        if(pending.Count>0)
        {
            var tick=pending.Dequeue();sampled=tick.axis;sentMask=tick.mask;
        }
        else { sampled=current;sentMask=heldMask;changes=0; }
        buttons=sentMask; axes=sampled;
        if(mode==2)axes=new Vector2(-me.mirror*sampled.y,-sampled.x);
        if(mode==3)
        {
            Vector3 forward=battleCamera.transform.forward;
            var f=new Vector2(forward.x,forward.z);
            if(f.sqrMagnitude>.0001f)groundForward=f.normalized;
            else if(groundForward==Vector2.zero)
            {
                Vector3 r=battleCamera.transform.right;
                groundForward=new Vector2(-r.z,r.x).normalized;
            }
            axes=(sampled.y*groundForward+sampled.x*new Vector2(groundForward.y,-groundForward.x)).normalized;
        }
        Trace(-1,TouchPhase.Stationary,axes,buttons);
        if(before!=sampled || previous!=sentMask)Record(before,previous);
    }
}