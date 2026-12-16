sampler2D textureSampler : register(s0);

float4 g_SpecBump  : register(c0);
float4 g_DirtAlpha : register(c1); // xyz = dirtDecalMask

struct PS_INPUT {
    float2 texCoord  : TEXCOORD0;
    float4 vertColor : COLOR0;
};

float4 main(PS_INPUT input) : COLOR
{
    float4 texColor = tex2D(textureSampler, input.texCoord);
    float rawAlpha = saturate(max(input.vertColor.b, input.vertColor.r) - input.vertColor.g * 0.45f);
    float vertMask = smoothstep(0.04f, 0.85f, rawAlpha);

    // В оригинале GTA V (decal_dirt.fxc) маска грязи берётся через dot(tex.rgb, dirtDecalMask)
    float dirtChannel = saturate(dot(texColor.rgb, g_DirtAlpha.xyz));
    float mask = dirtChannel * vertMask;

    // Чем плотнее грязь по маске, тем сильнее затемняется поверхность при Multiply (DESTCOLOR * finalRGB)
    float3 finalRGB = lerp(float3(1.0f, 1.0f, 1.0f), texColor.rgb, mask);
    return float4(finalRGB, 1.0f);
}