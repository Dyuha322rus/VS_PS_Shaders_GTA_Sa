float4x4 g_WorldViewProj : register(c0);
float4x4 g_World         : register(c4);
float4   g_CamPos        : register(c8);

struct VS_INPUT {
    float3 pos       : POSITION;
    float3 tangent   : NORMAL;
    float4 vertColor : COLOR0;
    float2 texCoord  : TEXCOORD0;
};

struct VS_OUTPUT {
    float4 pos       : POSITION;
    float4 vertColor : COLOR0;
};

VS_OUTPUT main(VS_INPUT input)
{
    VS_OUTPUT output;

    float3 worldPos = mul(float4(input.pos, 1.0f), g_World).xyz;
    float3 worldTan = normalize(mul(float4(input.tangent, 0.0f), g_World).xyz);

    // Вектор на камеру и перпендикуляр в плоскости экрана (Billboard-разворот провода)
    float3 toCam = g_CamPos.xyz - worldPos;
    float dist = length(toCam);
    float3 viewDir = toCam / max(dist, 0.001f);

    float3 side = cross(viewDir, worldTan);
    float sideLen = length(side);
    side = (sideLen > 0.0001f) ? (side / sideLen) : float3(1.0f, 0.0f, 0.0f);

    // Толщина провода: минимум 2.2 см вблизи + адаптивное расширение на дистанции (как в GTA V)
    float sideSign = (input.texCoord.x >= 0.0f) ? 1.0f : -1.0f;
    float radius = 0.0035f + dist * 0.00022f;

    worldPos += side * (sideSign * radius);

    // Переводим обратно в локальное пространство для умножения на g_WorldViewProj
    // (так как в GTA SA объекты статичны, g_World — матрица переноса/поворота)
    float3 localOffset = side * (sideSign * radius);
    float4 finalLocalPos = float4(input.pos + localOffset, 1.0f);

    output.pos = mul(finalLocalPos, g_WorldViewProj);
    output.vertColor = input.vertColor;
    return output;
}