#include "UnityCG.cginc"
struct BakeInput { float4 vertex:POSITION; float3 normal:NORMAL; float4 color:COLOR; float2 uv:TEXCOORD0; };
struct BakeOutput { float4 pos:SV_POSITION; float3 world:TEXCOORD0; float3 n:TEXCOORD1; float4 col:TEXCOORD2; float2 uv:TEXCOORD3; float4 screen:TEXCOORD4; };
BakeOutput PVert(BakeInput v){
    BakeOutput o;
    o.world=mul(unity_ObjectToWorld,v.vertex).xyz; o.n=v.normal;
    o.pos=UnityObjectToClipPos(v.vertex);o.col=v.color;o.uv=v.uv;
    o.screen=ComputeScreenPos(o.pos);return o;
}
float4 outcol(float3 c){
    #if defined(UNITY_COLORSPACE_GAMMA)
    return float4(c,1);
    #else
    return float4(GammaToLinearSpace(max(0,c)),1);
    #endif
}
float hash(float2 p){
    float3 v=frac(p.xyx*float3(.1031,.1030,.0973));
    v+=dot(v,v.yzx+33.33);return frac((v.x+v.y)*v.z);
}
float noise2(float2 p){
    float2 k=floor(p);float2 f=frac(p);f=f*f*(3-2*f);
    return lerp(lerp(hash(k),hash(k+float2(1,0)),f.x),lerp(hash(k+float2(0,1)),hash(k+1),f.x),f.y);
}
float fb(float2 p){
    float a=noise2(p)*.51;
    p=mul(float2x2(1.62,1.25,-1.25,1.62),p)+7;
    a+=noise2(p)*.26;
    p=mul(float2x2(1.62,1.25,-1.25,1.62),p)+8;
    a+=noise2(p)*.15;
    return a+noise2(p*2)*.08;
}
float stroke(float f,float w){float m=max(fwidth(f)*.56,.0008);return 1-smoothstep(w-m,w+m,abs(f));}
float3 mist(float y){return lerp(float3(.944,.995,.972),float3(.55,.846,.99),smoothstep(-13,26,y));}
sampler2D _SunMask;
float SunSoft(float3 p,float blur){
    float2 uv=(p.xz+p.y*float2(.335,.546))/116+.5;
    float dist=max(abs(uv.x-.5),abs(uv.y-.5));
    if(dist>.499)return 1;
    float z=p.y+8.075;
    float k=0;
    [unroll]for(int i=-1;i<=1;i++){
        [unroll]for(int j=-1;j<=1;j++){
            float2 offset=float2(i*.919-j*.397,j*.919+i*.397)*blur/4096;
            k+=smoothstep(-.042,.042,z-tex2Dlod(_SunMask,float4(uv+offset,0,0)).r);
        }
    }
    return k/9;
}
