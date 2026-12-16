struct PS_INPUT {
    float4 vertColor : COLOR0;
};

float4 main(PS_INPUT input) : COLOR
{
    // Глубокий чёрный цвет изоляции без серой пелены
    float3 cableColor = float3(0.03f, 0.03f, 0.04f);
    return float4(cableColor, 0.88f);
}