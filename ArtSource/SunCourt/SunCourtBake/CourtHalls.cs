#if UNITY_EDITOR
using UnityEngine;
using V=UnityEngine.Vector3;
using Q=UnityEngine.Quaternion;
using M=UnityEngine.Mathf;
public partial class SunCourtBaker {

    void Lantern(V o,float size,float drop=1){
        float r=size*.78f;
        void Band(float y,float h,float w,int c,float w2=-1)=>C(o.x,o.y+size*y,o.z,w*r,size*h,c,16,.14f,w2<0?-1:w2*r);
        Tube(o+U*(1.12f*size+drop),o+U*.88f*size,size*.037f,plum,6);
        Band(-.9f,.25f,.45f,0xc62125,.84f);Band(-.65f,.54f,.84f,0xf1322a,1.02f);
        Band(-.11f,.61f,1.02f,0xff4430,.927f);Band(.5f,.35f,.927f,0xe52d21,.54f);
        Band(-.94f,.14f,.53f,gold);Band(-.82f,.065f,.66f,warm);
        Band(.82f,.16f,.54f,gold);Band(.66f,.056f,.782f,warm);
        for(int j=0;j<10;j++){
            float t=j*.628319f;
            V dir=X*M.Cos(t)+Z*M.Sin(t);
            Path(a=>o+(a*1.7f-.85f)*U*size+dir*(r*(1.035f-1.93f*(a-.5f)*(a-.5f))),5,.018f*size,0xff8e3e,4,.2f);
        }
        Band(-1.21f,.29f,.122f,plum);Band(-1.29f,.22f,.204f,gold);
        Tube(o+U*size*(-1.3f),o+U*size*(-2.04f)+X*.19f*size,.09f*size,0xe22820,9,0,.16f*size);
        Tube(o+U*size*(-1.33f),o+U*size*(-1.42f)+X*.03f*size,.124f*size,gold,9);
    }
    void Roof(float y,float w,float d,float h,float peak,bool fine=true){
        float t=w*.01f;
        V Eave(float i,float j,float s){
            return P(i*M.Lerp(w,peak,s),y+h*(s*.53f+s*s*.47f)+h*.31f*M.Pow(M.Abs(i*j),3.9f)*M.Pow(1-s,2.8f),j*d*(1-s));
        }
        for(int face=0;face<4;face++){
            int k=face%2==0?-1:1; bool end=face>=2;
            V A(float i,float s)=>end?Eave(k,i,s):Eave(i,k,s);
            int n=fine?(end?26:42):(end?12:18);
            int m=fine?7:4;
            for(int a=0;a<n;a++){
                float f=a*2f/n-1,g=(a+1)*2f/n-1;
                int tile=Pick(0x17717b,0x246775,0x21616e,0x1d6776,0x21616e);
                for(int j=0;j<m;j++){
                    float b=(float)j/m,e=(float)(j+1)/m;
                    V p=A(f,b),q=A(g,b),r=A(g,e),u=A(f,e);
                    Panel(p,q,r,u,tile);
                    if(fine)Tube(p+U*.25f*t,u+U*.25f*t,.78f*t,j==0?lake:0x23808a,6,0,.66f*t,false);
                    if(j==0){
                        Bar(p-U*.89f*t,q-U*.89f*t,2.6f*t,t*2.26f,ink);
                        Bar(p+U*.15f*t,q+U*.15f*t,2.69f*t,.62f*t,0x6ba592);
                        Bar(p-U*2.34f*t,q-U*2.34f*t,2.1f*t,t*.79f,gold);
                        Bar(p-U*3.19f*t,q-U*3.19f*t,1.83f*t,1.27f*t,wood);
                        if(fine)Tube(p+U*.16f*t,p+U*.16f*t+(end?X:Z)*k*t*1.56f,.94f*t,0x79ad98,8);
                    }
                }
            }
        }
        for(int i=-1;i<=1;i+=2){
            for(int j=-1;j<=1;j+=2){
                V op=Eave(i,j,0);V dir=P(i,.1f,j);
                Path(s=>Eave(i,j,s)+U*.86f*t,10,2.25f*t,jade,8);
                Path(s=>Eave(i,j,s)+U*2.65f*t,10,.83f*t,gold,7);
                Path(s=>op+dir*(s*5.4f*t)+U*(s*s*6.8f*t),6,1.57f*t,jade);
                Path(s=>op+dir*(s*5.4f*t)+U*(s*s*6.8f*t+2.17f*t),6,.9f*t,gold);
                Tube(op+dir*(5.4f*t)+U*7*t,op+dir*(6*t)+U*11*t,1.23f*t,gold,7,0,.05f*t);
                if(fine){
                    Tube(op-U*1.9f*t,op-U*6.98f*t,.29f*t,gold,6);
                    Tube(op-U*7*t,op-U*9.6f*t,1.1f*t,gold,8,0,2.1f*t);
                }
            }
            if(peak>.01f){
                V root=P(i*peak,y+h,0);
                Path(s=>root+i*X*(9*t*s)+U*t*(9*s*s+1),7,1.98f*t,jade);
                Path(s=>root+i*X*(9*t*s)+U*t*(9*s*s+3),7,.91f*t,gold);
                Tube(root+i*X*9*t+U*10*t,root+i*X*10*t+U*16*t,1.9f*t,gold,8,0,0);
            }
        }
        B(0,y+h,0,peak*2+3*t,4*t,6.2f*t,jade);
        B(0,y+h+t*2.62f,0,peak*2+3*t,1.31f*t,4.2f*t,gold);
        B(0,y-.52f,0,1.51f*w,1.07f,1.53f*d,plum);
        B(0,y-.21f,0,1.66f*w,.44f,1.66f*d,wood);
    }
    void Column(float x,float z,float y,float h){
        C(x,y,z,.97f,.45f,marble,8);C(x,y+.43f,z,.81f,.52f,ivory,12,0,.66f);
        C(x,y+.9f,z,.63f,h-.9f,0xc33021,16,0,.52f);
        C(x,y+1,z,.69f,.23f,deepgold);C(x,y+1.22f,z,.68f,.12f,gold);
        C(x,y+1.51f,z,.654f,.09f,warm);
        C(x,y+h-2.04f,z,.61f,.12f,gold);C(x,y+h-1.81f,z,.59f,.08f,warm);
        for(int i=0;i<3;i++){
            B(x,y+h-1.38f+i*.51f,z,1.46f+i*.79f,.54f,1.48f+i*.69f,i==1?lake:wood);
            B(x,y+h-1.2f+i*.51f,z,1.55f+i*.79f,.116f,1.59f+i*.69f,gold);
        }
    }
    void Pavilion(){
        B(0,-2.1f,0,18,5.1f,13.6f,0x9fa49a);
        B(0,.46f,0,18.3f,.5f,14.1f,ivory);
        B(0,.95f,0,16.8f,.53f,13.7f,marble);
        for(int i=0;i<3;i++)B(0,.18f+i*.36f,-8.6f+i*.69f,10.7f,.41f,.98f,ivory);
        for(int k=-1;k<=1;k+=2){
            for(int j=-1;j<=1;j+=2)Column(k*6.16f,4.21f*j,1.17f,8.54f);
            B(k*6.16f,9.14f,0,.84f,1.12f,10.1f,wood);
            for(int j=-1;j<=1;j+=2){
                Bar(P(k*6.16f,7.6f,4.21f*j),P(k*3.81f,9.45f,4.21f*j),.53f,.45f,scarlet);
                Bar(P(k*6.16f,7.4f,4.21f*j),P(k*3.73f,9.2f,4.21f*j),.54f,.13f,gold);
            }
            Lantern(P(k*7.95f,8.09f,-5.37f),1.04f,1.99f);
            
            B(0,9.18f,k*4.19f,14.6f,1.05f,.97f,wood);
            B(0,9.23f,k*4.67f,14.4f,.58f,.14f,jade);
            for(int i=-8;i<=8;i++){
                Block(P(i*.76f,9.23f,k*4.77f),P(.31f,.31f,.12f),Q.Euler(0,0,45),i%3==0?warm:0x7cc2aa);
            }
            B(0,9.6f,k*4.78f,14.7f,.115f,.18f,gold);
            B(0,8.85f,k*4.78f,14.7f,.114f,.18f,gold);
            B(0,2.26f,4.5f*k,12.3f,.25f,.29f,wood);
            for(int i=-7;i<=7;i++)B(i*.76f,1.74f,4.5f*k,.19f,1.13f,.19f,scarlet);
        }
        B(0,9.95f,0,16.1f,.61f,11.34f,jade);
        B(0,10.01f,0,16.49f,.16f,11.58f,gold);
        for(int j=-8;j<=8;j++){
            B(j*.9f,10.26f,-5.81f,.36f,.72f,1.46f,wood);
            B(j*.9f,10.35f,-6.17f,.72f,.21f,1.17f,0x2a997f);
        }
        Roof(10.98f,10.27f,7.65f,4.89f,4.51f);
        // A ceremonial drum faces the court
        for(int k=-1;k<=1;k+=2){
            B(k*2.23f,4.05f,-1.3f,.46f,5.62f,.6f,wood);
            B(k*2.23f,6.86f,-1.3f,.62f,.21f,.77f,gold);
            B(k*2.23f,1.6f,-1.3f,.82f,.76f,2.36f,plum);
            Bar(P(k*2.33f,1.89f,-1.3f),P(k*.86f,3.73f,-1.3f),.32f,.32f,scarlet);
        }
        V dc=P(0,5.08f,-2.25f);
        Tube(dc,dc+Z*2.02f,2.06f,scarlet,32);
        Tube(dc-Z*.03f,dc-Z*.13f,1.94f,ivory,32);
        Ring(dc-Z*.15f,X,U,1.67f,.08f,deepgold,32);
        Ring(dc-Z*.16f,X,U,1.52f,.037f,deepgold,32);
        for(int i=0;i<28;i++){
            V v=dc+Q.AngleAxis(i*360f/28,Z)*U*1.83f;
            Tube(v-Z*.11f,v-Z*.21f,.076f,deepgold,7);
        }
        for(int i=0;i<8;i++){
            V v=dc-Z*.17f;
            var rt=Q.AngleAxis(45*i,Z);
            Tri(v,v+rt*P(-.21f,.62f,0),v+rt*P(.35f,1.22f,0),-Z,Col(wood));
            Tri(v,v+rt*P(.35f,1.22f,0),v+rt*P(.31f,.56f,0),-Z,Col(scarlet));
        }
        Tube(dc-Z*.16f,dc-Z*.23f,.35f,gold,12);
    }
    void Pagoda(int count){
        float y=0;
        B(0,0,0,10.8f,1.14f,10.8f,marble);
        for(int l=0;l<count;l++){
            float w=5.97f-l*.59f,h=l==0?4.24f:2.96f;
            B(0,y+h*.5f,0,w*1.09f,h,w*1.09f,0xffdd9d);
            for(int i=-2;i<=2;i++){
                B(i*w*.27f,y+h*.5f,-w*.56f,.25f,h,.32f,wood);
                B(-w*.56f,y+h*.5f,i*w*.27f,.32f,h,.25f,wood);
                if(i<2)B((i+.5f)*w*.27f,y+h*.43f,-w*.555f,w*.17f,h*.56f,.16f,plum);
            }
            B(0,y+h*.07f,0,w*1.44f,.43f,w*1.44f,wood);
            B(0,y+h*.78f,0,w*1.36f,.3f,w*1.36f,scarlet);
            Roof(y+h,w,w,l==count-1?3.16f:1.93f,0,false);
            y+=h+(l==count-1?3.16f:1.36f);
        }
        C(0,y,0,.54f,3.13f,gold,8,0,.025f);
        for(int i=0;i<4;i++) C(0,y+.52f*i,0,.81f-i*.16f,.18f,deepgold,10);
    }

}
#endif
