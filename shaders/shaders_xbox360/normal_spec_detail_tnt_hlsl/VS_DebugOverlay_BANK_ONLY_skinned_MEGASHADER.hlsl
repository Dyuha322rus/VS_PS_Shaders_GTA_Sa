// Source: normal_spec_detail_tnt.fxc -> VS_DebugOverlay_BANK_ONLY_skinned_MEGASHADER

shader_common.h
#ifdef __spirv__

#define gBoneMtx(INDEX) select((INDEX) < 192, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (64 + min(INDEX, 191)) * 16, 0x10), 0.0)
#define gDirectionalColour vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + 352, 0x10)
#define gLight0PosX vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + 368, 0x10)
#define gWorld(INDEX) select((INDEX) < 256, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (0 + min(INDEX, 255)) * 16, 0x10), 0.0)
#define gWorldViewProj(INDEX) select((INDEX) < 248, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (8 + min(INDEX, 247)) * 16, 0x10), 0.0)

#else

cbuffer VertexShaderConstants : register(b0, space4)
{
	float4 gBoneMtx[144] : packoffset(c64);
#define gBoneMtx(INDEX) select((INDEX) < 192, gBoneMtx[min(INDEX, 191)], 0.0)
	float4 gDirectionalColour : packoffset(c22);
	float4 gLight0PosX : packoffset(c23);
	float4 gWorld[4] : packoffset(c0);
#define gWorld(INDEX) select((INDEX) < 256, gWorld[min(INDEX, 255)], 0.0)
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
	[[vk::location(10)]] in float4 iBlendWeight0 : BLENDWEIGHT0,
	[[vk::location(9)]] in uint4 iBlendIndices0 : BLENDINDICES0,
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
	float4 c249 = asfloat(uint4(0x437F0080, 0xC1100000, 0x40400000, 0xC0800000));
	float4 c250 = asfloat(uint4(0x3F000000, 0xC0000000, 0x3F800000, 0xC0A00000));
	float4 c251 = asfloat(uint4(0x0, 0xBF800000, 0xC0400000, 0xC1200000));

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

	uint pc = 0;
	while (true)
	{
		switch (pc)
		{
		case 0:
			r9.xyz = iPosition0.xyz;
			r9.w = 1.0;
			r5.xyzw = iBlendWeight0.xyzw;
			r2.xyzw = iBlendIndices0.xyzw;
			r4.xyz = tfetchR11G11B10(iNormal0).xyz;
			r3.xyz = tfetchR11G11B10(iTangent0).xyz;
			r1.xyzw = iColor0.zyxw;
		case 1:
			r0.xyzw = r2.zyxw * c249.xxxx;
			r7.xyzw = r0.zywx * c249.zzzz;
			r2.xyzw = -abs(r0.xxxx) > c251.xxxx;
			ps = max(r7.z, r7.z);
			a0 = (int)clamp(floor(r7.z + 0.5), -256.0, 255.0);
			r0.xyzw = r5.wwww * gBoneMtx(0 + a0).xzyw;
			r8.xyzw = r5.wwww * gBoneMtx(1 + a0).xzyw;
			r6.xyzw = r5.wwww * gBoneMtx(2 + a0).xzyw;
			ps = max(r7.w, r7.w);
			a0 = (int)clamp(floor(r7.w + 0.5), -256.0, 255.0);
		case 2:
			r6.xyzw = r5.zzzz * gBoneMtx(2 + a0).xwzy + r6.xwyz;
			r8.xyzw = r5.zzzz * gBoneMtx(1 + a0).xwzy + r8.xwyz;
			r0.xyzw = r5.zzzz * gBoneMtx(0 + a0).xwzy + r0.xwyz;
			r7.w = dot(gDirectionalColour.wzxy, c250.zzzz);
			ps = max(r7.y, r7.y);
			a0 = (int)clamp(floor(r7.y + 0.5), -256.0, 255.0);
			r0.xyzw = r5.yyyy * gBoneMtx(0 + a0).xzyw + r0.xzwy;
			r8.xyzw = r5.yyyy * gBoneMtx(1 + a0).xzyw + r8.xzwy;
		case 3:
			r6.xyzw = r5.yyyy * gBoneMtx(2 + a0).xzyw + r6.xzwy;
			r4.w = dot(gLight0PosX.wxzy, c250.zzzz);
			ps = max(r7.x, r7.x);
			a0 = (int)clamp(floor(r7.x + 0.5), -256.0, 255.0);
			r6.xyzw = r5.xxxx * gBoneMtx(2 + a0).wzyx + r6.wyzx;
			r10.xyzw = r5.xxxx * gBoneMtx(1 + a0).wzyx + r8.wyzx;
			r0.xyzw = r5.xxxx * gBoneMtx(0 + a0).wzyx + r0.wyzx;
			r3.w = dot(r0.ywz, r3.zxy);
		case 4:
			r5.w = dot(r0.ywz, r4.zxy);
			r8.x = dot(r10.ywz, r4.zxy);
			r8.y = dot(r10.ywz, r3.zxy);
			r0.z = dot(r0.ywzx, r9.zxyw);
			r8.z = dot(r10.ywzx, r9.zxyw);
			r3.x = dot(r6.ywz, r3.zxy);
		case 5:
			r5.z = dot(r6.ywzx, r9.zxyw);
			ps = -abs(r0.x) > 0.0;
			r0.x = ps;
			r0.w = dot(r6.ywz, r4.zxy);
			ps = -abs(r0.x) > 0.0;
			r0.y = ps;
			r4.xyz = r5.zzz * gWorld(2).xzy;
			ps = gWorld(2).x * r0.w;
			r5.x = ps;
			r3.xyz = r3.xxx * gWorld(2).xzy;
			ps = gWorld(2).z * r0.w;
			r5.y = ps;
			r6.xyzw = r5.zzzz * gWorldViewProj(2).xwzy + gWorldViewProj(3).xwzy;
			r7.xyz = r8.zzz * gWorld(1).xzy;
			ps = gWorld(2).y * r0.w;
			r5.z = ps;
		case 6:
			r7.xyz = r0.zzz * gWorld(0).xyz + r7.xzy;
			r6.xyzw = r8.zzzz * gWorldViewProj(1).xzyw + r6.xzwy;
			r3.xyz = r8.yyy * gWorld(1).xzy + r3.xyz;
			r5.xyz = r8.xxx * gWorld(1).xzy + r5.xyz;
			r5.xyz = r5.www * gWorld(0).zyx + r5.yzx;
			r3.xyz = r3.www * gWorld(0).zyx + r3.yzx;
		case 7:
			r6.xyzw = r0.zzzz * gWorldViewProj(0).xyzw + r6.xzyw;
			r4.xyzw = r7.xzyw + r4.xyzw;
			ps = -abs(r0.x) > 0.0;
			r0.z = ps;
			r4.xyz = r4.xzy + gWorld(3).xyz;
			p0 = -r4.w > 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 8:
			if (!p0)
			{
				pc = 32;
				continue;
			}
		case 9:
			r0.w = gLight0PosX.x >= c251.y;
			r2.w = abs(r0.x) >= c251.x;
			p0 = r0.w != 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 10:
			if (!p0)
			{
				pc = 13;
				continue;
			}
		case 11:
			r2.x = dot(r1.yzwx, -gDirectionalColour.yxwz);
			r2.z = max(r2.x, r2.x);
			ps = max(r2.x, r2.x);
			r2.y = ps;
		case 12:
			pc = 32;
			continue;
		case 13:
			r0.w = gLight0PosX.x == c250.y;
			p0 = r0.w != 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 14:
			if (!p0)
			{
				pc = 16;
				continue;
			}
		case 15:
			pc = 31;
			continue;
		case 16:
			r0.w = gLight0PosX.x == c251.z;
			p0 = r0.w != 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 17:
			if (!p0)
			{
				pc = 20;
				continue;
			}
		case 18:
			r1.xyz = -abs(r0.xxx) > c251.xxx;
		case 19:
			pc = 31;
			continue;
		case 20:
			r0.w = gLight0PosX.x == c249.w;
			p0 = r0.w != 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 21:
			if (!p0)
			{
				pc = 24;
				continue;
			}
		case 22:
			r1.xyz = r5.xyz * c250.xxx + c250.xxx;
		case 23:
			pc = 31;
			continue;
		case 24:
			r0.w = gLight0PosX.x == c250.w;
			p0 = r0.w != 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 25:
			if (!p0)
			{
				pc = 28;
				continue;
			}
		case 26:
			r0.xyz = r3.xyz * c250.xxx + c250.xxx;
		case 27:
			pc = 30;
			continue;
		case 28:
			r0.w = gLight0PosX.x == c249.y;
			p0 = r0.w != 0.0;
			ps = p0 ? 0.0 : 1.0;
			if (p0)
			{
				ps = -abs(r0.x) > 0.0;
				r2.w = ps;
			}
		case 29:
			if (!p0)
			{
				r0.w = gLight0PosX.x == c251.w;
			}
			if (!p0)
			{
				ps = r0.w == 0.0;
				r2.w = ps;
			}
		case 30:
			r1.xyz = max(r0.xyz, r0.xyz);
		case 31:
			r2.xyz = max(r1.zyx, r1.zyx);
		case 32:
		case 33:
			oPos.xyzw = max(r6.xyzw, r6.xyzw);
		case 34:
		case 35:
			oTexCoord0.xyz = max(r4.xyz, r4.xyz);
			oTexCoord1.xyzw = max(r2.xyzw, r2.xyzw);
	oPos.xy += g_HalfPixelOffset * oPos.w;
			break;
			break;
		}
		break;
	}
}