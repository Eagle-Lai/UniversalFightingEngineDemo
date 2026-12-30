#if UNITY_EDITOR
using UnityEngine;
using V=UnityEngine.Vector3;
using Q=UnityEngine.Quaternion;
using M=UnityEngine.Mathf;
public partial class SunCourtBaker {

    void Railing(){
        int num=40;
        for(int k=0;k<num;k++){
            float a=k*360f/num;
            V p=Q.AngleAxis(a,U)*Z*26.42f;
            At(p.x,0,p.z,a);
            float w=4.19f;
            B(0,-1.46f,0,w+.11f,3.21f,1.26f,0xc5b69b);
            B(0,.17f,0,w+.15f,.26f,1.42f,ivory);
            B(0,.24f,-.73f,w,.083f,.12f,deepgold);
            if(k%10==0){
                B(0,.95f,0,w,1.42f,.32f,marble);
                B(0,.95f,-.18f,w-.37f,1.18f,.16f,deepgold);
                B(0,.95f,-.26f,w-.50f,1.05f,.1f,0x166663);
                for(int i=-1;i<=1;i+=2){
                    B(i*1.12f,.89f,-.37f,1.27f,.066f,.12f,warm);
                    B(i*1.02f,1.04f,-.38f,.83f,.057f,.13f,warm);
                    Ring(P(i*.95f,1.16f,-.352f),X,U,.122f,.032f,warm,13);
                }
                B(0,1.64f,0,w,.27f,.6f,ivory);
                Block(P(0,.96f,-.37f),P(.81f,.81f,.14f),Q.Euler(0,0,45),gold);
                Block(P(0,.96f,-.45f),P(.66f,.66f,.12f),Q.Euler(0,0,45),wood);
                for(int i=0;i<5;i++){
                    V v=Q.AngleAxis(i*72,Z)*U;
                    Tube(P(0,.96f,-.51f)+v*.2f,P(0,.96f,-.56f)+v*.2f,.119f,ivory,9);
                }
                Tube(P(0,.96f,-.55f),P(0,.96f,-.6f),.129f,gold,9);
                continue;
            }
            B(0,.49f,0,w,.24f,.42f,0xb5976f);
            B(0,1.72f,0,w,.29f,.52f,0xf7e4bc);
            B(0,1.89f,0,w,.1f,.43f,ivory);
            B(0,1.58f,0,w,.09f,.33f,deepgold);
            for(int i=-1;i<=1;i+=2){
                B(1.22f*i,1.1f,0,.21f,1.05f,.26f,marble);
                B(1.22f*i,1.07f,0,.26f,.18f,.27f,deepgold);
                B(1.54f*i,1.07f,0,.63f,.16f,.24f,marble);
            }
            Block(P(0,1.06f,0),P(.7f,.7f,.25f),Q.Euler(0,0,45),gold);
            Block(P(0,1.06f,-.08f),P(.48f,.48f,.23f),Q.Euler(0,0,45),jade);
            for(int i=-1;i<=1;i+=2)B(.83f*i,1.06f,0,.81f,.14f,.22f,0xd8bd87);
        }
        for(int k=0;k<num;k++){
            float a=(k+.5f)*360f/num;
            V p=Q.AngleAxis(a,U)*Z*26.35f;
            At(p.x,0,p.z,a);
            B(0,.42f,0,.95f,.62f,1.02f,marble);
            B(0,.67f,0,.79f,.21f,.84f,ivory);
            B(0,1.43f,0,.61f,1.83f,.64f,ivory);
            B(0,1.44f,-.324f,.24f,1.19f,.06f,0xc8a575);
            B(0,1.46f,-.36f,.11f,.98f,.036f,0xede0b8);
            B(0,2.11f,0,.72f,.087f,.76f,deepgold);
            B(0,2.34f,0,.82f,.28f,.88f,0xf7e6bf);
            if(k%5==2){
                C(0,2.48f,0,.46f,.33f,deepgold,8,0,.31f);
                C(0,2.8f,0,.31f,.34f,gold,8,0,.47f);
                C(0,3.14f,0,.47f,.55f,gold,8,0,.04f);
            }else{
                C(0,2.48f,0,.31f,.18f,gold,8,0,.35f);
                C(0,2.66f,0,.35f,.37f,ivory,8,0,.07f);
            }
        }
    }
    void Petal(V p,float r,bool fallen=false){
        V n=fallen?U:Sph();
        if(n.y<0)n=-n;
        V a=V.Cross(n,X).normalized,b=V.Cross(n,a);
        float ang=R(0,6.28f);
        V u=(a*M.Cos(ang)+b*M.Sin(ang))*r,v=V.Cross(n,u)*.57f;
        var col=Col(Pick(0xffb6bf,0xff9eb5,0xff87a0,0xffb7c1,0xffdedd),.8f);
        Face(p-u,p-u*.19f+v,p+u*.91f+v*.47f,p+u*.93f,n,col);
        Face(p-u,p-u*.2f-v,p+u*.96f-v*.47f,p+u*.93f,n,col);
    }
    void Terrace(){

        At(-25.92f,0,30.6f,-12.8f);modelScale=.881f;Pavilion();modelScale=1;
        At(34.7f,0,-13.29f,102);modelScale=.9f;Pavilion();modelScale=1;
        At(23.7f,0,26.71f,-11);RockGarden(9);
        At(25.82f,.16f,27.26f,-10);Peach();
        At(-35,0,11,51);RockGarden(9);modelScale=.81f;Peach(false);modelScale=1;
        At(34,-.45f,11,78);RockGarden(9.1f);
        At(34.86f,-.46f,14.28f,79);modelScale=.754f;Peach(false);modelScale=1;
        At(-14.29f,-.4f,32,8);RockGarden(5.8f);
        At(13.52f,-.81f,34,-31);RockGarden(6.16f);
        At(0,0,0);
        Pine(P(-15.1f,0,33),5.89f);Pine(P(-11.78f,0,35),3.96f);
        Pine(P(15.9f,0,35),5.1f);Pine(P(11.46f,0,36),3.4f);
        Pine(P(32,0,-4.21f),4.47f);Pine(P(33,0,-1.33f),3.81f);
        var previous=dice;dice=new System.Random(548);
        At(31,-.34f,20.8f,44);RockGarden(4);
        At(33,-.73f,-1,74);RockGarden(5.1f);
        dice=previous;At(0,0,0);
    }
}
#endif
