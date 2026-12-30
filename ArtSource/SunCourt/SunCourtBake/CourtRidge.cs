#if UNITY_EDITOR
using UnityEngine;
using V=UnityEngine.Vector3;
using Q=UnityEngine.Quaternion;
using M=UnityEngine.Mathf;
public partial class SunCourtBaker {

    void Crag(float w,float h,bool green=true){
        const int n=15;
        var rr=new float[n];var dy=new float[n];
        for(int i=0;i<n;i++){rr[i]=R(.71f,1.14f);dy[i]=R(-.09f,.02f)*w;}
        V Rim(int i,float s,float y)=>P(M.Cos(6.283185f*i/n)*s*rr[i%n]*w,y+dy[i%n],.74f*M.Sin(6.283185f*i/n)*rr[i%n]*w*s);
        V AtLevel(int i,int k)=>Rim(i,(green?new float[]{.78f,1,.99f,.93f,1.05f,1.5f}[k]:new float[]{.2f,.44f,.71f,1.18f,1.32f,1.72f}[k]),new float[]{.03f*w,-.11f*w,-h*.16f,-h*.46f,-h*.72f,-h}[k]);
        for(int i=0;i<n;i++){
            int cc=Pick(0x607580,0x668481,0x728790,0x4c6974,0x5b8381);
            for(int j=0;j<5;j++){
                var a=AtLevel(i,j);var b=AtLevel(i+1,j);var c=AtLevel(i+1,j+1);var d=AtLevel(i,j+1);
                V normal=V.Cross(b-a,d-a).normalized;
                if(V.Dot(a,normal)<0)normal=-normal;
                Face(a,b,c,d,normal,Col(j==0&&green?Pick(0x569657,0x6d9952,0x418551):cc,.35f));
            }
            if(green){
                var t=AtLevel(i,0);
                Tri(t,AtLevel(i+1,0),V.zero,U,Col(0x75a856,.52f));
                Boulder(t,P(.29f,.108f,.24f)*w,Pick(0x76a546,0x3e8f51,0x4c9047,0x2f7f52),.53f);
                if(i%3==0)Pine(t,w*R(.16f,.36f));
            }
        }
        if(green)for(int i=0;i<14;i++){
            V a=Rim(i,R(.86f,.947f),-R(.01f,h*.4f));
            Boulder(a,P(.195f,.111f,.195f)*w,Pick(0x519856,0x478a58,0x4b8052),.53f);
            V top=new V(a.x*.91f,a.y-.28f,a.z*.91f);
            Tube(top-U*(h*.21f)-a.normalized*.07f*w,top,.087f*w,0x5d797b,7,.35f,.241f*w);
            Tube(top,top+U*.077f*w,.24f*w,0x668572,7,.35f,.19f*w);
        }
    }
    void Falls(float width,float depth){
        for(int i=0;i<18;i++){
            float x=(i/18f-.5f)*width,y=R(-.51f,.12f);
            float b=i<2||i>15?R(.41f,1):1;
            float f=R(1.23f,1.71f)*width/18;
            int cc=Pick(0xfaffff,0x76fafa,0x57e5ed,0xa1ffff,0xd2ffff);
            float offset=R(-.68f,.1f);
            V W(float t)=>P(x+.24f*t,y-t*t*depth*b,offset-M.Min(t*2.14f,1)*3.95f-t);
            for(int j=0;j<9;j++){
                V a=W(j/9f),d=W((j+1)/9f);
                Face(a,a+X*f,d+X*f,d,-Z,Col(cc,.99f));
            }
        }
        for(int i=0;i<13;i++){
            V p=P(R(-.52f,.52f)*width,R(-.38f,.17f),R(-1.27f,-.36f));
            Boulder(p,P(.6f,.49f,.89f),0xffffff,.99f,6);
        }
    }
    void Bird(float x,float y,float z,float sz,float tilt){
        V p=P(x,y,z);
        V D(float a,float b,float c)=>p+Q.AngleAxis(tilt,Z)*P(a,b,c)*sz;
        for(int k=-1;k<=1;k+=2){
            V a=D(0,0,0),b=D(.46f*k,.21f,.11f),c=D(1*k,.16f,.34f),d=D(.44f*k,.109f,.34f);
            Tri(a,b,d,-Z,Col(0x233b55,.2f));Tri(b,c,d,-Z,Col(0x233b55,.2f));
        }
        Tube(D(-.11f,.017f,-.21f),D(.13f,-.038f,.27f),sz*.064f,ink,7);
    }
    void Valley(){
        for(int i=-4;i<=15;i++){
            float a=i*9.5f+R(-2,2);
            V p=Q.Euler(0,a,0)*Z*R(205,277);
            float y=R(21,57);if(i==0||i==1)y=R(20,29);
            At(p.x,y,p.z,a);Crag(R(12,32),y+58,false);
        }
        for(int i=-4;i<=14;i++){
            float a=i*10.6f+R(-3,3);var p=Q.Euler(0,a,0)*Z*R(134,187);
            float y=R(11,28);if(i>=-1&&i<=1)y=R(-1,4);
            At(p.x,y,p.z,a);Crag(R(10,16),y+55);
        }
        At(-24,24.7f,186,6);Crag(13.9f,72,false);At(-20,22.2f,187,6);Crag(11.6f,63,false);At(-44,19,118,-18);Crag(13,68);
        At(-24,9,109,6);Crag(11,52);
        At(-8.7f,7.8f,83,-14);Crag(9.1f,47);
        At(-9.1f,8.33f,76.9f,-7);Falls(4.1f,41);
        At(-5.24f,8.29f,76.55f,-4);Falls(1.23f,35);
        At(9.7f,10.8f,109,-6);Crag(12.7f,74);
        At(9.4f,11.21f,109,-13);modelScale=.75f;Pagoda(4);modelScale=1;
        At(21.7f,5.13f,101,8);Crag(8.3f,56);
        At(25,5.57f,95,6);Falls(2.52f,42);
        At(42,18,109,17);Crag(14,65);
        At(56,3.65f,86,22);Crag(10.3f,64);
        At(56.7f,3.85f,84,19);modelScale=.54f;Pagoda(3);modelScale=1;
        At(-48,-.6f,66,-12);Crag(9.6f,42);
        At(-34,-3.71f,65,-12);Crag(8.3f,44);
        At(27,-5,64,12);Crag(12.6f,50);
        At(80,8,15,85);Crag(11,70);
        At(74.2f,8.5f,15,85);Falls(5.6f,40);
        At(113,5,48,72);Crag(14,66);
        At(113,5.26f,48,60);modelScale=.68f;Pagoda(4);modelScale=1;
        At(83,10,-16,90);Crag(14,51);
        At(75,10.64f,-14,90);Falls(2.17f,44);
        At(95,-1,4,85);Crag(7,56);
        At(60,-12,15,83);Crag(12,54);
        At(0,0,0);
        var old=dice;dice=new System.Random(1208);
        At(-4.76f,27.4f,268,3);Crag(16.66f,74,false);
        At(6,32.4f,271,2);Crag(17.33f,78,false);
        At(21,21.56f,287,-23);Crag(22.2f,70,false);
        At(-38,32.76f,238,-10);Crag(21,75,false);
        At(-59,26.14f,241,-14);Crag(23,64,false);
        At(-14.2f,17.76f,186,-7);Crag(8.16f,70,false);
        At(39.7f,22.31f,228,-7);Crag(19.44f,73,false);
        dice=old;At(0,0,0);
        Bird(-2.75f,16.19f,43,.93f,9);Bird(-5.15f,15.32f,47,.63f,14);
        Bird(-.85f,17.1f,52,.57f,-6);Bird(3.1f,22.78f,72,.83f,-19);
    }

}
#endif
