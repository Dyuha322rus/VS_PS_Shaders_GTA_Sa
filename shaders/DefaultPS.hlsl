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
    // Освещение/AO в моделях GTA V хранится в зелёном канале (G), в R/B лежат маски/тинты
    float ao = lerp(0.55f, 0.95f, input.vertColor.g);
    float3 baseColor = texColor.rgb * ao;

 if (g_Flags.z > 0.5f) {
     return float4(1.0f, 0.0f, 1.0f, texColor.a); // TEMP TINT ROUTE TEST
     float palU = (input.vertColor.b * 255.0f + 0.5f) / 64.0f;
     float palV = saturate(g_Flags.w);

     float3 palSample = tex2D(texPalette, float2(palU, palV)).rgb;

     float3 tinted = lerp(float3(1.0f, 1.0f, 1.0f), palSample, texColor.a);
     baseColor = texColor.rgb * tinted * ao;
 }

    return float4(baseColor * 0.85f, texColor.a);
}

