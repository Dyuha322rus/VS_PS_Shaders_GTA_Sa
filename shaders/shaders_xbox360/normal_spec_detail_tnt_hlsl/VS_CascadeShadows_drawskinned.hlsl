// Source: normal_spec_detail_tnt.fxc -> VS_CascadeShadows_drawskinned

shader_common.h
#ifdef __spirv__

#define gBoneMtx(INDEX) select((INDEX) < 192, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (64 + min(INDEX, 191)) * 16, 0x10), 0.0)
#define gWorldViewProj(INDEX) select((INDEX) < 248, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (8 + min(INDEX, 247)) * 16, 0x10), 0.0)

#else

cbuffer VertexShaderConstants : register(b0, space4)
{
	float4 gBoneMtx[144] : packoffset(c64);
#define gBoneMtx(INDEX) select((INDEX) < 192, gBoneMtx[min(INDEX, 191)], 0.0)
	float4 gWorldViewProj[4] : packoffset(c8);
#define gWorldViewProj(INDEX) select((INDEX) < 248, gWorldViewProj[min(INDEX, 247)], 0.0)
};

cbuffer SharedConstants : register(b2, space4)
{
	DEFINE_SHARED_CONSTANTS();
};

#endif

#ifndef __spirv__
[shader("vertex")]
#endif
void main(
	[[vk::location(0)]] in float4 iPosition0 : POSITION0,
	[[vk::location(4)]] in float4 iTexCoord0 : TEXCOORD0,
	[[vk::location(10)]] in float4 iBlendWeight0 : BLENDWEIGHT0,
	[[vk::location(9)]] in uint4 iBlendIndices0 : BLENDINDICES0,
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
	float4 c251 = asfloat(uint4(0x40400000, 0x437F0080, 0x0, 0x0));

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

	r1.xyz = iPosition0.xyz;
	r1.w = 1.0;
	r0.yz = tfetchTexcoord(g_SwappedTexcoords, iTexCoord0, 0).xy;
	r5.xyzw = iBlendWeight0.xyzw;
	r2.xyzw = iBlendIndices0.xyzw;
	r2.xyzw = r2.xyzw * c251.yyyy;
	r6.xyzw = r2.xyzw * c251.xxxx;
	ps = max(r6.w, r6.w);
	a0 = (int)clamp(floor(r6.w + 0.5), -256.0, 255.0);
	r4.xyzw = r5.wwww * gBoneMtx(0 + a0).xzyw;
	r3.xyzw = r5.wwww * gBoneMtx(1 + a0).xzyw;
	r2.xyzw = r5.wwww * gBoneMtx(2 + a0).xzyw;
	ps = max(r6.z, r6.z);
	a0 = (int)clamp(floor(r6.z + 0.5), -256.0, 255.0);
	r2.xyzw = r5.zzzz * gBoneMtx(2 + a0).xzyw + r2.xyzw;
	r3.xyzw = r5.zzzz * gBoneMtx(1 + a0).xzyw + r3.xyzw;
	r4.xyzw = r5.zzzz * gBoneMtx(0 + a0).xzyw + r4.xyzw;
	ps = max(r6.y, r6.y);
	a0 = (int)clamp(floor(r6.y + 0.5), -256.0, 255.0);
	r4.xyzw = r5.yyyy * gBoneMtx(0 + a0).xzyw + r4.xyzw;
	r3.xyzw = r5.yyyy * gBoneMtx(1 + a0).xzyw + r3.xyzw;
	r2.xyzw = r5.yyyy * gBoneMtx(2 + a0).xzyw + r2.xyzw;
	ps = max(r6.x, r6.x);
	a0 = (int)clamp(floor(r6.x + 0.5), -256.0, 255.0);
	r2.xyzw = r5.xxxx * gBoneMtx(2 + a0).xzyw + r2.xyzw;
	r3.xyzw = r5.xxxx * gBoneMtx(1 + a0).xzyw + r3.xyzw;
	r4.xyzw = r5.xxxx * gBoneMtx(0 + a0).xzyw + r4.xyzw;
	r0.x = dot(r4.yxzw, r1.zxyw);
	r0.w = dot(r3.yxzw, r1.zxyw);
	r1.x = dot(r2.yxzw, r1.zxyw);
	r1.xyzw = r1.xxxx * gWorldViewProj(2).xyzw + gWorldViewProj(3).xyzw;
	r1.xyzw = r0.wwww * gWorldViewProj(1).xzyw + r1.xzyw;
	oPos.xyzw = r0.xxxx * gWorldViewProj(0).xyzw + r1.xzyw;
	oTexCoord0.xy = max(r0.yz, r0.yz);
	oPos.xy += g_HalfPixelOffset * oPos.w;
	return;
}