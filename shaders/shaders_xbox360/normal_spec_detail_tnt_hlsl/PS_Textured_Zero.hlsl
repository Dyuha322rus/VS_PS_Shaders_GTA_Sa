// Source: normal_spec_detail_tnt.fxc -> PS_Textured_Zero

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
	float4 c247 = asfloat(uint4(0x0, 0xC0000000, 0x0, 0x0));
	float4 c248 = asfloat(uint4(0x42000000, 0x3A03126F, 0x3EFF6666, 0x3F600000));
	float4 c249 = asfloat(uint4(0x3F200000, 0xBF800000, 0x3EC00000, 0x43A00000));
	float4 c250 = asfloat(uint4(0x40000000, 0x3A83126F, 0x3EA2F984, 0x40C9999A));
	float4 c251 = asfloat(uint4(0x322BCC77, 0x40800000, 0x3A2EC33E, 0x3AE8CF59));
	float4 c252 = asfloat(uint4(0x45200000, 0x3FB8AA3B, 0x3F800000, 0xC3FA0000));
	float4 c253 = asfloat(uint4(0x41700000, 0x3E800000, 0x44200000, 0x3E000000));
	float4 c254 = asfloat(uint4(0xBE800000, 0x3E800000, 0x3F000000, 0x3F400000));
	float4 c255 = asfloat(uint4(0x3E800000, 0x40400000, 0x440B8000, 0x3C23D70A));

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

	r12.xzw = -r5.xyz + gViewInverse(3).xyz;
	r8.xyz = r5.zzz * gCSMShaderVars_shared(2).xzy;
	r2.yzw = r5.xyz + -gViewInverse(3).xyz;
	ps = detailSettings.z * r0.x;
	r0.z = ps;
	r8.xyz = r5.yyy * gCSMShaderVars_shared(1).xyz + r8.xzy;
	r1.w = dot(r2.wyz, r2.wyz);
	ps = detailSettings.w * r0.y;
	r0.w = ps;
	r6.z = dot(r12.wxz, gViewInverse(2).zxy);
	ps = sqrt(abs(r1.w));
	r7.w = ps;
	r9.xyw = r5.xxx * gCSMShaderVars_shared(0).yxz + r8.yxz;
	r9.z = -r6.z * c248.y + r9.w;
	r7.w = r7.w + -globalFogParams(0).x;
	ps = max(globalFogParams(1).x, globalFogParams(1).x);
	r2.x = max(r7.w, c247.x);
	ps = c252.y * ps;
	r14.y = ps;
	r7.w = r2.x + -globalFogParams(2).x;
	ps = globalFogParams(1).w * r2.x;
	r15.x = ps;
	r8.xyz = r9.yxz * gCSMShaderVars_shared(6).xyz + gCSMShaderVars_shared(10).xyz;
	r13.xyz = r9.yxz * gCSMShaderVars_shared(5).xyz + gCSMShaderVars_shared(9).xyz;
	r10.xyz = r9.yxz * gCSMShaderVars_shared(4).xyz + gCSMShaderVars_shared(8).xyz;
	r9.xyz = r9.xyz * gCSMShaderVars_shared(7).yxz + gCSMShaderVars_shared(11).yxz;
	r11.x = max(abs(r10.x), abs(r10.y));
	ps = c252.y * r2.x;
	r3.w = ps;
	r11.z = max(abs(r8.x), abs(r8.y));
	ps = max(abs(r13.x), abs(r13.y));
	r11.y = ps;
	r3.w = r3.w * -globalFogParams(1).z;
	ps = clamp(rsqrt(abs(r1.w)), FLT_MIN, FLT_MAX);
	r1.w = ps;
	r16.xyzw = r2.xyzw * r1.wwww;
	ps = max(r7.w, r7.w);
	r14.z = ps;
	r14.x = saturate(dot(r16.wyz, -gDirectionalLight.zxy));
	ps = max(c247.x, c247.x);
	r14.w = ps;
	r7.w = r16.x * r2.w;
	ps = max(r14.z, r14.w);
	r14.z = ps;
	r11.xyz = c248.zzz > r11.zxy;
	ps = globalFogParams(2).z * r7.w;
	r2.x = ps;
	r1.w = select(r11.x > 0.0, c249.x, c248.w);
	r8.xyz = select(r11.xxx > 0.0, r8.yxz, r9.xyz);
	r2.y = -r2.x * c252.y;
	ps = exp2(r3.w);
	r2.z = ps;
	r15.yz = r14.xy * r14.xz;
	ps = exp2(r2.y);
	r2.y = ps;
	r8.xyz = select(r11.zzz > 0.0, r13.yxz, r8.xyz);
	r1.w = select(r11.z > 0.0, c249.z, r1.w);
	r1.w = select(r11.y > 0.0, c253.w, r1.w);
	r8.xzw = select(r11.yyy > 0.0, r10.xyz, r8.yxz);
	r10.xz = -r2.yz + c252.zz;
	ps = clamp(rcp(r2.x), FLT_MIN, FLT_MAX);
	r2.x = ps;
	r2.y = r10.x * r2.x;
	ps = max(abs(r9.y), abs(r9.x));
	r8.y = ps;
	r2.xzw = r8.zyx * c253.yxz;
	ps = c254.z + r8.x;
	r17.x = ps;
	r7.w = abs(r7.w) > c255.w;
	ps = max(r2.x, r2.x);
	r15.w = select(r7.w > 0.0, r2.y, c252.z);
	r17.zw = r15.xy * r15.wy;
	ps = r1.w + ps;
	r17.y = ps;
	r11.yz = tfetch2D(BumpSampler_Texture2DDescriptorIndex, BumpSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xy;
	r5.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r17.xy, float2(0, 0)).x;
	r13.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r17.xy, float2(1, 1)).x;
	r13.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r17.xy, float2(-1, -1)).x;
	r13.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r17.xy, float2(-1, 1)).x;
	r13.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r17.xy, float2(1, -1)).x;
	r14.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r17.xy, float2(0, -1)).x;
	r14.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r17.xy, float2(0, 1)).x;
	r14.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r17.xy, float2(-1, 0)).x;
	r14.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r17.xy, float2(1, 0)).x;
	r0.zw = tfetch2D(DetailSampler_Texture2DDescriptorIndex, DetailSampler_SamplerDescriptorIndex, r0.zw, float2(0, 0)).xy;
	r9.xyzw = tfetch2D(SpecSampler_Texture2DDescriptorIndex, SpecSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).zxyw;
	r3.w = -specularFresnel.x + c252.z;
	r7.w = saturate(r5.z * gCSMShaderVars_shared(3).x + gCSMShaderVars_shared(3).y);
	r0.zw = r0.zw * c250.xx + c249.yy;
	r2.xy = r9.zy * r9.zy;
	ps = sqrt(r7.w);
	r1.w = ps;
	r12.y = saturate(r6.z * gCSMShaderVars_shared(0).w + gCSMShaderVars_shared(1).w);
	r6.z = dot(r12.wxz, r12.wxz);
	ps = max(-r0.z, -r0.z);
	r19.xyzw = -r14.xyzw + c252.zzzz;
	ps = detailSettings.x * ps;
	r5.x = ps;
	r18.xyzw = -r13.xyzw + c252.zzzz;
	ps = clamp(rsqrt(abs(r6.z)), FLT_MIN, FLT_MAX);
	r6.z = ps;
	r13.xyz = r12.xzw * r6.zzz;
	ps = detailSettings.y * r0.z;
	r5.z = ps;
	r10.xyw = r13.xyz + -gDirectionalLight.xyz;
	ps = detailSettings.y * r0.w;
	r5.w = ps;
	r14.xyz = r5.xzw * r9.www;
	ps = max(r9.w, r9.w);
	r6.z = ps;
	r0.z = dot(r10.wxy, r10.wxy);
	ps = specularFalloffMult.x * r6.z;
	r14.w = ps;
	r11.xw = r14.wx + c252.wz;
	ps = specMapIntMask.x * r2.y;
	r16.y = ps;
	r18.xyzw = r18.xyzw >= r8.wwww;
	ps = specMapIntMask.y * r2.x;
	r16.z = ps;
	r19.xyzw = r19.xwyz >= r8.wwww;
	ps = max(r11.x, r11.x);
	r5.z = ps;
	r12.zw = r17.yz * c252.xy;
	ps = r17.w * r17.w;
	r6.z = ps;
	r17.xyz = r6.zzz * globalFogColor.xyz + globalFogColorE.xyz;
	r9.yzw = r10.zzz * r17.xyz + globalFogColorN.xyz;
	r12.x = r2.w + c249.w;
	ps = saturate(exp2(r12.w));
	r7.w = ps;
	r17.xw = frac(r12.xz);
	ps = c252.z - r7.w;
	r6.z = ps;
	r17.yz = -r17.xw + c252.zz;
	ps = globalFogParams(2).y * r6.z;
	r5.x = ps;
	r2.y = dot(r17.xyzw, r19.ywxz);
	ps = c252.z - r5.x;
	r6.z = ps;
	r18.xyzw = r17.xxyy * r18.xwyz;
	ps = c252.z - r5.y;
	r7.w = ps;
	r16.w = r7.w >= r8.w;
	ps = max(c247.x, c247.x);
	r5.w = ps;
	r0.w = dot(r18.ywzx, r17.zwzw);
	ps = max(r5.z, r5.w);
	r8.y = ps;
	r16.x = r2.y + r0.w;
	ps = max(r14.w, r14.w);
	r8.zw = r16.xy + r16.wz;
	ps = -r8.y + ps;
	r8.x = ps;
	r0.w = r9.x * specMapIntMask.z + r8.w;
	r0.w = r0.w * specularIntensityMult.x;
	ps = clamp(rsqrt(abs(r0.z)), FLT_MIN, FLT_MAX);
	r0.z = ps;
	r5.z = saturate(r0.w * r11.w);
	ps = exp2(r15.z);
	r12.z = ps;
	r10.z = max(bumpiness.x, c250.y);
	ps = saturate(-c250.w - -r2.z);
	r9.x = ps;
	r16.yz = r14.yz + r11.yz;
	ps = globalFogParams(1).y * r6.z;
	r12.x = ps;
	r15.xyz = r10.xyw * r0.zzz;
	ps = max(r8.z, r8.z);
	r6.z = ps;
	r2.w = saturate(dot(r15.zxy, -gDirectionalLight.zxy));
	ps = c255.x * r6.z;
	r14.x = ps;
	r11.xyz = -r12.zxy + c252.zzz;
	ps = c255.y * r8.x;
	r14.y = ps;
	r9.xyzw = r11.zyyy * r9.xywz;
	ps = c255.z * r8.y;
	r14.z = ps;
	r6.z = r14.x + r9.x;
	r16.x = saturate(r6.z * r6.z);
	ps = gCSMShaderVars_shared(3).z * r1.w;
	r6.z = ps;
	r16.w = r6.z * -r16.x;
	r2.xyz = r16.yzx + r16.yzw;
	r10.xy = r2.xy + c249.yy;
	r10.xyzw = r10.yxxy * r10.yxzz;
	ps = r14.y + r14.z;
	r2.x = ps;
	r6.z = r10.y + r10.x;
	ps = saturate(c251.z * r2.x);
	r10.x = ps;
	r6.z = -r6.z + c252.z;
	ps = saturate(c251.w * r2.x);
	r10.y = ps;
	r2.y = -r10.x * c251.y;
	ps = sqrt(abs(r6.z));
	r6.z = ps;
	r1.xyz = r6.zzz * r1.xyz;
	r1.xyz = r10.www * r4.xzy + r1.xzy;
	r1.xyz = r10.zzz * r3.xzy + r1.xyz;
	r6.z = dot(r1.yxz, r1.yxz);
	r0.zw = r2.xy + c251.xy;
	ps = clamp(rsqrt(abs(r6.z)), FLT_MIN, FLT_MAX);
	r6.z = ps;
	r14.xyz = r1.xzy * r6.zzz;
	r1.x = dot(-r13.zxy, r14.zxy);
	r6.z = dot(r14.zxy, r15.zxy);
	r2.x = saturate(dot(r13.zxy, r14.zxy));
	ps = saturate(c251.x + r6.z);
	r3.x = ps;
	r1.y = min(r1.x, c247.x);
	ps = c252.z - r2.x;
	r1.x = ps;
	r1.yzw = r14.zxy * r1.yyy;
	ps = clamp(log2(r3.x), FLT_MIN, FLT_MAX);
	r4.x = ps;
	r3.xyz = r1.zwy * c247.yyy + -r13.xyz;
	r5.w = abs(r3.z) + c252.z;
	ps = c252.z - r2.w;
	r1.y = ps;
	r1.zw = r6.xy * globalScalars.zy;
	ps = max(r0.z, r0.z);
	r13.xyz = r3.xxy * c254.xyz;
	ps = r4.x * ps;
	r6.x = ps;
	r4.xyzw = r1.xywz * r1.xywz;
	ps = exp2(r6.x);
	r6.x = ps;
	r10.zw = r4.xy * r1.xy;
	r3.xy = r10.zw * r1.xy;
	ps = clamp(rcp(r5.w), FLT_MIN, FLT_MAX);
	r6.y = ps;
	r13.yzw = -r13.zxy * r6.yyy + c254.zwy;
	r13.x = select(r3.z > 0.0, r13.z, r13.w);
	r1.xy = r3.xy * r1.xy;
	ps = c253.w * r6.x;
	r5.w = ps;
	r6.xy = r1.xy * specularFresnel.xx + r3.ww;
	r10.zw = r5.zw * r6.xy;
	r1.xw = -r10.zx + c252.zz;
	r6.x = r0.w * r1.w;
	r3.xyzw = tfetch2D(DiffuseSampler_Texture2DDescriptorIndex, DiffuseSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
	r0.xyz = tfetch2D(ReflectionSampler_Texture2DDescriptorIndex, ReflectionSampler_SamplerDescriptorIndex, r13.xy, float2(0, 0)).xyz;
	r0.xyz = abs(r0.xyz) * abs(r0.xyz);
	ps = max(-globalScalars2.z, -globalScalars2.z);
	r0.yzw = r0.xyz * r0.xyz;
	ps = c252.z + ps;
	r0.x = ps;
	r3.xyzw = r11.wwww * r3.xyzw;
	ps = c248.x * r0.y;
	r13.x = ps;
	r7.xyz = r3.xyz * r7.xyz;
	ps = c248.x * r0.z;
	r13.y = ps;
	r7.w = saturate(r12.x * r11.x + r5.x);
	r8.x = dot(r8.xy, c255.yz) + c250.x;
	r1.y = saturate(dot(r14.zxy, -gDirectionalLight.zxy));
	ps = c248.x * r0.w;
	r13.z = ps;
	r6.x = r14.z + gLightNaturalAmbient0.w;
	ps = max(r3.w, r3.w);
	r6.y = ps;
	r6.x = r6.x * gLightNaturalAmbient1.w;
	ps = globalScalars.x * r6.y;
	r6.y = ps;
	r14.w = max(r6.x, c247.x);
	ps = gInvColorExpBias.x * r6.y;
	r0.w = ps;
	r11.xyz = r14.www * gLightNaturalAmbient0.xyz + gLightNaturalAmbient1.xyz;
	r3.xyz = r14.www * gLightArtificialIntAmbient0.xyz + gLightArtificialIntAmbient1.xyz;
	r8.yzw = r3.xyz * globalScalars2.zzz;
	ps = r7.x * r7.x;
	r3.x = ps;
	r12.xyzw = r14.wwwy * gLightArtificialExtAmbient0.xyzw;
	ps = r7.y * r7.y;
	r3.y = ps;
	r12.xyz = r12.xyz + gLightArtificialExtAmbient1.xyz;
	ps = max(r4.w, r4.z);
	r6.x = ps;
	r0.y = r14.x * gLightArtificialIntAmbient1.w + r12.w;
	r0.y = saturate(r14.z * gLightArtificialExtAmbient1.w + r0.y);
	r12.xyz = r12.xyz * r0.xxx + r8.yzw;
	r8.yzw = r13.xyz * r6.xxx;
	ps = r7.z * r7.z;
	r3.z = ps;
	r7.xyz = r8.yzw * c250.zzz;
	ps = max(r9.y, r9.y);
	r6.x = ps;
	r4.xyz = r4.zzz * r12.xyz;
	ps = globalFogColor.w + r6.x;
	r0.x = ps;
	r11.xyz = r0.yyy * gDirectionalAmbientColour.xyz + r11.xyz;
	r4.xyz = r4.www * r11.xyz + r4.xyz;
	r8.yzw = r8.yzw + -r7.xyz;
	ps = max(r9.w, r9.w);
	r6.x = ps;
	r8.xyzw = r10.wyyy * r8.xyzw;
	ps = globalFogColorE.w + r6.x;
	r0.y = ps;
	r4.xyz = r4.xzy * r1.xxx;
	ps = c252.z - r1.x;
	r6.x = ps;
	r7.xyz = r7.xzy + r8.ywz;
	ps = max(r8.x, r8.x);
	r7.xyz = r7.xzy * r6.xxx;
	ps = r5.z * ps;
	r1.z = ps;
	r7.xyz = r4.xyz * r3.xzy + r7.xzy;
	r1.xy = r1.yz * r1.xy;
	ps = max(r9.z, r9.z);
	r6.x = ps;
	r1.xyz = r3.xyz * r1.xxx + r1.yyy;
	r1.xyz = r1.xzy * gDirectionalColour.xzy;
	ps = globalFogColorN.w + r6.x;
	r0.z = ps;
	r7.xyz = r1.xyz * r2.zzz + r7.xyz;
	r0.xyz = -r7.xzy + r0.xyz;
	ps = max(r0.w, r0.w);
	r7.xyz = r0.xyz * r7.www + r7.xzy;
	oC0.xyz = r7.xyz * globalScalars3.zzz;
	ps = r6.w * ps;
	oC0.w = ps;
	[branch] if (g_SpecConstants() & SPEC_CONSTANT_ALPHA_TEST)	{		clip(oC0.w - g_AlphaThreshold);
	}	return;
}