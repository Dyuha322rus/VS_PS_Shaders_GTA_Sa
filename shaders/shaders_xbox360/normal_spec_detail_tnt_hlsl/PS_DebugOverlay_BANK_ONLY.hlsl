// Source: normal_spec_detail_tnt.fxc -> PS_DebugOverlay_BANK_ONLY

shader_common.h
#ifdef __spirv__

#define ReflectionSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 4)
#define ReflectionSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 68)
#define ReflectionSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 132)
#define ReflectionSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 196)
#define gDirectionalColour vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 352, 0x10)
#define gDirectionalLight vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 336, 0x10)
#define gEntitySelectColor vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1024, 0x10)
#define gLight0PosX vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 368, 0x10)
#define gLight0PosY vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 384, 0x10)
#define gLight0PosZ vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 400, 0x10)
#define gViewInverse(INDEX) select((INDEX) < 212, vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + (12 + min(INDEX, 211)) * 16, 0x10), 0.0)

#else

cbuffer PixelShaderConstants : register(b1, space4)
{
	float4 gDirectionalColour : packoffset(c22);
	float4 gDirectionalLight : packoffset(c21);
	float4 gEntitySelectColor : packoffset(c64);
	float4 gLight0PosX : packoffset(c23);
	float4 gLight0PosY : packoffset(c24);
	float4 gLight0PosZ : packoffset(c25);
	float4 gViewInverse[4] : packoffset(c12);
#define gViewInverse(INDEX) select((INDEX) < 212, gViewInverse[min(INDEX, 211)], 0.0)
};

cbuffer SharedConstants : register(b2, space4)
{
	uint ReflectionSampler_Texture2DDescriptorIndex : packoffset(c0.y);
	uint ReflectionSampler_Texture3DDescriptorIndex : packoffset(c4.y);
	uint ReflectionSampler_TextureCubeDescriptorIndex : packoffset(c8.y);
	uint ReflectionSampler_SamplerDescriptorIndex : packoffset(c12.y);
	DEFINE_SHARED_CONSTANTS();
};

#endif

#ifndef __spirv__
[shader("pixel")]
#endif
void main(
	in float4 iPos : SV_Position,
	in float4 iTexCoord0 : TEXCOORD0,
	in float4 iTexCoord1 : TEXCOORD1,
	in float4 iTexCoord2 : TEXCOORD2,
	in float4 iTexCoord3 : TEXCOORD3,
	in float4 iTexCoord4 : TEXCOORD4,
	in float4 iTexCoord5 : TEXCOORD5,
	in float4 iTexCoord6 : TEXCOORD6,
	in float4 iTexCoord7 : TEXCOORD7,
	in float4 iTexCoord8 : TEXCOORD8,
	in float4 iTexCoord9 : TEXCOORD9,
	in float4 iTexCoord10 : TEXCOORD10,
	in float4 iTexCoord11 : TEXCOORD11,
	in float4 iTexCoord12 : TEXCOORD12,
	in float4 iTexCoord13 : TEXCOORD13,
	in float4 iTexCoord14 : TEXCOORD14,
	in float4 iTexCoord15 : TEXCOORD15,
	in float4 iColor0 : COLOR0,
	in float4 iColor1 : COLOR1,
#ifdef __spirv__
	in bool iFace : SV_IsFrontFace
#else
	in uint iFace : SV_IsFrontFace
#endif
,
	out float4 oC0 : SV_Target0)
{
	float4 c252 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c253 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c254 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c255 = asfloat(uint4(0x3F800000, 0x451C4000, 0x0, 0x0));

	float4 r0 = iTexCoord0;
	float4 r1 = iTexCoord1;
	float4 r2 = float4((iPos.xy - 0.5) * float2(iFace ? 1.0 : -1.0, 1.0), 0.0, 0.0);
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
	CubeMapData cubeMapData = (CubeMapData)0;

	r0.xyz = r0.xyz + -gViewInverse(3).xyz;
	r3.xyzw = gLight0PosX.wzyx + -gDirectionalColour.wzyx;
	r0.y = dot(r0.zxy, -gViewInverse(2).zxy);
	ps = gLight0PosY.y - gLight0PosY.x;
	r0.x = ps;
	r0.z = r0.y + -gLight0PosY.x;
	ps = clamp(rcp(r0.x), FLT_MIN, FLT_MAX);
	r0.x = ps;
	r0.x = saturate(r0.z * r0.x);
	p0 = gLight0PosY.y >= 0.0;
	ps = p0 ? 0.0 : 1.0;
	r3.xyzw = r0.xxxx * r3.xzwy + gDirectionalColour.wyxz;
	if (p0)
	{
		r0.x = r1.w == c255.x;
	}
	if (p0)
	{
		r1.xyzw = select(r0.xxxx == 0.0, r3.xzyw, r1.wxyz);
	}
	if (!p0)
	{
		r1.xyzw = max(gEntitySelectColor.wxyz, gEntitySelectColor.wxyz);
	}
	r0.xz = max(abs(r2.xy), abs(r2.xy));
	r0.x = tfetch2D(ReflectionSampler_Texture2DDescriptorIndex, ReflectionSampler_SamplerDescriptorIndex, r0.xz, float2(0, 0)).x;
	ps = gLight0PosZ.w + r0.x;
	r0.x = ps;
	r2.xy = gDirectionalLight.yw + -gDirectionalLight.xz;
	ps = clamp(rcp(r0.x), FLT_MIN, FLT_MAX);
	r0.x = ps;
	ps = gLight0PosZ.z * r0.x;
	r0.w = ps;
	r0.z = r0.w + -gDirectionalLight.x;
	ps = clamp(rcp(r2.x), FLT_MIN, FLT_MAX);
	r0.x = ps;
	r0.x = saturate(r0.z * r0.x);
	ps = gLight0PosY.z * r1.x;
	r0.z = ps;
	r0.x = r0.x * r2.y + gDirectionalLight.z;
	r0.x = -r0.x * c255.y + r0.y;
	r0.y = r0.w >= r0.x;
	ps = gLight0PosY.w * r1.x;
	r0.x = ps;
	r1.x = select(r0.y == 0.0, r0.x, r0.z);
	oC0.xyzw = max(r1.yzwx, r1.yzwx);
	[branch] if (g_SpecConstants() & SPEC_CONSTANT_ALPHA_TEST)	{		clip(oC0.w - g_AlphaThreshold);
	}	return;
}