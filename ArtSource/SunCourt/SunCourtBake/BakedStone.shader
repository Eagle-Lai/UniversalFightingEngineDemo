Shader "SunCourtBake/BakedStone" {SubShader { Tags {"RenderType"="Opaque"} Pass {
Cull Off
Tags {"LightMode"="ForwardBase"}
CGPROGRAM
#pragma target 4.0
#pragma vertex DeckVert
#pragma fragment frag
#pragma multi_compile_fwdbase
#include "CourtCommon.cginc"
#include "AutoLight.cginc"


struct DeckOut {float4 pos:SV_POSITION;float3 world:TEXCOORD0;float4 screen:TEXCOORD1;SHADOW_COORDS(2)};
DeckOut DeckVert(BakeInput v){
    DeckOut o;
    o.world=mul(unity_ObjectToWorld,v.vertex).xyz;o.pos=UnityObjectToClipPos(v.vertex);o.screen=ComputeScreenPos(o.pos);
    TRANSFER_SHADOW(o)
    return o;
}
float fret(float2 p){
    float2 v=abs(p-float2(.5,.5));
    float a=stroke(v.y-.32,.055)*step(v.x,.36);
    float b=stroke(v.x-.31,.056)*step(v.y,.32);
    float c=stroke(v.y,.05)*smoothstep(.1,.14,v.x);
    float d=stroke(v.x+v.y-.145,.052);
    return saturate(a+b+c+d);
}
float4 frag(DeckOut o):SV_Target{
    float2 p=o.world.xz;
    float r=length(p);
    float angle=atan2(p.y,p.x);
    float3 toCam=_WorldSpaceCameraPos.xyz-o.world;
    float d=length(toCam);float3 v=normalize(toCam);
    float2 t=p*float2(.7,1.33);
    float wear=fb(t*.86);
    float rough=fb(p*5.3);
    float fine=hash(floor(p*204))-.5;
    float2 tileSize=float2(4.39,3.91);
    float2 tiles=p/tileSize+.5;
    float2 f=(.5-abs(frac(tiles)-.5))*tileSize;
    float seam=min(f.x,f.y);
    float thin=1-smoothstep(28,62,d);
    float fld=hash(floor(tiles));
    float cloud=fb(p*.163);
    float shine=1-smoothstep(2,26,r);
    float3 col=lerp(float3(.718,.772,.746),float3(.917,.869,.751),shine);
    col+=float3(.073,.061,.043)*(cloud-.45)+.046*(fld-.5)+.064*(wear-.5)+.035*(rough-.5)+fine*.037;
    float marble=fb(p*float2(.8,1.46)+fb(p*.27)*6.7);
    col-=float3(.056,.061,.053)*smoothstep(.625,.882,marble);
    float edge=smoothstep(.023,.23,seam);
    col*=.942+.058*edge;
    col+=float3(.112,.104,.091)*stroke(seam-.042,.018)*thin;
    col*=1-.36*stroke(seam,.014+rough*.007)*(.45+.55*thin);
    float3 gold=float3(.846,.541,.139)+float3(.21,.27,.145)*cloud+.059*(rough-.5);
    float3 jade=float3(.063,.372,.403)+float3(.045,.185,.148)*wear+.05*(rough-.5);
    float3 jade2=float3(.19,.51,.502)+.09*wear;
    float3 light=float3(1,.941,.775);
    float chips=smoothstep(.11,.33,rough*.46+wear*.45+fine*.24);
    float a=angle*.15915494;
    float band=stroke(r-7.84,.283);
    float band2=stroke(r-17.52,.57)+stroke(r-38.44,.857);
    float strength=1-.73*stroke(r-17.52,1.1);
    col=lerp(col,jade,(band+band2)*.81*chips*strength);
    float ornament=fret(float2(frac(a*72+.5),(r-7.84)/.52+.5))*band;
    ornament+=fret(float2(frac(a*88+.5),(r-17.52)/1.04+.5))*stroke(r-17.52,.505);
    ornament+=fret(float2(frac(a*88+.5),(r-38.44)/1.54+.5))*stroke(r-38.44,.77);
    float lineG=stroke(abs(r-7.84)-.252,.031)+stroke(abs(r-17.52)-.527,.053)+stroke(abs(r-38.44)-.79,.081);
    float lineJ=stroke(abs(r-7.84)-.414,.031)+stroke(abs(r-17.52)-.781,.044)+stroke(abs(r-38.44)-1.135,.052);
    col=lerp(col,jade,saturate(lineJ)*chips*.76*strength);
    col=lerp(col,gold,saturate(lineG+.76*ornament)*chips*strength);
    float2 pos=mul(float2x2(.89,.456,-.456,.89),p)/1.47;
    float left=step(pos.x,0);
    float s=length(pos-float2(0,.5)),u=length(pos+float2(0,.5));
    float darkSide=saturate(left+step(s,.5)-step(u,.5));
    darkSide=abs(darkSide-step(min(s,u),.13));
    float3 taichi=lerp(light,jade,darkSide);
    taichi=lerp(taichi,gold,stroke(min(s,u)-.13,.015)+stroke(r-1.444,.036));
    float sigil=stroke(r,1.474);
    col=lerp(col,taichi,.84*sigil*chips);
    float2 petal=float2((frac(a*16+.5)-.5)*(r*.3927),r-1.51);
    float lot=step(.0,petal.y)*step(petal.y,.79)*stroke(abs(petal.x)-.306*sin(petal.y*3.97),.031);
    col=lerp(col,jade2,saturate(stroke(r-1.55,.035)+lot+stroke(r-2.39,.036))*.83*chips);
    col=lerp(col,gold,saturate(stroke(r-2.29,.033)+stroke(r-1.64,.023))*.78*chips);
    float border=smoothstep(24,40,r);
    float sun=SunSoft(o.world,1.12);
    col*=lerp(float3(.602,.724,.865),float3(1,1,1),sun);
    float dap=fb(p*.397+float2(.3,9));
    col*=1-float3(.251,.173,.076)*border*smoothstep(.42,.62,dap);
    float2 q=p+float2(2.4,-2.65);
    float cluster=fb(q*float2(.41,.39)+fb(q*1.62)*.7);
    float soft=smoothstep(.34,.58,cluster+.15*(rough-.5));
    float darkness=.44*smoothstep(5.91,11.3,r)*smoothstep(1.8,8.6,abs(q.x))+.3*border;
    float tint=darkness*(.52+.48*soft)*(.4+.6*smoothstep(.18,.68,wear+cloud-.52));
    col*=1-float3(.375,.26,.125)*tint;
    col*=1-float3(.21,.17,.086)*smoothstep(37.5,41.0,r);
    col+=float3(.04,.037,.027)*pow(1-abs(v.y),3);
    col+=float3(.017,.019,.012);
    col=lerp(col,float3(.8,.877,.937),smoothstep(29,64,r)*.12);
    return outcol(col);
}
ENDCG
}}}
