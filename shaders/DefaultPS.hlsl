sampler2D textureSampler : register(s0);
sampler2D texPalette     : register(s3);

float4 g_Flags : register(c3); // z = hasPalette (1.0 / 0.0), w = tintSelector

struct PS_INPUT {
    float2 texCoord  : TEXCOORD0;
    float4 vertColor : COLOR0;
};

float4 main(PS_INPUT input) : COLOR
{
    float4 texColor = tex2D(textureSampler, input.texCoord);
    float ao = lerp(0.55f, 0.95f, input.vertColor.g);
    float3 baseColor = texColor.rgb * ao;

    if (g_Flags.z > 0.5f) {
        float scaledB = min(input.vertColor.b * 4.0f, 3.999f);
        float subRow  = floor(scaledB);
        float rawU    = frac(scaledB);

        float palU = lerp(0.5f / 64.0f, 63.5f / 64.0f, rawU);
        float palV = saturate(g_Flags.w + subRow * (1.0f / 16.0f));

        float3 palSample = tex2D(texPalette, float2(palU, palV)).rgb;
        baseColor = texColor.rgb * palSample * ao;
    }

    return float4(baseColor * 0.85f, texColor.a);
}