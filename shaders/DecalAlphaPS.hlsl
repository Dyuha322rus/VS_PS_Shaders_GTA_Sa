sampler2D textureSampler : register(s0);
sampler2D texPalette     : register(s1);

// c0: x = hasPalette, y = tintSelector
float4 g_DecalFlags : register(c0);

struct PS_INPUT {
    float2 texCoord  : TEXCOORD0;
    float4 vertColor : COLOR0;
};

float4 main(PS_INPUT input) : COLOR
{
    float4 texColor = tex2D(textureSampler, input.texCoord);

    float3 finalRGB;
    float finalAlpha;

    if (g_DecalFlags.x > 0.5f) {
        // decal_tnt.sps (рамки дверей, окон и деталей с палитрой!)
        float palU = input.vertColor.r;
        float palV = saturate(g_DecalFlags.y + 0.02f);
        float3 palSample = tex2D(texPalette, float2(palU, palV)).rgb;

        float luma = dot(palSample, float3(0.299f, 0.587f, 0.114f));
        palSample = max(palSample, float3(0.35f, 0.35f, 0.35f));

        finalRGB = texColor.rgb * palSample * 0.85f;
        finalAlpha = saturate(texColor.a * input.vertColor.b);
    } else {
        // Обычные декали (decal.sps без палитры — стыки бордюров, потёки)
        float3 darkDirt = pow(saturate(texColor.rgb), 1.35f);
        float dirtLuma = dot(darkDirt, float3(0.299f, 0.587f, 0.114f));
        darkDirt = lerp(darkDirt, float3(dirtLuma, dirtLuma, dirtLuma), 0.45f);

        finalRGB = darkDirt * lerp(0.50f, 0.74f, input.vertColor.g);
        finalAlpha = saturate(texColor.a * pow(saturate(input.vertColor.b), 1.35f));
    }

    clip(finalAlpha - 0.015f);
    return float4(finalRGB, finalAlpha);
}