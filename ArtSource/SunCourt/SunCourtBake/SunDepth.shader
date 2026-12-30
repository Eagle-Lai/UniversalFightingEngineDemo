Shader "SunCourtBake/SunDepth" {SubShader {Pass {
Cull Off ZTest Always ZWrite Off BlendOp Max Blend One One
CGPROGRAM
#pragma target 4.0
#pragma vertex vert
#pragma fragment frag
#include "UnityCG.cginc"
struct data {float4 pos:SV_POSITION;float y:TEXCOORD0;};
data vert(float4 v:POSITION){
    data o;o.pos=float4((v.xz+v.y*float2(.335,.546))/58,.5,1);
    #if UNITY_UV_STARTS_AT_TOP
    o.pos.y*=-1;
    #endif
    o.y=v.y+8;return o;
}
float4 frag(data o):SV_Target{return o.y;}
ENDCG
}}}
