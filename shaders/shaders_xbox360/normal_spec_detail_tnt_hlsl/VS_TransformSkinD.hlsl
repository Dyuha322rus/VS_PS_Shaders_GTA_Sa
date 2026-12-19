// Source: normal_spec_detail_tnt.fxc -> VS_TransformSkinD

shader_common.h
#ifdef __spirv__

#define TintPaletteSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 8)
#define TintPaletteSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 72)
#define TintPaletteSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 136)
#define TintPaletteSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 200)
#define gBoneMtx(INDEX) select((INDEX) < 192, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (64 + min(INDEX, 191)) * 16, 0x10), 0.0)
#define gWorld(INDEX) select((INDEX) < 256, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (0 + min(INDEX, 255)) * 16, 0x10), 0.0)
#define gWorldViewProj(INDEX) select((INDEX) < 248, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (8 + min(INDEX, 247)) * 16, 0x10), 0.0)
#define tintPaletteSelector vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + 3456, 0x10)

#else

cbuffer VertexShaderConstants : register(b0, space4)
{
	float4 gBoneMtx[144] : packoffset(c64);
#define gBoneMtx(INDEX) select((INDEX) < 192, gBoneMtx[min(INDEX, 191)], 0.0)
	float4 gWorld[3] : packoffset(c0);
#define gWorld(INDEX) select((INDEX) < 256, gWorld[min(INDEX, 255)], 0.0)
	float4 gWorldViewProj[4] : packoffset(c8);
#define gWorldViewProj(INDEX) select((INDEX) < 248, gWorldViewProj[min(INDEX, 247)], 0.0)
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
	[[vk::location(10)]] in float4 iBlendWeight0 : BLENDWEIGHT0,
	[[vk::location(9)]] in uint4 iBlendIndices0 : BLENDINDICES0,
	[[vk::location(4)]] in float4 iTexCoord0 : TEXCOORD0,
	[[vk::location(1)]] in uint4 iNormal0 : NORMAL0,
	[[vk::location(2)]] in uint4 iTangent0 : TANGENT0,
	[[vk::location(8)]] in float4 iColor0 : COLOR0,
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
	float4 c251 = asfloat(uint4(0x40400000, 0x437F0080, 0x40800000, 0x407FEF9E));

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

	r8.xyz = iPosition0.xyz;
	r8.w = 1.0;
	r9.xyzw = iBlendWeight0.xyzw;
	r3.xyzw = iBlendIndices0.xyzw;
	r5.xy = tfetchTexcoord(g_SwappedTexcoords, iTexCoord0, 0).xy;
	r2.xyz = tfetchR11G11B10(iNormal0).xyz;
	r1.xyzw = tfetchR11G11B10(iTangent0).xyzw;
	r4.xyzw = iColor0.xyzw;
	r0.x = r4.z * c251.z;
	r0.x = min(r0.x, c251.w);
	r0.y = floor(r0.x);
	ps = frac(r0.x);
	r0.x = ps;
	r0.y = r0.y * tintPaletteSelector.y + tintPaletteSelector.x;
	r0.xyzw = tfetch2D(s18_Texture2DDescriptorIndex, s18_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
	r3.xyzw = r3.xyzw * c251.yyyy;
	r10.xyzw = r3.xyzw * c251.xxxx;
	ps = max(r10.w, r10.w);
	a0 = (int)clamp(floor(r10.w + 0.5), -256.0, 255.0);
	r7.xyzw = r9.wwww * gBoneMtx(0 + a0).wxyz;
	r6.xyzw = r9.wwww * gBoneMtx(1 + a0).wxyz;
	r3.xyzw = r9.wwww * gBoneMtx(2 + a0).wxyz;
	ps = max(r10.z, r10.z);
	a0 = (int)clamp(floor(r10.z + 0.5), -256.0, 255.0);
	r3.xyzw = r9.zzzz * gBoneMtx(2 + a0).zwyx + r3.wxzy;
	r6.xyzw = r9.zzzz * gBoneMtx(1 + a0).zwyx + r6.wxzy;
	r7.xyzw = r9.zzzz * gBoneMtx(0 + a0).zwyx + r7.wxzy;
	ps = max(r10.y, r10.y);
	a0 = (int)clamp(floor(r10.y + 0.5), -256.0, 255.0);
	r7.xyzw = r9.yyyy * gBoneMtx(0 + a0).wxzy + r7.ywxz;
	r6.xyzw = r9.yyyy * gBoneMtx(1 + a0).wxzy + r6.ywxz;
	r3.xyzw = r9.yyyy * gBoneMtx(2 + a0).wxzy + r3.ywxz;
	ps = max(r10.x, r10.x);
	a0 = (int)clamp(floor(r10.x + 0.5), -256.0, 255.0);
	r3.xyzw = r9.xxxx * gBoneMtx(2 + a0).zyxw + r3.zwyx;
	r6.xyzw = r9.xxxx * gBoneMtx(1 + a0).wzyx + r6.xzwy;
	r7.xyzw = r9.xxxx * gBoneMtx(0 + a0).wzyx + r7.xzwy;
	r2.w = dot(r7.ywzx, r8.zxyw);
	r5.z = dot(r6.ywzx, r8.zxyw);
	r5.w = dot(r3.xzyw, r8.zxyw);
	r8.xyzw = r5.wwww * gWorldViewProj(2).xyzw + gWorldViewProj(3).xyzw;
	r8.xyzw = r5.zzzz * gWorldViewProj(1).xzyw + r8.xzyw;
	oPos.xyzw = r2.wwww * gWorldViewProj(0).xyzw + r8.xzyw;
	r2.w = dot(r7.ywz, r2.zxy);
	r3.w = dot(r7.ywz, r1.zxy);
	r5.z = dot(r6.ywz, r1.zxy);
	r5.w = dot(r6.ywz, r2.zxy);
	r2.x = dot(r3.xzy, r2.zxy);
	r2.y = dot(r3.xzy, r1.zxy);
	r3.xyz = r2.yyy * gWorld(2).yzx;
	r2.xyz = r2.xxx * gWorld(2).zyx;
	r2.xyz = r5.www * gWorld(1).zyx + r2.xyz;
	r3.xyz = r5.zzz * gWorld(1).yzx + r3.xyz;
	r3.xyz = r3.www * gWorld(0).yxz + r3.xzy;
	r2.xyz = r2.www * gWorld(0).zxy + r2.xzy;
	oTexCoord0.xy = max(r5.xy, r5.xy);
	oTexCoord1.xyz = max(r2.yzx, r2.yzx);
	oTexCoord4.xyz = max(r3.yxz, r3.yxz);
	oColor0.xyzw = max(r4.xyzw, r4.xyzw);
	oColor1.xyzw = max(r0.xyzw, r0.xyzw);
	r0.xyz = r3.zxy * r2.zyx;
	r0.xyz = r3.xzy * r2.xyz + -r0.xzy;
	oTexCoord5.xyz = r0.xyz * r1.www;
	oPos.xy += g_HalfPixelOffset * oPos.w;
	return;
}