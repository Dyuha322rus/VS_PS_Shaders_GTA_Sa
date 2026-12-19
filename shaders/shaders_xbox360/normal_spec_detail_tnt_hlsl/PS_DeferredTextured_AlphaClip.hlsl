// Source: normal_spec_detail_tnt.fxc -> PS_DeferredTextured_AlphaClip

shader_common.h
#ifdef __spirv__

#define BumpSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 16)
#define BumpSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 80)
#define BumpSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 144)
#define BumpSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 208)
#define DetailSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 12)
#define DetailSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 76)
#define DetailSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 140)
#define DetailSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 204)
#define DiffuseSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 0)
#define DiffuseSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 64)
#define DiffuseSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 128)
#define DiffuseSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 192)
#define SpecSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 20)
#define SpecSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 84)
#define SpecSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 148)
#define SpecSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 212)
#define bumpiness vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3536, 0x10)
#define detailSettings vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3584, 0x10)
#define gAlphaRefVec0 vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1296, 0x10)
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
	float4 detailSettings : packoffset(c224);
	float4 gAlphaRefVec0 : packoffset(c81);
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
	uint BumpSampler_Texture2DDescriptorIndex : packoffset(c1.x);
	uint BumpSampler_Texture3DDescriptorIndex : packoffset(c5.x);
	uint BumpSampler_TextureCubeDescriptorIndex : packoffset(c9.x);
	uint BumpSampler_SamplerDescriptorIndex : packoffset(c13.x);
	uint DetailSampler_Texture2DDescriptorIndex : packoffset(c0.w);
	uint DetailSampler_Texture3DDescriptorIndex : packoffset(c4.w);
	uint DetailSampler_TextureCubeDescriptorIndex : packoffset(c8.w);
	uint DetailSampler_SamplerDescriptorIndex : packoffset(c12.w);
	uint DiffuseSampler_Texture2DDescriptorIndex : packoffset(c0.x);
	uint DiffuseSampler_Texture3DDescriptorIndex : packoffset(c4.x);
	uint DiffuseSampler_TextureCubeDescriptorIndex : packoffset(c8.x);
	uint DiffuseSampler_SamplerDescriptorIndex : packoffset(c12.x);
	uint SpecSampler_Texture2DDescriptorIndex : packoffset(c1.y);
	uint SpecSampler_Texture3DDescriptorIndex : packoffset(c5.y);
	uint SpecSampler_TextureCubeDescriptorIndex : packoffset(c9.y);
	uint SpecSampler_SamplerDescriptorIndex : packoffset(c13.y);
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
	float4 c251 = asfloat(uint4(0x0, 0xBF000000, 0x0, 0x0));
	float4 c252 = asfloat(uint4(0x3F803DBC, 0x3B000000, 0xC0000000, 0x3F7851EC));
	float4 c253 = asfloat(uint4(0x3FC4EC4F, 0x3F800000, 0x43000000, 0x41200000));
	float4 c254 = asfloat(uint4(0x40000000, 0x3A83126F, 0xBF800000, 0xBF09D89E));
	float4 c255 = asfloat(uint4(0x3F000000, 0x3EFA0000, 0xC2FE0000, 0x3ECCCCCD));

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

	r7.xyzw = tfetch2D(DiffuseSampler_Texture2DDescriptorIndex, DiffuseSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
	ps = globalScalars.x * r7.w;
	r0.z = ps;
	r0.z = gAlphaRefVec0.x >= r0.z;
	p0 = r0.z != 0.0;
	ps = p0 ? 0.0 : 1.0;
	if (p0)
	{
		clip(any(c251.x > c254.z) ? -1 : 1);
	}
	r0.zw = r0.xy * detailSettings.zw;
	r6.xy = tfetch2D(BumpSampler_Texture2DDescriptorIndex, BumpSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xy;
	r9.yz = tfetch2D(DetailSampler_Texture2DDescriptorIndex, DetailSampler_SamplerDescriptorIndex, r0.zw, float2(0, 0)).xy;
	r8.xyzw = tfetch2D(SpecSampler_Texture2DDescriptorIndex, SpecSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
	r0.xy = r8.xy * r8.xy;
	ps = max(r1.z, r1.z);
	r1.w = ps;
	r1.z = saturate(wetnessMultiplier.x * c253.w + c252.z);
	r6.z = r4.x * globalScalars.z + gLightArtificialIntAmbient0.w;
	r9.w = r8.z * specMapIntMask.z;
	r9.x = dot(r0.xy, specMapIntMask.xy) + c251.x;
	r0.xyz = r9.yxz + r9.ywz;
	ps = c253.z * r1.w;
	r6.w = ps;
	r9.yz = r0.xz + c254.zz;
	ps = max(r8.w, r8.w);
	r4.z = ps;
	r9.x = -r9.y * detailSettings.x;
	ps = c252.y * r4.z;
	r4.z = ps;
	r9.yz = r9.yz * detailSettings.yy;
	ps = specularIntensityMult.x * r0.y;
	r5.w = ps;
	r0.w = r9.x * r8.w + c253.y;
	r0.xy = r9.yz * r8.ww + r6.xy;
	r8.xy = r0.xy * c254.xx + c254.zz;
	r6.x = r5.w * r0.w;
	ps = specularFalloffMult.x * r4.z;
	r6.y = ps;
	r8.z = max(bumpiness.x, c254.y);
	ps = max(r6.w, r6.w);
	r5.w = ps;
	r0.xz = r6.zx * c255.xx;
	ps = saturate(c255.z + r5.w);
	r5.w = ps;
	r8.xyzw = r8.xyyx * r8.zyzx;
	ps = saturate(c255.w + r6.x);
	r4.z = ps;
	ps = sqrt(abs(r0.x));
	oC3.x = ps;
	oC3.y = 0.0;
	oC3.z = 0.0;
	oC3.w = 0.0;
	oC1.w = r5.w * r1.z;
	r0.xy = r4.zz * c255.xy + -r6.xy;
	ps = r8.w + r8.y;
	r4.z = ps;
	ps = c253.y - r4.z;
	r4.z = ps;
	r8.y = r0.w * r7.w;
	ps = sqrt(abs(r4.z));
	r4.z = ps;
	r1.xyz = r4.zzz * r1.wxy;
	r1.xyz = r8.zzz * r3.zxy + r1.xyz;
	r1.xyz = r8.xxx * r2.zyx + r1.xzy;
	r4.z = dot(r1.xzy, r1.xzy);
	r0.z = -r0.z + c253.y;
	ps = clamp(rsqrt(abs(r4.z)), FLT_MIN, FLT_MAX);
	r4.z = ps;
	r1.xyz = r1.xzy * r4.zzz;
	ps = max(-globalScalars2.z, -globalScalars2.z);
	oC1.xyz = r1.yzx * c255.xxx + c255.xxx;
	r4.z = saturate(r1.x * c253.x + c254.w);
	r5.w = r4.z * gDynamicBakesAndWetness.z;
	ps = c253.y + ps;
	r4.z = ps;
	r8.x = r5.w * r4.z;
	r1.yz = r8.xy * globalScalars.zx;
	ps = max(globalScalars.y, globalScalars.y);
	r1.x = r1.y * wetnessMultiplier.x;
	ps = c255.x * ps;
	r1.w = ps;
	oC0.w = r1.z * r4.w;
	r2.xyz = r0.www * r7.xyz;
	ps = max(-specularFresnel.x, -specularFresnel.x);
	r5.xyz = r2.xyz * r5.xyz;
	ps = c252.w + ps;
	r0.w = ps;
	r0.xyw = max(r0.xyw, c251.xxx);
	r4.xyz = r1.xyw * r4.xxy;
	oC3.w = max(c252.x, c252.x);
	ps = sqrt(abs(r4.z));
	oC3.y = ps;
	r4.xyzw = r4.yxxx * r0.zxyw;
	r4.x = r4.x * c251.y + c253.y;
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