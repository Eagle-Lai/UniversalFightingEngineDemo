Shader "HarborV3/Rig Review"
{
 Properties { _MainTex ("Base Color", 2D) = "white" {} }
 SubShader
 {
  Tags { "RenderType"="Opaque" "Queue"="Geometry" }
  Cull Off
  Pass
  {
   CGPROGRAM
   #pragma vertex vert
   #pragma fragment frag
   #pragma target 3.0
   #include "UnityCG.cginc"
   sampler2D _MainTex;
   struct Varyings { float4 vertex:SV_POSITION; float2 uv:TEXCOORD0; half3 normal:TEXCOORD1; };
   Varyings vert(appdata_base i)
   {
    Varyings o;
    o.vertex=UnityObjectToClipPos(i.vertex);
    o.uv=i.texcoord.xy;
    o.normal=mul((float3x3)UNITY_MATRIX_V,UnityObjectToWorldNormal(i.normal));
    return o;
   }
   half4 frag(Varyings i, fixed face:VFACE):SV_Target
   {
    half3 n=normalize(i.normal)*(face<0?-1:1);
    half key=saturate(dot(n,normalize(half3(-.43,.65,.63))));
    half edge=pow(saturate(1-abs(n.z)),3)*saturate(.5+.5*n.y);
    half3 albedo=tex2D(_MainTex,i.uv).rgb;
    half3 light=lerp(half3(.64,.67,.73),half3(1.1,1.08,1.05),key);
    #ifndef UNITY_COLORSPACE_GAMMA
      light=light*light;
      edge*=.38;
    #endif
    return half4(albedo*light+half3(.06,.10,.13)*edge,1);
   }
   ENDCG
  }
 }
 Fallback "Unlit/Texture"
}
