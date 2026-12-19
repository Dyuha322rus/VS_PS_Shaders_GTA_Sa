// Source: normal_spec_detail_tnt.fxc -> VS_DebugOverlay_BANK_ONLY_MEGASHADER

shader_common.h
#ifdef __spirv__

#define gDirectionalColour vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + 352, 0x10)
#define gLight0PosX vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + 368, 0x10)
#define gWorld(INDEX) select((INDEX) < 256, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (0 + min(INDEX, 255)) * 16, 0x10), 0.0)
#define gWorldViewProj(INDEX) select((INDEX) < 248, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (8 + min(INDEX, 247)) * 16, 0x10), 0.0)

#else

cbuffer VertexShaderConstants : register(b0, space4)
{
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
	[[vk::location(8)]] in float4 iColor0 : COLOR0,
	[[vk::location(1)]] in uint4 iNormal0 : NORMAL0,
	[[vk::location(2)]] in uint4 iTangent0 : TANGENT0,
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
	float4 c249 = asfloat(uint4(0xC0800000, 0xC0A00000, 0xC1100000, 0x0));
	float4 c250 = asfloat(uint4(0x3F000000, 0xC0400000, 0xC1200000, 0xC0000000));
	float4 c251 = asfloat(uint4(0x0, 0x3F800000, 0xBF800000, 0x3DCCCCCD));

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
			r2.xyz = iPosition0.xyz;
			r1.xyzw = iColor0.yzwx;
			r4.xyz = tfetchR11G11B10(iNormal0).xyz;
			r0.xyw = tfetchR11G11B10(iTangent0).xyz;
			r7.w = dot(gDirectionalColour.wzxy, c251.yyyy);
			r3.xyz = r2.zzz * gWorld(2).xyz + gWorld(3).xyz;
		case 1:
			r6.w = dot(gLight0PosX.wxzy, c251.yyyy);
			ps = gWorld(2).x * r0.w;
			r6.x = ps;
			r5.xyzw = r2.zzzz * gWorldViewProj(2).xwzy + gWorldViewProj(3).xwzy;
			r0.z = dot(r4.zxy, r4.zxy);
			ps = gWorld(2).y * r0.w;
			r6.y = ps;
			r2.w = c251.w > r0.z;
			ps = gWorld(2).z * r0.w;
			r6.z = ps;
			r5.xyzw = r2.yyyy * gWorldViewProj(1).xzyw + r5.xzwy;
			r6.xyz = r0.yyy * gWorld(1).xyz + r6.xyz;
		case 2:
			r3.xyz = r2.yyy * gWorld(1).xzy + r3.xzy;
			r3.xyz = r2.xxx * gWorld(0).xyz + r3.xzy;
			r0.xyz = r0.xxx * gWorld(0).zyx + r6.zyx;
			r5.xyzw = r2.xxxx * gWorldViewProj(0).xyzw + r5.xzyw;
			r2.xyz = select(r2.www == 0.0, r4.yxz, c251.xxy);
			r7.xyz = r2.yyy * gWorld(0).xyz;
		case 3:
			r6.xyz = r2.xxx * gWorld(1).xyz;
			r4.xyzw = r7.xzyw + r6.xzyw;
			r2.yzw = r2.zzz * gWorld(2).xyz + r4.xzy;
			r0.w = dot(r2.wyz, r2.wyz);
			r2.x = -abs(r0.x) > c251.x;
			ps = clamp(rsqrt(abs(r0.w)), FLT_MIN, FLT_MAX);
			r0.w = ps;
			r4.xyz = r2.wzy * r0.www;
			p0 = -r4.w > 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 4:
			if (!p0)
			{
				pc = 30;
				continue;
			}
		case 5:
			r0.w = gLight0PosX.x >= c251.z;
			r2.w = abs(r0.x) >= c251.x;
			p0 = r0.w != 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 6:
			if (!p0)
			{
				pc = 9;
				continue;
			}
		case 7:
			r2.x = dot(r1.xwzy, -gDirectionalColour.yxwz);
			r1.y = max(r2.x, r2.x);
			ps = max(r2.x, r2.x);
			r1.x = ps;
		case 8:
			pc = 29;
			continue;
		case 9:
			r0.w = gLight0PosX.x == c250.w;
			p0 = r0.w != 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 10:
			if (!p0)
			{
				pc = 12;
				continue;
			}
		case 11:
			pc = 28;
			continue;
		case 12:
			r0.w = gLight0PosX.x == c250.y;
			p0 = r0.w != 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 13:
			if (!p0)
			{
				pc = 16;
				continue;
			}
		case 14:
			r1.xyw = -abs(r0.xxx) > c251.xxx;
		case 15:
			pc = 28;
			continue;
		case 16:
			r0.w = gLight0PosX.x == c249.x;
			p0 = r0.w != 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 17:
			if (!p0)
			{
				pc = 20;
				continue;
			}
		case 18:
			r1.xyw = r4.yxz * c250.xxx + c250.xxx;
		case 19:
			pc = 28;
			continue;
		case 20:
			r0.w = gLight0PosX.x == c249.y;
			p0 = r0.w != 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 21:
			if (!p0)
			{
				pc = 24;
				continue;
			}
		case 22:
			r2.x = r0.z * c250.x + c250.x;
			r1.xy = r0.yx * c250.xx + c250.xx;
		case 23:
			pc = 27;
			continue;
		case 24:
			r0.x = gLight0PosX.x == c249.z;
			p0 = r0.x != 0.0;
			ps = p0 ? 0.0 : 1.0;
			if (p0)
			{
				ps = -abs(r0.x) > 0.0;
				r2.w = ps;
			}
		case 25:
			if (!p0)
			{
				r0.x = gLight0PosX.x == c250.z;
			}
			if (!p0)
			{
				ps = r0.x == 0.0;
				r2.w = ps;
			}
		case 26:
			r1.xy = -abs(r0.xx) > c251.xx;
		case 27:
			ps = max(r2.x, r2.x);
			r1.w = ps;
		case 28:
			ps = max(r1.w, r1.w);
			r2.x = ps;
		case 29:
			pc = 31;
			continue;
		case 30:
			r1.xy = -abs(r0.xx) > c251.xx;
			ps = -abs(r0.x) > 0.0;
			r2.w = ps;
		case 31:
		case 32:
			oPos.xyzw = max(r5.xyzw, r5.xyzw);
		case 33:
		case 34:
			r2.yz = max(r1.xy, r1.xy);
			oTexCoord0.xyz = max(r3.xyz, r3.xyz);
			oTexCoord1.xyzw = max(r2.xyzw, r2.xyzw);
	oPos.xy += g_HalfPixelOffset * oPos.w;
			break;
		case 35:
			break;
		}
		break;
	}
}