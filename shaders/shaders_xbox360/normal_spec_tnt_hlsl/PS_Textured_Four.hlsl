// Source: normal_spec_tnt.fxc -> PS_Textured_Four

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
	float4 c244 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c245 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c246 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c247 = asfloat(uint4(0x3A03126F, 0x3F600000, 0xBF800000, 0xC0000000));
	float4 c248 = asfloat(uint4(0x42000000, 0x3EFF6666, 0x0, 0x358637BD));
	float4 c249 = asfloat(uint4(0x3F200000, 0x3EC00000, 0x40C9999A, 0x322BCC77));
	float4 c250 = asfloat(uint4(0x3E000000, 0x3F800000, 0x45200000, 0x3EA2F984));
	float4 c251 = asfloat(uint4(0x43A00000, 0xC3FA0000, 0x3A2EC33E, 0x3AE8CF59));
	float4 c252 = asfloat(uint4(0x40400000, 0x440B8000, 0x3FB8AA3B, 0x3A83126F));
	float4 c253 = asfloat(uint4(0x3E800000, 0x44200000, 0x41700000, 0x3E000000));
	float4 c254 = asfloat(uint4(0x40800000, 0x3E800000, 0x38D1B717, 0x3C23D70A));
	float4 c255 = asfloat(uint4(0x3F400000, 0x3E800000, 0x3F000000, 0xBE800000));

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

	r2.xyz = r5.zzz * gCSMShaderVars_shared(2).xzy;
	r18.xyz = -r5.xyz + gViewInverse(3).xyz;
	r1.w = dot(r18.zxy, gViewInverse(2).zxy);
	r2.xyz = r5.yyy * gCSMShaderVars_shared(1).xyz + r2.xzy;
	r2.xyw = r5.xxx * gCSMShaderVars_shared(0).yxz + r2.yxz;
	r2.z = -r1.w * c247.x + r2.w;
	r12.xyz = r2.yxz * gCSMShaderVars_shared(6).xyz + gCSMShaderVars_shared(10).xyz;
	r11.xyz = r2.yxz * gCSMShaderVars_shared(5).xyz + gCSMShaderVars_shared(9).xyz;
	r8.xyz = r2.yxz * gCSMShaderVars_shared(4).xyz + gCSMShaderVars_shared(8).xyz;
	r2.xyw = r2.xyz * gCSMShaderVars_shared(7).yxz + gCSMShaderVars_shared(11).yxz;
	r10.z = max(abs(r12.x), abs(r12.y));
	ps = max(abs(r11.x), abs(r11.y));
	r10.y = ps;
	r9.xzw = r5.xyz + -gViewInverse(3).xyz;
	ps = max(abs(r8.x), abs(r8.y));
	r10.x = ps;
	r10.xyz = c248.yyy > r10.zxy;
	ps = max(abs(r2.y), abs(r2.x));
	r2.z = ps;
	r6.z = select(r10.x > 0.0, c249.x, c247.y);
	r2.xyw = select(r10.xxx > 0.0, r12.yxz, r2.xyw);
	r2.xyw = select(r10.zzz > 0.0, r11.yxz, r2.xyw);
	r6.z = select(r10.z > 0.0, c249.y, r6.z);
	r6.z = select(r10.y > 0.0, c253.w, r6.z);
	r2.xyw = select(r10.yyy > 0.0, r8.xyz, r2.yxw);
	r8.xyz = r2.zyx * c253.zxy;
	r2.y = r8.y + r6.z;
	ps = c255.z + r2.x;
	r2.x = ps;
	r26.yz = tfetch2D(BumpSampler_Texture2DDescriptorIndex, BumpSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xy;
	r0.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.xy, float2(0, 0)).x;
	r29.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.xy, float2(1, 1)).x;
	r29.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.xy, float2(-1, -1)).x;
	r29.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.xy, float2(-1, 1)).x;
	r29.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.xy, float2(1, -1)).x;
	r14.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.xy, float2(0, -1)).x;
	r14.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.xy, float2(0, 1)).x;
	r14.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.xy, float2(-1, 0)).x;
	r14.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r2.xy, float2(1, 0)).x;
	r10.xyzw = tfetch2D(SpecSampler_Texture2DDescriptorIndex, SpecSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xzyw;
	r11.xyzw = -r5.zzzz + gLight0PosZ.xyzw;
	r12.xyzw = -r5.xxxx + gLight0PosX.xyzw;
	r13.xyzw = -r5.yyyy + gLight0PosY.xyzw;
	r16.xyzw = r5.yyyy + -gLight0PosY.wzxy;
	r19.xyzw = r5.xxxx + -gLight0PosX.wzxy;
	r15.xyzw = r5.zzzz + -gLight0PosZ.wzxy;
	r0.w = saturate(r5.z * gCSMShaderVars_shared(3).x + gCSMShaderVars_shared(3).y);
	r5.xyzw = max(gLight0CapsuleExtent.xyzw, c248.wwww);
	r6.z = dot(r9.wxz, r9.wxz);
	r17.xy = r10.xz * r10.xz;
	ps = clamp(rcp(r5.x), FLT_MIN, FLT_MAX);
	r5.x = ps;
	r7.w = dot(r18.zxy, r18.zxy);
	ps = clamp(rcp(r5.y), FLT_MIN, FLT_MAX);
	r5.y = ps;
	r15.xyzw = r15.zwyx * gLight0DirZ.xyzw;
	ps = sqrt(r0.w);
	r0.w = ps;
	r2.z = saturate(r1.w * gCSMShaderVars_shared(0).w + gCSMShaderVars_shared(1).w);
	r15.xyzw = r19.zyxw * gLight0DirX.xzwy + r15.xzwy;
	r17.yz = r17.xy * specMapIntMask.xy;
	ps = clamp(rsqrt(abs(r7.w)), FLT_MIN, FLT_MAX);
	r7.w = ps;
	r27.xyz = r18.xyz * r7.www;
	ps = sqrt(abs(r6.z));
	r7.w = ps;
	r15.xyzw = r16.zxwy * gLight0DirY.xwyz + r15.xzwy;
	r7.w = r7.w + -globalFogParams(0).x;
	ps = clamp(rcp(r5.z), FLT_MIN, FLT_MAX);
	r5.z = ps;
	r9.y = max(r7.w, c248.z);
	ps = clamp(rcp(r5.w), FLT_MIN, FLT_MAX);
	r5.w = ps;
	r5.xyzw = saturate(r15.xzwy * r5.xyzw);
	r5.xyzw = r5.xwzy * gLight0CapsuleExtent.xwzy;
	ps = clamp(rsqrt(abs(r6.z)), FLT_MIN, FLT_MAX);
	r6.z = ps;
	r21.xyzw = r5.xwyz * gLight0DirY.xywz + r13.xywz;
	r24.xyzw = r5.xwyz * gLight0DirX.xywz + r12.xywz;
	r19.xyzw = r5.xwyz * gLight0DirZ.xywz + r11.xywz;
	r5.xyzw = r9.yxzw * r6.zzzz;
	r7.w = r5.x * r9.w;
	r11.xyzw = r19.xwyz * r19.xwyz;
	ps = globalFogParams(2).z * r7.w;
	r3.w = ps;
	r11.xyzw = r24.xzwy * r24.xzwy + r11.xwyz;
	r11.xyzw = r21.xzwy * r21.xzwy + r11.xyzw;
	r1.w = -r3.w * c252.z;
	ps = max(r10.w, r10.w);
	r6.z = ps;
	r16.y = r9.y * globalFogParams(1).w;
	ps = exp2(r1.w);
	r2.x = ps;
	r1.w = r9.y * c252.z;
	ps = clamp(rsqrt(abs(r11.x)), FLT_MIN, FLT_MAX);
	r13.x = ps;
	r1.w = r1.w * -globalFogParams(1).z;
	ps = clamp(rsqrt(abs(r11.z)), FLT_MIN, FLT_MAX);
	r13.y = ps;
	r4.w = saturate(dot(r5.wyz, -gDirectionalLight.zxy));
	ps = clamp(rsqrt(abs(r11.w)), FLT_MIN, FLT_MAX);
	r13.z = ps;
	r28.x = r4.w * r4.w;
	ps = clamp(rsqrt(abs(r11.y)), FLT_MIN, FLT_MAX);
	r13.w = ps;
	r22.xyzw = r21.xzwy * r13.xwyz + r27.yyyy;
	r23.xyzw = r24.xzwy * r13.xwyz + r27.xxxx;
	r7.w = abs(r7.w) > c254.w;
	ps = c250.y - r2.x;
	r28.y = ps;
	r20.xyzw = r19.xzwy * r13.xwyz + r27.zzzz;
	r5.xyzw = r20.xwyz * r20.xwyz;
	ps = c250.y - r2.z;
	r28.z = ps;
	r12.xyzw = r27.zzzz * r20.xwyz;
	ps = clamp(rcp(r3.w), FLT_MIN, FLT_MAX);
	r28.w = ps;
	r16.xw = r28.xy * r28.xw;
	ps = specularFalloffMult.x * r6.z;
	r8.w = ps;
	r5.xyzw = r23.xzwy * r23.xzwy + r5.xwyz;
	r12.xyzw = r27.xxxx * r23.xzwy + r12.xwyz;
	r25.xyzw = r27.yyyy * r22.xzwy + r12.xyzw;
	r5.xyzw = r22.xzwy * r22.xzwy + r5.xyzw;
	r16.z = select(r7.w > 0.0, r16.w, c250.y);
	r10.xz = r8.zw + c251.xy;
	ps = max(-specularFresnel.x, -specularFresnel.x);
	r15.y = max(r10.z, c248.z);
	ps = c250.y + ps;
	r12.x = ps;
	r15.x = r8.w + -r15.y;
	ps = max(r10.y, r10.y);
	r7.w = ps;
	r18.xyzw = -r14.xyzw + c250.yyyy;
	ps = specMapIntMask.z * r7.w;
	r14.z = ps;
	r29.xyzw = -r29.xyzw + c250.yyyy;
	ps = gCSMShaderVars_shared(3).z * r0.w;
	r3.w = ps;
	r29.xyzw = r29.xyzw >= r2.wwww;
	ps = c250.z * r2.y;
	r10.y = ps;
	r30.xyzw = r18.xwyz >= r2.wwww;
	ps = r16.x * r16.x;
	r15.z = ps;
	r10.xw = frac(r10.xy);
	ps = r16.y * r16.z;
	r15.w = ps;
	r18.xyz = r15.zzz * globalFogColor.xyz + globalFogColorE.xyz;
	r10.yz = -r10.xw + c250.yy;
	ps = -globalFogParams(2).x - -r9.y;
	r4.w = ps;
	r16.z = dot(r15.xy, c252.xy) + c249.w;
	r2.xyz = r15.xyw * c252.xyz;
	ps = clamp(rsqrt(abs(r5.x)), FLT_MIN, FLT_MAX);
	r15.x = ps;
	r7.w = dot(r10.xyzw, r30.ywxz);
	ps = clamp(rsqrt(abs(r5.w)), FLT_MIN, FLT_MAX);
	r15.y = ps;
	r9.xyzw = r10.xxyy * r29.xwyz;
	ps = clamp(rsqrt(abs(r5.y)), FLT_MIN, FLT_MAX);
	r15.z = ps;
	r6.z = dot(r9.ywzx, r10.zwzw);
	ps = clamp(rsqrt(abs(r5.z)), FLT_MIN, FLT_MAX);
	r15.w = ps;
	r5.z = r7.w + r6.z;
	ps = saturate(exp2(r2.z));
	r0.w = ps;
	r10.xyz = r27.xyz + -gDirectionalLight.xyz;
	ps = saturate(-c249.z - -r8.x);
	r6.z = ps;
	r5.x = dot(r10.zxy, r10.zxy);
	ps = max(r28.z, r28.z);
	r8.xyzw = saturate(r25.xwyz * r15.xyzw);
	ps = r6.z * ps;
	r17.w = ps;
	r8.xyzw = -r8.xwyz + c250.yyyy;
	ps = r2.x + r2.y;
	r2.x = ps;
	r9.xyzw = r8.xwyz * r8.xwyz;
	ps = max(r2.x, r2.x);
	r9.xyzw = r9.xyzw * r8.xwyz;
	ps = c250.x * ps;
	r5.y = ps;
	r9.xyzw = r9.xzyw * r8.xywz;
	ps = c250.y - r0.w;
	r6.z = ps;
	r2.yz = r9.wz * r8.zw;
	ps = c250.y - r0.z;
	r7.w = ps;
	r0.z = r7.w >= r2.w;
	ps = max(r2.x, r2.x);
	r0.z = r5.z + r0.z;
	ps = c250.y * ps;
	r5.z = ps;
	r17.x = r0.z * c255.y;
	ps = specularFresnel.x * r2.y;
	r14.x = ps;
	r12.yz = r17.xy + r17.wz;
	ps = specularFresnel.x * r2.z;
	r14.y = ps;
	r2.yzw = r12.xxz + r14.xyz;
	ps = clamp(rsqrt(abs(r5.x)), FLT_MIN, FLT_MAX);
	r0.z = ps;
	r14.z = max(bumpiness.x, c252.w);
	ps = saturate(c251.z * r2.x);
	r17.y = ps;
	r9.zw = r6.xy * globalScalars.zy;
	ps = saturate(c251.w * r2.x);
	r17.z = ps;
	r18.w = max(r4.w, c248.z);
	ps = max(-r17.y, -r17.y);
	r25.xyz = r10.xyz * r0.zzz;
	ps = c254.x * ps;
	r5.x = ps;
	r0.w = saturate(dot(r25.zxy, -gDirectionalLight.zxy));
	ps = saturate(r12.y * r12.y);
	r26.x = ps;
	r8.zw = r9.xy * r8.xy;
	ps = max(r3.w, r3.w);
	r10.xyw = r5.xzy + c254.xzy;
	ps = -r26.x * ps;
	r26.w = ps;
	r5.xyw = r26.yzx + r26.yzw;
	r14.xy = r5.xy + c247.zz;
	r26.xyzw = r14.xyyx * r14.zzyx;
	r14.x = r26.w + r26.z;
	ps = globalFogParams(2).y * r6.z;
	r14.y = ps;
	r6.xy = -r14.xy + c250.yy;
	r16.y = r6.y * globalFogParams(1).y;
	ps = sqrt(abs(r6.x));
	r6.x = ps;
	r6.xyz = r6.xxx * r1.yxz;
	r6.xyz = r26.yyy * r4.yzx + r6.xzy;
	r1.xyz = r26.xxx * r3.yzx + r6.xyz;
	r6.x = dot(r1.yzx, r1.yzx);
	ps = exp2(r1.w);
	r16.x = ps;
	r26.xy = -r16.xy + c250.yy;
	ps = clamp(rsqrt(abs(r6.x)), FLT_MIN, FLT_MAX);
	r6.x = ps;
	r3.xyz = r1.yxz * r6.xxx;
	r0.z = saturate(dot(r27.zxy, r3.xzy));
	r6.x = dot(-r27.zxy, r3.xzy);
	ps = max(globalFogParams(1).x, globalFogParams(1).x);
	r6.x = min(r6.x, c248.z);
	ps = c252.z * ps;
	r26.z = ps;
	r6.xyz = r3.xyz * r6.xxx;
	ps = c250.y - r0.z;
	r9.x = ps;
	r6.xyz = r6.zyx * c247.www + -r27.xyz;
	r1.x = abs(r6.z) + c250.y;
	ps = c250.y - r0.w;
	r9.y = ps;
	r27.xyzw = r26.xxxz * r18.xzyw;
	ps = c255.w * r6.x;
	r1.y = ps;
	r18.xyzw = r9.xyzw * r9.xyzw;
	ps = c255.y * r6.x;
	r1.z = ps;
	r0.zw = r18.xy * r9.xy;
	ps = c255.z * r6.y;
	r1.w = ps;
	r0.zw = r0.zw * r9.xy;
	ps = clamp(rcp(r1.x), FLT_MIN, FLT_MAX);
	r1.x = ps;
	r4.yzw = -r1.wyz * r1.xxx + c255.zxy;
	r4.x = select(r6.z > 0.0, r4.z, r4.w);
	r8.xy = r0.zw * r9.xy;
	ps = saturate(specularIntensityMult.x * r2.w);
	r0.z = ps;
	r12.xyzw = r8.wzyx * specularFresnel.xxxx + r12.xxxx;
	r17.x = r0.z * r12.w;
	ps = exp2(r27.w);
	r17.w = ps;
	r1.xzw = -r17.xwy + c250.yyy;
	r6.x = r10.x * r1.w;
	r5.xyz = tfetch2D(ReflectionSampler_Texture2DDescriptorIndex, ReflectionSampler_SamplerDescriptorIndex, r4.xy, float2(0, 0)).xyz;
	r4.xyzw = tfetch2D(DiffuseSampler_Texture2DDescriptorIndex, DiffuseSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
	r28.xyzw = -gLight0FalloffExponent.xyzw + c250.yyyy;
	ps = abs(r5.x) * abs(r5.x);
	r0.x = ps;
	r9.xyz = r4.xyz * r7.xyz;
	ps = abs(r5.y) * abs(r5.y);
	r0.y = ps;
	r7.xyzw = r19.xywz * -gLight0DirZ.xyzw;
	ps = abs(r5.z) * abs(r5.z);
	r0.w = ps;
	r7.xyzw = r24.xzyw * -gLight0DirX.xwyz + r7.xwyz;
	r8.xyzw = r21.xzyw * -gLight0DirY.xwyz + r7.xyzw;
	r11.xyzw = saturate(-r11.xwzy * gLight0InvDistSqr.xyzw + c250.yyyy);
	r7.xyzw = r28.xyzw * r11.xyzw + gLight0FalloffExponent.xyzw;
	r4.xyz = r9.xyz * r9.xyz;
	ps = clamp(rcp(r7.x), FLT_MIN, FLT_MAX);
	r7.x = ps;
	r0.xyw = r0.xyw * r0.xyw;
	ps = clamp(rcp(r7.y), FLT_MIN, FLT_MAX);
	r7.y = ps;
	r9.xyz = r0.xyw * c248.xxx;
	ps = clamp(rcp(r7.z), FLT_MIN, FLT_MAX);
	r7.z = ps;
	r8.xyzw = saturate(r8.xwyz * r13.xywz);
	ps = clamp(rcp(r7.w), FLT_MIN, FLT_MAX);
	r7.w = ps;
	r8.xyzw = saturate(r8.xzwy * gLight0ConeScale.xwyz + gLight0ConeOffset.xwyz);
	r11.xyzw = saturate(r11.xyzw * r7.xyzw);
	r7.xyz = r27.xzy + globalFogColorN.xyz;
	r7.xyz = r26.yyy * r7.xzy;
	r9.w = saturate(dot(r3.xzy, -gDirectionalLight.zxy));
	r20.xyzw = r3.xxxx * r20.xwyz;
	r6.y = dot(r3.xzy, r25.zxy);
	ps = gLightNaturalAmbient0.w + r3.x;
	r6.x = ps;
	r19.xyzw = r3.xxxx * r19.xwyz;
	ps = gLightNaturalAmbient1.w * r6.x;
	r7.w = ps;
	r19.xyzw = r3.zzzz * r24.xzwy + r19.xwyz;
	r20.xyzw = r3.zzzz * r23.xzwy + r20.xwyz;
	r20.xyzw = r3.yyyy * r22.xzwy + r20.xyzw;
	r21.xyzw = r3.yyyy * r21.xzwy + r19.xyzw;
	r3.w = max(r7.w, c248.z);
	r19.xyz = r3.www * gLightNaturalAmbient0.xyz + gLightNaturalAmbient1.xyz;
	r13.xyzw = saturate(r21.xwyz * r13.xzwy);
	r15.xyzw = saturate(r20.xwyz * r15.xyzw);
	r0.xyw = r3.www * gLightArtificialIntAmbient0.xyz + gLightArtificialIntAmbient1.xyz;
	r15.xyzw = r15.xwzy + c254.zzzz;
	ps = max(-globalScalars2.z, -globalScalars2.z);
	r13.xyzw = r13.xyzw * r8.xzyw;
	ps = c250.y + ps;
	r7.w = ps;
	r8.xyzw = r3.ywww * gLightArtificialExtAmbient0.wxyz;
	ps = globalScalars2.z * r0.x;
	r20.x = ps;
	r21.xyz = r8.yzw + gLightArtificialExtAmbient1.xyz;
	ps = globalScalars2.z * r0.y;
	r20.y = ps;
	r1.y = r3.z * gLightArtificialIntAmbient1.w + r8.x;
	r22.xyzw = r13.xzyw * r11.xwyz;
	ps = globalScalars2.z * r0.w;
	r20.z = ps;
	r8.x = dot(r22.ywxz, gLight0ColR.wzxy);
	ps = max(r18.z, r18.w);
	r0.x = ps;
	r8.y = dot(r22.ywxz, gLight0ColG.wzxy);
	ps = clamp(log2(abs(r15.x)), FLT_MIN, FLT_MAX);
	r15.x = ps;
	r8.z = dot(r22.ywxz, gLight0ColB.wzxy);
	ps = clamp(log2(abs(r15.y)), FLT_MIN, FLT_MAX);
	r15.y = ps;
	r9.xyz = r9.xyz * r0.xxx;
	ps = clamp(log2(abs(r15.z)), FLT_MIN, FLT_MAX);
	r15.z = ps;
	r1.y = saturate(r3.x * gLightArtificialExtAmbient1.w + r1.y);
	r0.xyw = r21.xyz * r7.www + r20.xyz;
	r0.xyw = r18.www * r0.xyw;
	ps = clamp(log2(abs(r15.w)), FLT_MIN, FLT_MAX);
	r15.w = ps;
	r15.xyzw = r10.yyyy * r15.xyzw;
	ps = saturate(c249.w + r6.y);
	r7.w = ps;
	r3.xyz = r1.yyy * gDirectionalAmbientColour.xyz + r19.xyz;
	r0.xyw = r18.zzz * r3.xyz + r0.xyw;
	r3.xyz = r9.xyz * c250.www;
	ps = exp2(r15.z);
	r6.y = ps;
	r9.xyz = r9.xyz + -r3.xyz;
	ps = exp2(r15.w);
	r1.y = ps;
	r3.xyz = r17.zzz * r9.xzy + r3.xzy;
	r9.xyz = r4.xyz * r8.xyz;
	ps = max(r2.y, r2.y);
	r6.y = r2.z * r6.y;
	ps = r1.y * ps;
	r12.w = ps;
	r2.xyz = r0.xwy * r1.xxx;
	ps = clamp(log2(r7.w), FLT_MIN, FLT_MAX);
	r1.y = ps;
	r8.xyzw = r9.xzyw * r1.xxxx;
	ps = exp2(r15.x);
	r0.x = ps;
	r5.xy = r16.zy * r1.yz;
	ps = exp2(r15.y);
	r0.y = ps;
	r7.w = saturate(r5.y + r14.y);
	ps = exp2(r5.x);
	r0.w = ps;
	r12.xyz = r12.yxz * r0.xyw;
	ps = max(r6.y, r6.y);
	r13.xyz = r12.xwy * r13.xzy;
	ps = r13.w * ps;
	r13.w = ps;
	r11.xyzw = r13.xyzw * r11.xwyz;
	ps = max(r4.w, r4.w);
	r6.y = ps;
	r13.xyzw = r11.xwyz * r10.wwww;
	ps = globalScalars.x * r6.y;
	r6.y = ps;
	r11.x = dot(r13.zyxw, gLight0ColR.wzxy);
	ps = gInvColorExpBias.x * r6.y;
	r0.w = ps;
	r11.y = dot(r13.zyxw, gLight0ColB.wzxy);
	ps = globalFogColor.w + r7.x;
	r0.x = ps;
	r11.z = dot(r13.zyxw, gLight0ColG.wzxy);
	ps = max(r12.z, r12.z);
	r10.xyz = r0.zzz * r11.xyz;
	ps = r10.w * ps;
	r10.w = ps;
	r10.xyzw = r10.xyzw * r0.zzzz;
	ps = globalFogColorE.w + r7.z;
	r0.y = ps;
	r5.xyz = r8.xyz * r1.xxx + r10.xyz;
	r2.w = r10.w * r9.w;
	ps = globalFogColorN.w + r7.y;
	r0.z = ps;
	r7.xyz = r4.xyz * r8.www + r2.www;
	r7.xyz = r7.xzy * gDirectionalColour.xzy;
	ps = c250.y - r1.x;
	r1.x = ps;
	r7.xyz = r7.xyz * r5.www + r5.xyz;
	r7.xyz = r2.xzy * r4.xyz + r7.xzy;
	r7.xyz = r3.xyz * r1.xxx + r7.xzy;
	r0.xyz = -r7.xzy + r0.xyz;
	ps = max(r0.w, r0.w);
	r7.xyz = r0.xyz * r7.www + r7.xzy;
	oC0.xyz = r7.xyz * globalScalars3.zzz;
	ps = r6.w * ps;
	oC0.w = ps;
	[branch] if (g_SpecConstants() & SPEC_CONSTANT_ALPHA_TEST)	{		clip(oC0.w - g_AlphaThreshold);
	}	return;
}