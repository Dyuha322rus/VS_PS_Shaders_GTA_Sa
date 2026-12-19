// Source: normal_spec_tnt.fxc -> PS_DeferredTextured

shader_common.h
#ifdef __spirv__

#define BumpSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 12)
#define BumpSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 76)
#define BumpSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 140)
#define BumpSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 204)
#define DiffuseSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 0)
#define DiffuseSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 64)
#define DiffuseSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 128)
#define DiffuseSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 192)
#define SpecSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 16)
#define SpecSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 80)
#define SpecSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 144)
#define SpecSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 208)
#define bumpiness vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3536, 0x10)
#define gDynamicBakesAndWetness vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1280, 0x10)
#define gLightArtificialIntAmbient0 vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 624, 0x10)
#define globalScalars vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 256, 0x10)
#define globalScalars2 vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 272, 0x10)
#define specMapIntMask vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3520, 0x10)
#define specularFalloffMult vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3488, 0x10)
#define specularFresnel vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3472, 0x10)
#define specularIntensityMult vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3504, 0x10)
#define wetnessMultiplier vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3552, 0x10)

#else

cbuffer PixelShaderConstants : register(b1, space4)
{
	float4 bumpiness : packoffset(c221);
	float4 gDynamicBakesAndWetness : packoffset(c80);
	float4 gLightArtificialIntAmbient0 : packoffset(c39);
	float4 globalScalars : packoffset(c16);
	float4 globalScalars2 : packoffset(c17);
	float4 specMapIntMask : packoffset(c220);
	float4 specularFalloffMult : packoffset(c218);
	float4 specularFresnel : packoffset(c217);
	float4 specularIntensityMult : packoffset(c219);
	float4 wetnessMultiplier : packoffset(c222);
};

