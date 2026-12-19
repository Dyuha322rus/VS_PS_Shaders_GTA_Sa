// Source: normal_spec_detail_tnt.fxc -> PS_DeferredTextured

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
	float4 c251 = asfloat(uint4(0x3FC4EC4F, 0x3F803DBC, 0x0, 0x0));
	float4 c252 = asfloat(uint4(0x0, 0x3B000000, 0x3F7851EC, 0xBF000000));
	float4 c253 = asfloat(uint4(0x3ECCCCCD, 0x3F800000, 0x43000000, 0x41200000));
	float4 c254 = asfloat(uint4(0x40000000, 0x3A83126F, 0xBF09D89E, 0xBF800000));
	float4 c255 = asfloat(uint4(0xC2FE0000, 0xC0000000, 0x3F000000, 0x3EFA0000));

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

	r0.zw = r0.xy * detailSettings.zw;
	r7.xyzw = tfetch2D(DiffuseSampler_Texture2DDescriptorIndex, DiffuseSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
	r9.xy = tfetch2D(BumpSampler_Texture2DDescriptorIndex, BumpSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xy;
	r8.xy = tfetch2D(DetailSampler_Texture2DDescriptorIndex, DetailSampler_SamplerDescriptorIndex, r0.zw, float2(0, 0)).xy;
	r6.xyzw = tfetch2D(SpecSampler_Texture2DDescriptorIndex, SpecSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
	r0.w = r4.x * globalScalars.z + gLightArtificialIntAmbient0.w;
	r0.x = r1.z * c253.z;
	r0.y = wetnessMultiplier.x * c253.w;
	r8.zw = r6.xy * r6.xy;
	ps = max(r6.z, r6.z);
	r5.w = ps;
	r8.z = dot(r8.zw, specMapIntMask.xy) + c252.x;
	r0.xy = saturate(r0.xy + c255.xy);
	ps = specMapIntMask.z * r5.w;
	r8.w = ps;
	ps = r0.x * r0.y;
	oC1.w = ps;
	r0.xyz = r8.xzy + r8.xwy;
	ps = max(r6.w, r6.w);
	r4.z = ps;
	r8.xy = r0.xz + c254.ww;
	ps = c252.y * r4.z;
	r4.z = ps;
	r6.z = max(bumpiness.x, c254.y);
	ps = max(-r8.x, -r8.x);
	r8.yz = r8.xy * detailSettings.yy;
	ps = detailSettings.x * ps;
	r8.x = ps;
	r6.xy = r8.yz * r6.ww + r9.xy;
	r1.w = r8.x * r6.w + c253.y;
	r8.xyzw = r1.wwww * r7.xyzw;
	ps = specularIntensityMult.x * r0.y;
	r0.x = ps;
	r6.xy = r6.xy * c254.xx + c254.ww;
	r0.y = r0.x * r1.w;
	ps = specularFalloffMult.x * r4.z;
	r0.x = ps;
	r6.xyzw = r6.xyyx * r6.zzyx;
	ps = saturate(c253.x + r0.y);
	r0.z = ps;
	r7.xyzw = r0.wyzz * c255.zzzw;
	ps = r6.w + r6.z;
	r4.z = ps;
	ps = sqrt(abs(r7.x));
	oC3.x = ps;
	oC3.y = 0.0;
	oC3.z = 0.0;
	oC3.w = 0.0;
	ps = c253.y - r4.z;
	r1.w = ps;
	r6.z = r8.w * globalScalars.x;
	ps = sqrt(abs(r1.w));
	r1.w = ps;
	r1.xyz = r1.www * r1.zxy;
	r1.xyz = r6.yyy * r3.zyx + r1.xzy;
	r2.xyz = r6.xxx * r2.zyx + r1.xyz;
	r1.x = dot(r2.xzy, r2.xzy);
	r1.z = -r7.y + c253.y;
	ps = clamp(rsqrt(abs(r1.x)), FLT_MIN, FLT_MAX);
	r1.x = ps;
	r1.xyw = r2.xzy * r1.xxx;
	ps = max(-globalScalars2.z, -globalScalars2.z);
	oC1.xyz = r1.ywx * c255.zzz + c255.zzz;
	r1.x = saturate(r1.x * c251.x + c254.z);
	r1.y = r1.x * gDynamicBakesAndWetness.z;
	ps = c253.y + ps;
	r1.x = ps;
	r1.x = r1.y * r1.x;
	r6.y = r1.x * globalScalars.z;
	ps = max(globalScalars.y, globalScalars.y);
	r6.x = r6.y * wetnessMultiplier.x;
	ps = c255.z * ps;
	r6.w = ps;
	oC0.w = r6.z * r4.w;
	r5.xyz = r8.xyz * r5.xyz;
	ps = max(-specularFresnel.x, -specularFresnel.x);
	r1.xy = r7.zw + -r0.yx;
	ps = c252.z + ps;
	r1.w = ps;
	r1.xyw = max(r1.xyw, c252.xxx);
	r4.xyz = r6.wxy * r4.yxx;
	oC3.w = max(c251.y, c251.y);
	ps = sqrt(abs(r4.x));
	oC3.y = ps;
	r4.xyzw = r4.zyyy * r1.zxyw;
	r4.x = r4.x * c252.w + c253.y;
	r4.yz = r4.yz + r0.yx;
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