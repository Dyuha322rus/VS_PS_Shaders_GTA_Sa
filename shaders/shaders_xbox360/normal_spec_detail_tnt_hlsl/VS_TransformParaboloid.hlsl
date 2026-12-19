// Source: normal_spec_detail_tnt.fxc -> VS_TransformParaboloid

shader_common.h
#ifdef __spirv__

#define TintPaletteSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 8)
#define TintPaletteSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 72)
#define TintPaletteSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 136)
#define TintPaletteSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 200)
#define gWorld(INDEX) select((INDEX) < 256, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (0 + min(INDEX, 255)) * 16, 0x10), 0.0)
#define gWorldView(INDEX) select((INDEX) < 252, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (4 + min(INDEX, 251)) * 16, 0x10), 0.0)
#define tintPaletteSelector vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + 3456, 0x10)

#else

cbuffer VertexShaderConstants : register(b0, space4)
{
	float4 gWorld[4] : packoffset(c0);
#define gWorld(INDEX) select((INDEX) < 256, gWorld[min(INDEX, 255)], 0.0)
	float4 gWorldView[4] : packoffset(c4);
#define gWorldView(INDEX) select((INDEX) < 252, gWorldView[min(INDEX, 251)], 0.0)
	float4 tintPaletteSelector : packoffset(c216);
};

cbuffer SharedConstants : register(b2, space4)
{
	uint TintPaletteSampler_Texture2DDescriptorIndex : packoffset(c0.z);
	uint TintPaletteSampler_Texture3DDescriptorIndex : packoffset(c4.z);
	uint TintPaletteSampler_TextureCubeDescriptorIndex : packoffset(c8.z);
	uint TintPaletteSampler_SamplerDescriptorIndex : packoffset(c12.z);
	DEFINE_SHARED_CONSTANTS();
};

#endif

#ifndef __spirv__
[shader("vertex")]
#endif
void main(
	[[vk::location(0)]] in float4 iPosition0 : POSITION0,
	[[vk::location(8)]] in float4 iColor0 : COLOR0,
	[[vk::location(4)]] in float4 iTexCoord0 : TEXCOORD0,
	[[vk::location(1)]] in uint4 iNormal0 : NORMAL0,
	out float4 oPos : SV_Position,
	out float4 oTexCoord0 : TEXCOORD0,
	out float4 oTexCoord1 : TEXCOORD1,
	out float4 oTexCoord2 : TEXCOORD2,
	out float4 oTexCoord3 : TEXCOORD3,
	out float4 oTexCoord4 : TEXCOORD4,
	out float4 oTexCoord5 : TEXCOORD5,
	out float4 oTexCoord6 : TEXCOORD6,
	out float4 oTexCoord7 : TEXCOORD7,
	out float4 oTexCoord8 : TEXCOORD8,
	out float4 oTexCoord9 : TEXCOORD9,
	out float4 oTexCoord10 : TEXCOORD10,
	out float4 oTexCoord11 : TEXCOORD11,
	out float4 oTexCoord12 : TEXCOORD12,
	out float4 oTexCoord13 : TEXCOORD13,
	out float4 oTexCoord14 : TEXCOORD14,
	out float4 oTexCoord15 : TEXCOORD15,
	out float4 oColor0 : COLOR0,
	out float4 oColor1 : COLOR1)
{
	float4 c248 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c249 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c250 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c251 = asfloat(uint4(0xB9691195, 0x39691195, 0x40800000, 0x407FEF9E));

	oTexCoord0 = 0.0;
	oTexCoord1 = 0.0;
	oTexCoord2 = 0.0;
	oTexCoord3 = 0.0;
	oTexCoord4 = 0.0;
	oTexCoord5 = 0.0;
	oTexCoord6 = 0.0;
	oTexCoord7 = 0.0;
	oTexCoord8 = 0.0;
	oTexCoord9 = 0.0;
	oTexCoord10 = 0.0;
	oTexCoord11 = 0.0;
	oTexCoord12 = 0.0;
	oTexCoord13 = 0.0;
	oTexCoord14 = 0.0;
	oTexCoord15 = 0.0;
	oColor0 = 0.0;
	oColor1 = 0.0;

	float4 r0 = 0.0;
	float4 r1 = 0.0;
	float4 r2 = 0.0;
	float4 r3 = 0.0;
	float4 r4 = 0.0;
	float4 r5 = 0.0;
	float4 r6 = 0.0;
	float4 r7 = 0.0;
	float4 r8 = 0.0;
	float4 r9 = 0.0;
	float4 r10 = 0.0;
	float4 r11 = 0.0;
	float4 r12 = 0.0;
	float4 r13 = 0.0;
	float4 r14 = 0.0;
	float4 r15 = 0.0;
	float4 r16 = 0.0;
	float4 r17 = 0.0;
	float4 r18 = 0.0;
	float4 r19 = 0.0;
	float4 r20 = 0.0;
	float4 r21 = 0.0;
	float4 r22 = 0.0;
	float4 r23 = 0.0;
	float4 r24 = 0.0;
	float4 r25 = 0.0;
	float4 r26 = 0.0;
	float4 r27 = 0.0;
	float4 r28 = 0.0;
	float4 r29 = 0.0;
	float4 r30 = 0.0;
	float4 r31 = 0.0;
	int a0 = 0;
	int aL = 0;
	bool p0 = false;
	float ps = 0.0;

	r3.xyw = iPosition0.yzx;
	r1.xyzw = iColor0.xyzw;
	r2.xy = tfetchTexcoord(g_SwappedTexcoords, iTexCoord0, 0).xy;
	r4.xyw = tfetchR11G11B10(iNormal0).yzx;
	r0.x = r1.z * c251.z;
	r0.x = min(r0.x, c251.w);
	r0.y = floor(r0.x);
	ps = frac(r0.x);
	r0.x = ps;
	r0.y = r0.y * tintPaletteSelector.y + tintPaletteSelector.x;
	r0.xyzw = tfetch2D(s18_Texture2DDescriptorIndex, s18_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
	r5.xyz = r3.yyy * gWorldView(2).xzy + gWorldView(3).xzy;
	r5.xyz = r3.xxx * gWorldView(1).xzy + r5.xyz;
	r6.xyz = r3.www * gWorldView(0).xyz + r5.xzy;
	r2.z = dot(r6.zxy, r6.zxy);
	r5.xyz = r4.yyy * gWorld(2).xzy;
	ps = sqrt(abs(r2.z));
	r2.z = ps;
	oPos.z = r2.zz * c251.yy + c251.xx;
	oPos.x = 0.0;
	oPos.y = 0.0;
	oPos.w = 1.0;
	r2.z = r6.z + r2.z;
	ps = clamp(rcp(r2.z), FLT_MIN, FLT_MAX);
	r2.z = ps;
	oPos.xy = r6.xy * r2.zz;
	r6.xyz = r3.yyy * gWorld(2).xyz + gWorld(3).xyz;
	r3.xyz = r3.xxx * gWorld(1).xzy + r6.xzy;
	r4.xyz = r4.xxx * gWorld(1).xzy + r5.xyz;
	oTexCoord1.xyz = r4.www * gWorld(0).xyz + r4.xzy;
	oTexCoord2.xyz = r3.www * gWorld(0).xyz + r3.xzy;
	oTexCoord0.xy = max(r2.xy, r2.xy);
	oColor0.xyzw = max(r1.xyzw, r1.xyzw);
	oColor1.xyzw = max(r0.xyzw, r0.xyzw);
	oPos.xy += g_HalfPixelOffset * oPos.w;
	return;
}