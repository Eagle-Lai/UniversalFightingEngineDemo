Shader "SunCourtBake/Clouds" {SubShader { Tags {"RenderType"="Opaque" "Queue"="Background"} Pass {
Cull Off
ZWrite Off
CGPROGRAM
#pragma target 4.0
#pragma vertex PVert
#pragma fragment frag

#include "CourtCommon.cginc"
float mound(float2 p,float x,float y,float a,float b){
    return (1-length((p-float2(x,y))/float2(a,b)))*min(a,b);
}
float clouds(float2 q){
    float f=mound(q,.0,.011,.211,.024);
    f=max(f,mound(q,-.043,.033,.077,.061));
    f=max(f,mound(q,.025,.045,.054,.057));
    f=max(f,mound(q,.09,.028,.051,.031));
    f=max(f,mound(q,-.132,.024,.048,.028));
    f=max(f,mound(q,.151,.017,.038,.016));
    return f;
}
float3 cumulus(float3 color,float2 p,float scl){
    float2 q=p/scl;
    float k=fb(q*58)-.5;
    float m=fb(q*float2(29,53)+19)-.5;
    q.y+=k*.011;q.x+=m*.012;
    float f=clouds(q)+k*.012+m*.008;
    float light=clouds(q+float2(-.024,.022))+.012*m;
    float3 c=lerp(float3(.754,.882,.98),float3(1,.998,.968),saturate(.52+q.y*6.9-7.9*light+.6*m+.17*k));
    c=lerp(c,float3(1,1,.991),.75*(1-smoothstep(.001,.016,f))*smoothstep(.015,.052,q.y));
    return lerp(color,c,smoothstep(-.002,.002,f)*smoothstep(-.024,.008,q.y)*.98);
}
float4 frag(BakeOutput o):SV_Target{
    float3 v=normalize(o.world-_WorldSpaceCameraPos.xyz);
    float h=max(-.08,v.y);float a=atan2(v.x,v.z);float2 p=float2(a,h);
    float3 col=lerp(float3(.928,.973,1),float3(.278,.749,.986),smoothstep(-.035,.244,h));
    col=lerp(col,float3(.095,.447,.91),smoothstep(.17,.468,h));
    float k=fb(float2(v.x*6.61+v.z*4.25,h*29.2));
    col+=float3(.106,.088,.055)*smoothstep(.58,.83,k)*smoothstep(.23,.4,h);
    col=cumulus(col,p-float2(-.37,.148),1.24);
    col=cumulus(col,p-float2(.365,.133),1.49);
    col=cumulus(col,p-float2(.122,.106),.716);
    col=cumulus(col,p-float2(-.188,.211),.44);
    col=cumulus(col,p-float2(.49,.31),.86);
    col=cumulus(col,p-float2(-.976,.082),.89);
    col=cumulus(col,p-float2(-1.26,.224),1.44);
    col=cumulus(col,p-float2(-1.65,.196),.71);
    col=cumulus(col,p-float2(-1.97,.141),1.73);
    col=cumulus(col,p-float2(-2.37,.184),.83);
    col=cumulus(col,p-float2(-2.61,.137),1.35);
    col=cumulus(col,p-float2(-2.71,.321),.69);
    col=cumulus(col,p-float2(.932,.068),.98);
    col=cumulus(col,p-float2(1.21,.19),1.55);
    col=cumulus(col,p-float2(1.86,.253),1.06);
    col=cumulus(col,p-float2(2.1,.177),1.31);
    col=cumulus(col,p-float2(2.46,.211),.65);
    col=cumulus(col,p-float2(2.75,.085),1.11);
    col=cumulus(col,float2(atan2(v.x,-v.z),h)-float2(.014,.184),1.34);
    col+=float3(.13,.067,.028)*exp(-length(float3(v.x+.49,h-.449,v.z-.74))*4.4);
    return outcol(col);
}
ENDCG
} } }