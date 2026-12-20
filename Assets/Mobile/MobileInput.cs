using UnityEngine;
using UFE3D;
using FPLibrary;

// A fresh snapshot is requested exactly once per logic tick by UFEController.
public sealed class MobileInput : AbstractInputController
{
    Vector2 axes;
    int buttons;
    public static MobileInput Bind(GameObject host,int side)
    {
        var source=host.AddComponent<MobileInput>();
        source.player=side;
        return source;
    }
    public override void DoUpdate() { }
    public override void DoFixedUpdate()
    {
        axes=Vector2.zero; buttons=0;
        if(MobileHome.Active) MobileHome.Active.Sample(player,out axes,out buttons);
        base.DoUpdate();
    }
    public override InputEvents ReadInput(InputReferences r)
    {
        if(r.inputType==InputType.HorizontalAxis) return new InputEvents((Fix64)axes.x);
        if(r.inputType==InputType.VerticalAxis) return new InputEvents((Fix64)axes.y);
        int key=(int)r.engineRelatedButton-(int)ButtonPress.Button1;
        return key>=0 && key<10 && (buttons & (1<<key))!=0 ? new InputEvents(true) : InputEvents.Default;
    }
}