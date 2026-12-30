Shader "SunCourtBake/PaintedSurface" {SubShader { Tags {"RenderType"="Opaque"} Pass {
Cull Off

CGPROGRAM
#pragma target 4.0
#pragma vertex PVert
#pragma fragment frag

#include "CourtCommon.cginc"
float4 frag(BakeOutput o):SV_Target{
    float3 p=o.world;float3 n=normalize(o.n);float d=length(_WorldSpaceCameraPos-p);
    float3 v=normalize(_WorldSpaceCameraPos-p);
    float kind=o.col.a;
    float2 st=float2(p.x+p.z*.675,p.y+p.z*.33);
    float3 base=o.col.rgb;
    float bloom=0;
    if(kind>.74&&kind<.77){
        float2 b=o.uv*2-1;
        float a=atan2(b.y,b.x);
        float radius=length(b);
        float petalWidth=.832+.175*cos(5*a)-.05*cos(10*a);
        clip(petalWidth-radius);
        bloom=smoothstep(.09,.66,radius);
        base=lerp(float3(.914,.323,.448),base,.41+.59*bloom);
        base+=.071*smoothstep(.47,.89,radius);
        base=lerp(base,float3(1,.84,.45),1-smoothstep(.10,.134,radius));
    }
    if(base.g<.32 && base.r<.61 && base.b<.25 && base.r>base.g*1.29){
       float streak=fb(float2((p.x+p.z*.56)*5.3+.74*fb(st*1.61),p.y*.91));
       base+=float3(.2,.17,.118)*(streak-.5);
    }
    float mottling=fb(st*.84)-.5;
    float grain=noise2(st*15.6)-.5;
    float edge=min(min(o.uv.x,o.uv.y),min(1-o.uv.x,1-o.uv.y));
    float3 key=normalize(float3(-.335,1,-.546));
    float nl=dot(n,key),ny=saturate(n.y*.5+.5);
    float sun=SunSoft(p+n*.053,1.0);
    float fres=pow(saturate(1-abs(dot(v,n))),4);
    float3 ambient=lerp(float3(.47,.493,.59),float3(.762,.843,.955),ny);
    float3 direct=float3(.493,.443,.351)*saturate(nl*.86+.175)*sun;
    float3 color=base*(ambient+direct+.073*mottling+.038*grain);
    color+=float3(.038,.045,.061)+float3(.046,.066,.1)*fres;
    color+=float3(.058,.062,.03)*saturate(1-edge*89)*saturate(.61+nl)*sun*(1-smoothstep(55,95,d));
    color+=float3(.132,.115,.086)*pow(saturate(dot(n,normalize(v+key))),22)*sun;
    color*=lerp(.76,1,smoothstep(-.32,1.34,p.y)+(1-smoothstep(-.32,1.34,p.y))*smoothstep(52,78,d));
    if(kind>.3 && kind<.45){
        float2 uv=float2(p.x+p.z*.54,p.y*.234);
        float a=fb(uv*.75);
        float b=fb(uv*float2(.27,.096));
        color=lerp(color,color*float3(.66,.92,.74),smoothstep(.42,.62,b+.43*(a-.5)));
        color+=float3(.22,.224,.19)*(a-.42)+.15*(b-.5);
    }
    if(kind>.45 && kind<.9){
        float w=kind>.62?.63:.25;
        color=lerp(color,base,w);
        color+=float3(.098,.073,.046)*saturate(n.y)*sun;
        color+=float3(.078,.011,.018)*(1-sun)*smoothstep(.65,.77,kind);
    }
    if(kind>.9){
        float cf=fb(float2((p.x+p.z*.25)*4.58,p.y*.51));
        color=lerp(float3(.22,.772,.91),float3(1,1,1),saturate(.15*cf+.82*base.r+.9*(cf-.51)));
    }
    float3 fog=mist(p.y);
    float m=fb(float2(p.x*.073+p.z*.036,p.y*.31));
    float low=1-smoothstep(-12,4.3,p.y+(m-.5)*9.5);
    float f=.06*smoothstep(16,56,d)+.66*smoothstep(55,218,d)+.23*smoothstep(172,328,d);
    f+=.09*smoothstep(48,109,d);
    color=lerp(color,fog,min(.94,f));
    color=lerp(color,float3(.871,.958,.982),smoothstep(55,107,d)*low*.898);
    color+=float3(.023,.035,.042)*smoothstep(69.,160.,d)*m;
    color=lerp(color,1-.12*exp(-(color-.88)*8.33),step(.88,color));
    return outcol(color);
}
ENDCG
} } }
