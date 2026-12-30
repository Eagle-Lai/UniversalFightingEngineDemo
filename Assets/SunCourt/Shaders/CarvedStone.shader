Shader "SunCourt/CarvedStone"
{
    Properties { _MainTex ("Stone, jade and gilding", 2D) = "white" {} }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            sampler2D _MainTex;
            struct RailData
            {
                float4 pos : SV_POSITION;
                float2 uv : TEXCOORD0;
                half3 tint : COLOR0;
                float2 rim : TEXCOORD1;
            };

            RailData vert(appdata_base v)
            {
                RailData o;
                o.pos = UnityObjectToClipPos(v.vertex);
                o.uv = v.texcoord.xy;
                float3 p = mul(unity_ObjectToWorld, v.vertex).xyz;
                half3 n = UnityObjectToWorldNormal(v.normal);
                half direct = saturate(dot(n, half3(-.28,.846,-.46)));
                o.tint = half3(.66,.71,.81) + .17 * n.y + direct * half3(.52,.44,.34);
                // Keep the near rim out of the shot when the camera travels past the ring.
                o.rim = float2(40.55 - dot(normalize(p.xz), _WorldSpaceCameraPos.xz), p.y);
                return o;
            }

            half4 frag(RailData i) : SV_Target
            {
                clip(max(i.rim.x, .415 - i.rim.y));
                // Below the play surface the continuous plinth conceals the lower sky cap.
                i.tint *= .76 + .24 * saturate(i.rim.y + 1);
                return half4(tex2D(_MainTex, i.uv).rgb * i.tint, 1);
            }
            ENDCG
        }
    }
}
