float4x4 gWorldViewProj : register(c0);
float4x4 gWorld         : register(c4);

struct VS_INPUT {
    float4 Position : POSITION0;
    float3 Normal   : NORMAL0;
    float4 Color    : COLOR0;
    float2 TexCoord : TEXCOORD0;
};

struct VS_OUTPUT {
    float4 Position : POSITION0;
    float4 Color    : COLOR0;
    float2 TexCoord : TEXCOORD0;
    float3 WorldNrm : TEXCOORD1;
};

VS_OUTPUT main(VS_INPUT input) {
    VS_OUTPUT output;

    output.Position = mul(input.Position, gWorldViewProj);
    output.Color    = input.Color;
    output.TexCoord = input.TexCoord;
    output.WorldNrm = normalize(mul(input.Normal, (float3x3)gWorld));

    return output;
}
