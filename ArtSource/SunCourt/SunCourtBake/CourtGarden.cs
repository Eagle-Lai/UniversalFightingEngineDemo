#if UNITY_EDITOR
using UnityEngine;
using V=UnityEngine.Vector3;
using Q=UnityEngine.Quaternion;
using M=UnityEngine.Mathf;
public partial class SunCourtBaker {

    V Sph(){
        float a=R(0,6.2831853f),h=R(-1,1);
        return P(M.Cos(a)*M.Sqrt(1-h*h),h,M.Sin(a)*M.Sqrt(1-h*h));
    }
    void Boulder(V p,V dim,int tone,float kind=0,int n=7,float uneven=.17f){
        V[] lower=new V[n],upper=new V[n];
        float phi=R(0,6.28f);
        V bot=p-U*dim.y,top=p+U*dim.y;
        for(int j=0;j<n;j++){
            float a=phi+j*6.283185f/n;
            V r=P(M.Cos(a)*dim.x,0,M.Sin(a)*dim.z);
            lower[j]=p+r*R(.86f-uneven,.94f+uneven)-U*R(.22f,.67f)*dim.y;
            upper[j]=p+r*R(.79f-uneven,.92f+uneven)+U*R(.31f,.83f)*dim.y;
        }
        for(int j=0;j<n;j++){
            int e=(j+1)%n;
            var ct=Col(tone,kind);
            V Side(V a,V b,V c){
                var m=V.Cross(b-a,c-a).normalized;
                return V.Dot(m,(a+b+c)/3-p)>0?m:-m;
            }
            Tri(bot,lower[j],lower[e],Side(bot,lower[j],lower[e]),ct);
            Tri(lower[j],upper[j],lower[e],Side(lower[j],upper[j],lower[e]),ct);
            Tri(lower[e],upper[j],upper[e],Side(lower[e],upper[j],upper[e]),ct);
            Tri(top,upper[j],upper[e],Side(top,upper[j],upper[e]),ct);
        }
    }
    void Flower(V p,float s,int col,bool full){
        V n=P(R(-.66f,.66f),R(.25f,.95f),R(-1,-.56f)).normalized;
        V b=V.Cross(n,X).normalized,a=V.Cross(b,n);
        float start=R(0,1.26f);
        if(!full){
            V h=a*M.Cos(start*6)+b*M.Sin(start*6);
            V t=V.Cross(h,n);
            Face(p+t*.52f*s,p+h*.82f*s,p-t*.52f*s,p-h*s,n,Col(col,.83f));return;
        }
        for(int j=0;j<5;j++){
            float f=start+1.256637f*j;
            V h=(a*M.Cos(f)+b*M.Sin(f))*s,t=V.Cross(h,n);
            Face(p,p+.56f*h+.4f*t,p+h+n*s*.13f,p+.56f*h-.4f*t,n,Col(col,.8f));
        }
        Tri(p+.22f*s*b+.04f*n,p-.17f*s*b+.2f*s*a+.04f*n,p-.17f*s*b-.2f*s*a+.04f*n,n,Col(0xffbf63,.8f));
    }
    void Sprig(V location,float r,int clr){
        float ph=R(0,6.28319f);
        V n=P(R(-.69f,.69f),R(-.45f,1.05f),-1).normalized;
        V a=V.Cross(n,U).normalized,b=V.Cross(n,a);
        V u=(a*M.Cos(ph)+b*M.Sin(ph))*r,v=V.Cross(n,u);
        Face(location-u-v,location+u-v,location+u+v,location-u+v,n,Col(clr,.753f));
    }
    void Bloom(V p,float r,bool rich){
        int n=rich?12:7;
        for(int i=0;i<n;i++){
            var offset=Sph();
            var cnt=p+V.Scale(offset,P(.8f,.38f,.82f))*r;
            var dim=P(R(.45f,.8f),R(.25f,.54f),R(.49f,.75f))*r;
            int c=offset.y<-.32f?Pick(0xf27895,0xf98091,0xea5b87,0xe75b7f):Pick(0xff9eb2,0xffb9c5,0xff94ac,0xffa8b4,0xffc7c4);
            Boulder(cnt,dim*.93f,c,.66f,8,.09f);
            int count=rich?108:58;
            for(int k=0;k<count;k++){
                var dir=Sph();
                V bud=cnt+V.Scale(dir,dim)*R(.82f,1.07f);
                int clr=dir.y>.1f?Pick(0xffeddb,0xffced9,0xffb7c3,0xffe3e4):Pick(0xfd9bb5,0xf8809e,0xffb0bf,0xffc8cc,0xffd9da);
                Sprig(bud,R(.076f,.165f)*r,clr);
            }
            if(i%4==0&&rich){
                V end=cnt-U*R(1.1f,2.2f)-Z*.88f;
                Tube(cnt,end,.037f,bark,5);
                for(int j=0;j<11;j++)Flower(V.Lerp(cnt,end,j/10f)+Sph()*.19f,R(.174f,.29f),Pick(0xffbbce,0xffe3e2,0xff82a8),j%3==0);
            }
        }
    }
    void Bough(float r,params V[] pts){
        for(int j=1;j<pts.Length;j++){
            float a=r*M.Pow(1-(j-1f)/pts.Length,1.41f),b=r*M.Pow(1f-j/(float)pts.Length,1.41f);
            Tube(pts[j-1],pts[j],a,Pick(0x63322b,0x60332c,0x6c372a),10,0,b+.032f);
            if(j<pts.Length-1)Boulder(pts[j],V.one*b,0x623128,0,7,.07f);
        }
    }
    void Peach(bool hero=true){
        V root=P(.13f,-.6f,0),fork=P(.82f,5.17f,.23f),left=P(-2.79f,8.69f,.26f),right=P(2.62f,8.62f,.96f);
        Bough(1.65f,root,P(-.28f,2.71f,-.45f),fork,P(-.64f,7.5f,-.03f),left,P(-6.85f,9.64f,.53f),P(-8.8f,11.88f,.06f),P(-10,13,-.07f));
        Bough(1.06f,fork,P(2.42f,6.64f,-.44f),right,P(5.6f,10.33f,1.34f),P(6.83f,13.2f,.85f),P(9.22f,14.1f,1.2f));
        Bough(.91f,fork,P(-.39f,8,1.57f),P(.9f,10.16f,2),P(.35f,13.8f,1.2f),P(-2.3f,16.51f,0));
        Bough(.7f,left,P(-3.79f,10.44f,1),P(-3.45f,13.61f,-.78f),P(-6.14f,15.82f,-.66f));
        Bough(.57f,P(-6.85f,9.64f,.53f),P(-9.38f,10.71f,.51f),P(-12.18f,12.16f,.72f),P(-13.34f,12.8f,1));
        Bough(.58f,right,P(2.62f,10.03f,-2.44f),P(3.41f,10.68f,-4.2f),P(3.04f,11.81f,-5.08f));
        Bough(.47f,left,P(-5.1f,9.7f,-2.19f),P(-6.42f,12,-4.01f));
        for(int i=0;i<9;i++){
            V a=Q.AngleAxis(i*40,U)*X;
            Bough(.48f,P(-.21f,2.37f,-.42f),a*1.55f+P(0,.55f,0),a*3.22f);
        }
        V[] ends={P(-13.12f,13.17f,.9f),P(-9.76f,12.97f,0),P(-8,11.68f,2.01f),P(-9.91f,11.67f,1.81f),P(-11.1f,14.19f,1.87f),P(-6.2f,12.31f,-4),P(-3.4f,12.11f,-1.7f),P(-2,15.81f,0),P(-4.57f,14.9f,-.47f),P(-6,16,-.9f),P(-.2f,13.95f,-.23f),P(2,14.63f,0),P(.87f,12.9f,2.2f),P(4.44f,13.95f,2),P(7,13.15f,-.78f),P(8.9f,14,1.19f),P(6.02f,11.6f,.4f),P(3.22f,11.83f,-5),P(4.81f,10.61f,-4.9f)};
        for(int e=0;e<ends.Length;e++){
            var p=ends[e];float r=e==0?1.54f:R(1.56f,2.76f);
            for(int j=0;j<3;j++){
                V from=p-U*.94f,to=p+Sph()*r*.91f;
                Bough(.128f,from,V.Lerp(from,to,.53f)+Sph()*.42f,to);
                if(j==0)Boulder(to,P(.49f,.35f,.52f),0xffa2b3,.66f);
            }
            Bloom(p,r,hero);
        }
        if(hero){
            Lantern(P(-6.76f,6.57f,.43f),.88f,2.33f);
            Lantern(P(-9.1f,8.42f,.51f),.57f,1.54f);
            Lantern(P(2.55f,7.19f,-2.34f),.73f,2.19f);
        }
    }
    void RockGarden(float w){
        B(0,-2.17f,0,w*2.1f,4.01f,w*1.03f,0x6b8277);
        for(int i=0;i<32;i++){
            V p=P(R(-w,w),-.26f,R(-w*.49f,w*.49f));
            float r=R(.58f,2.37f);
            Boulder(p,P(1,R(.48f,1.3f),1.08f)*r,Pick(0x748c88,0x737c80,0x5f7376,0x98a59c));
        }
        for(int i=0;i<85;i++){
            V p=P(R(-w,w),.36f,R(-w*.51f,w*.51f));
            float r=R(.41f,1.71f);
            Boulder(p,P(1,R(.41f,.87f),1.02f)*r,Pick(0x599a42,0xa1c647,0x76ae4e,0x44874b,0x6d9a29),.51f);
            for(int j=0;j<21;j++){
                var dir=Sph();if(dir.y<0)dir.y*=-1;
                var t=p+V.Scale(dir,P(1,.63f,1))*r;
                V v=Sph()*.33f+U*.59f;
                Tri(t-X*.11f,t+X*.11f,t+v,P(.2f,.72f,-.62f),Col(Pick(0xb0d535,0x94bd34,0x5f9a2c,0x217a49),.52f));
                if(j%4==0)Flower(t+v,R(.07f,.18f),Pick(0xfff6da,0xffcc4f,0xffe67a,0xff97a5),true);
            }
        }
    }
    void Pine(V p,float s){
        V a=p+P(.07f,.53f,0)*s,b=p+P(-.08f,.78f,.06f)*s;
        Tube(p,a,.078f*s,bark,7,0,.05f*s);Tube(a,b,.05f*s,bark,7,0,.027f*s);Tube(b,p+U*s,.026f*s,bark,6);
        for(int i=0;i<6;i++){
            V t=V.Lerp(a,p+U*s,i/5f);
            V dir=Q.AngleAxis(i*136,U)*X;
            V to=t+dir*(.47f-i*.076f)*s+U*.06f*s;
            Tube(t,to,s*.025f,bark,6,0,.007f*s);
            Boulder(to,P(.32f,.14f,.29f)*s,Pick(0x27785d,0x248758,0x417f54,0x37705b),.51f,6);
            Boulder(to+U*.074f*s,P(.27f,.11f,.25f)*s,Pick(0x65aa55,0x479552,0x3a9556),.51f,5);
            var backup=dice;dice=new System.Random(399+71*i+(int)(to.x*29));
            for(int j=0;j<10;j++){
                var tip=to+V.Scale(Sph(),P(.272f,.093f,.26f))*s;
                float r=R(.071f,.14f);
                Boulder(tip,P(r,.58f*r,r)*s,tip.y>to.y?Pick(0x73b348,0x72a93a,0x5f9944,0x45a161):Pick(0x23775d,0x348765,0x398653),.52f,5);
            }
            dice=backup;
        }
    }

}
#endif
