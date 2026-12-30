Shader "Bake/Cylinder" { Properties {_MainTex("View",2D)="black"{}}
SubShader{Pass{ Cull Off ZTest Always ZWrite Off
CGPROGRAM
#pragma vertex vert_img
#pragma fragment frag
#include "UnityCG.cginc"
sampler2D _MainTex;
float2 _Range;
float4 frag(v2f_img i):SV_Target{
  float a=(i.uv.x-.5)*.3926990817;
  float v=lerp(_Range.x,_Range.y,i.uv.y);
  return tex2D(_MainTex,float2(.5+tan(a)/.46,(v/cos(a)+.36)/1.02));
}
ENDCG
}}}