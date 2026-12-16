sampler2D texLayer0  : register(s0);
sampler2D texLayer1  : register(s1);
sampler2D texLayer2  : register(s2);
sampler2D texLayer3  : register(s3);

sampler2D normLayer0 : register(s4);
sampler2D normLayer1 : register(s5);
sampler2D normLayer2 : register(s6);
sampler2D normLayer3 : register(s7);

sampler2D texLookup  : register(s8);
sampler2D texPalette : register(s9);

float4 g_Params0      : register(c0);
float4 g_CamPos       : register(c1);
float4 g_SunDir       : register(c2);
float4 g_TerrainFlags : register(c3);

struct PS_INPUT {
    float2 uv0       : TEXCOORD0;
    float2 uv1       : TEXCOORD1;
    float4 vertColor : COLOR0;
    float3 worldNorm : TEXCOORD2;
    float4 worldTan  : TEXCOORD3;
    float3 worldPos  : TEXCOORD4;
};

float3 UnpackNormalSafe(float4 nTex, float bumpiness)
{
    if (nTex.a > 0.99f && nTex.b < 0.55f) {
        return float3(0.0f, 0.0f, 1.0f);
    }

    float2 rawXY = (nTex.a > 0.99f) ? nTex.rg : float2(nTex.a, nTex.g);
    float2 xy = (rawXY * 2.0f - 1.0f) * bumpiness;
    float z = sqrt(saturate(1.0f - dot(xy, xy)));
    return float3(xy.x, xy.y, z);
}

float4 main(PS_INPUT input) : COLOR
{
    bool isCellMask = (g_TerrainFlags.x > 0.5f);

    float4 t0 = tex2D(texLayer0, input.uv0);
    float4 t1 = tex2D(texLayer1, input.uv0);
    float4 t2 = tex2D(texLayer2, input.uv0);
    float4 t3 = tex2D(texLayer3, input.uv0);

    float bump = max(g_Params0.w, 0.45f) * 0.55f;
    float3 n0 = UnpackNormalSafe(tex2D(normLayer0, input.uv0), bump);
    float3 n1 = UnpackNormalSafe(tex2D(normLayer1, input.uv0), bump);
    float3 n2 = UnpackNormalSafe(tex2D(normLayer2, input.uv0), bump);
    float3 n3 = UnpackNormalSafe(tex2D(normLayer3, input.uv0), bump);

    float3 c;
    if (isCellMask) {
        float2 texel = float2(1.0f / 256.0f, 1.0f / 256.0f);
        float3 m00 = tex2D(texLookup, input.uv1 + float2(-0.5f, -0.5f) * texel).rgb;
        float3 m10 = tex2D(texLookup, input.uv1 + float2( 0.5f, -0.5f) * texel).rgb;
        float3 m01 = tex2D(texLookup, input.uv1 + float2(-0.5f,  0.5f) * texel).rgb;
        float3 m11 = tex2D(texLookup, input.uv1 + float2( 0.5f,  0.5f) * texel).rgb;
        float3 rawMask = (m00 + m10 + m01 + m11) * 0.25f;

        // Растягиваем контраст маски вокруг 0.5, чтобы пятна и полосы проступили как в CodeWalker!
        c = saturate(0.5f + (rawMask - 0.5f) * 2.4f);
    } else {
        c = saturate(input.vertColor.rgb);
    }

    float3 inv = 1.0f - c;

    float w0 = inv.x * inv.y * inv.z;
    float w1 = inv.x * inv.y * c.z;
    float w2 = inv.x * c.y   * inv.z;
    float w3 = inv.x * c.y   * c.z;

    w1 += c.x * inv.y;
    w3 += c.x * c.y;

    float sumW = max(w0 + w1 + w2 + w3, 0.001f);
    w0 /= sumW; w1 /= sumW; w2 /= sumW; w3 /= sumW;

    float3 blended = t0.rgb * w0 + t1.rgb * w1 + t2.rgb * w2 + t3.rgb * w3;

    // Применяем палитру земли (если подключена) — читаем верхний ряд (V = 0.02f) как в оригинале
    if (g_TerrainFlags.y > 0.5f) {
        float palU = input.vertColor.b;
        float palV = saturate(1.0f - (g_TerrainFlags.z + 0.125f));
        float3 palSample = tex2Dlod(texPalette, float4(palU, palV, 0.0f, 0.0f)).rgb;
        float luma = dot(palSample, float3(0.299f, 0.587f, 0.114f));
        palSample = lerp(palSample, float3(luma, luma, luma), 0.96f);
        palSample = clamp(palSample, 0.55f, 1.0f);
        blended *= palSample;
    }

    float nw0 = smoothstep(0.15f, 0.85f, w0);
    float nw1 = smoothstep(0.15f, 0.85f, w1);
    float nw2 = smoothstep(0.15f, 0.85f, w2);
    float nw3 = smoothstep(0.15f, 0.85f, w3);
    float sumNW = max(nw0 + nw1 + nw2 + nw3, 0.001f);
    nw0 /= sumNW; nw1 /= sumNW; nw2 /= sumNW; nw3 /= sumNW;

    float3 tangentNorm = normalize(n0 * nw0 + n1 * nw1 + n2 * nw2 + n3 * nw3);

    float3 N = normalize(input.worldNorm);
    float3 T = normalize(input.worldTan.xyz - N * dot(input.worldTan.xyz, N));
    float3 B = cross(N, T) * input.worldTan.w;
    float3 worldNormal = normalize(T * tangentNorm.x + B * tangentNorm.y + N * tangentNorm.z);

    float3 L = normalize(float3(0.60f, 0.45f, 0.65f));
    float3 V = normalize(g_CamPos.xyz - input.worldPos);
    float3 H = normalize(L + V);

    float NdotL = saturate(dot(worldNormal, L));
    float diffuse = lerp(0.75f, 1.02f, NdotL);

    float specPower = max(g_Params0.y, 24.0f);
    float specInt   = (g_Params0.x > 0.001f) ? (g_Params0.x * 0.25f) : 0.12f;
    float spec = pow(saturate(dot(worldNormal, H)), specPower) * specInt;

    float3 finalRGB = blended * diffuse + float3(spec, spec, spec * 0.99f);
    return float4(saturate(finalRGB), 1.0f);
}
