sampler2D texDiffuse : register(s0);
sampler2D texNormal  : register(s1);
sampler2D texSpec    : register(s2);
sampler2D texPalette : register(s3);
sampler2D texDetail  : register(s4);

// c0: x = specIntensity, y = specFalloff, z = specFresnel, w = bumpiness
float4 g_Params0      : register(c0);
float4 g_CamPos       : register(c1);
float4 g_SunDir       : register(c2);
// c3: x = hasSpecTex, y = hasNormalTex, z = hasPaletteTex, w = tintSelector
float4 g_Flags        : register(c3);
// c4: x = isNormalDecal, y = hasDetail, z = hasDetailTex
float4 g_DecalMode    : register(c4);
// c5: x = detailIntensity, y = detailTileU, z = detailTileV, w = detailBump
float4 g_DetailParams : register(c5);

struct PS_INPUT {
    float2 uv0       : TEXCOORD0;
    float4 vertColor : COLOR0;
    float3 worldNorm : TEXCOORD1;
    float4 worldTan  : TEXCOORD2;
    float3 worldPos  : TEXCOORD3;
};

float3 UnpackNormalAuto(float4 nTex, float bumpiness)
{
    float2 rawXY = (nTex.a > 0.99f) ? nTex.rg : float2(nTex.a, nTex.g);
    float2 xy = (rawXY * 2.0f - 1.0f) * bumpiness;
    float z = sqrt(saturate(1.0f - dot(xy, xy)));
    return float3(xy.x, xy.y, z);
}

float2 ProceduralDetailNoise(float2 uv)
{
    float2 p1 = floor(uv * 64.0f);
    float2 p2 = floor(uv * 64.0f * 3.17f);
    float n1 = frac(sin(dot(p1, float2(12.9898f, 78.233f))) * 43758.5453f);
    float n2 = frac(sin(dot(p2, float2(39.3468f, 11.135f))) * 24634.6345f);
    float avg = ((n1 * 2.0f - 1.0f) + (n2 * 2.0f - 1.0f)) * 0.5f;
    return float2(avg, avg);
}

float4 main(PS_INPUT input) : COLOR
{
    float4 diffTex = tex2D(texDiffuse, input.uv0);

    float3 baseColor;
    if (g_Flags.z > 0.5f) {
	float palU = (input.vertColor.b * 255.0f + 0.5f) / 64.0f;
	float palV = saturate(g_Flags.w);

        float3 palSample = tex2Dlod(texPalette, float4(palU, palV, 0.0f, 0.0f)).rgb;

        // Отсекаем техническую мадженту (255,0,255) и сине-фиолетовые пустые ячейки палитры Xbox 360
        if (palSample.b > 0.35f && palSample.g < palSample.b * 0.45f) {
            palSample = float3(1.0f, 1.0f, 1.0f);
        }

        if (g_DecalMode.x > 0.5f) {
            float luma = dot(palSample, float3(0.299f, 0.587f, 0.114f));
            palSample = clamp(float3(luma, luma, luma), 0.65f, 1.0f);
            baseColor = diffTex.rgb * palSample;
        } else {
            float3 finalTint = lerp(float3(1.0f, 1.0f, 1.0f), palSample, diffTex.a);
            float ao = lerp(0.55f, 0.95f, input.vertColor.g);
            baseColor = diffTex.rgb * finalTint * ao;
        }
    }

    else if (g_DecalMode.x > 0.5f) {
        float light = lerp(0.72f, 1.0f, input.vertColor.g);
        baseColor = diffTex.rgb * light;
    } else {
        float ao = lerp(0.45f, 0.74f, input.vertColor.g);
        baseColor = diffTex.rgb * ao;
    }

    float2 detailOffset = float2(0.0f, 0.0f);
    if (g_DecalMode.y > 0.5f) {
        float2 tile = (g_DetailParams.yz > 0.001f) ? g_DetailParams.yz : float2(4.0f, 4.0f);
        float2 dAvg;
        if (g_DecalMode.z > 0.5f) {
            float2 dUV1 = input.uv0 * tile;
            float2 dUV2 = dUV1 * 3.17f;
            float2 d1 = tex2D(texDetail, dUV1).rg * 2.0f - 1.0f;
            float2 d2 = tex2D(texDetail, dUV2).rg * 2.0f - 1.0f;
            dAvg = (d1 + d2) * 0.5f;
        } else {
            dAvg = ProceduralDetailNoise(input.uv0 * tile);
        }
        baseColor *= saturate(1.0f - dAvg.x * g_DetailParams.x * 0.09f);
        detailOffset = dAvg * g_DetailParams.w * 0.10f;
    }

    float3 N = normalize(input.worldNorm);
    float3 worldNormal = N;

    if (g_Flags.y > 0.5f || g_DecalMode.y > 0.5f) {
        float bump = (g_Params0.w > 0.001f) ? g_Params0.w : 1.0f;
        if (g_DecalMode.x > 0.5f) bump *= 1.45f;

        float3 tangentNorm = (g_Flags.y > 0.5f)
            ? UnpackNormalAuto(tex2D(texNormal, input.uv0), bump)
            : float3(0.0f, 0.0f, 1.0f);

        tangentNorm.xy += detailOffset;
        tangentNorm = normalize(tangentNorm);

        float3 T = normalize(input.worldTan.xyz - N * dot(input.worldTan.xyz, N));
        float3 B = cross(N, T) * input.worldTan.w;
        worldNormal = normalize(T * tangentNorm.x + B * tangentNorm.y + N * tangentNorm.z);
    }

    float3 L = normalize(g_SunDir.xyz);
    float3 V = normalize(g_CamPos.xyz - input.worldPos);
    float3 H = normalize(L + V);

    float NdotL = saturate(dot(worldNormal, L));
    float reliefLight = lerp(0.68f, 0.92f, NdotL);

    float specMask = (g_Flags.x > 0.5f) ? tex2D(texSpec, input.uv0).g : 0.25f;
    float specPower = max(g_Params0.y, 28.0f);
    float specInt   = (g_Params0.x > 0.001f) ? (g_Params0.x * 0.45f) : 0.16f;
    float spec = pow(saturate(dot(worldNormal, H)), specPower) * specInt * specMask;

    float3 finalRGB = baseColor * reliefLight + float3(spec, spec, spec * 0.96f);

    float outAlpha = diffTex.a;
    if (g_DecalMode.x > 0.5f) {
        outAlpha = saturate(diffTex.a * input.vertColor.b * 1.25f);
        clip(outAlpha - 0.015f);
    }

    // Временная диагностика UV: покажет, в какой зоне текстуры лежат крышка и корпус
    return float4(saturate(finalRGB), outAlpha);
}
