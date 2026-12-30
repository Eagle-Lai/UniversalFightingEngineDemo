using UnityEngine;

public sealed partial class MobileHome
{
    static readonly uint[] Dye = {0x2F938F,0xCC591D,0x7551AC,0xD12543,0x278369,0x5358BD,0xB56A26,0x157E76,0xED743A,0x603D9B,0x2565B0,0xB5324F};
    static readonly int[] Posters = {3,1,0,0};

    void InitHarborArt()
    {
        for(int i=0;i<HarborRoster.Names.Length;i++)
            textures[200+i]=Resources.Load<Texture2D>("HarborFaces/"+i);
        textures[220]=Resources.Load<Texture2D>("HarborFaces/Labels");
        const string glyphs="沉钟炉叔阿闪绯折琢牙桃汐雾港夜赛";
        for(int i=0;i<glyphs.Length;i++)
            chinese[glyphs[i]]=new Tile {page=220,x=-4,y=-32,w=64,h=64,u=i*128,v=0,ww=128,hh=2048,advance=56};
    }
    void Face(int id,float x,float y,float w,float skew=0)
    {
        Sheet(200+id).Add(Pixel(x+skew,y),Pixel(x+w+skew,y),Pixel(x+w,y+Mathf.Abs(w)),
            Pixel(x,y+Mathf.Abs(w)),new Rect(0,0,1,1),Tint(White,alpha));
    }
    void PanelFace(int id,float x,float y,float width,float height,float skew,bool flip=false)
    {
        uint dye=Dye[id];
        Box(x,y,width,height,K,1,skew);
        Box(x,y,width,height,dye,.41f,skew);
        float size=Mathf.Min(width,height);
        float top=y+(height-size)*.35f;
        float cut=skew*size/height;
        float startX=x+skew*(1-(top-y+size)/height);
        Box(startX,top,size,size,dye,.72f,cut);
        for(int i=1;i<=4;i++)
            Box(startX+cut*(1-i*.16f),top+size*i*.16f,size,size*.021f,P,.19f);
        Face(id,startX+(flip?size:0),top,flip?-size:size,cut);
        Box(startX,top+size-3,size,3,P,.58f);
    }
    void Cover()
    {
        PanelFace(0,539,0,700,720,90);
        Heavy("雾港夜赛",64,379,74,Y,467,0);
    }
    void Preview(int id,bool right=false)
    {
        float x=right?858:0;
        PanelFace(id,x,0,376,720,46,right);
        En(right?"CPU":"P1",x+74,463,30,right?R:C,0);
    }
    void Poster(int i,float x)
    {
        int id=Posters[i];
        PanelFace(id,x,133,280,493,42,i==3);

    }
    void Preparation()
    {
        PanelFace(Posters[mode],0,0,487,720,65);
        Heavy("对战准备",105,57,32,P,250,0);
        Heavy(Modes[mode],65,558,46,P,410,0);
        Heavy("选择模式",638,106,24,Y,400,0);
    }
    void Award()
    {
        PanelFace(P1,0,0,575,720,90);
        En(won?"VICTORY":"DEFEAT",60,560,82,won?Y:V,0,450);
        Heavy(won?"对战获胜":"对战失利",954,186,55,won?Y:V);
        En("P1    /    CPU",983,237,20);
    }
}
