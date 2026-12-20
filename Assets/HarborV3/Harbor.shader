Shader "Harbor/Night" {
Properties {
 _MainTex ("Dye", 2D) = "white" {}
 _Color ("Team", Color) = (1,1,1,1)
}
SubShader {
 Tags { "RenderType"="Opaque" }
 Pass {
 CGPROGRAM
 #pragma vertex vert
 #pragma fragment frag
 #include "UnityCG.cginc"
 struct v2f { float4 pos:SV_POSITION; float2 uv:TEXCOORD0; half3 n:TEXCOORD1; half3 eye:TEXCOORD2; half3 finish:COLOR0; };
 sampler2D _MainTex;
 half4 _Color;
 v2f vert(appdata_full v){
   v2f o;
   o.pos=UnityObjectToClipPos(v.vertex);
   o.uv=v.texcoord.xy;
   o.n=UnityObjectToWorldNormal(v.normal);
   o.eye=WorldSpaceViewDir(v.vertex);
   o.finish=v.color.rgb;
   return o;
 }
 half4 frag(v2f i):SV_Target {
   half3 n=normalize(i.n), e=normalize(i.eye);
   half3 l=normalize(e+half3(-.47,1.24,.24));
   half3 dye=tex2D(_MainTex,i.uv).rgb;
   half d=dot(n,l);
   // Per-surface polish, metal and soft diffuse response are baked into the skinned vertices.
   half spec=i.finish.r, metal=i.finish.g, soft=i.finish.b;
   half3 diffuse=lerp(half3(.44,.45,.57),half3(1.15,1.10,1.035),smoothstep(-.51,.89,d));
   half3 base=dye*lerp(diffuse,half3(1,.965,.94),soft*.41);
   half shine=pow(saturate(dot(n,normalize(e+l))),lerp(19,78,spec));
   base+=shine*spec*lerp(half3(.29,.265,.25),dye*.72+half3(.22,.23,.235),metal);
   half rim=pow(1-saturate(dot(n,e)),3);
   base+=rim*half3(.12,.184,.22)*saturate(.47+n.y)*(.49+spec+metal);
   base+=dye*half3(.11,.035,.018)*soft*saturate(1-d);
   base*=lerp(half3(1,1,1),_Color.rgb,.29);
   return half4(base,1);
 }
 ENDCG
 }
 UsePass "Legacy Shaders/VertexLit/SHADOWCASTER"
}
Fallback "Diffuse"
}
