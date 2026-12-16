sampler2D texDiffuse : register(s0);

struct PS_INPUT {
    float2 uv0       : TEXCOORD0;
    float4 vertColor : COLOR0;
};

float4 main(PS_INPUT input) : COLOR
{
    float4 diffTex = tex2D(texDiffuse, input.uv0);
    clip(diffTex.a - 0.5f);

    // sqrt сжимает разницу между лицевой и теневой сторонами, но сохраняет реакцию на день/ночь из timecyc!
    float rawLight = dot(input.vertColor.rgb, float3(0.333f, 0.333f, 0.333f));
    float light = sqrt(saturate(rawLight)) * 0.48f;

    return float4(diffTex.rgb * light, 1.0f);
}