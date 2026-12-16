sampler2D DiffSampler    : register(s0);
sampler2D NormSampler    : register(s1);
sampler2D SpecSampler    : register(s2);
sampler2D PaletteSampler : register(s3);

float4 gShaderParams : register(c0); // x: specIntensity, y: specFalloff, z: specFresnel, w: bumpiness
float4 gTreeFlags    : register(c3); // x: hasSpec, y: hasNorm, z: hasPalette, w: tintSelector

struct PS_INPUT {
    float4 Color    : COLOR0;
    float2 TexCoord : TEXCOORD0;
    float3 WorldNrm : TEXCOORD1;
};

float4 main(PS_INPUT input) : COLOR0 {
    float4 diff = tex2D(DiffSampler, input.TexCoord);

    // Жёсткое отсечение прозрачных пикселей листвы
    clip(diff.a - 0.5f);

    float3 albedo = diff.rgb;

    // Если у дерева есть палитра оттенков (_pal / trees_*_tnt)
    if (gTreeFlags.z > 0.5f) {
        float2 palUV = float2(input.Color.b, gTreeFlags.w);
        float3 palColor = tex2D(PaletteSampler, palUV).rgb;
        albedo *= palColor;
    }
    else {
        // Обычный вершинный оттенок и прелайт
        albedo *= input.Color.rgb;
    }

    // Двустороннее полусферическое освещение кроны (чтобы листва не проваливалась в черноту)
    float3 nrm = normalize(input.WorldNrm);
    float3 sunDir = normalize(float3(0.45f, 0.55f, 0.70f));
    float ndotl = abs(dot(nrm, sunDir));
    float light = 0.55f + 0.45f * ndotl;

    // Если есть карта спекуляра / diffspec — добавляем лёгкий световой акцент на листья
    if (gTreeFlags.x > 0.5f) {
        float specMask = tex2D(SpecSampler, input.TexCoord).r;
        light += specMask * 0.25f * ndotl;
    }

    return float4(albedo * light, diff.a);
}
