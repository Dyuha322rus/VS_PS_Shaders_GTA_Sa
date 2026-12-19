// Source: normal_spec_detail_tnt.fxc -> PS_Textured_Four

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
	float4 c244 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c245 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c246 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c247 = asfloat(uint4(0x358637BD, 0xC0000000, 0x43A00000, 0x0));
	float4 c248 = asfloat(uint4(0x38D1B717, 0x0, 0x3F600000, 0x40000000));
	float4 c249 = asfloat(uint4(0x3FB8AA3B, 0x40800000, 0x3EFF6666, 0x322BCC77));
	float4 c250 = asfloat(uint4(0x3F200000, 0x40C9999A, 0xBF800000, 0x3EC00000));
	float4 c251 = asfloat(uint4(0xC3FA0000, 0x3F800000, 0x3A83126F, 0x3EA2F984));
	float4 c252 = asfloat(uint4(0x3A2EC33E, 0x3AE8CF59, 0x3E000000, 0x45200000));
	float4 c253 = asfloat(uint4(0x3E800000, 0x44200000, 0x41700000, 0x42000000));
	float4 c254 = asfloat(uint4(0xBE800000, 0x3E800000, 0x3F000000, 0x3F400000));
	float4 c255 = asfloat(uint4(0x440B8000, 0x40400000, 0x3A03126F, 0x3C23D70A));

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

	r9.xyzw = r5.zzzz + -gLight0PosZ.xzwy;
	r10.xyzw = r5.xxxx + -gLight0PosX.xzwy;
	r9.xyzw = r9.xzyw * gLight0DirZ.xwzy;
	r9.xyzw = r10.xywz * gLight0DirX.xzyw + r9.xzwy;
	r10.xyzw = r5.yyyy + -gLight0PosY.xzwy;
	r9.xyzw = r10.xwzy * gLight0DirY.xywz + r9.xzwy;
	r10.xyzw = max(gLight0CapsuleExtent.xyzw, c247.xxxx);
	ps = clamp(rcp(r10.y), FLT_MIN, FLT_MAX);
	r2.w = ps;
	r28.zw = r6.xy * globalScalars.zy;
	ps = clamp(rcp(r10.x), FLT_MIN, FLT_MAX);
	r2.x = ps;
	r8.xyz = -r5.xyz + gViewInverse(3).xyz;
	ps = clamp(rcp(r10.w), FLT_MIN, FLT_MAX);
	r2.y = ps;
	r0.z = dot(r8.zxy, r8.zxy);
	ps = clamp(rcp(r10.z), FLT_MIN, FLT_MAX);
	r2.z = ps;
	r9.xyzw = saturate(r9.xzwy * r2.xyzw);
	ps = clamp(rsqrt(abs(r0.z)), FLT_MIN, FLT_MAX);
	r0.z = ps;
	r10.xyzw = r9.xwzy * gLight0CapsuleExtent.xyzw;
	r9.xyzw = -r5.zzzz + gLight0PosZ.xyzw;
	r15.xyzw = r10.xwyz * gLight0DirZ.xwyz + r9.xwyz;
	r9.xyzw = -r5.xxxx + gLight0PosX.xyzw;
	r23.xyzw = r10.xwyz * gLight0DirX.xwyz + r9.xwyz;
	r9.xyzw = -r5.yyyy + gLight0PosY.xyzw;
	r22.xyzw = r10.xwyz * gLight0DirY.xwyz + r9.xwyz;
	r9.xyzw = r15.xwyz * r15.xwyz;
	r9.xyzw = r23.xywz * r23.xywz + r9.xzyw;
	r19.xyzw = r22.xywz * r22.xywz + r9.xyzw;
	ps = clamp(rsqrt(abs(r19.y)), FLT_MIN, FLT_MAX);
	r17.w = ps;
	r2.xzw = r5.xyz + -gViewInverse(3).xyz;
	ps = clamp(rsqrt(abs(r19.x)), FLT_MIN, FLT_MAX);
	r17.x = ps;
	r12.xyz = r8.xyz * r0.zzz;
	ps = clamp(rsqrt(abs(r19.w)), FLT_MIN, FLT_MAX);
	r17.z = ps;
	r0.z = dot(r2.wxz, r2.wxz);
	ps = clamp(rsqrt(abs(r19.z)), FLT_MIN, FLT_MAX);
	r17.y = ps;
	r27.xyzw = r15.xzwy * r17.xzyw + r12.zzzz;
	r20.xyzw = r23.xzwy * r17.xzyw + r12.xxxx;
	ps = sqrt(abs(r0.z));
	r0.w = ps;
	r0.w = r0.w + -globalFogParams(0).x;
	ps = clamp(rsqrt(abs(r0.z)), FLT_MIN, FLT_MAX);
	r0.z = ps;
	r2.y = max(r0.w, c248.y);
	r10.xyzw = r2.yxzw * r0.zzzz;
	r0.zw = r0.xy * detailSettings.zw;
	r0.zw = tfetch2D(DetailSampler_Texture2DDescriptorIndex, DetailSampler_SamplerDescriptorIndex, r0.zw, float2(0, 0)).xy;
	r0.zw = r0.zw * c248.ww + c250.zz;
	r7.w = r10.x * r2.w;
	ps = max(-r0.z, -r0.z);
	r2.zw = r0.zw * detailSettings.yy;
	ps = detailSettings.x * ps;
	r2.x = ps;
	r13.xyzw = tfetch2D(SpecSampler_Texture2DDescriptorIndex, SpecSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
	r9.yzw = r2.xzw * r13.www;
	ps = max(r13.w, r13.w);
	r6.z = ps;
	r2.w = max(bumpiness.x, c251.z);
	ps = specularFalloffMult.x * r6.z;
	r9.x = ps;
	r0.zw = tfetch2D(BumpSampler_Texture2DDescriptorIndex, BumpSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xy;
	r11.yz = r9.zw + r0.zw;
	ps = max(r13.z, r13.z);
	r6.x = ps;
	r0.zw = r13.xy * r13.xy;
	ps = specMapIntMask.z * r6.x;
	r11.w = ps;
	r11.x = dot(r0.zw, specMapIntMask.xy) + c248.y;
	r6.xyz = r11.yxz + r11.ywz;
	ps = globalFogParams(2).z * r7.w;
	r0.z = ps;
	r2.xz = r6.xz + c250.zz;
	r13.xyzw = r2.xzzx * r2.wwzx;
	r4.xyz = r13.yyy * r4.yzx;
	r11.xyz = r13.xxx * r3.yxz + r4.xzy;
	r2.xzw = r5.zzz * gCSMShaderVars_shared(2).xyz;
	r3.xyz = r5.yyy * gCSMShaderVars_shared(1).xyz + r2.xzw;
	r24.xy = r9.yx + c251.yx;
	r2.z = max(r24.y, c248.y);
	r2.x = r9.x + -r2.z;
	r4.xyw = r5.xxx * gCSMShaderVars_shared(0).yxz + r3.yxz;
	r2.w = dot(r8.zxy, gViewInverse(2).zxy);
	r3.xyz = r2.zxw * c255.xyz;
	r4.z = r4.w + -r3.z;
	r14.xyz = r4.yxz * gCSMShaderVars_shared(5).xyz + gCSMShaderVars_shared(9).xyz;
	r9.xyz = r4.yxz * gCSMShaderVars_shared(4).xyz + gCSMShaderVars_shared(8).xyz;
	r8.xyz = r4.yxz * gCSMShaderVars_shared(6).xyz + gCSMShaderVars_shared(10).xyz;
	r4.xyz = r4.xyz * gCSMShaderVars_shared(7).yxz + gCSMShaderVars_shared(11).yxz;
	r7.w = abs(r7.w) > c255.w;
	ps = max(abs(r14.x), abs(r14.y));
	r5.x = ps;
	r5.w = max(abs(r8.x), abs(r8.y));
	ps = max(abs(r9.x), abs(r9.y));
	r5.y = ps;
	r5.xyw = c249.zzz > r5.wxy;
	ps = max(abs(r4.y), abs(r4.x));
	r9.w = ps;
	r8.xyz = select(r5.xxx > 0.0, r8.yzx, r4.xzy);
	r8.xyz = select(r5.yyy > 0.0, r14.yzx, r8.xyz);
	r9.xyz = select(r5.www > 0.0, r9.xyz, r8.zxy);
	r6.x = select(r5.x > 0.0, c250.x, c248.z);
	r6.x = select(r5.y > 0.0, c250.w, r6.x);
	r6.x = select(r5.w > 0.0, c252.z, r6.x);
	r8.xyz = r9.xyw * c253.yxz;
	r18.z = r8.y + r6.x;
	ps = r3.y + r3.x;
	r18.w = ps;
	r6.x = -r0.z * c249.x;
	ps = c254.z + r9.x;
	r18.x = ps;
	r3.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r18.xz, float2(0, -1)).x;
	r3.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r18.xz, float2(0, 1)).x;
	r3.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r18.xz, float2(-1, 0)).x;
	r3.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r18.xz, float2(1, 0)).x;
	r3.xyzw = -r3.xyzw + c251.yyyy;
	ps = clamp(rcp(r0.z), FLT_MIN, FLT_MAX);
	r0.z = ps;
	r4.xyzw = r3.xwyz >= r9.zzzz;
	ps = c247.z + r8.x;
	r14.x = ps;
	r14.yz = r18.zw * c252.wz;
	r3.xw = frac(r14.xy);
	r3.yz = -r3.xw + c251.yy;
	r11.w = dot(r3.xyzw, r4.ywxz);
	r4.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r18.xz, float2(1, 1)).x;
	r4.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r18.xz, float2(-1, -1)).x;
	r4.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r18.xz, float2(-1, 1)).x;
	r4.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r18.xz, float2(1, -1)).x;
	r4.xyzw = -r4.xyzw + c251.yyyy;
	r4.xyzw = r4.xyzw >= r9.zzzz;
	r4.xyzw = r3.xxyy * r4.xwyz;
	r21.xyzw = r22.xzwy * r17.xzyw + r12.yyyy;
	r3.w = dot(r4.ywzx, r3.zwzw);
	ps = exp2(r6.x);
	r3.x = ps;
	r4.xyzw = r12.zzzz * r27.xwyz;
	ps = r13.w + r13.z;
	r3.z = ps;
	r16.xyzw = r12.xxxx * r20.xwyz + r4.xyzw;
	r3.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r18.xz, float2(0, 0)).x;
	r4.xyz = -r3.yzx + c251.yyy;
	r14.w = r14.z + c254.y;
	ps = sqrt(abs(r4.y));
	r6.x = ps;
	r3.xyz = r6.xxx * r1.yzx;
	r11.xyzw = r11.xyzw + r3.xzyw;
	r6.x = dot(r11.zyx, r11.zyx);
	ps = clamp(rsqrt(abs(r6.x)), FLT_MIN, FLT_MAX);
	r6.x = ps;
	r3.xyz = r11.zxy * r6.xxx;
	ps = specularIntensityMult.x * r6.y;
	r6.z = ps;
	ps = gLightNaturalAmbient0.w + r3.x;
	r6.y = ps;
	ps = gLightNaturalAmbient1.w * r6.y;
	r6.y = ps;
	r3.w = max(r6.y, c248.y);
	r13.xyzw = r3.ywww * gLightArtificialExtAmbient0.wxyz;
	r6.x = r3.z * gLightArtificialIntAmbient1.w + r13.x;
	r25.xyzw = r12.yyyy * r21.xwyz + r16.xyzw;
	r1.xyw = r3.www * gLightArtificialIntAmbient0.xyz + gLightArtificialIntAmbient1.xyz;
	ps = globalScalars2.z * r1.x;
	r5.x = ps;
	ps = globalScalars2.z * r1.y;
	r5.y = ps;
	ps = globalScalars2.z * r1.w;
	r5.w = ps;
	r1.xyz = r13.yzw + gLightArtificialExtAmbient1.xyz;
	ps = max(-globalScalars2.z, -globalScalars2.z);
	ps = c251.y + ps;
	r0.w = ps;
	r1.xyz = r1.xyz * r0.www + r5.xyw;
	r6.x = saturate(r3.x * gLightArtificialExtAmbient1.w + r6.x);
	r0.w = r4.z * r0.z;
	r6.y = r4.x >= r9.z;
	ps = -globalFogParams(2).x - -r2.y;
	r0.z = ps;
	r4.x = saturate(dot(r10.wyz, -gDirectionalLight.zxy));
	ps = globalFogParams(1).w * r2.y;
	r4.y = ps;
	r4.z = select(r7.w > 0.0, r0.w, c251.y);
	r10.xy = r4.xy * r4.xz;
	r10.w = max(r0.z, c248.y);
	r10.z = globalFogParams(1).x * c249.x;
	r7.w = dot(-r12.zxy, r3.xzy);
	ps = r10.x * r10.x;
	r28.x = ps;
	r7.w = min(r7.w, c248.y);
	ps = r10.z * r10.w;
	r28.y = ps;
	r5.xyw = r28.xzw * r28.xzw;
	ps = c249.x * r10.y;
	r10.y = ps;
	r4.xyz = r3.www * gLightNaturalAmbient0.xyz + gLightNaturalAmbient1.xyz;
	r4.xyz = r6.xxx * gDirectionalAmbientColour.xyz + r4.xyz;
	r1.xyz = r5.www * r1.xyz;
	ps = exp2(r28.y);
	r28.w = ps;
	r4.xyz = r5.yyy * r4.xyz + r1.xyz;
	r1.xyz = r12.xyz + -gDirectionalLight.xyz;
	r6.x = dot(r1.zxy, r1.zxy);
	r8.xyw = r3.xyz * r7.www;
	ps = clamp(rsqrt(abs(r6.x)), FLT_MIN, FLT_MAX);
	r6.x = ps;
	r1.xzw = r1.xyz * r6.xxx;
	r6.x = dot(r3.xzy, r1.wxz);
	r8.xyw = r8.xwy * c247.yyy + -r12.zxy;
	ps = saturate(c249.w + r6.x);
	r6.x = ps;
	ps = clamp(log2(r6.x), FLT_MIN, FLT_MAX);
	r0.z = ps;
	ps = max(abs(r8.x), abs(r8.x));
	r9.x = dot(r2.xz, c255.yx) + c249.w;
	r9.yzw = r8.yyw * c254.xyz;
	ps = c251.y + ps;
	r6.x = ps;
	ps = clamp(rcp(r6.x), FLT_MIN, FLT_MAX);
	r0.w = ps;
	r13.xyzw = r9.ywzx * r0.wwwz;
	r29.yzw = -r13.yxz + c254.zwy;
	r29.x = select(r8.x > 0.0, r29.z, r29.w);
	r9.xyzw = r27.xwyz * r27.xwyz;
	r9.xyzw = r20.xzyw * r20.xzyw + r9.xwzy;
	r26.xyzw = r21.xwzy * r21.xwzy + r9.xwyz;
	r1.y = saturate(dot(r12.zxy, r3.xzy));
	ps = clamp(rsqrt(abs(r26.w)), FLT_MIN, FLT_MAX);
	r12.w = ps;
	ps = clamp(rsqrt(abs(r26.z)), FLT_MIN, FLT_MAX);
	r12.z = ps;
	ps = max(r25.w, r25.w);
	r1.z = saturate(dot(r1.wxz, -gDirectionalLight.zxy));
	ps = saturate(r12.z * ps);
	r1.x = ps;
	ps = saturate(exp2(r10.y));
	r1.w = ps;
	r9.xyzw = -r1.xyzw + c251.yyyy;
	ps = clamp(rsqrt(abs(r26.y)), FLT_MIN, FLT_MAX);
	r12.y = ps;
	r1.xyz = r9.xzy * r9.xzy;
	ps = clamp(rsqrt(abs(r26.x)), FLT_MIN, FLT_MAX);
	r12.x = ps;
	r1.xyz = r1.xyz * r9.xzy;
	r11.x = r11.w + r6.y;
	ps = max(r9.w, r9.w);
	r6.x = ps;
	r6.y = saturate(r6.z * r24.x);
	ps = max(-specularFresnel.x, -specularFresnel.x);
	r1.xyz = r1.xyz * r9.xzy;
	ps = c251.y + ps;
	r18.y = ps;
	r1.xyz = r1.xyz * r9.xzy;
	ps = globalFogParams(2).y * r6.x;
	r10.w = ps;
	r16.xyz = r1.zyx * specularFresnel.xxx + r18.yyy;
	r9.w = saturate(r8.z + -c250.y);
	ps = max(r6.y, r6.y);
	r8.xyzw = r3.xxxx * r27.xwyz;
	ps = r16.x * ps;
	r10.x = ps;
	r10.yz = saturate(r18.ww * c252.xy);
	r4.w = -r10.y * c249.y + c249.y;
	r1.xyz = -r10.xyw + c251.yyy;
	r4.xyzw = r4.xzyw * r1.xxxy;
	ps = c249.x * r2.y;
	r2.y = ps;
	ps = globalFogParams(1).y * r1.z;
	r28.x = ps;
	r28.y = saturate(r2.w * gCSMShaderVars_shared(0).w + gCSMShaderVars_shared(1).w);
	r1.yzw = tfetch2D(ReflectionSampler_Texture2DDescriptorIndex, ReflectionSampler_SamplerDescriptorIndex, r29.xy, float2(0, 0)).xyz;
	ps = max(r2.y, r2.y);
	r1.yzw = abs(r1.yzw) * abs(r1.yzw);
	ps = -globalFogParams(1).z * ps;
	r6.x = ps;
	r11.yzw = r1.yzw * r1.yzw;
	r6.x = r18.w + c248.x;
	ps = exp2(r6.x);
	r28.z = ps;
	r9.xyz = r5.xxx * globalFogColor.xyz + globalFogColorE.xyz;
	r2.xyzw = -r28.xzyw + c251.yyyy;
	r11.xyzw = r11.yzwx * c253.wwwx;
	r6.z = r2.z * r9.w + r11.w;
	r0.z = saturate(r28.x * r2.w + r10.w);
	r20.xyzw = r3.zzzz * r20.xzyw + r8.xwzy;
	r8.xyzw = r3.xxxx * r15.xwyz;
	r8.xyzw = r3.zzzz * r23.xywz + r8.xzyw;
	r21.xyzw = r3.yyyy * r21.xzyw + r20.xyzw;
	r20.xyzw = r3.yyyy * r22.xywz + r8.xyzw;
	r1.yzw = saturate(r25.xyz * r12.xyw);
	r8.xyzw = tfetch2D(DiffuseSampler_Texture2DDescriptorIndex, DiffuseSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
	r15.xyzw = r15.xywz * -gLight0DirZ.xwzy;
	r15.xyzw = r23.xyzw * -gLight0DirX.xwyz + r15.xywz;
	r15.xyzw = r22.xyzw * -gLight0DirY.xwyz + r15.xyzw;
	r12.xyzw = saturate(r21.xwyz * r12.xyzw);
	r15.xyzw = saturate(r15.xwyz * r17.xywz);
	r17.xyzw = saturate(r20.xwyz * r17.xzwy);
	r20.xyzw = saturate(-r19.xwzy * gLight0InvDistSqr.xyzw + c251.yyyy);
	r19.xyzw = -gLight0FalloffExponent.xyzw + c251.yyyy;
	r21.xyzw = r19.xyzw * r20.xyzw + gLight0FalloffExponent.xyzw;
	r19.xyzw = r12.ywzx + c248.xxxx;
	r5.z = saturate(r5.z * gCSMShaderVars_shared(3).x + gCSMShaderVars_shared(3).y);
	r0.xyw = -r1.ywz + c251.yyy;
	ps = clamp(log2(abs(r19.w)), FLT_MIN, FLT_MAX);
	r12.x = ps;
	r1.yzw = r0.xyw * r0.xyw;
	ps = clamp(log2(abs(r19.y)), FLT_MIN, FLT_MAX);
	r12.y = ps;
	r1.yzw = r1.yzw * r0.xyw;
	ps = clamp(log2(abs(r19.z)), FLT_MIN, FLT_MAX);
	r12.z = ps;
	r1.yzw = r1.yzw * r0.xyw;
	ps = clamp(log2(abs(r19.x)), FLT_MIN, FLT_MAX);
	r12.w = ps;
	r19.xyzw = r6.xxxx * r12.xywz;
	r1.yzw = r1.wyz * r0.wxy;
	ps = sqrt(r5.z);
	r6.x = ps;
	r18.x = saturate(r6.z * r6.z);
	ps = gCSMShaderVars_shared(3).z * r6.x;
	r6.x = ps;
	r12.x = r6.x * -r18.x;
	ps = exp2(r19.z);
	r0.w = ps;
	r12.yzw = r1.yzw * specularFresnel.xxx;
	ps = exp2(r19.y);
	r0.y = ps;
	r12.xyzw = r18.xyyy + r12.xywz;
	ps = exp2(r19.x);
	r0.x = ps;
	r15.xyzw = saturate(r15.xzwy * gLight0ConeScale.xwyz + gLight0ConeOffset.xwyz);
	r17.xyzw = r17.xwyz * r15.xwzy;
	ps = clamp(rcp(r21.x), FLT_MIN, FLT_MAX);
	r15.x = ps;
	r8.xyzw = r24.xxxx * r8.xyzw;
	ps = clamp(rcp(r21.z), FLT_MIN, FLT_MAX);
	r15.z = ps;
	r7.xyz = r8.xyz * r7.xyz;
	ps = clamp(rcp(r21.w), FLT_MIN, FLT_MAX);
	r15.w = ps;
	r18.xyz = r12.wzy * r0.xyw;
	ps = clamp(rcp(r21.y), FLT_MIN, FLT_MAX);
	r15.y = ps;
	r15.xyzw = saturate(r20.xyzw * r15.xyzw);
	ps = exp2(r19.w);
	r6.x = ps;
	r18.w = r16.z * r6.x;
	r18.xyzw = r18.xyzw * r17.xzwy;
	r17.xyzw = r17.xwzy * r15.xwyz;
	r15.xyzw = r18.xzyw * r15.xwyz;
	r0.x = dot(r17.ywxz, gLight0ColR.wzxy);
	r0.y = dot(r17.ywxz, gLight0ColG.wzxy);
	r0.w = dot(r17.ywxz, gLight0ColB.wzxy);
	ps = exp2(r13.w);
	r6.x = ps;
	r7.xyz = r7.xyz * r7.xyz;
	r13.xyz = r7.xyz * r0.xyw;
	r13.w = saturate(dot(r3.xzy, -gDirectionalLight.zxy));
	r6.z = r16.y * r6.x;
	r3.xyzw = r15.xwyz * r14.wwww;
	r14.x = dot(r3.zyxw, gLight0ColR.wzxy);
	r14.y = dot(r3.zyxw, gLight0ColB.wzxy);
	r14.z = dot(r3.zyxw, gLight0ColG.wzxy);
	r3.xyzw = r13.xzyw * r1.xxxx;
	r14.xyzw = r6.yyyz * r14.xyzw;
	r14.xyzw = r14.xyzw * r6.yyyy;
	r6.xyz = r3.xyz * r1.xxx + r14.xyz;
	r7.w = r14.w * r13.w;
	ps = c251.y - r1.x;
	r1.x = ps;
	r0.xyw = r7.xyz * r3.www + r7.www;
	r0.xyw = r0.xwy * gDirectionalColour.xzy;
	ps = max(r5.y, r5.w);
	r7.w = ps;
	r6.xyz = r0.xyw * r12.xxx + r6.xyz;
	r1.yzw = r11.xyz * r7.www;
	r0.xyw = r1.yzw * c251.www;
	r1.yzw = r1.yzw + -r0.xyw;
	r1.yzw = r10.zzz * r1.ywz + r0.xwy;
	r7.yzw = r4.xzy * r7.xyz + r6.xzy;
	r0.xyw = r2.yyy * r9.xyz + globalFogColorN.xyz;
	ps = max(r8.w, r8.w);
	r6.y = ps;
	ps = max(r2.x, r2.x);
	ps = r0.x * ps;
	r6.x = ps;
	ps = max(r2.x, r2.x);
	ps = r0.y * ps;
	r6.z = ps;
	ps = globalScalars.x * r6.y;
	r6.y = ps;
	ps = gInvColorExpBias.x * r6.y;
	r7.x = ps;
	ps = max(r2.x, r2.x);
	r7.yzw = r1.yzw * r1.xxx + r7.ywz;
	ps = r0.w * ps;
	r6.y = ps;
	ps = globalFogColor.w + r6.x;
	r0.x = ps;
	ps = globalFogColorE.w + r6.z;
	r0.y = ps;
	ps = globalFogColorN.w + r6.y;
	r0.w = ps;
	r6.xyz = -r7.ywz + r0.xyw;
	r6.xyz = r6.xyz * r0.zzz + r7.ywz;
	ps = max(r7.x, r7.x);
	ps = r6.w * ps;
	oC0.w = ps;
	oC0.xyz = r6.xyz * globalScalars3.zzz;
	[branch] if (g_SpecConstants() & SPEC_CONSTANT_ALPHA_TEST)	{		clip(oC0.w - g_AlphaThreshold);
	}	return;
}