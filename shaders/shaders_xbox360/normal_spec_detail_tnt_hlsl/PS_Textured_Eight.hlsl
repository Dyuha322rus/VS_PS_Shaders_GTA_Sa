// Source: normal_spec_detail_tnt.fxc -> PS_Textured_Eight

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
#define ReflectionSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 4)
#define ReflectionSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 68)
#define ReflectionSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 132)
#define ReflectionSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 196)
#define SpecSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 20)
#define SpecSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 84)
#define SpecSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 148)
#define SpecSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 212)
#define bumpiness vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3536, 0x10)
#define detailSettings vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3584, 0x10)
#define gCSMShaderVars_shared(INDEX) select((INDEX) < 174, vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + (50 + min(INDEX, 173)) * 16, 0x10), 0.0)
#define gCSMShadowTextureSamp_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 60)
#define gCSMShadowTextureSamp_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 124)
#define gCSMShadowTextureSamp_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 188)
#define gCSMShadowTextureSamp_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 252)
#define gDirectionalAmbientColour vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 688, 0x10)
#define gDirectionalColour vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 352, 0x10)
#define gDirectionalLight vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 336, 0x10)
#define gInvColorExpBias vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 992, 0x10)
#define gLight0CapsuleExtent vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 576, 0x10)
#define gLight0ColB vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 544, 0x10)
#define gLight0ColG vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 528, 0x10)
#define gLight0ColR vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 512, 0x10)
#define gLight0ConeOffset vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 496, 0x10)
#define gLight0ConeScale vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 480, 0x10)
#define gLight0DirX vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 416, 0x10)
#define gLight0DirY vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 432, 0x10)
#define gLight0DirZ vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 448, 0x10)
#define gLight0FalloffExponent vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 560, 0x10)
#define gLight0InvDistSqr vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 464, 0x10)
#define gLight0PosX vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 368, 0x10)
#define gLight0PosY vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 384, 0x10)
#define gLight0PosZ vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 400, 0x10)
#define gLight1CapsuleExtent vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1232, 0x10)
#define gLight1ColB vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1200, 0x10)
#define gLight1ColG vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1184, 0x10)
#define gLight1ColR vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1168, 0x10)
#define gLight1ConeOffset vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1152, 0x10)
#define gLight1ConeScale vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1136, 0x10)
#define gLight1DirX vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1072, 0x10)
#define gLight1DirY vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1088, 0x10)
#define gLight1DirZ vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1104, 0x10)
#define gLight1FalloffExponent vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1216, 0x10)
#define gLight1InvDistSqr vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1120, 0x10)
#define gLight1PosX vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1024, 0x10)
#define gLight1PosY vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1040, 0x10)
#define gLight1PosZ vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 1056, 0x10)
#define gLightArtificialExtAmbient0 vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 656, 0x10)
#define gLightArtificialExtAmbient1 vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 672, 0x10)
#define gLightArtificialIntAmbient0 vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 624, 0x10)
#define gLightArtificialIntAmbient1 vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 640, 0x10)
#define gLightNaturalAmbient0 vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 592, 0x10)
#define gLightNaturalAmbient1 vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 608, 0x10)
#define gViewInverse(INDEX) select((INDEX) < 212, vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + (12 + min(INDEX, 211)) * 16, 0x10), 0.0)
#define globalFogColor vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 752, 0x10)
#define globalFogColorE vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 768, 0x10)
#define globalFogColorN vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 784, 0x10)
#define globalFogParams(INDEX) select((INDEX) < 180, vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + (44 + min(INDEX, 179)) * 16, 0x10), 0.0)
#define globalScalars vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 256, 0x10)
#define globalScalars2 vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 272, 0x10)
#define globalScalars3 vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 288, 0x10)
#define specMapIntMask vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3520, 0x10)
#define specularFalloffMult vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3488, 0x10)
#define specularFresnel vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3472, 0x10)
#define specularIntensityMult vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3504, 0x10)

#else

