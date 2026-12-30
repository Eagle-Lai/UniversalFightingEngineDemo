Shader "HarborV3/AShan Review" {
 Properties {
  _MainTex ("Base Color", 2D)="white"{}
  _ORM ("Occlusion Roughness Metal", 2D)="white"{}
  [Normal] _DetailNormal ("Fabric normal", 2D)="bump"{}
  _Lights ("Left Right Wrist", 2D)="black"{}
  _Left ("Left lens",Range(0,2))=.27
  _Right ("Right lens",Range(0,2))=.27
  _Pulse ("Emitter",Range(0,3))=.42
 }
 SubShader {
 Tags { "RenderType"="Opaque" }
 Cull Off
 Pass {
 CGPROGRAM
 #pragma vertex vert
 #pragma fragment frag
 #pragma target 3.0
 #include "UnityCG.cginc"
 sampler2D _MainTex,_ORM,_Lights,_DetailNormal;
 half _Left,_Right,_Pulse;
 struct IO {float4 pos:SV_POSITION;float2 uv:TEXCOORD0;half3 n:TEXCOORD1;half4 t:TEXCOORD2;};
 IO vert(appdata_tan v){
 IO o;o.pos=UnityObjectToClipPos(v.vertex);o.uv=v.texcoord;o.n=mul((float3x3)UNITY_MATRIX_V,UnityObjectToWorldNormal(v.normal));o.t=half4(mul((float3x3)UNITY_MATRIX_V,UnityObjectToWorldDir(v.tangent.xyz)),v.tangent.w*unity_WorldTransformParams.w);return o;}
 half4 frag(IO i):SV_Target{
  half3 n=normalize(i.n);
 half3 detail=UnpackNormal(tex2D(_DetailNormal,i.uv));
 half3 tangent=normalize(i.t.xyz);
 half3 binormal=cross(n,tangent)*i.t.w;
 n=normalize(n+0.86*(tangent*detail.x+binormal*detail.y));
 if(n.z<0)n=-n;
 half3 l=normalize(half3(-.43,.65,.63));
 half3 base=tex2D(_MainTex,i.uv).rgb;
 half3 orm=tex2D(_ORM,i.uv).rgb;
 half3 mask=tex2D(_Lights,i.uv).rgb;
 half3 light=lerp(half3(.64,.67,.73),half3(1.1,1.08,1.05),saturate(dot(n,l)));
 half edge=pow(saturate(1-n.z),3)*saturate(.5+.5*n.y);
 #ifndef UNITY_COLORSPACE_GAMMA
 light*=light;edge*=.38;
 #endif
 half s=pow(saturate(dot(n,normalize(l+half3(0,0,1)))),lerp(96,6,orm.g))*(1-orm.g);
 half gloss=lerp(.19,.56,orm.b)*s;
 half glow=lerp(dot(mask.rg,half2(_Left,_Right)),mask.b*_Pulse,step(.1,mask.b));
 gloss+=dot(mask.rg,half2(1,1))*pow(saturate(dot(n,normalize(half3(-.24,.32,1)))),55)*.96;
 return half4(base*(light*lerp(.75,1.,orm.r)+glow)+gloss+half3(.06,.1,.13)*edge,1);
 }
 ENDCG
 }
 }
 Fallback "HarborV3/Rig Review"
}

