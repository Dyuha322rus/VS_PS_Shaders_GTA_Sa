float4x4 g_WorldViewProj : register(c0);
float4x4 g_World         : register(c4);

struct VS_INPUT {
    float4 pos       : POSITION0;
    float3 normal    : NORMAL0;
    float4 vertColor : COLOR0;
    float2 uv0       : TEXCOORD0;
    float2 uv1       : TEXCOORD1;
    float4 tangent   : TANGENT0;
};

struct VS_OUTPUT {
    float4 pos       : POSITION0;
    float2 uv0       : TEXCOORD0;
    float2 uv1       : TEXCOORD1;
    float4 vertColor : COLOR0;
    float3 worldNorm : TEXCOORD2;
    float4 worldTan  : TEXCOORD3;
    float3 worldPos  : TEXCOORD4;
};

VS_OUTPUT main(VS_INPUT input)
{
    VS_OUTPUT output;
    output.pos = mul(input.pos, g_WorldViewProj);
    output.uv0 = input.uv0;
    output.uv1 = input.uv1;
    output.vertColor = input.vertColor;

    output.worldNorm = normalize(mul(input.normal, (float3x3)g_World));
    output.worldTan  = float4(normalize(mul(input.tangent.xyz, (float3x3)g_World)), input.tangent.w);
    output.worldPos  = mul(input.pos, g_World).xyz;
    return output;
}