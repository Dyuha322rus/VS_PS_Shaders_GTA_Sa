// Source: normal_spec_detail_tnt.fxc -> VS_Transform

shader_common.h
#ifdef __spirv__

#define TintPaletteSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 8)
#define TintPaletteSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 72)
#define TintPaletteSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 136)
#define TintPaletteSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 200)
#define gDirectionalAmbientColour vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + 688, 0x10)
#define gViewInverse(INDEX) select((INDEX) < 244, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (12 + min(INDEX, 243)) * 16, 0x10), 0.0)
#define gWorld(INDEX) select((INDEX) < 256, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (0 + min(INDEX, 255)) * 16, 0x10), 0.0)
#define gWorldViewProj(INDEX) select((INDEX) < 248, vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + (8 + min(INDEX, 247)) * 16, 0x10), 0.0)
#define globalScalars2 vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + 272, 0x10)
#define tintPaletteSelector vk::RawBufferLoad<float4>(g_PushConstants.VertexShaderConstants + 3456, 0x10)

#else

cbuffer VertexShaderConstants : register(b0, space4)
{
	float4 gDirectionalAmbientColour : packoffset(c43);
	float4 gViewInverse[4] : packoffset(c12);
#define gViewInverse(INDEX) select((INDEX) < 244, gViewInverse[min(INDEX, 243)], 0.0)
	float4 gWorld[4] : packoffset(c0);
#define gWorld(INDEX) select((INDEX) < 256, gWorld[min(INDEX, 255)], 0.0)
	float4 gWorldViewProj[4] : packoffset(c8);
#define gWorldViewProj(INDEX) select((INDEX) < 248, gWorldViewProj[min(INDEX, 247)], 0.0)
	float4 globalScalars2 : packoffset(c17);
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
	float4 c249 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c250 = asfloat(uint4(0x368637BD, 0x407FEF9E, 0x0, 0x0));
	float4 c251 = asfloat(uint4(0x3F800000, 0x0, 0x3DCCCCCD, 0x40800000));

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

	r3.xyz = iPosition0.xyz;
	r1.xyzw = iColor0.zxyw;
	r6.xy = tfetchTexcoord(g_SwappedTexcoords, iTexCoord0, 0).xy;
	r4.xyz = tfetchR11G11B10(iNormal0).xyz;
	r2.xyzw = tfetchR11G11B10(iTangent0).xyzw;
	r0.xzw = r3.zzz * gWorld(2).xyz + gWorld(3).xyz;
	r0.y = dot(r4.zxy, r4.zxy);
	r0.y = c251.z > r0.y;
	r0.xzw = r3.yyy * gWorld(1).xzy + r0.xwz;
	r5.xyz = r3.xxx * gWorld(0).xyz + r0.xwz;
	r0.xzw = -r5.xyz + gViewInverse(3).xyz;
	p0 = r0.y != 0.0;
	ps = p0 ? 0.0 : 1.0;
	if (p0)
	{
		r4.xyz = max(c251.yyx, c251.yyx);
	}
	r8.xyz = r4.zzz * gWorld(2).zxy;
	ps = c251.w * r1.x;
	r0.y = ps;
	r3.w = min(r0.y, c250.y);
	r0.y = floor(r3.w);
	ps = frac(r3.w);
	r4.z = ps;
	r4.w = r0.y * tintPaletteSelector.y + tintPaletteSelector.x;
	r7.xyzw = tfetch2D(s18_Texture2DDescriptorIndex, s18_SamplerDescriptorIndex, r4.zw, float2(0, 0)).xyzw;
	r9.xyzw = r3.zzzz * gWorldViewProj(2).xyzw + gWorldViewProj(3).xyzw;
	r9.xyzw = r3.yyyy * gWorldViewProj(1).xzyw + r9.xzyw;
	oPos.xyzw = r3.xxxx * gWorldViewProj(0).xyzw + r9.xzyw;
	r3.xyz = r2.zzz * gWorld(2).yxz;
	ps = max(gDirectionalAmbientColour.w, gDirectionalAmbientColour.w);
	r3.xyz = r2.yyy * gWorld(1).yxz + r3.xyz;
	r4.yzw = r4.yyy * gWorld(1).zxy + r8.xyz;
	r0.y = dot(r0.wxz, r0.wxz);
	ps = -c251.x + ps;
	r3.w = ps;
	r4.xyz = r4.xxx * gWorld(0).zyx + r4.ywz;
	r3.xyz = r2.xxx * gWorld(0).yzx + r3.xzy;
	oTexCoord0.xy = max(r6.xy, r6.xy);
	oTexCoord3.xyz = max(r0.xzw, r0.xzw);
	oTexCoord4.xyz = max(r3.zxy, r3.zxy);
	oTexCoord6.xyz = max(r5.xyzz, r5.xyzz);
	oTexCoord6.w = 1.0;
	oColor1.xyzw = max(r7.xyzw, r7.xyzw);
	r0.z = dot(r4.xzy, r4.xzy);
	ps = saturate(c250.x * r0.y);
	r0.x = ps;
	r0.y = -r0.x + c251.x;
	ps = clamp(rsqrt(abs(r0.z)), FLT_MIN, FLT_MAX);
	r0.z = ps;
	oTexCoord1.xyz = r4.zyx * r0.zzz;
	r4.xyz = r4.xyz * r0.zzz;
	ps = saturate(-globalScalars2.z - -r0.x);
	r0.z = ps;
	r2.xyz = r4.yxz * r3.yzx;
	ps = saturate(-globalScalars2.z - -r0.y);
	r0.w = ps;
	r0.xy = r3.ww * r0.zw + c251.xx;
	r1.yz = r0.xy * r1.yz;
	r0.xyz = r4.xzy * r3.xyz + -r2.xyz;
	oTexCoord5.xyz = r0.xyz * r2.www;
	oColor0.xyzw = max(r1.yzxw, r1.yzxw);
	oPos.xy += g_HalfPixelOffset * oPos.w;
	return;
}