Shader "SunCourt/Garden"
{
    Properties { _MainTex ("Baked foliage and architecture", 2D) = "white" {} }
    SubShader
    {
        Tags { "Queue"="AlphaTest" "RenderType"="TransparentCutout" }
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            sampler2D _MainTex;
            struct GardenData
            {
                float4 pos : SV_POSITION;
                float2 uv : TEXCOORD0;
            };

            GardenData vert(appdata_base v)
            {
                GardenData o;
                o.pos = UnityObjectToClipPos(v.vertex);
                o.uv = v.texcoord.xy;
                return o;
            }

            half4 frag(GardenData i) : SV_Target
            {
                half4 garden = tex2D(_MainTex, i.uv);
                clip(garden.a - .47);
                return half4(garden.rgb, 1);
            }
            ENDCG
        }
    }
}