cbuffer PixelShaderConstants : register(b1, space4)
{
	float4 bumpiness : packoffset(c221);
	float4 detailSettings : packoffset(c224);
	float4 gCSMShaderVars_shared[12] : packoffset(c50);
#define gCSMShaderVars_shared(INDEX) select((INDEX) < 174, gCSMShaderVars_shared[min(INDEX, 173)], 0.0)
	float4 gDirectionalAmbientColour : packoffset(c43);
	float4 gDirectionalColour : packoffset(c22);
	float4 gDirectionalLight : packoffset(c21);
	float4 gInvColorExpBias : packoffset(c62);
	float4 gLight0CapsuleExtent : packoffset(c36);
	float4 gLight0ColB : packoffset(c34);
	float4 gLight0ColG : packoffset(c33);
	float4 gLight0ColR : packoffset(c32);
	float4 gLight0ConeOffset : packoffset(c31);
	float4 gLight0ConeScale : packoffset(c30);
	float4 gLight0DirX : packoffset(c26);
	float4 gLight0DirY : packoffset(c27);
	float4 gLight0DirZ : packoffset(c28);
	float4 gLight0FalloffExponent : packoffset(c35);
	float4 gLight0InvDistSqr : packoffset(c29);
	float4 gLight0PosX : packoffset(c23);
	float4 gLight0PosY : packoffset(c24);
	float4 gLight0PosZ : packoffset(c25);
	float4 gLight1CapsuleExtent : packoffset(c77);
	float4 gLight1ColB : packoffset(c75);
	float4 gLight1ColG : packoffset(c74);
	float4 gLight1ColR : packoffset(c73);
	float4 gLight1ConeOffset : packoffset(c72);
	float4 gLight1ConeScale : packoffset(c71);
	float4 gLight1DirX : packoffset(c67);
	float4 gLight1DirY : packoffset(c68);
	float4 gLight1DirZ : packoffset(c69);
	float4 gLight1FalloffExponent : packoffset(c76);
	float4 gLight1InvDistSqr : packoffset(c70);
	float4 gLight1PosX : packoffset(c64);
	float4 gLight1PosY : packoffset(c65);
	float4 gLight1PosZ : packoffset(c66);
	float4 gLightArtificialExtAmbient0 : packoffset(c41);
	float4 gLightArtificialExtAmbient1 : packoffset(c42);
	float4 gLightArtificialIntAmbient0 : packoffset(c39);
	float4 gLightArtificialIntAmbient1 : packoffset(c40);
	float4 gLightNaturalAmbient0 : packoffset(c37);
	float4 gLightNaturalAmbient1 : packoffset(c38);
	float4 gViewInverse[4] : packoffset(c12);
#define gViewInverse(INDEX) select((INDEX) < 212, gViewInverse[min(INDEX, 211)], 0.0)
	float4 globalFogColor : packoffset(c47);
	float4 globalFogColorE : packoffset(c48);
	float4 globalFogColorN : packoffset(c49);
	float4 globalFogParams[3] : packoffset(c44);
#define globalFogParams(INDEX) select((INDEX) < 180, globalFogParams[min(INDEX, 179)], 0.0)
	float4 globalScalars : packoffset(c16);
	float4 globalScalars2 : packoffset(c17);
	float4 globalScalars3 : packoffset(c18);
	float4 specMapIntMask : packoffset(c220);
	float4 specularFalloffMult : packoffset(c218);
	float4 specularFresnel : packoffset(c217);
	float4 specularIntensityMult : packoffset(c219);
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
	uint ReflectionSampler_Texture2DDescriptorIndex : packoffset(c0.y);
	uint ReflectionSampler_Texture3DDescriptorIndex : packoffset(c4.y);
	uint ReflectionSampler_TextureCubeDescriptorIndex : packoffset(c8.y);
	uint ReflectionSampler_SamplerDescriptorIndex : packoffset(c12.y);
	uint SpecSampler_Texture2DDescriptorIndex : packoffset(c1.y);
	uint SpecSampler_Texture3DDescriptorIndex : packoffset(c5.y);
	uint SpecSampler_TextureCubeDescriptorIndex : packoffset(c9.y);
	uint SpecSampler_SamplerDescriptorIndex : packoffset(c13.y);
	uint gCSMShadowTextureSamp_Texture2DDescriptorIndex : packoffset(c3.w);
	uint gCSMShadowTextureSamp_Texture3DDescriptorIndex : packoffset(c7.w);
	uint gCSMShadowTextureSamp_TextureCubeDescriptorIndex : packoffset(c11.w);
	uint gCSMShadowTextureSamp_SamplerDescriptorIndex : packoffset(c15.w);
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
	float4 c244 = asfloat(uint4(0x41700000, 0x3F600000, 0x358637BD, 0x3F200000));
	float4 c245 = asfloat(uint4(0x42000000, 0x3EC00000, 0x322BCC77, 0x3EFF6666));
	float4 c246 = asfloat(uint4(0x40000000, 0x43FA0000, 0x3EFECCCD, 0xBF800000));
	float4 c247 = asfloat(uint4(0xC0C9999A, 0x3DE38E39, 0x3EA2F984, 0x45200000));
	float4 c248 = asfloat(uint4(0x40400000, 0x440B8000, 0x3C23D70A, 0x3A83126F));
	float4 c249 = asfloat(uint4(0x439FC000, 0xBF000000, 0x38D1B717, 0x3E800000));
	float4 c250 = asfloat(uint4(0x3E000000, 0x3F800000, 0x3A2EC33E, 0x3AE8CF59));
	float4 c251 = asfloat(uint4(0x3FB8AA3B, 0x40800000, 0x3E800000, 0x44200000));
	float4 c252 = asfloat(uint4(0x0, 0x3F800000, 0x41000000, 0x44200000));
	float4 c253 = asfloat(uint4(0x3F400000, 0x3E800000, 0x3F000000, 0x43A00000));
	float4 c254 = asfloat(uint4(0xBE800000, 0x3E800000, 0x3F000000, 0x3FB8AA3B));
	float4 c255 = asfloat(uint4(0x3A03126F, 0x0, 0x0, 0x0));

	float4 r0 = iTexCoord0;
	float4 r1 = iTexCoord1;
	float4 r2 = iTexCoord3;
	float4 r3 = iTexCoord4;
	float4 r4 = iTexCoord5;
	float4 r5 = iTexCoord6;
	float4 r6 = iColor0;
	float4 r7 = iColor1;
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

	uint pc = 0;
	while (true)
	{
		switch (pc)
		{
		case 0:
			r0.zw = r0.yx * detailSettings.wz;
			r8.xyzw = tfetch2D(DiffuseSampler_Texture2DDescriptorIndex, DiffuseSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
			r2.xz = tfetch2D(BumpSampler_Texture2DDescriptorIndex, BumpSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xy;
			r9.xy = tfetch2D(DetailSampler_Texture2DDescriptorIndex, DetailSampler_SamplerDescriptorIndex, r0.wz, float2(0, 0)).xy;
			r0.xyzw = tfetch2D(SpecSampler_Texture2DDescriptorIndex, SpecSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
			r2.yw = r0.yx * r0.yx;
		case 1:
			r9.zw = r2.yw * specMapIntMask.yx;
			r9.xyz = r9.yxw + r9.yxz;
			r2.yw = r9.xy + c246.ww;
			r6.z = r0.z * specMapIntMask.z + r9.z;
			r9.x = -r2.w * detailSettings.x;
			r9.yz = r2.yw * detailSettings.yy;
		case 2:
			r2.y = r9.x * r0.w + c252.y;
			r2.xz = r9.zy * r0.ww + r2.xz;
			r2.xz = r2.zx * c246.xx + c246.ww;
			r10.xyzw = r2.yyyy * r8.xyzw;
			r11.w = r10.w * r6.w;
			r2.w = max(bumpiness.x, c248.w);
		case 3:
			r0.yz = r6.xy * globalScalars.zy;
			r9.xyzw = max(c252.yzyx, c252.yzyx);
			r8.xyzw = r2.xzzx * r2.xzww;
			r6.x = r8.y + r8.x;
			ps = max(specularFresnel.x, specularFresnel.x);
			r3.w = ps;
			r6.x = -r6.x + c252.y;
			ps = max(globalScalars2.z, globalScalars2.z);
			r0.x = ps;
			r2.xzw = r10.xyz * r7.xyz;
			ps = sqrt(abs(r6.x));
			r6.x = ps;
		case 4:
			r7.xyz = r6.xxx * r1.xyz;
			ps = max(r0.w, r0.w);
			r6.y = ps;
			r7.xyz = r8.www * r4.zxy + r7.zxy;
			r7.xyz = r8.zzz * r3.zxy + r7.xyz;
			r6.x = dot(r7.xyz, r7.xyz);
			ps = specularIntensityMult.x * r6.z;
			r7.w = ps;
			r11.xyz = r2.xzw * r2.xzw;
			ps = clamp(rsqrt(abs(r6.x)), FLT_MIN, FLT_MAX);
			r2.x = ps;
			r1.xyzw = r7.yzxw * r2.xxxy;
			ps = specularFalloffMult.x * r6.y;
			r6.y = ps;
		case 5:
			r1.w = saturate(max(r1.w, r1.w));
			r6.xzw = max(r5.xyz, r5.xyz);
			r6.w = max(r6.w, r6.w);
			r7.w = max(r6.z, r6.z);
			r7.y = max(r6.x, r6.x);
			r6.x = r6.y + -c246.y;
		case 6:
			r7.x = max(r6.x, c252.x);
			r6.z = max(r7.y, r7.y);
			r6.x = max(r7.w, r7.w);
			r2.xyz = -r6.wxz + gViewInverse(3).zyx;
			r6.x = dot(r2.xzy, r2.xzy);
			r7.z = -r7.x + r6.y;
			ps = clamp(rsqrt(abs(r6.x)), FLT_MIN, FLT_MAX);
			r6.x = ps;
		case 7:
			r6.y = dot(r7.zx, c248.xy) + c252.x;
			r4.xyz = r2.zyx * r6.xxx;
			r2.xyz = r4.zyx + -gDirectionalLight.zyx;
			r6.x = dot(r2.xzy, r2.xzy);
			r5.xy = r0.yz * r0.yz;
			ps = clamp(rsqrt(abs(r6.x)), FLT_MIN, FLT_MAX);
			r6.x = ps;
			r3.xyz = r2.zyx * r6.xxx;
		case 8:
			r2.zw = max(c252.xy, c252.xy);
			p0 = abs(r9.x) > 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 9:
			if (!p0)
			{
				pc = 32;
				continue;
			}
		case 10:
			r7.x = saturate(r6.w * gCSMShaderVars_shared(3).x + gCSMShaderVars_shared(3).y);
			r0.yzw = r6.www * gCSMShaderVars_shared(2).zyx;
			ps = max(r7.y, r7.y);
			r6.z = ps;
			r2.xyz = r7.www * gCSMShaderVars_shared(1).zyx + r0.yzw;
			ps = max(r7.w, r7.w);
			r6.x = ps;
			r0.yzw = -r6.xwz + gViewInverse(3).yzx;
			ps = sqrt(r7.x);
			r6.x = ps;
			r10.xyw = r6.zzz * gCSMShaderVars_shared(0).yxz + r2.yzx;
		case 11:
			r6.z = dot(r0.zwy, gViewInverse(2).zxy);
			r10.z = -r6.z * c255.x + r10.w;
			r6.z = saturate(r6.z * gCSMShaderVars_shared(0).w + gCSMShaderVars_shared(1).w);
			r6.z = -r6.z + c252.y;
			ps = gCSMShaderVars_shared(3).z * r6.x;
			r7.z = ps;
			r2.xyz = r10.yxz * gCSMShaderVars_shared(7).xyz + gCSMShaderVars_shared(11).xyz;
			r12.xyz = r10.yxz * gCSMShaderVars_shared(6).xyz + gCSMShaderVars_shared(10).xyz;
		case 12:
			r8.xyz = r10.yxz * gCSMShaderVars_shared(5).xyz + gCSMShaderVars_shared(9).xyz;
			r0.yzw = r10.yxz * gCSMShaderVars_shared(4).xyz + gCSMShaderVars_shared(8).xyz;
			r10.y = max(abs(r8.x), abs(r8.y));
			ps = max(abs(r0.y), abs(r0.z));
			r10.x = ps;
			r6.x = max(abs(r2.x), abs(r2.y));
			ps = max(abs(r12.x), abs(r12.y));
			r10.z = ps;
			r6.x = saturate(r6.x * c244.x + c247.x);
			r7.x = r6.z * r6.x;
			p0 = -abs(r9.w) >= 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 13:
			if (!p0)
			{
				pc = 21;
				continue;
			}
		case 14:
			r10.xyz = c245.www > r10.xyz;
			r6.x = select(r10.z > 0.0, c244.w, c244.y);
			r2.xyz = select(r10.zzz > 0.0, r12.xyz, r2.xyz);
			r2.xyz = select(r10.yyy > 0.0, r8.xyz, r2.xyz);
			r6.x = select(r10.y > 0.0, c245.y, r6.x);
			r6.x = select(r10.x > 0.0, c250.x, r6.x);
		case 15:
			r0.yzw = select(r10.xxx > 0.0, r0.yzw, r2.xyz);
			r2.yw = r0.yy * c252.yw + c253.zw;
			r2.x = r0.z * c254.y + r6.x;
			ps = c247.w * r2.x;
			r2.z = ps;
			r8.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.yx, float2(-1, -1)).x;
			r8.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.yx, float2(1, -1)).x;
		case 16:
			r8.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.yx, float2(1, 1)).x;
			r8.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.yx, float2(-1, 1)).x;
			r10.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.yx, float2(0, -1)).x;
			r10.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.yx, float2(1, 0)).x;
			r10.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.yx, float2(0, 1)).x;
			r10.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.yx, float2(-1, 0)).x;
		case 17:
			r6.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.yx, float2(0, 0)).x;
			r10.xyzw = -r10.xyzw + c252.yyyy;
			r8.xyzw = -r8.xyzw + c252.yyyy;
			ps = c252.y - r6.x;
			r6.x = ps;
			r6.x = r6.x >= r0.w;
			r8.xyzw = r8.xyzw >= r0.wwww;
			r10.xyzw = r10.xyzw >= r0.wwww;
		case 18:
			r2.yz = frac(r2.zw);
			r2.xw = -r2.zy + c252.yy;
			r0.y = dot(r2.zxwy, r10.ywxz);
			r8.xyzw = r2.xxzz * r8.xwzy;
			r6.z = dot(r8.wyxz, r2.wywy);
			r6.z = r0.y + r6.z;
		case 19:
			r6.x = r6.z + r6.x;
			r6.x = r6.x * c254.y + r7.x;
			ps = saturate(r6.x * r6.x);
			r6.x = ps;
			r6.x = r7.z * -r6.x + r6.x;
		case 20:
			pc = 30;
			continue;
		case 21:
			r10.xyz = c246.zzz > r10.xyz;
			r6.x = select(r10.z > 0.0, c244.w, c244.y);
			r2.xyz = select(r10.zzz > 0.0, r12.xyz, r2.xyz);
			r2.xyz = select(r10.yyy > 0.0, r8.xyz, r2.xyz);
			r6.x = select(r10.y > 0.0, c245.y, r6.x);
			r6.x = select(r10.x > 0.0, c250.x, r6.x);
		case 22:
			r0.yzw = select(r10.xxx > 0.0, r0.yzw, r2.xyz);
			r10.xy = r0.zy * c251.zw;
			r6.z = r10.x + r6.x;
			ps = c254.z + r0.y;
			r6.x = ps;
			r8.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(0.5, -1.5)).x;
			r8.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(1.5, -0.5)).x;
			r8.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(1.5, 0.5)).x;
		case 23:
			r8.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(-0.5, -1.5)).x;
			r12.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(0.5, 1.5)).x;
			r12.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(-0.5, 1.5)).x;
			r12.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(-1.5, 0.5)).x;
			r12.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(-1.5, -0.5)).x;
			r2.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(-1.5, -1.5)).x;
		case 24:
			r2.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(1.5, -1.5)).x;
			r2.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(1.5, 1.5)).x;
			r2.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(-1.5, 1.5)).x;
			r13.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(-0.5, -0.5)).x;
			r13.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(0.5, -0.5)).x;
			r13.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(-0.5, 0.5)).x;
		case 25:
			r13.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(0.5, 0.5)).x;
			r2.xyzw = -r2.xyzw + c252.yyyy;
			r12.xyzw = -r12.xyzw + c252.yyyy;
			r8.xyzw = -r8.wxyz + c252.yyyy;
			r8.xyzw = r8.xyzw >= r0.wwww;
			r12.xyzw = r12.xyzw >= r0.wwww;
		case 26:
			r2.xyzw = r2.xyzw >= r0.wwww;
			r13.xyzw = -r13.xyzw + c252.yyyy;
			ps = c247.w * r6.z;
			r10.z = ps;
			r13.xyzw = r13.xyzw >= r0.wwww;
			r6.x = dot(r13.wzxy, c252.yyyy);
			r0.yz = r10.yz + c249.xy;
			r10.yw = frac(r0.yz);
		case 27:
			r10.xz = -r10.wy + c252.yy;
			r2.xyzw = r10.wyzx * r2.wzxy;
			r2.xyzw = r2.xzwy * r10.zxyw;
			r6.z = dot(r10.zz, r12.zw) + r2.x;
			r0.y = dot(r10.ww, r12.xy) + r2.w;
			r0.w = dot(r10.xx, r8.xy) + r2.y;
		case 28:
			r0.z = dot(r10.yy, r8.zw) + r2.z;
			r0.z = r0.w + r0.z;
			r0.y = r0.z + r0.y;
			r6.z = r0.y + r6.z;
			r6.x = r6.z + r6.x;
			r6.x = r6.x * c247.y + r7.x;
		case 29:
			ps = saturate(r6.x * r6.x);
			r6.x = ps;
			r6.x = r7.z * -r6.x + r6.x;
		case 30:
			r2.w = r9.x * r6.x;
			r2.xyz = max(gDirectionalColour.zyx, gDirectionalColour.zyx);
		case 31:
			pc = 33;
			continue;
		case 32:
			r2.xy = -abs(r6.xx) > c252.xx;
		case 33:
			r0.y = saturate(dot(r1.zxy, -gDirectionalLight.zxy));
			r7.x = saturate(dot(r4.zxy, r1.zxy));
			ps = -abs(r6.x) > 0.0;
			r8.y = ps;
			r6.x = dot(r3.zxy, r1.zxy);
			ps = c245.z + r6.y;
			r10.x = ps;
			r7.z = saturate(dot(r3.zxy, -gDirectionalLight.zxy));
			ps = saturate(c245.z + r6.x);
			r6.x = ps;
			r10.yz = -r7.xz + c252.yy;
			ps = clamp(log2(r6.x), FLT_MIN, FLT_MAX);
			r10.w = ps;
			r3.xyz = r10.xyz * r10.wyz;
			ps = c246.x + r6.y;
			r7.z = ps;
		case 34:
			r0.zw = r3.yz * r10.yz;
			ps = exp2(r3.x);
			r6.z = ps;
			r0.zw = r0.zw * r10.yz;
			ps = c252.y - r3.w;
			r7.x = ps;
			r0.zw = r0.zw * r10.yz;
			ps = c250.x * r6.z;
			r6.x = ps;
			r8.zw = r0.wz * r3.ww + r7.xx;
			r6.x = r6.x * r8.z;
			ps = max(r2.w, r2.w);
			r8.x = r6.x * r7.z;
			ps = r2.x * ps;
			r3.x = ps;
		case 35:
			r6.xz = r8.xw * r1.ww;
			ps = max(r2.w, r2.w);
			r0.z = -r6.z + c252.y;
			ps = r2.y * ps;
			r3.y = ps;
			r0.w = r0.y * r0.z;
			ps = max(r2.w, r2.w);
			r8.xzw = r0.www * r11.xyz;
			ps = r2.z * ps;
			r3.z = ps;
			r2.xyz = r6.xxx * r0.yyy + r8.xzw;
			r12.xyz = r3.xyz * r2.zyx;
			p0 = r9.y > 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 36:
			if (!p0)
			{
				pc = 59;
				continue;
			}
		case 37:
			p0 = -abs(r9.z) >= 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 38:
			if (!p0)
			{
				pc = 41;
				continue;
			}
		case 39:
			r10.x = -r7.y + gLight0PosX.y;
			ps = gLight0PosX.x - r7.y;
			r2.x = ps;
			r3.x = -r7.y + gLight0PosX.w;
			ps = gLight0PosX.z - r7.y;
			r8.x = ps;
			r10.y = -r7.w + gLight0PosY.y;
			ps = gLight0PosY.x - r7.w;
			r2.y = ps;
			r3.y = -r7.w + gLight0PosY.w;
			ps = gLight0PosY.z - r7.w;
			r8.y = ps;
			r10.z = -r6.w + gLight0PosZ.y;
			ps = gLight0PosZ.x - r6.w;
			r2.z = ps;
			r3.z = -r6.w + gLight0PosZ.w;
			ps = gLight0PosZ.z - r6.w;
			r8.z = ps;
		case 40:
			pc = 45;
			continue;
		case 41:
			r2.xyzw = max(gLight0CapsuleExtent.xyzw, c244.zzzz);
			r10.xyzw = r7.yyyy + -gLight0PosX.wxyz;
			ps = clamp(rcp(r2.x), FLT_MIN, FLT_MAX);
			r2.x = ps;
			r13.xyzw = r7.wwww + -gLight0PosY.wxyz;
			ps = clamp(rcp(r2.y), FLT_MIN, FLT_MAX);
			r2.y = ps;
			r8.xyzw = r6.wwww + -gLight0PosZ.wxyz;
			ps = clamp(rcp(r2.z), FLT_MIN, FLT_MAX);
			r2.z = ps;
			r8.xyzw = r8.yzwx * gLight0DirZ.xyzw;
			ps = clamp(rcp(r2.w), FLT_MIN, FLT_MAX);
			r2.w = ps;
			r8.xyzw = r13.xwyz * gLight0DirY.wzxy + r8.wzxy;
		case 42:
			r8.xyzw = r10.yxzw * gLight0DirX.xwyz + r8.zxwy;
			r2.xyzw = saturate(r8.xzwy * r2.xyzw);
			r8.xyzw = r2.xyzw * gLight0CapsuleExtent.xyzw;
			r13.xyzw = r8.xyzw * gLight0DirZ.xyzw + gLight0PosZ.xyzw;
			r2.xyzw = r8.zxyw * gLight0DirY.zxyw + gLight0PosY.zxyw;
			r8.xyzw = r8.zxyw * gLight0DirX.zxyw + gLight0PosX.zxyw;
		case 43:
			r8.x = r8.x + -r7.y;
			ps = max(r8.w, r8.w);
			r10.x = r8.z + -r7.y;
			ps = -r7.y + ps;
			r3.x = ps;
			r3.y = r2.w + -r7.w;
			ps = max(r8.y, r8.y);
			r8.y = r2.x + -r7.w;
			ps = -r7.y + ps;
			r2.x = ps;
			r2.y = r2.y + -r7.w;
			ps = max(r2.z, r2.z);
			r3.z = r13.w + -r6.w;
			ps = -r7.w + ps;
			r10.y = ps;
		case 44:
			r10.z = r13.y + -r6.w;
			ps = max(r13.z, r13.z);
			r2.z = r13.x + -r6.w;
			ps = -r6.w + ps;
			r8.z = ps;
		case 45:
			r0.yw = r6.yy * c250.xy + c249.wz;
			r15.x = r3.y * -gLight0DirY.w;
			r15.y = r2.y * -gLight0DirY.x;
			r15.z = r10.y * -gLight0DirY.y;
			r15.w = r8.y * -gLight0DirY.z;
			r14.x = r3.x * -gLight0DirX.w;
			ps = max(r3.z, r3.z);
		case 46:
			r14.y = r2.x * -gLight0DirX.x;
			ps = -gLight0DirZ.w * ps;
			r13.x = ps;
			r14.z = r10.x * -gLight0DirX.y;
			ps = max(r2.z, r2.z);
			r14.w = r8.x * -gLight0DirX.z;
			ps = -gLight0DirZ.x * ps;
			r13.y = ps;
			r6.z = dot(r1.zyx, r8.zyx);
			ps = max(r10.z, r10.z);
			r21.z = dot(r10.zyx, r10.zyx);
			ps = -gLight0DirZ.y * ps;
			r13.z = ps;
			r21.y = dot(r8.zyx, r8.zyx);
			ps = clamp(rsqrt(abs(r21.z)), FLT_MIN, FLT_MAX);
			r20.w = ps;
		case 47:
			r21.w = dot(r2.zyx, r2.zyx);
			ps = clamp(rsqrt(abs(r21.y)), FLT_MIN, FLT_MAX);
			r6.x = ps;
			r17.z = saturate(r6.z * r6.x);
			ps = clamp(rsqrt(abs(r21.w)), FLT_MIN, FLT_MAX);
			r20.z = ps;
			r21.x = dot(r3.zyx, r3.zyx);
			ps = max(r8.z, r8.z);
			r14.xyzw = r15.wzxy + r14.wzxy;
			ps = -gLight0DirZ.z * ps;
			r13.w = ps;
			r17.xyw = r20.zzz * r2.xyz + r4.xyz;
			r18.yzw = r20.www * r10.xyz + r4.xyz;
		case 48:
			r19.xyzw = saturate(-r21.xyzw * gLight0InvDistSqr.wzyx + c252.yyyy);
			r22.xyz = r6.xxx * r8.xyz + r4.xyz;
			r14.xyzw = r14.yzwx + r13.zxyw;
			r14.w = saturate(r14.w * r6.x);
			r16.xyzw = -gLight0FalloffExponent.wzyx + c252.yyyy;
			r13.xyz = r0.zzz * r11.xyz;
		case 49:
			r15.x = dot(r1.zyx, r3.zyx);
			r15.y = dot(r1.zyx, r10.zyx);
			r15.z = dot(r1.zyx, r2.zyx);
			r8.x = dot(r4.zyx, r22.zyx);
			r8.y = dot(r22.zyx, r1.zyx);
			r16.xyzw = r16.xyzw * r19.xyzw + gLight0FalloffExponent.wzyx;
		case 50:
			r6.x = dot(r18.wzy, r18.wzy);
			r6.z = dot(r17.wyx, r17.wyx);
			ps = clamp(rsqrt(abs(r6.x)), FLT_MIN, FLT_MAX);
			r2.x = ps;
			r6.x = dot(r22.zyx, r22.zyx);
			ps = clamp(rsqrt(abs(r6.z)), FLT_MIN, FLT_MAX);
			r2.y = ps;
			r10.x = dot(r4.zyx, r18.wzy);
			ps = clamp(rcp(r16.w), FLT_MIN, FLT_MAX);
			r18.x = ps;
			r10.y = dot(r18.wzy, r1.zyx);
			ps = clamp(rcp(r16.z), FLT_MIN, FLT_MAX);
			r18.y = ps;
			r10.z = dot(r4.zyx, r17.wyx);
			ps = clamp(rcp(r16.y), FLT_MIN, FLT_MAX);
			r18.z = ps;
		case 51:
			r10.w = dot(r17.wyx, r1.zyx);
			ps = clamp(rcp(r16.x), FLT_MIN, FLT_MAX);
			r18.w = ps;
			r2.xyzw = saturate(r10.wxyz * r2.yxxy);
			r16.xy = -r2.yw + c252.yy;
			ps = max(r19.w, r19.w);
			r6.z = r16.y * r16.y;
			ps = saturate(r18.x * ps);
			r10.x = ps;
			r6.z = r6.z * r16.y;
			ps = max(r19.z, r19.z);
			r6.z = r6.z * r16.y;
			ps = saturate(r18.y * ps);
			r10.y = ps;
		case 52:
			r20.y = r6.z * r16.y;
			ps = clamp(rsqrt(abs(r21.x)), FLT_MIN, FLT_MAX);
			r20.x = ps;
			r15.w = r20.y * r3.w + r7.x;
			r17.xyw = saturate(r15.xyz * r20.xwz);
			ps = max(r19.y, r19.y);
			r14.xyz = saturate(r14.yzx * r20.xzw);
			ps = saturate(r18.z * ps);
			r10.z = ps;
			r15.xyz = r20.xxx * r3.xyz + r4.xyz;
			r8.z = dot(r4.zyx, r15.zyx);
			ps = max(r19.x, r19.x);
		case 53:
			r8.w = dot(r15.zyx, r1.zyx);
			ps = saturate(r18.w * ps);
			r10.w = ps;
			r6.z = dot(r15.zyx, r15.zyx);
			ps = clamp(rsqrt(abs(r6.x)), FLT_MIN, FLT_MAX);
			r6.x = ps;
			r14.xyzw = saturate(r14.xwyz * gLight0ConeScale.wzxy + gLight0ConeOffset.wzxy);
			r14.xyzw = r17.xyzw * r14.xwyz;
			ps = clamp(rsqrt(abs(r6.z)), FLT_MIN, FLT_MAX);
			r6.z = ps;
			r17.xyzw = saturate(r8.xyzw * r6.xxzz);
			ps = max(r2.z, r2.z);
			r6.x = ps;
			r18.xyzw = r14.xywz * r10.wyxz;
			ps = c249.z + r6.x;
			r6.x = ps;
		case 54:
			r8.x = dot(r18.xwzy, gLight0ColB.wzxy);
			ps = c249.z + r2.x;
			r2.y = ps;
			r8.y = dot(r18.xwzy, gLight0ColR.wzxy);
			ps = clamp(log2(abs(r6.x)), FLT_MIN, FLT_MAX);
			r2.x = ps;
			r6.xz = r17.yw + c249.zz;
			ps = clamp(log2(abs(r2.y)), FLT_MIN, FLT_MAX);
			r2.w = ps;
			r8.z = dot(r18.xwzy, gLight0ColG.wzxy);
			ps = clamp(log2(abs(r6.x)), FLT_MIN, FLT_MAX);
			r2.y = ps;
			r16.zw = -r17.xz + c252.yy;
			ps = clamp(log2(abs(r6.z)), FLT_MIN, FLT_MAX);
			r2.z = ps;
			r2.xyzw = r0.wwww * r2.xyzw;
		case 55:
			r15.xyz = r16.xzw * r16.xzw;
			ps = exp2(r2.x);
			r2.x = ps;
			r15.xyz = r15.xyz * r16.xzw;
			ps = exp2(r2.y);
			r2.y = ps;
			r15.xyz = r15.xyz * r16.xzw;
			ps = exp2(r2.z);
			r2.z = ps;
			r15.xyz = r15.xyz * r16.xzw;
			ps = exp2(r2.w);
			r2.w = ps;
			r15.xyz = r15.zxy * r3.www + r7.xxx;
			r2.xyzw = r15.wxyz * r2.wzxy;
		case 56:
			r2.xyzw = r2.yzwx * r14.xyzw;
			r2.xyzw = r2.xyzw * r10.wyzx;
			r8.xyz = r13.zxy * r8.xyz;
			ps = max(r2.w, r2.w);
			r6.z = ps;
			r10.xyz = r2.xzy * r0.yyy;
			ps = c250.x * r6.z;
			r6.x = ps;
			r10.w = r6.x * r7.z;
			r2.x = dot(r10.xywz, gLight0ColR.wzxy);
		case 57:
			r2.y = dot(r10.xywz, gLight0ColG.wzxy);
			r2.z = dot(r10.xywz, gLight0ColB.wzxy);
			r13.xyz = r2.xzy * r1.www;
		case 58:
			pc = 60;
			continue;
		case 59:
			r8.xz = -abs(r6.xx) > c252.xx;
			r13.xyz = -abs(r6.xxx) > c252.xxx;
		case 60:
			r6.x = r9.y > c251.y;
			p0 = r6.x != 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 61:
			if (!p0)
			{
				pc = 81;
				continue;
			}
		case 62:
			p0 = -abs(r9.z) >= 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 63:
			if (!p0)
			{
				pc = 66;
				continue;
			}
		case 64:
			r9.x = -r7.y + gLight1PosX.y;
			ps = gLight1PosX.x - r7.y;
			r2.x = ps;
			r10.x = -r7.y + gLight1PosX.w;
			ps = gLight1PosX.z - r7.y;
			r3.x = ps;
			r9.y = -r7.w + gLight1PosY.y;
			ps = gLight1PosY.x - r7.w;
			r2.y = ps;
			r10.y = -r7.w + gLight1PosY.w;
			ps = gLight1PosY.z - r7.w;
			r3.y = ps;
			r9.z = -r6.w + gLight1PosZ.y;
			ps = gLight1PosZ.x - r6.w;
			r2.z = ps;
			r10.z = -r6.w + gLight1PosZ.w;
			ps = gLight1PosZ.z - r6.w;
			r3.z = ps;
		case 65:
			pc = 70;
			continue;
		case 66:
			r2.xyzw = max(gLight1CapsuleExtent.xyzw, c244.zzzz);
			r10.xyzw = r7.yyyy + -gLight1PosX.wxyz;
			ps = clamp(rcp(r2.x), FLT_MIN, FLT_MAX);
			r2.x = ps;
			r14.xyzw = r7.wwww + -gLight1PosY.wxyz;
			ps = clamp(rcp(r2.y), FLT_MIN, FLT_MAX);
			r2.y = ps;
			r9.xyzw = r6.wwww + -gLight1PosZ.wxyz;
			ps = clamp(rcp(r2.z), FLT_MIN, FLT_MAX);
			r2.z = ps;
			r9.xyzw = r9.yzwx * gLight1DirZ.xyzw;
			ps = clamp(rcp(r2.w), FLT_MIN, FLT_MAX);
			r2.w = ps;
			r9.xyzw = r14.xwyz * gLight1DirY.wzxy + r9.wzxy;
		case 67:
			r9.xyzw = r10.yxzw * gLight1DirX.xwyz + r9.zxwy;
			r2.xyzw = saturate(r9.xzwy * r2.xyzw);
			r9.xyzw = r2.xyzw * gLight1CapsuleExtent.xyzw;
			r14.xyzw = r9.xyzw * gLight1DirZ.xyzw + gLight1PosZ.xyzw;
			r2.xyzw = r9.zxyw * gLight1DirY.zxyw + gLight1PosY.zxyw;
			r9.xyzw = r9.yxzw * gLight1DirX.yxzw + gLight1PosX.yxzw;
		case 68:
			r3.x = r9.z + -r7.y;
			ps = max(r9.w, r9.w);
			r9.x = r9.x + -r7.y;
			ps = -r7.y + ps;
			r10.x = ps;
			r10.y = r2.w + -r7.w;
			ps = max(r9.y, r9.y);
			r3.y = r2.x + -r7.w;
			ps = -r7.y + ps;
			r2.x = ps;
			r2.y = r2.y + -r7.w;
			ps = max(r2.z, r2.z);
			r10.z = r14.w + -r6.w;
			ps = -r7.w + ps;
			r9.y = ps;
		case 69:
			r9.z = r14.y + -r6.w;
			ps = max(r14.z, r14.z);
			r2.z = r14.x + -r6.w;
			ps = -r6.w + ps;
			r3.z = ps;
		case 70:
			r0.yw = r6.yy * c250.xy + c249.wz;
			r21.x = r2.z * -gLight1DirZ.x;
			r21.z = r3.z * -gLight1DirZ.z;
			ps = max(r9.z, r9.z);
			r21.w = r10.z * -gLight1DirZ.w;
			ps = -gLight1DirZ.y * ps;
			r21.y = ps;
			r19.y = r9.y * -gLight1DirY.y;
			ps = max(r2.y, r2.y);
			r19.z = r3.y * -gLight1DirY.z;
			ps = -gLight1DirY.x * ps;
			r19.x = ps;
		case 71:
			r15.x = r2.x * -gLight1DirX.x;
			ps = max(r10.y, r10.y);
			r22.xyzw = -gLight1FalloffExponent.wzyx + c252.yyyy;
			ps = -gLight1DirY.w * ps;
			r19.w = ps;
			r16.xyz = r0.zzz * r11.xyz;
			ps = max(r9.x, r9.x);
			r18.x = dot(r1.zyx, r10.zyx);
			ps = -gLight1DirX.y * ps;
			r15.y = ps;
			r18.y = dot(r1.zyx, r3.zyx);
			ps = max(r3.x, r3.x);
			r18.z = dot(r1.zyx, r2.zyx);
			ps = -gLight1DirX.z * ps;
			r15.z = ps;
		case 72:
			r18.w = dot(r1.zyx, r9.zyx);
			ps = max(r10.x, r10.x);
			r17.y = dot(r9.zyx, r9.zyx);
			ps = -gLight1DirX.w * ps;
			r15.w = ps;
			r17.x = dot(r2.zyx, r2.zyx);
			ps = clamp(rsqrt(abs(r17.y)), FLT_MIN, FLT_MAX);
			r14.y = ps;
			r17.z = dot(r3.zyx, r3.zyx);
			ps = clamp(rsqrt(abs(r17.x)), FLT_MIN, FLT_MAX);
			r14.x = ps;
			r17.w = dot(r10.zyx, r10.zyx);
			ps = clamp(rsqrt(abs(r17.z)), FLT_MIN, FLT_MAX);
			r14.z = ps;
			r15.xyzw = r19.wxzy + r15.wxzy;
			ps = clamp(rsqrt(abs(r17.w)), FLT_MIN, FLT_MAX);
			r14.w = ps;
		case 73:
			r17.xyzw = saturate(-r17.wzyx * gLight1InvDistSqr.wzyx + c252.yyyy);
			r20.xyz = r14.www * r10.xyz + r4.xyz;
			r3.xyz = r14.zzz * r3.xyz + r4.xyz;
			r19.yzw = r14.xxx * r2.xyz + r4.xyz;
			r2.xyz = r14.yyy * r9.xyz + r4.xyz;
			r10.x = dot(r4.zyx, r2.zyx);
		case 74:
			r10.y = dot(r2.zyx, r1.zyx);
			ps = max(r15.x, r15.x);
			r10.z = dot(r4.zyx, r19.wzy);
			ps = r21.w + ps;
			r19.x = ps;
			r10.w = dot(r19.wzy, r1.zyx);
			ps = max(r15.z, r15.z);
			r6.z = dot(r19.wzy, r19.wzy);
			ps = r21.z + ps;
			r19.y = ps;
			r15.x = dot(r4.zyx, r3.zyx);
			ps = max(r15.y, r15.y);
			r15.y = dot(r3.zyx, r1.zyx);
			ps = r21.x + ps;
			r19.z = ps;
		case 75:
			r15.z = dot(r4.zyx, r20.zyx);
			ps = max(r15.w, r15.w);
			r9.xyzw = r22.wzyx * r17.wzyx + gLight1FalloffExponent.xyzw;
			r6.x = dot(r2.zyx, r2.zyx);
			ps = r21.y + ps;
			r19.w = ps;
			r2.x = dot(r3.zyx, r3.zyx);
			ps = clamp(rsqrt(abs(r6.x)), FLT_MIN, FLT_MAX);
			r6.x = ps;
			r15.w = dot(r20.zyx, r1.zyx);
			ps = clamp(rsqrt(abs(r2.x)), FLT_MIN, FLT_MAX);
			r2.x = ps;
			r2.y = dot(r20.zyx, r20.zyx);
			ps = clamp(rcp(r9.x), FLT_MIN, FLT_MAX);
			r9.x = ps;
		case 76:
			r18.xyzw = saturate(r18.wzxy * r14.yxwz);
			ps = clamp(rcp(r9.y), FLT_MIN, FLT_MAX);
			r9.y = ps;
			r14.xyzw = saturate(r19.xyzw * r14.wzxy);
			ps = clamp(rcp(r9.z), FLT_MIN, FLT_MAX);
			r9.z = ps;
			r14.xyzw = saturate(r14.zxwy * gLight1ConeScale.xwyz + gLight1ConeOffset.xwyz);
			r14.xyzw = r18.zwyx * r14.ywxz;
			ps = clamp(rcp(r9.w), FLT_MIN, FLT_MAX);
			r9.w = ps;
			r9.xyzw = saturate(r17.wzyx * r9.xyzw);
			ps = clamp(rsqrt(abs(r2.y)), FLT_MIN, FLT_MAX);
			r2.y = ps;
			r2.xyzw = saturate(r15.zxyw * r2.yxxy);
			ps = clamp(rsqrt(abs(r6.z)), FLT_MIN, FLT_MAX);
			r6.z = ps;
		case 77:
			r10.xyzw = saturate(r10.xyzw * r6.xxzz);
			r15.xy = -r10.xz + c252.yy;
			r3.yz = r2.zw + c249.zz;
			ps = max(r2.y, r2.y);
			r6.x = ps;
			r5.zw = r10.yw + c249.zz;
			ps = c252.y - r6.x;
			r15.z = ps;
			r17.xyzw = r14.xwzy * r9.wyxz;
			ps = clamp(log2(abs(r5.z)), FLT_MIN, FLT_MAX);
			r10.x = ps;
			r3.x = dot(r17.xwzy, gLight1ColB.wzxy);
			ps = clamp(log2(abs(r3.y)), FLT_MIN, FLT_MAX);
			r10.y = ps;
		case 78:
			r3.y = dot(r17.xwzy, gLight1ColG.wzxy);
			ps = clamp(log2(abs(r3.z)), FLT_MIN, FLT_MAX);
			r10.z = ps;
			r3.z = dot(r17.xwzy, gLight1ColR.wzxy);
			ps = clamp(log2(abs(r5.w)), FLT_MIN, FLT_MAX);
			r10.w = ps;
			r8.xyz = r16.zxy * r3.xzy + r8.xyz;
			r10.xyzw = r0.wwww * r10.wxyz;
			ps = c252.y - r2.x;
			r15.w = ps;
			r2.xyzw = r15.ywxz * r15.ywxz;
			ps = exp2(r10.x);
			r10.x = ps;
			r2.xyzw = r2.xyzw * r15.ywxz;
			ps = exp2(r10.y);
			r10.y = ps;
		case 79:
			r2.xyzw = r2.xyzw * r15.ywxz;
			ps = exp2(r10.z);
			r10.z = ps;
			r2.xyzw = r2.xyzw * r15.ywxz;
			ps = exp2(r10.w);
			r10.w = ps;
			r2.xyzw = r2.yzwx * r3.wwww + r7.xxxx;
			r3.xyzw = r14.zwyx * r10.xyzw;
			r2.xyzw = r3.wyzx * r2.xyzw;
			r2.xyzw = r2.xyzw * r9.wyzx;
		case 80:
			r3.yzw = r2.yzx * r0.yyy;
			ps = c250.x * r2.w;
			r6.x = ps;
			r3.x = r6.x * r7.z;
			r2.x = dot(r3.wzxy, gLight1ColB.wzxy);
			r2.y = dot(r3.wzxy, gLight1ColG.wzxy);
			r2.z = dot(r3.wzxy, gLight1ColR.wzxy);
			r13.xyz = r2.zxy * r1.www + r13.xyz;
		case 81:
			r6.x = r1.z + gLightNaturalAmbient0.w;
			ps = gLightArtificialExtAmbient0.w * r1.y;
			r2.z = ps;
			r14.y = globalFogParams(1).x * c254.w;
			ps = saturate(c250.z * r6.y);
			r10.y = ps;
			r7.x = max(r6.w, r6.w);
			ps = gLightArtificialIntAmbient1.w * r1.x;
			r2.y = ps;
			r0.y = dot(-r4.zxy, r1.zxy);
			ps = saturate(c250.w * r6.y);
			r10.z = ps;
			r7.xzw = r7.ywx + -gViewInverse(3).xyz;
			ps = gLightNaturalAmbient1.w * r6.x;
			r6.z = ps;
			r6.x = dot(r7.wxz, r7.wxz);
			ps = c252.y - r0.x;
			r3.y = ps;
		case 82:
			r2.x = min(r0.y, c252.x);
			ps = sqrt(abs(r6.x));
			r6.y = ps;
			r0.yw = r2.xy + r2.xz;
			ps = -globalFogParams(0).x - -r6.y;
			r6.y = ps;
			r15.xyz = -r0.yyy * r1.zxy + -r4.zxy;
			r7.y = max(r6.y, c252.x);
			ps = c252.y - r0.z;
			r3.z = ps;
			r4.x = abs(r15.x) + c252.y;
			ps = clamp(rsqrt(abs(r6.x)), FLT_MIN, FLT_MAX);
			r6.x = ps;
			r2.xyzw = r7.yxzw * r6.xxxx;
			ps = -globalFogParams(2).x - -r7.y;
			r6.x = ps;
		case 83:
			r14.x = saturate(dot(r2.wyz, -gDirectionalLight.zxy));
			ps = max(r2.x, r2.x);
			r14.zw = max(r6.xz, c252.xx);
			ps = r7.w * ps;
			r6.x = ps;
			r6.z = abs(r6.x) > c248.z;
			ps = globalFogParams(1).w * r7.y;
			r6.y = ps;
			r9.yzw = r14.www * gLightArtificialExtAmbient0.xyz + gLightArtificialExtAmbient1.xyz;
			r2.xy = r14.xy * r14.xz;
			ps = globalFogParams(2).z * r6.x;
			r10.w = ps;
			r2.x = r2.x * r2.x;
			ps = exp2(r2.y);
			r10.x = ps;
		case 84:
			r6.xw = -r10.wy * c251.xy;
			ps = clamp(rcp(r10.w), FLT_MIN, FLT_MAX);
			r3.x = ps;
			r2.y = r6.w + c251.y;
			ps = exp2(r6.x);
			r6.x = ps;
			r2.zw = -r10.xy + c252.yy;
			ps = c252.y - r6.x;
			r9.x = ps;
			r9.xyzw = r9.xyzw * r3.xyyy;
			ps = r2.x * r2.x;
			r0.y = ps;
			r6.x = select(r6.z > 0.0, r9.x, c252.y);
			r15.w = r6.y * r6.x;
			ps = r2.y * r2.w;
			r3.w = ps;
		case 85:
			r6.xyzw = r15.yyzw * c254.xyzw;
			ps = clamp(rcp(r4.x), FLT_MIN, FLT_MAX);
			r4.x = ps;
			r4.yzw = -r6.zxy * r4.xxx + c253.zxy;
			r4.x = select(r15.x > 0.0, r4.z, r4.w);
			r4.xyz = tfetch2D(ReflectionSampler_Texture2DDescriptorIndex, ReflectionSampler_SamplerDescriptorIndex, r4.xy, float2(0, 0)).xyz;
		case 86:
		case 87:
			r15.xyz = abs(r4.xyz) * abs(r4.xyz);
			ps = max(r5.y, r5.y);
			r5.z = ps;
			r4.xyz = r1.www * r13.xyz + r12.zxy;
			r4.xyz = r0.zzz * r8.zxy + r4.zyx;
			r8.xyz = r15.xyz * r15.xyz;
			ps = max(r5.x, r5.x);
			r5.w = ps;
			r8.xyz = r8.xyz * c245.xxx;
			ps = max(r5.z, r5.w);
			r1.w = ps;
			r8.xyz = r8.xyz * r1.www;
		case 88:
			r0.w = saturate(r1.z * gLightArtificialExtAmbient1.w + r0.w);
			r1.xyz = r8.xyz * c247.zzz;
			r8.xyz = r8.xyz + -r1.xyz;
			r1.xyz = r10.zzz * r8.xzy + r1.xzy;
			r10.xyz = r14.www * gLightArtificialIntAmbient0.xyz + gLightArtificialIntAmbient1.xyz;
			r8.xyz = r14.www * gLightNaturalAmbient0.xyz + gLightNaturalAmbient1.xyz;
		case 89:
			r8.xyz = r0.www * gDirectionalAmbientColour.xyz + r8.xyz;
			r6.xyz = r0.yyy * globalFogColor.xyz + globalFogColorE.xyz;
			r9.xyz = r10.xyz * r0.xxx + r9.yzw;
			r5.yzw = r5.yyy * r9.xyz;
			r5.xyz = r5.xxx * r8.xyz + r5.yzw;
			r0.xyz = r5.xzy * r0.zzz;
			ps = saturate(exp2(r6.w));
			r6.w = ps;
		case 90:
			r0.xyz = r0.xyz * r11.xzy + r4.zyx;
			r0.xyz = r1.xyz * r3.zzz + r0.xyz;
			r6.w = -r6.w + c252.y;
			ps = c254.w * r7.y;
			r7.x = ps;
			r6.w = r6.w * globalFogParams(2).y;
			ps = max(r7.x, r7.x);
			r7.y = -r6.w + c252.y;
			ps = -globalFogParams(1).z * ps;
			r7.x = ps;
			r7.y = r7.y * globalFogParams(1).y;
			ps = exp2(r7.x);
			r7.x = ps;
		case 91:
			r6.w = saturate(r7.y * r2.z + r6.w);
			r7.xy = -r7.xy + c252.yy;
			r6.xyz = r7.xxx * r6.xyz + globalFogColorN.xyz;
			r6.xyz = r7.yyy * r6.yxz;
			ps = max(gInvColorExpBias.x, gInvColorExpBias.x);
			r7.y = r6.y + globalFogColor.w;
			ps = globalScalars.x * ps;
			r7.x = ps;
			r7.w = r6.z + globalFogColorN.w;
			ps = globalFogColorE.w + r6.x;
			r7.z = ps;
		case 92:
			r6.xyz = -r0.xzy + r7.yzw;
			ps = max(r7.x, r7.x);
			r6.xyz = r6.xyz * r6.www + r0.xzy;
			oC0.xyz = r6.xyz * globalScalars3.zzz;
			ps = r11.w * ps;
			oC0.w = ps;
			[branch] if (g_SpecConstants() & SPEC_CONSTANT_ALPHA_TEST)			{				clip(oC0.w - g_AlphaThreshold);
			}			break;
		case 93:
			break;
		}
		break;
	}
}