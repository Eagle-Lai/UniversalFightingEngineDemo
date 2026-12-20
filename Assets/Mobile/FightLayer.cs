using UnityEngine;
using UnityEngine.UI;
using System.Collections.Generic;

// Consecutive pieces of the same atlas share one UI mesh. Coordinates are supplied
// by the 1280x720 design surface, including shear for ink cuts and italic type.
public sealed class FightLayer : MaskableGraphic
{
    struct Quad
    {
        public Vector2 a,b,c,d;
        public Rect uv;
        public Color32 color;
    }
    readonly List<Quad> items=new();
    Texture sheet;
    public override Texture mainTexture=>sheet;
    public void Begin(Texture texture)
    {
        items.Clear();
        if(sheet!=texture){sheet=texture;SetMaterialDirty();}
        SetVerticesDirty();
    }
    public void Add(Vector2 a,Vector2 b,Vector2 c,Vector2 d,Rect uv,Color tint)
    {
        items.Add(new Quad{a=a,b=b,c=c,d=d,uv=uv,color=tint});
    }
    protected override void OnPopulateMesh(VertexHelper vh)
    {
        vh.Clear();
        foreach(var q in items)
        {
            int i=vh.currentVertCount;
            vh.AddVert(q.a,q.color,new Vector2(q.uv.xMin,q.uv.yMax));
            vh.AddVert(q.b,q.color,new Vector2(q.uv.xMax,q.uv.yMax));
            vh.AddVert(q.c,q.color,new Vector2(q.uv.xMax,q.uv.yMin));
            vh.AddVert(q.d,q.color,new Vector2(q.uv.xMin,q.uv.yMin));
            vh.AddTriangle(i,i+1,i+2); vh.AddTriangle(i,i+2,i+3);
        }
    }
}