cbuffer SharedConstants : register(b2, space4)
{
	uint BumpSampler_Texture2DDescriptorIndex : packoffset(c0.w);
	uint BumpSampler_Texture3DDescriptorIndex : packoffset(c4.w);
	uint BumpSampler_TextureCubeDescriptorIndex : packoffset(c8.w);
	uint BumpSampler_SamplerDescriptorIndex : packoffset(c12.w);
	uint DiffuseSampler_Texture2DDescriptorIndex : packoffset(c0.x);
	uint DiffuseSampler_Texture3DDescriptorIndex : packoffset(c4.x);
	uint DiffuseSampler_TextureCubeDescriptorIndex : packoffset(c8.x);
	uint DiffuseSampler_SamplerDescriptorIndex : packoffset(c12.x);
	uint SpecSampler_Texture2DDescriptorIndex : packoffset(c1.x);
	uint SpecSampler_Texture3DDescriptorIndex : packoffset(c5.x);
	uint SpecSampler_TextureCubeDescriptorIndex : packoffset(c9.x);
	uint SpecSampler_SamplerDescriptorIndex : packoffset(c13.x);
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
	out float4 oC0 : SV_Target0,
	out float4 oC1 : SV_Target1,
	out float4 oC2 : SV_Target2,
	out float4 oC3 : SV_Target3)
{
	float4 c248 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c249 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c250 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c251 = asfloat(uint4(0x3F803DBC, 0x0, 0x0, 0x0));
	float4 c252 = asfloat(uint4(0xBF800000, 0xC0000000, 0x3F7851EC, 0xBF000000));
	float4 c253 = asfloat(uint4(0x3FC4EC4F, 0x43000000, 0x41200000, 0x3B000000));
	float4 c254 = asfloat(uint4(0x3F000000, 0x3EFA0000, 0x3A83126F, 0xBF09D89E));
	float4 c255 = asfloat(uint4(0xC2FE0000, 0x3ECCCCCD, 0x3F000000, 0x3F800000));

	float4 r0 = iTexCoord0;
	float4 r1 = iTexCoord1;
	float4 r2 = iTexCoord4;
	float4 r3 = iTexCoord5;
	float4 r4 = iColor0;
	float4 r5 = iColor1;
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

	r9.xyzw = tfetch2D(DiffuseSampler_Texture2DDescriptorIndex, DiffuseSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
	r7.yz = tfetch2D(BumpSampler_Texture2DDescriptorIndex, BumpSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xy;
	r10.xyzw = tfetch2D(SpecSampler_Texture2DDescriptorIndex, SpecSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
	r1.w = saturate(wetnessMultiplier.x * c253.z + c252.y);
	r0.x = r4.x * globalScalars.z + gLightArtificialIntAmbient0.w;
	r0.yz = r10.xy * r10.xy;
	ps = max(r10.z, r10.z);
	r5.w = ps;
	r4.z = r10.w * c253.w;
	ps = specMapIntMask.z * r5.w;
	r7.w = ps;
	r7.x = dot(r0.yz, specMapIntMask.xy) + c251.y;
	r0.yzw = r7.yxz + r7.ywz;
	ps = specularFalloffMult.x * r4.z;
	r6.y = ps;
	r7.z = max(bumpiness.x, c254.z);
	ps = c252.x + r0.y;
	r7.x = ps;
	r0.xyz = r0.xzz * c255.zzw;
	ps = c252.x + r0.w;
	r7.y = ps;
	ps = sqrt(abs(r0.x));
	oC3.x = ps;
	oC3.y = 0.0;
	oC3.z = 0.0;
	oC3.w = 0.0;
	r7.xyzw = r7.xyyx * r7.zzyx;
	ps = specularIntensityMult.x * r0.z;
	r6.x = ps;
	r4.z = r7.w + r7.z;
	ps = specularIntensityMult.x * r0.y;
	r6.z = ps;
	r8.z = -specularFresnel.x + c252.z;
	ps = c253.y * r1.z;
	r6.w = ps;
	r0.yz = saturate(r6.wx + c255.xy);
	ps = c255.w - r4.z;
	r0.x = ps;
	oC1.w = r0.y * r1.w;
	r8.xy = r0.zz * c254.xy + -r6.xy;
	r7.z = r9.w * globalScalars.x;
	ps = sqrt(abs(r0.x));
	r0.x = ps;
	r0.xyz = r0.xxx * r1.zxy;
	r0.xyz = r7.yyy * r3.zyx + r0.xzy;
	r1.xyz = r7.xxx * r2.zyx + r0.xyz;
	r0.x = dot(r1.xzy, r1.xzy);
	r0.z = -r6.z + c255.w;
	ps = clamp(rsqrt(abs(r0.x)), FLT_MIN, FLT_MAX);
	r0.x = ps;
	r0.xyw = r1.xzy * r0.xxx;
	ps = max(-globalScalars2.z, -globalScalars2.z);
	oC1.xyz = r0.ywx * c255.zzz + c255.zzz;
	r0.x = saturate(r0.x * c253.x + c254.w);
	r0.y = r0.x * gDynamicBakesAndWetness.z;
	ps = c255.w + ps;
	r0.x = ps;
	r0.x = r0.y * r0.x;
	r7.y = r0.x * globalScalars.z;
	ps = max(globalScalars.y, globalScalars.y);
	r7.x = r7.y * wetnessMultiplier.x;
	ps = c255.z * ps;
	r7.w = ps;
	oC0.w = r7.z * r4.w;
	r5.xyz = r9.xyz * r5.xyz;
	r0.xyw = max(r8.xyz, c251.yyy);
	r4.xyz = r7.wxy * r4.yxx;
	oC3.w = max(c251.x, c251.x);
	ps = sqrt(abs(r4.x));
	oC3.y = ps;
	r4.xyzw = r4.zyyy * r0.zxyw;
	r4.x = r4.x * c252.w + c255.w;
	r4.yz = r4.yz + r6.xy;
	ps = sqrt(abs(r4.y));
	oC2.x = ps;
	oC2.y = 0.0;
	oC2.z = 0.0;
	oC2.w = 1.0;
	oC2.z = r4.w + specularFresnel.x;
	ps = sqrt(abs(r4.z));
	oC2.y = ps;
	oC0.xyz = r5.xyz * r4.xxx;
	[branch] if (g_SpecConstants() & SPEC_CONSTANT_ALPHA_TEST)	{		clip(oC0.w - g_AlphaThreshold);
	}	return;
}