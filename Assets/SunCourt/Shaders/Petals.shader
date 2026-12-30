Shader "SunCourt/Petals"
{
    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType"="Transparent" "DisableBatching"="True" }
        Pass
        {
            Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off
            Cull Off
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            struct PetalData
            {
                float4 pos : SV_POSITION;
                half4 color : COLOR0;
            };

            PetalData vert(appdata_full v)
            {
                PetalData o;
                float3 p = v.vertex.xyz;
                float phase = p.x * 1.7 + p.z * .4;
                float age = frac(p.y - _Time.y * (.058 + .025 * frac(phase)));
                float flutter = _Time.y * 1.9 + phase;
                p.y = age * 16;
                p.x += 1.3 * sin(flutter * .41) - 4 * age;
                p.z += .83 * cos(flutter * .53);
                float2 leaf = v.texcoord.xy;
                p.xz += float2(cos(flutter),sin(flutter)) * leaf.x;
                p.y += leaf.y + leaf.x * .4 * cos(phase + flutter);
                o.pos = UnityObjectToClipPos(float4(p,1));
                o.color = v.color;
                o.color.a *= saturate(10 * min(age,1-age)) * saturate((o.pos.w - 5) * .15);
                return o;
            }

            half4 frag(PetalData i) : SV_Target { return i.color; }
            ENDCG
        }
    }
}
