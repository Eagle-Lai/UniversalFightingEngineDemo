Shader "SunCourt/Stone"
{
    Properties { _MainTex ("Baked inlay", 2D) = "white" {} }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        Pass
        {
            Tags { "LightMode"="ForwardBase" }
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fwdbase nolightmap nodirlightmap nodynlightmap novertexlight
            #include "UnityCG.cginc"
            #include "AutoLight.cginc"

            sampler2D _MainTex;
            float4 _ContactA, _ContactB;
            struct FloorData
            {
                float4 pos : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 worldPos : TEXCOORD1;
                UNITY_SHADOW_COORDS(2)
            };

            FloorData vert(appdata_base v)
            {
                FloorData o;
                UNITY_INITIALIZE_OUTPUT(FloorData, o)
                o.pos = UnityObjectToClipPos(v.vertex);
                o.uv = v.texcoord.xy;
                o.worldPos = mul(unity_ObjectToWorld, v.vertex).xyz;
                UNITY_TRANSFER_SHADOW(o, v.texcoord.xy)
                return o;
            }

            half contact(float2 p, float3 actor)
            {
                float2 d = p - actor.xy;
                half softness = saturate(1 - .128 * dot(d,d));
                float2 projected = float2(dot(d, float2(.525,.851)) - 1.95, dot(d,float2(.851,-.525)));
                projected *= float2(.33,.69);
                half body = saturate(1.26 - dot(projected,projected));
                return max(softness * softness, .8 * body) * actor.z;
            }

            half4 frag(FloorData i) : SV_Target
            {
                half3 stone = tex2D(_MainTex, i.uv).rgb;
                half feet = max(contact(i.worldPos.xz, _ContactA.xyz), contact(i.worldPos.xz, _ContactB.xyz));
                // Fade directional samples past Unity's shadow distance, including mobile shadow maps.
                half shade = UNITY_SHADOW_ATTENUATION(i, i.worldPos);
                stone *= lerp(half3(.39, .51, .64), half3(1,1,1), shade);
                return half4(stone * (1 - half3(.58,.49,.37) * feet), 1);
            }
            ENDCG
        }
        UsePass "Legacy Shaders/VertexLit/SHADOWCASTER"
    }
}
