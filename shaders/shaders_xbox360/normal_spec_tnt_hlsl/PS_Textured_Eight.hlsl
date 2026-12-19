// Source: normal_spec_tnt.fxc -> PS_Textured_Eight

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
#define ReflectionSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 4)
#define ReflectionSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 68)
#define ReflectionSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 132)
#define ReflectionSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 196)
#define SpecSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 16)
#define SpecSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 80)
#define SpecSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 144)
#define SpecSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 208)
#define bumpiness vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 3536, 0x10)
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
	uint BumpSampler_Texture2DDescriptorIndex : packoffset(c0.w);
	uint BumpSampler_Texture3DDescriptorIndex : packoffset(c4.w);
	uint BumpSampler_TextureCubeDescriptorIndex : packoffset(c8.w);
	uint BumpSampler_SamplerDescriptorIndex : packoffset(c12.w);
	uint DiffuseSampler_Texture2DDescriptorIndex : packoffset(c0.x);
	uint DiffuseSampler_Texture3DDescriptorIndex : packoffset(c4.x);
	uint DiffuseSampler_TextureCubeDescriptorIndex : packoffset(c8.x);
	uint DiffuseSampler_SamplerDescriptorIndex : packoffset(c12.x);
	uint ReflectionSampler_Texture2DDescriptorIndex : packoffset(c0.y);
	uint ReflectionSampler_Texture3DDescriptorIndex : packoffset(c4.y);
	uint ReflectionSampler_TextureCubeDescriptorIndex : packoffset(c8.y);
	uint ReflectionSampler_SamplerDescriptorIndex : packoffset(c12.y);
	uint SpecSampler_Texture2DDescriptorIndex : packoffset(c1.x);
	uint SpecSampler_Texture3DDescriptorIndex : packoffset(c5.x);
	uint SpecSampler_TextureCubeDescriptorIndex : packoffset(c9.x);
	uint SpecSampler_SamplerDescriptorIndex : packoffset(c13.x);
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
	float4 c244 = asfloat(uint4(0x41700000, 0xBF800000, 0x358637BD, 0x3F200000));
	float4 c245 = asfloat(uint4(0x42000000, 0x322BCC77, 0x3EFF6666, 0x3F600000));
	float4 c246 = asfloat(uint4(0x40000000, 0x43FA0000, 0x3EFECCCD, 0x3EC00000));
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
			r11.yz = tfetch2D(BumpSampler_Texture2DDescriptorIndex, BumpSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xy;
			r9.xyzw = tfetch2D(SpecSampler_Texture2DDescriptorIndex, SpecSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
			r8.xyzw = tfetch2D(DiffuseSampler_Texture2DDescriptorIndex, DiffuseSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
			r8.w = r8.w * r6.w;
			r0.z = max(bumpiness.x, c248.w);
			ps = max(specularFresnel.x, specularFresnel.x);
			r2.x = ps;
			r2.yz = r6.xy * globalScalars.zy;
			ps = max(r9.z, r9.z);
			r6.x = ps;
		case 1:
			r6.yz = r9.yx * r9.yx;
			ps = specMapIntMask.z * r6.x;
			r11.w = ps;
			r10.xyzw = max(c252.yzyx, c252.yzyx);
			ps = max(r8.x, r8.x);
			r11.x = dot(r6.zy, specMapIntMask.xy) + c252.x;
			r6.xyz = r11.yzx + r11.yzw;
			ps = r7.x * ps;
			r8.x = ps;
			r0.xy = r6.yx + c244.yy;
			ps = max(r8.y, r8.y);
			r0.xyzw = r0.xyyx * r0.xyzz;
			ps = r7.y * ps;
			r8.y = ps;
		case 2:
			r6.w = r0.y + r0.x;
			ps = max(r8.z, r8.z);
			r6.w = -r6.w + c252.y;
			ps = r7.z * ps;
			r8.z = ps;
			r8.xyz = r8.xyz * r8.xyz;
			ps = sqrt(abs(r6.w));
			r6.w = ps;
			r7.yzw = r6.www * r1.xyz;
			ps = max(globalScalars2.z, globalScalars2.z);
			r7.x = ps;
			r7.yzw = r0.www * r4.zxy + r7.wyz;
			r7.yzw = r0.zzz * r3.xzy + r7.zyw;
		case 3:
			r6.x = dot(r7.zyw, r7.zyw);
			ps = max(r9.w, r9.w);
			r6.y = ps;
			r6.z = r6.z * specularIntensityMult.x;
			ps = clamp(rsqrt(abs(r6.x)), FLT_MIN, FLT_MAX);
			r6.x = ps;
			r0.xyz = r7.ywz * r6.xxx;
			ps = specularFalloffMult.x * r6.y;
			r6.x = ps;
			r4.z = saturate(max(r6.z, r6.z));
			r6.yzw = max(r5.xyz, r5.xyz);
			r7.w = max(r6.w, r6.w);
		case 4:
			r6.w = max(r6.z, r6.z);
			r6.y = max(r6.y, r6.y);
			r6.z = r6.x + -c246.y;
			r3.x = max(r6.z, c252.x);
			r7.z = max(r6.y, r6.y);
			r7.y = max(r6.w, r6.w);
		case 5:
			r1.xyz = -r7.wyz + gViewInverse(3).zyx;
			r6.z = dot(r1.xzy, r1.xzy);
			r3.y = -r3.x + r6.x;
			ps = clamp(rsqrt(abs(r6.z)), FLT_MIN, FLT_MAX);
			r6.z = ps;
			r6.x = dot(r3.yx, c248.xy) + c252.x;
			r3.xyz = r1.zyx * r6.zzz;
			r1.xyz = r3.zyx + -gDirectionalLight.zyx;
		case 6:
			r6.z = dot(r1.xzy, r1.xzy);
			r4.xy = r2.yz * r2.yz;
			ps = clamp(rsqrt(abs(r6.z)), FLT_MIN, FLT_MAX);
			r6.z = ps;
			r2.yzw = r1.zyx * r6.zzz;
			r1.zw = max(c252.xy, c252.xy);
			p0 = abs(r10.x) > 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 7:
			if (!p0)
			{
				pc = 30;
				continue;
			}
		case 8:
			r6.z = saturate(r7.w * gCSMShaderVars_shared(3).x + gCSMShaderVars_shared(3).y);
			r1.xyz = r7.www * gCSMShaderVars_shared(2).zyx;
			ps = max(r6.y, r6.y);
			r7.z = ps;
			r5.xyz = r6.www * gCSMShaderVars_shared(1).zyx + r1.xyz;
			ps = max(r6.w, r6.w);
			r7.y = ps;
			r1.xyz = -r7.ywz + gViewInverse(3).yzx;
			ps = sqrt(r6.z);
			r7.y = ps;
			r5.xyw = r7.zzz * gCSMShaderVars_shared(0).yxz + r5.yzx;
		case 9:
			r6.z = dot(r1.yzx, gViewInverse(2).zxy);
			r5.z = -r6.z * c255.x + r5.w;
			r6.z = saturate(r6.z * gCSMShaderVars_shared(0).w + gCSMShaderVars_shared(1).w);
			r6.z = -r6.z + c252.y;
			ps = gCSMShaderVars_shared(3).z * r7.y;
			r3.w = ps;
			r1.xyz = r5.yxz * gCSMShaderVars_shared(7).xyz + gCSMShaderVars_shared(11).xyz;
			r12.xyz = r5.yxz * gCSMShaderVars_shared(6).xyz + gCSMShaderVars_shared(10).xyz;
		case 10:
			r9.xyz = r5.yxz * gCSMShaderVars_shared(5).xyz + gCSMShaderVars_shared(9).xyz;
			r5.xyz = r5.yxz * gCSMShaderVars_shared(4).xyz + gCSMShaderVars_shared(8).xyz;
			r11.y = max(abs(r9.x), abs(r9.y));
			ps = max(abs(r5.x), abs(r5.y));
			r11.x = ps;
			r7.y = max(abs(r1.x), abs(r1.y));
			ps = max(abs(r12.x), abs(r12.y));
			r11.z = ps;
			r7.y = saturate(r7.y * c244.x + c247.x);
			r0.w = r6.z * r7.y;
			p0 = -abs(r10.w) >= 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 11:
			if (!p0)
			{
				pc = 19;
				continue;
			}
		case 12:
			r11.xyz = c245.zzz > r11.xyz;
			r6.z = select(r11.z > 0.0, c244.w, c245.w);
			r1.xyz = select(r11.zzz > 0.0, r12.xyz, r1.xyz);
			r1.xyz = select(r11.yyy > 0.0, r9.xyz, r1.xyz);
			r6.z = select(r11.y > 0.0, c246.w, r6.z);
			r6.z = select(r11.x > 0.0, c250.x, r6.z);
		case 13:
			r9.xyz = select(r11.xxx > 0.0, r5.xyz, r1.xyz);
			r1.yw = r9.xx * c252.yw + c253.zw;
			r1.x = r9.y * c254.y + r6.z;
			ps = c247.w * r1.x;
			r1.z = ps;
			r5.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r1.yx, float2(-1, -1)).x;
			r5.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r1.yx, float2(1, -1)).x;
		case 14:
			r5.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r1.yx, float2(1, 1)).x;
			r5.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r1.yx, float2(-1, 1)).x;
			r11.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r1.yx, float2(0, -1)).x;
			r11.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r1.yx, float2(1, 0)).x;
			r11.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r1.yx, float2(0, 1)).x;
			r11.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r1.yx, float2(-1, 0)).x;
		case 15:
			r6.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r1.yx, float2(0, 0)).x;
			r11.xyzw = -r11.xyzw + c252.yyyy;
			r5.xyzw = -r5.xyzw + c252.yyyy;
			ps = c252.y - r6.z;
			r6.z = ps;
			r6.z = r6.z >= r9.z;
			r5.xyzw = r5.xyzw >= r9.zzzz;
			r9.xyzw = r11.xyzw >= r9.zzzz;
		case 16:
			r1.yz = frac(r1.zw);
			r1.xw = -r1.zy + c252.yy;
			r7.z = dot(r1.zxwy, r9.ywxz);
			r5.xyzw = r1.xxzz * r5.xwzy;
			r7.y = dot(r5.wyxz, r1.wywy);
			r7.y = r7.z + r7.y;
		case 17:
			r6.z = r7.y + r6.z;
			r6.z = r6.z * c254.y + r0.w;
			ps = saturate(r6.z * r6.z);
			r6.z = ps;
			r6.z = r3.w * -r6.z + r6.z;
		case 18:
			pc = 28;
			continue;
		case 19:
			r11.xyz = c246.zzz > r11.xyz;
			r6.z = select(r11.z > 0.0, c244.w, c245.w);
			r1.xyz = select(r11.zzz > 0.0, r12.xyz, r1.xyz);
			r1.xyz = select(r11.yyy > 0.0, r9.xyz, r1.xyz);
			r6.z = select(r11.y > 0.0, c246.w, r6.z);
			r6.z = select(r11.x > 0.0, c250.x, r6.z);
		case 20:
			r1.xyz = select(r11.xxx > 0.0, r5.xyz, r1.xyz);
			r9.xy = r1.yx * c251.zw;
			r7.z = r9.x + r6.z;
			ps = c254.z + r1.x;
			r7.y = ps;
			r5.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(0.5, -1.5)).x;
			r5.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(1.5, -0.5)).x;
			r5.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(1.5, 0.5)).x;
		case 21:
			r5.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(-0.5, -1.5)).x;
			r11.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(0.5, 1.5)).x;
			r11.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(-0.5, 1.5)).x;
			r11.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(-1.5, 0.5)).x;
			r11.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(-1.5, -0.5)).x;
			r12.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(-1.5, -1.5)).x;
		case 22:
			r12.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(1.5, -1.5)).x;
			r12.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(1.5, 1.5)).x;
			r12.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(-1.5, 1.5)).x;
			r13.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(-0.5, -0.5)).x;
			r13.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(0.5, -0.5)).x;
			r13.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(-0.5, 0.5)).x;
		case 23:
			r13.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r7.yz, float2(0.5, 0.5)).x;
			r12.xyzw = -r12.xyzw + c252.yyyy;
			r11.xyzw = -r11.xyzw + c252.yyyy;
			r5.xyzw = -r5.wxyz + c252.yyyy;
			r5.xyzw = r5.xyzw >= r1.zzzz;
			r11.xyzw = r11.xyzw >= r1.zzzz;
		case 24:
			r12.xyzw = r12.xyzw >= r1.zzzz;
			r13.xyzw = -r13.xyzw + c252.yyyy;
			ps = c247.w * r7.z;
			r9.z = ps;
			r1.xyzw = r13.xyzw >= r1.zzzz;
			r6.z = dot(r1.wzxy, c252.yyyy);
			r7.yz = r9.yz + c249.xy;
			r9.yw = frac(r7.yz);
		case 25:
			r9.xz = -r9.wy + c252.yy;
			r1.xyzw = r9.wyzx * r12.wzxy;
			r1.xyzw = r1.wxzy * r9.yzxw;
			r7.y = dot(r9.zz, r11.zw) + r1.y;
			r7.z = dot(r9.ww, r11.xy) + r1.w;
			r1.y = dot(r9.xx, r5.xy) + r1.z;
		case 26:
			r1.x = dot(r9.yy, r5.zw) + r1.x;
			r1.x = r1.y + r1.x;
			r7.z = r1.x + r7.z;
			r7.y = r7.z + r7.y;
			r6.z = r7.y + r6.z;
			r6.z = r6.z * c247.y + r0.w;
		case 27:
			ps = saturate(r6.z * r6.z);
			r6.z = ps;
			r6.z = r3.w * -r6.z + r6.z;
		case 28:
			r1.w = r10.x * r6.z;
			r1.xyz = max(gDirectionalColour.zyx, gDirectionalColour.zyx);
			ps = max(r6.x, r6.x);
			r6.z = ps;
		case 29:
			pc = 31;
			continue;
		case 30:
			r1.xy = -abs(r6.xx) > c252.xx;
			ps = max(r6.x, r6.x);
			r6.z = ps;
		case 31:
			r7.y = saturate(dot(r0.zxy, -gDirectionalLight.zxy));
			r5.x = saturate(dot(r3.zxy, r0.zxy));
			ps = -abs(r6.x) > 0.0;
			r5.y = ps;
			r7.z = dot(r2.wyz, r0.zxy);
			ps = c245.y + r6.z;
			r9.x = ps;
			r5.z = saturate(dot(r2.wyz, -gDirectionalLight.zxy));
			ps = saturate(c245.y + r7.z);
			r7.z = ps;
			r9.yz = -r5.xz + c252.yy;
			ps = clamp(log2(r7.z), FLT_MIN, FLT_MAX);
			r9.w = ps;
			r2.yzw = r9.yzx * r9.yzw;
			ps = c246.x + r6.z;
			r3.w = ps;
		case 32:
			r2.yz = r2.yz * r9.yz;
			ps = exp2(r2.w);
			r6.z = ps;
			r2.yz = r2.yz * r9.yz;
			ps = c252.y - r2.x;
			r0.w = ps;
			r2.yz = r2.yz * r9.yz;
			ps = c250.x * r6.z;
			r6.z = ps;
			r5.zw = r2.zy * r2.xx + r0.ww;
			r6.z = r6.z * r5.z;
			ps = max(r1.w, r1.w);
			r5.x = r6.z * r3.w;
			ps = r1.x * ps;
			r2.y = ps;
		case 33:
			r9.xy = r5.xw * r4.zz;
			ps = max(r1.w, r1.w);
			r7.z = -r9.y + c252.y;
			ps = r1.y * ps;
			r2.z = ps;
			r6.z = r7.y * r7.z;
			ps = max(r1.w, r1.w);
			r5.xzw = r6.zzz * r8.xyz;
			ps = r1.z * ps;
			r2.w = ps;
			r1.xyz = r9.xxx * r7.yyy + r5.xzw;
			r9.xyz = r2.yzw * r1.zyx;
			p0 = r10.y > 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 34:
			if (!p0)
			{
				pc = 57;
				continue;
			}
		case 35:
			p0 = -abs(r10.z) >= 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 36:
			if (!p0)
			{
				pc = 39;
				continue;
			}
		case 37:
			r11.x = -r6.y + gLight0PosX.y;
			ps = gLight0PosX.x - r6.y;
			r1.x = ps;
			r2.y = -r6.y + gLight0PosX.w;
			ps = gLight0PosX.z - r6.y;
			r5.x = ps;
			r11.y = -r6.w + gLight0PosY.y;
			ps = gLight0PosY.x - r6.w;
			r1.y = ps;
			r2.z = -r6.w + gLight0PosY.w;
			ps = gLight0PosY.z - r6.w;
			r5.y = ps;
			r11.z = -r7.w + gLight0PosZ.y;
			ps = gLight0PosZ.x - r7.w;
			r1.z = ps;
			r2.w = -r7.w + gLight0PosZ.w;
			ps = gLight0PosZ.z - r7.w;
			r5.z = ps;
		case 38:
			pc = 43;
			continue;
		case 39:
			r1.xyzw = max(gLight0CapsuleExtent.xyzw, c244.zzzz);
			r11.xyzw = r6.yyyy + -gLight0PosX.wxyz;
			ps = clamp(rcp(r1.x), FLT_MIN, FLT_MAX);
			r1.x = ps;
			r12.xyzw = r6.wwww + -gLight0PosY.wxyz;
			ps = clamp(rcp(r1.y), FLT_MIN, FLT_MAX);
			r1.y = ps;
			r5.xyzw = r7.wwww + -gLight0PosZ.wxyz;
			ps = clamp(rcp(r1.z), FLT_MIN, FLT_MAX);
			r1.z = ps;
			r5.xyzw = r5.yzwx * gLight0DirZ.xyzw;
			ps = clamp(rcp(r1.w), FLT_MIN, FLT_MAX);
			r1.w = ps;
			r5.xyzw = r12.xwyz * gLight0DirY.wzxy + r5.wzxy;
		case 40:
			r5.xyzw = r11.yxzw * gLight0DirX.xwyz + r5.zxwy;
			r1.xyzw = saturate(r5.xzwy * r1.xyzw);
			r5.xyzw = r1.xyzw * gLight0CapsuleExtent.xyzw;
			r12.xyzw = r5.xyzw * gLight0DirZ.xyzw + gLight0PosZ.xyzw;
			r1.xyzw = r5.zxyw * gLight0DirY.zxyw + gLight0PosY.zxyw;
			r5.xyzw = r5.zxyw * gLight0DirX.zxyw + gLight0PosX.zxyw;
		case 41:
			r5.x = r5.x + -r6.y;
			ps = max(r5.w, r5.w);
			r11.x = r5.z + -r6.y;
			ps = -r6.y + ps;
			r2.y = ps;
			r2.z = r1.w + -r6.w;
			ps = max(r5.y, r5.y);
			r5.y = r1.x + -r6.w;
			ps = -r6.y + ps;
			r1.x = ps;
			r1.y = r1.y + -r6.w;
			ps = max(r1.z, r1.z);
			r2.w = r12.w + -r7.w;
			ps = -r6.w + ps;
			r11.y = ps;
		case 42:
			r11.z = r12.y + -r7.w;
			ps = max(r12.z, r12.z);
			r1.z = r12.x + -r7.w;
			ps = -r7.w + ps;
			r5.z = ps;
		case 43:
			r10.xw = r6.xx * c250.xy + c249.wz;
			r14.x = r2.z * -gLight0DirY.w;
			r14.y = r1.y * -gLight0DirY.x;
			r14.z = r11.y * -gLight0DirY.y;
			r14.w = r5.y * -gLight0DirY.z;
			r13.x = r2.y * -gLight0DirX.w;
			ps = max(r2.w, r2.w);
		case 44:
			r13.y = r1.x * -gLight0DirX.x;
			ps = -gLight0DirZ.w * ps;
			r12.x = ps;
			r13.z = r11.x * -gLight0DirX.y;
			ps = max(r1.z, r1.z);
			r13.w = r5.x * -gLight0DirX.z;
			ps = -gLight0DirZ.x * ps;
			r12.y = ps;
			r7.y = dot(r0.zyx, r5.zyx);
			ps = max(r11.z, r11.z);
			r20.z = dot(r11.zyx, r11.zyx);
			ps = -gLight0DirZ.y * ps;
			r12.z = ps;
			r20.y = dot(r5.zyx, r5.zyx);
			ps = clamp(rsqrt(abs(r20.z)), FLT_MIN, FLT_MAX);
			r19.w = ps;
		case 45:
			r20.w = dot(r1.zyx, r1.zyx);
			ps = clamp(rsqrt(abs(r20.y)), FLT_MIN, FLT_MAX);
			r6.z = ps;
			r17.z = saturate(r7.y * r6.z);
			ps = clamp(rsqrt(abs(r20.w)), FLT_MIN, FLT_MAX);
			r19.z = ps;
			r20.x = dot(r2.wzy, r2.wzy);
			ps = max(r5.z, r5.z);
			r13.xyzw = r14.wzxy + r13.wzxy;
			ps = -gLight0DirZ.z * ps;
			r12.w = ps;
			r17.xyw = r19.zzz * r1.xyz + r3.xyz;
			r18.yzw = r19.www * r11.xyz + r3.xyz;
		case 46:
			r14.xyzw = saturate(-r20.xywz * gLight0InvDistSqr.wzxy + c252.yyyy);
			r21.xyz = r6.zzz * r5.xyz + r3.xyz;
			r5.xyzw = r13.yzwx + r12.zxyw;
			r13.w = saturate(r5.w * r6.z);
			r15.xyzw = -gLight0FalloffExponent.wzyx + c252.yyyy;
			r12.xyz = r7.zzz * r8.xyz;
		case 47:
			r13.x = dot(r0.zyx, r2.wzy);
			r13.y = dot(r0.zyx, r11.zyx);
			r13.z = dot(r0.zyx, r1.zyx);
			r16.x = dot(r3.zyx, r21.zyx);
			r16.y = dot(r21.zyx, r0.zyx);
			r15.xyzw = r15.xyzw * r14.xywz + gLight0FalloffExponent.wzyx;
		case 48:
			r7.y = dot(r18.wzy, r18.wzy);
			r6.z = dot(r17.wyx, r17.wyx);
			ps = clamp(rsqrt(abs(r7.y)), FLT_MIN, FLT_MAX);
			r1.x = ps;
			r7.y = dot(r21.zyx, r21.zyx);
			ps = clamp(rsqrt(abs(r6.z)), FLT_MIN, FLT_MAX);
			r1.y = ps;
			r11.x = dot(r3.zyx, r18.wzy);
			ps = clamp(rcp(r15.w), FLT_MIN, FLT_MAX);
			r18.x = ps;
			r11.y = dot(r18.wzy, r0.zyx);
			ps = clamp(rcp(r15.z), FLT_MIN, FLT_MAX);
			r18.y = ps;
			r11.z = dot(r3.zyx, r17.wyx);
			ps = clamp(rcp(r15.y), FLT_MIN, FLT_MAX);
			r18.z = ps;
		case 49:
			r11.w = dot(r17.wyx, r0.zyx);
			ps = clamp(rcp(r15.x), FLT_MIN, FLT_MAX);
			r18.w = ps;
			r1.xyzw = saturate(r11.wxyz * r1.yxxy);
			r15.xy = -r1.yw + c252.yy;
			ps = max(r14.z, r14.z);
			r6.z = r15.y * r15.y;
			ps = saturate(r18.x * ps);
			r11.x = ps;
			r6.z = r6.z * r15.y;
			ps = max(r14.w, r14.w);
			r6.z = r6.z * r15.y;
			ps = saturate(r18.y * ps);
			r11.y = ps;
		case 50:
			r19.y = r6.z * r15.y;
			ps = clamp(rsqrt(abs(r20.x)), FLT_MIN, FLT_MAX);
			r19.x = ps;
			r14.w = r19.y * r2.x + r0.w;
			r17.xyw = saturate(r13.xyz * r19.xwz);
			ps = max(r14.y, r14.y);
			r13.xyz = saturate(r5.yzx * r19.xzw);
			ps = saturate(r18.z * ps);
			r11.z = ps;
			r5.xyz = r19.xxx * r2.yzw + r3.xyz;
			r16.z = dot(r3.zyx, r5.zyx);
			ps = max(r14.x, r14.x);
		case 51:
			r16.w = dot(r5.zyx, r0.zyx);
			ps = saturate(r18.w * ps);
			r11.w = ps;
			r6.z = dot(r5.zyx, r5.zyx);
			ps = clamp(rsqrt(abs(r7.y)), FLT_MIN, FLT_MAX);
			r5.x = ps;
			r13.xyzw = saturate(r13.xwyz * gLight0ConeScale.wzxy + gLight0ConeOffset.wzxy);
			r13.xyzw = r17.xyzw * r13.xwyz;
			ps = clamp(rsqrt(abs(r6.z)), FLT_MIN, FLT_MAX);
			r5.y = ps;
			r16.xyzw = saturate(r16.xyzw * r5.xxyy);
			ps = max(r1.z, r1.z);
			r7.y = ps;
			r17.xyzw = r13.xywz * r11.wyxz;
			ps = c249.z + r7.y;
			r7.y = ps;
		case 52:
			r5.x = dot(r17.xwzy, gLight0ColB.wzxy);
			ps = c249.z + r1.x;
			r6.z = ps;
			r5.y = dot(r17.xwzy, gLight0ColR.wzxy);
			ps = clamp(log2(abs(r7.y)), FLT_MIN, FLT_MAX);
			r1.x = ps;
			r1.yz = r16.yw + c249.zz;
			ps = clamp(log2(abs(r6.z)), FLT_MIN, FLT_MAX);
			r1.w = ps;
			r5.z = dot(r17.xwzy, gLight0ColG.wzxy);
			ps = clamp(log2(abs(r1.y)), FLT_MIN, FLT_MAX);
			r1.y = ps;
			r15.zw = -r16.xz + c252.yy;
			ps = clamp(log2(abs(r1.z)), FLT_MIN, FLT_MAX);
			r1.z = ps;
			r1.xyzw = r10.wwww * r1.xyzw;
		case 53:
			r14.xyz = r15.xzw * r15.xzw;
			ps = exp2(r1.x);
			r1.x = ps;
			r14.xyz = r14.xyz * r15.xzw;
			ps = exp2(r1.y);
			r1.y = ps;
			r14.xyz = r14.xyz * r15.xzw;
			ps = exp2(r1.z);
			r1.z = ps;
			r14.xyz = r14.xyz * r15.xzw;
			ps = exp2(r1.w);
			r1.w = ps;
			r14.xyz = r14.zxy * r2.xxx + r0.www;
			r1.xyzw = r14.wxyz * r1.wzxy;
		case 54:
			r1.xyzw = r1.yzwx * r13.xyzw;
			r1.xyzw = r1.xyzw * r11.wyzx;
			r5.xyz = r12.zxy * r5.xyz;
			ps = max(r1.w, r1.w);
			r6.z = ps;
			r11.xyz = r1.xzy * r10.xxx;
			ps = c250.x * r6.z;
			r6.z = ps;
			r11.w = r6.z * r3.w;
			r1.x = dot(r11.xywz, gLight0ColR.wzxy);
		case 55:
			r1.y = dot(r11.xywz, gLight0ColG.wzxy);
			r1.z = dot(r11.xywz, gLight0ColB.wzxy);
			r12.xyz = r1.xzy * r4.zzz;
		case 56:
			pc = 58;
			continue;
		case 57:
			r5.xz = -abs(r6.xx) > c252.xx;
			r12.xyz = -abs(r6.xxx) > c252.xxx;
		case 58:
			r6.z = r10.y > c251.y;
			p0 = r6.z != 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 59:
			if (!p0)
			{
				pc = 79;
				continue;
			}
		case 60:
			p0 = -abs(r10.z) >= 0.0;
			ps = p0 ? 0.0 : 1.0;
		case 61:
			if (!p0)
			{
				pc = 64;
				continue;
			}
		case 62:
			r10.x = -r6.y + gLight1PosX.y;
			ps = gLight1PosX.x - r6.y;
			r1.x = ps;
			r11.x = -r6.y + gLight1PosX.w;
			ps = gLight1PosX.z - r6.y;
			r2.y = ps;
			r10.y = -r6.w + gLight1PosY.y;
			ps = gLight1PosY.x - r6.w;
			r1.y = ps;
			r11.y = -r6.w + gLight1PosY.w;
			ps = gLight1PosY.z - r6.w;
			r2.z = ps;
			r10.z = -r7.w + gLight1PosZ.y;
			ps = gLight1PosZ.x - r7.w;
			r1.z = ps;
			r11.z = -r7.w + gLight1PosZ.w;
			ps = gLight1PosZ.z - r7.w;
			r2.w = ps;
		case 63:
			pc = 68;
			continue;
		case 64:
			r1.xyzw = max(gLight1CapsuleExtent.xyzw, c244.zzzz);
			r11.xyzw = r6.yyyy + -gLight1PosX.wxyz;
			ps = clamp(rcp(r1.x), FLT_MIN, FLT_MAX);
			r1.x = ps;
			r13.xyzw = r6.wwww + -gLight1PosY.wxyz;
			ps = clamp(rcp(r1.y), FLT_MIN, FLT_MAX);
			r1.y = ps;
			r10.xyzw = r7.wwww + -gLight1PosZ.wxyz;
			ps = clamp(rcp(r1.z), FLT_MIN, FLT_MAX);
			r1.z = ps;
			r10.xyzw = r10.yzwx * gLight1DirZ.xyzw;
			ps = clamp(rcp(r1.w), FLT_MIN, FLT_MAX);
			r1.w = ps;
			r10.xyzw = r13.xwyz * gLight1DirY.wzxy + r10.wzxy;
		case 65:
			r10.xyzw = r11.yxzw * gLight1DirX.xwyz + r10.zxwy;
			r1.xyzw = saturate(r10.xzwy * r1.xyzw);
			r10.xyzw = r1.xyzw * gLight1CapsuleExtent.xyzw;
			r13.xyzw = r10.xyzw * gLight1DirZ.xyzw + gLight1PosZ.xyzw;
			r1.xyzw = r10.zxyw * gLight1DirY.zxyw + gLight1PosY.zxyw;
			r10.xyzw = r10.yxzw * gLight1DirX.yxzw + gLight1PosX.yxzw;
		case 66:
			r2.y = r10.z + -r6.y;
			ps = max(r10.w, r10.w);
			r10.x = r10.x + -r6.y;
			ps = -r6.y + ps;
			r11.x = ps;
			r11.y = r1.w + -r6.w;
			ps = max(r10.y, r10.y);
			r2.z = r1.x + -r6.w;
			ps = -r6.y + ps;
			r1.x = ps;
			r1.y = r1.y + -r6.w;
			ps = max(r1.z, r1.z);
			r11.z = r13.w + -r7.w;
			ps = -r6.w + ps;
			r10.y = ps;
		case 67:
			r10.z = r13.y + -r7.w;
			ps = max(r13.z, r13.z);
			r1.z = r13.x + -r7.w;
			ps = -r7.w + ps;
			r2.w = ps;
		case 68:
			r13.xy = r6.xx * c250.xy + c249.wz;
			r21.x = r1.z * -gLight1DirZ.x;
			r21.z = r2.w * -gLight1DirZ.z;
			ps = max(r10.z, r10.z);
			r21.w = r11.z * -gLight1DirZ.w;
			ps = -gLight1DirZ.y * ps;
			r21.y = ps;
			r19.y = r10.y * -gLight1DirY.y;
			ps = max(r1.y, r1.y);
			r19.z = r2.z * -gLight1DirY.z;
			ps = -gLight1DirY.x * ps;
			r19.x = ps;
		case 69:
			r15.x = r1.x * -gLight1DirX.x;
			ps = max(r11.y, r11.y);
			r22.xyzw = -gLight1FalloffExponent.wzyx + c252.yyyy;
			ps = -gLight1DirY.w * ps;
			r19.w = ps;
			r16.xyz = r7.zzz * r8.xyz;
			ps = max(r10.x, r10.x);
			r18.x = dot(r0.zyx, r11.zyx);
			ps = -gLight1DirX.y * ps;
			r15.y = ps;
			r18.y = dot(r0.zyx, r2.wzy);
			ps = max(r2.y, r2.y);
			r18.z = dot(r0.zyx, r1.zyx);
			ps = -gLight1DirX.z * ps;
			r15.z = ps;
		case 70:
			r18.w = dot(r0.zyx, r10.zyx);
			ps = max(r11.x, r11.x);
			r17.y = dot(r10.zyx, r10.zyx);
			ps = -gLight1DirX.w * ps;
			r15.w = ps;
			r17.x = dot(r1.zyx, r1.zyx);
			ps = clamp(rsqrt(abs(r17.y)), FLT_MIN, FLT_MAX);
			r14.y = ps;
			r17.z = dot(r2.wzy, r2.wzy);
			ps = clamp(rsqrt(abs(r17.x)), FLT_MIN, FLT_MAX);
			r14.x = ps;
			r17.w = dot(r11.zyx, r11.zyx);
			ps = clamp(rsqrt(abs(r17.z)), FLT_MIN, FLT_MAX);
			r14.z = ps;
			r15.xyzw = r19.wxzy + r15.wxzy;
			ps = clamp(rsqrt(abs(r17.w)), FLT_MIN, FLT_MAX);
			r14.w = ps;
		case 71:
			r17.xyzw = saturate(-r17.wzyx * gLight1InvDistSqr.wzyx + c252.yyyy);
			r20.xyz = r14.www * r11.xyz + r3.xyz;
			r2.yzw = r14.zzz * r2.yzw + r3.xyz;
			r19.yzw = r14.xxx * r1.xyz + r3.xyz;
			r1.xyz = r14.yyy * r10.xyz + r3.xyz;
			r11.x = dot(r3.zyx, r1.zyx);
		case 72:
			r11.y = dot(r1.zyx, r0.zyx);
			ps = max(r15.x, r15.x);
			r11.z = dot(r3.zyx, r19.wzy);
			ps = r21.w + ps;
			r19.x = ps;
			r11.w = dot(r19.wzy, r0.zyx);
			ps = max(r15.z, r15.z);
			r6.z = dot(r19.wzy, r19.wzy);
			ps = r21.z + ps;
			r19.y = ps;
			r15.x = dot(r3.zyx, r2.wzy);
			ps = max(r15.y, r15.y);
			r15.y = dot(r2.wzy, r0.zyx);
			ps = r21.x + ps;
			r19.z = ps;
		case 73:
			r15.z = dot(r3.zyx, r20.zyx);
			ps = max(r15.w, r15.w);
			r10.xyzw = r22.wzyx * r17.wzyx + gLight1FalloffExponent.xyzw;
			r1.x = dot(r1.zyx, r1.zyx);
			ps = r21.y + ps;
			r19.w = ps;
			r7.y = dot(r2.wzy, r2.wzy);
			ps = clamp(rsqrt(abs(r1.x)), FLT_MIN, FLT_MAX);
			r2.y = ps;
			r15.w = dot(r20.zyx, r0.zyx);
			ps = clamp(rsqrt(abs(r7.y)), FLT_MIN, FLT_MAX);
			r1.x = ps;
			r7.y = dot(r20.zyx, r20.zyx);
			ps = clamp(rcp(r10.x), FLT_MIN, FLT_MAX);
			r10.x = ps;
		case 74:
			r18.xyzw = saturate(r18.wzxy * r14.yxwz);
			ps = clamp(rcp(r10.y), FLT_MIN, FLT_MAX);
			r10.y = ps;
			r14.xyzw = saturate(r19.xyzw * r14.wzxy);
			ps = clamp(rcp(r10.z), FLT_MIN, FLT_MAX);
			r10.z = ps;
			r14.xyzw = saturate(r14.zxwy * gLight1ConeScale.xwyz + gLight1ConeOffset.xwyz);
			r14.xyzw = r18.zwyx * r14.ywxz;
			ps = clamp(rcp(r10.w), FLT_MIN, FLT_MAX);
			r10.w = ps;
			r10.xyzw = saturate(r17.wzyx * r10.xyzw);
			ps = clamp(rsqrt(abs(r7.y)), FLT_MIN, FLT_MAX);
			r1.y = ps;
			r1.xyzw = saturate(r15.zxyw * r1.yxxy);
			ps = clamp(rsqrt(abs(r6.z)), FLT_MIN, FLT_MAX);
			r2.z = ps;
		case 75:
			r11.xyzw = saturate(r11.xyzw * r2.yyzz);
			r15.xy = -r11.xz + c252.yy;
			r2.zw = r1.zw + c249.zz;
			ps = max(r1.y, r1.y);
			r6.z = ps;
			r11.xw = r11.yw + c249.zz;
			ps = c252.y - r6.z;
			r15.z = ps;
			r17.xyzw = r14.xwzy * r10.wyxz;
			ps = clamp(log2(abs(r11.x)), FLT_MIN, FLT_MAX);
			r11.x = ps;
			r2.y = dot(r17.xwzy, gLight1ColB.wzxy);
			ps = clamp(log2(abs(r2.z)), FLT_MIN, FLT_MAX);
			r11.y = ps;
		case 76:
			r2.z = dot(r17.xwzy, gLight1ColG.wzxy);
			ps = clamp(log2(abs(r2.w)), FLT_MIN, FLT_MAX);
			r11.z = ps;
			r2.w = dot(r17.xwzy, gLight1ColR.wzxy);
			ps = clamp(log2(abs(r11.w)), FLT_MIN, FLT_MAX);
			r11.w = ps;
			r5.xyz = r16.zxy * r2.ywz + r5.xyz;
			r11.xyzw = r13.yyyy * r11.wxyz;
			ps = c252.y - r1.x;
			r15.w = ps;
			r1.xyzw = r15.ywxz * r15.ywxz;
			ps = exp2(r11.x);
			r11.x = ps;
			r1.xyzw = r1.xyzw * r15.ywxz;
			ps = exp2(r11.y);
			r11.y = ps;
		case 77:
			r1.xyzw = r1.xyzw * r15.ywxz;
			ps = exp2(r11.z);
			r11.z = ps;
			r1.xyzw = r1.xyzw * r15.ywxz;
			ps = exp2(r11.w);
			r11.w = ps;
			r1.xyzw = r1.yzwx * r2.xxxx + r0.wwww;
			r2.xyzw = r14.zwyx * r11.xyzw;
			r1.xyzw = r2.wyzx * r1.xyzw;
			r1.xyzw = r1.xyzw * r10.wyzx;
		case 78:
			r2.yzw = r1.yzx * r13.xxx;
			ps = c250.x * r1.w;
			r6.z = ps;
			r2.x = r6.z * r3.w;
			r1.x = dot(r2.wzxy, gLight1ColB.wzxy);
			r1.y = dot(r2.wzxy, gLight1ColG.wzxy);
			r1.z = dot(r2.wzxy, gLight1ColR.wzxy);
			r12.xyz = r1.zxy * r4.zzz + r12.xyz;
		case 79:
			ps = gLightArtificialIntAmbient1.w * r0.x;
			r2.y = ps;
			r6.z = r0.z + gLightNaturalAmbient0.w;
			ps = gLightArtificialExtAmbient0.w * r0.y;
			r2.z = ps;
			r13.y = globalFogParams(1).x * c254.w;
			ps = saturate(c250.z * r6.x);
			r14.y = ps;
			r7.y = dot(-r3.zxy, r0.zxy);
			ps = saturate(c250.w * r6.x);
			r14.z = ps;
			ps = max(r7.w, r7.w);
			r6.x = ps;
			r1.xzw = r6.ywx + -gViewInverse(3).xyz;
			ps = gLightNaturalAmbient1.w * r6.z;
			r6.z = ps;
		case 80:
			r6.x = dot(r1.wxz, r1.wxz);
			ps = c252.y - r7.x;
			r10.y = ps;
			r2.x = min(r7.y, c252.x);
			ps = sqrt(abs(r6.x));
			r6.y = ps;
			r7.yw = r2.xy + r2.xz;
			ps = -globalFogParams(0).x - -r6.y;
			r6.y = ps;
			r15.xyz = -r7.yyy * r0.zxy + -r3.zxy;
			r1.y = max(r6.y, c252.x);
			ps = c252.y - r7.z;
			r10.z = ps;
			r3.x = abs(r15.x) + c252.y;
			ps = clamp(rsqrt(abs(r6.x)), FLT_MIN, FLT_MAX);
			r6.x = ps;
		case 81:
			r2.xyzw = r1.yxzw * r6.xxxx;
			ps = -globalFogParams(2).x - -r1.y;
			r6.x = ps;
			r13.x = saturate(dot(r2.wyz, -gDirectionalLight.zxy));
			ps = max(r2.x, r2.x);
			r13.zw = max(r6.xz, c252.xx);
			ps = r1.w * ps;
			r6.x = ps;
			r6.z = abs(r6.x) > c248.z;
			ps = globalFogParams(1).w * r1.y;
			r6.y = ps;
			r11.yzw = r13.www * gLightArtificialExtAmbient0.xyz + gLightArtificialExtAmbient1.xyz;
			r2.xy = r13.xy * r13.xz;
			ps = globalFogParams(2).z * r6.x;
			r14.w = ps;
		case 82:
			r2.x = r2.x * r2.x;
			ps = exp2(r2.y);
			r14.x = ps;
			r6.xw = -r14.wy * c251.xy;
			ps = clamp(rcp(r14.w), FLT_MIN, FLT_MAX);
			r10.x = ps;
			r2.y = r6.w + c251.y;
			ps = exp2(r6.x);
			r6.x = ps;
			r2.zw = -r14.xy + c252.yy;
			ps = c252.y - r6.x;
			r11.x = ps;
			r11.xyzw = r11.xyzw * r10.xyyy;
			ps = r2.x * r2.x;
			r7.y = ps;
			r6.x = select(r6.z > 0.0, r11.x, c252.y);
		case 83:
			r15.w = r6.y * r6.x;
			ps = r2.y * r2.w;
			r0.w = ps;
			r6.xyzw = r15.yyzw * c254.xyzw;
			ps = clamp(rcp(r3.x), FLT_MIN, FLT_MAX);
			r3.x = ps;
			r3.yzw = -r6.zxy * r3.xxx + c253.zxy;
			r3.x = select(r15.x > 0.0, r3.z, r3.w);
			r3.xyz = tfetch2D(ReflectionSampler_Texture2DDescriptorIndex, ReflectionSampler_SamplerDescriptorIndex, r3.xy, float2(0, 0)).xyz;
		case 84:
		case 85:
			r15.yzw = abs(r3.xyz) * abs(r3.xyz);
			ps = max(r4.y, r4.y);
			r15.x = ps;
			r3.xyz = r4.zzz * r12.xyz + r9.zxy;
			r3.xyz = r7.zzz * r5.zxy + r3.zyx;
			r5.xyz = r15.yzw * r15.yzw;
			ps = max(r4.x, r4.x);
			r15.y = ps;
			r5.xyz = r5.xyz * c245.xxx;
			ps = max(r15.x, r15.y);
			r0.w = ps;
			r5.xyz = r5.xyz * r0.www;
		case 86:
			r7.w = saturate(r0.z * gLightArtificialExtAmbient1.w + r7.w);
			r0.xyz = r5.xyz * c247.zzz;
			r5.xyz = r5.xyz + -r0.xyz;
			r0.xyz = r14.zzz * r5.xzy + r0.xzy;
			r9.xyz = r13.www * gLightArtificialIntAmbient0.xyz + gLightArtificialIntAmbient1.xyz;
			r5.xyz = r13.www * gLightNaturalAmbient0.xyz + gLightNaturalAmbient1.xyz;
		case 87:
			r5.xyz = r7.www * gDirectionalAmbientColour.xyz + r5.xyz;
			r6.xyz = r7.yyy * globalFogColor.xyz + globalFogColorE.xyz;
			r9.xyz = r9.xyz * r7.xxx + r11.yzw;
			r4.yzw = r4.yyy * r9.xyz;
			r4.xyz = r4.xxx * r5.xyz + r4.yzw;
			r7.xyz = r4.xzy * r7.zzz;
			ps = saturate(exp2(r6.w));
			r6.w = ps;
		case 88:
			r7.xyz = r7.xyz * r8.xzy + r3.zyx;
			r7.xyz = r0.xyz * r10.zzz + r7.xyz;
			r6.w = -r6.w + c252.y;
			ps = c254.w * r1.y;
			r7.w = ps;
			r6.w = r6.w * globalFogParams(2).y;
			ps = max(r7.w, r7.w);
			r0.x = -r6.w + c252.y;
			ps = -globalFogParams(1).z * ps;
			r7.w = ps;
			r0.y = r0.x * globalFogParams(1).y;
			ps = exp2(r7.w);
			r0.x = ps;
		case 89:
			r6.w = saturate(r0.y * r2.z + r6.w);
			r0.xy = -r0.xy + c252.yy;
			r6.xyz = r0.xxx * r6.xyz + globalFogColorN.xyz;
			r6.xyz = r0.yyy * r6.yxz;
			ps = max(gInvColorExpBias.x, gInvColorExpBias.x);
			r0.x = r6.y + globalFogColor.w;
			ps = globalScalars.x * ps;
			r7.w = ps;
			r0.z = r6.z + globalFogColorN.w;
			ps = globalFogColorE.w + r6.x;
			r0.y = ps;
		case 90:
			r6.xyz = -r7.xzy + r0.xyz;
			ps = max(r7.w, r7.w);
			r6.xyz = r6.xyz * r6.www + r7.xzy;
			oC0.xyz = r6.xyz * globalScalars3.zzz;
			ps = r8.w * ps;
			oC0.w = ps;
			[branch] if (g_SpecConstants() & SPEC_CONSTANT_ALPHA_TEST)			{				clip(oC0.w - g_AlphaThreshold);
			}			break;
		case 91:
			break;
		}
		break;
	}
}