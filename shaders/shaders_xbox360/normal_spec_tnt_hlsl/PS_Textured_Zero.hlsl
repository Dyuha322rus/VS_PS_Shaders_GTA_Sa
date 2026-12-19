// Source: normal_spec_tnt.fxc -> PS_Textured_Zero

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
	float4 c247 = asfloat(uint4(0xBF800000, 0x0, 0xC0000000, 0x0));
	float4 c248 = asfloat(uint4(0x42000000, 0x40C9999A, 0x3EFF6666, 0x3F600000));
	float4 c249 = asfloat(uint4(0x3F200000, 0x3F800000, 0x43FA0000, 0x43A00000));
	float4 c250 = asfloat(uint4(0x40000000, 0x45200000, 0x3EA2F984, 0x3EC00000));
	float4 c251 = asfloat(uint4(0x40800000, 0x322BCC77, 0x3A2EC33E, 0x3AE8CF59));
	float4 c252 = asfloat(uint4(0x3F400000, 0x3E800000, 0x3F000000, 0x3A83126F));
	float4 c253 = asfloat(uint4(0x3E800000, 0x44200000, 0x41700000, 0x3E000000));
	float4 c254 = asfloat(uint4(0x3A03126F, 0x40400000, 0x440B8000, 0x3C23D70A));
	float4 c255 = asfloat(uint4(0x3FB8AA3B, 0xBE800000, 0x3E800000, 0x3F000000));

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

	r13.xyzw = tfetch2D(SpecSampler_Texture2DDescriptorIndex, SpecSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xzwy;
	r19.xyz = -r5.xyz + gViewInverse(3).xyz;
	r14.z = dot(r19.zxy, gViewInverse(2).zxy);
	ps = specularFalloffMult.x * r13.z;
	r7.w = ps;
	r2.xyz = r5.zzz * gCSMShaderVars_shared(2).xzy;
	ps = -c249.z - -r7.w;
	r0.z = ps;
	r2.xyz = r5.yyy * gCSMShaderVars_shared(1).xyz + r2.xzy;
	r2.xyw = r5.xxx * gCSMShaderVars_shared(0).yxz + r2.yxz;
	r14.y = max(r0.z, c247.y);
	r14.x = r7.w + -r14.y;
	r11.xyz = r14.zxy * c254.xyz;
	r2.z = r2.w + -r11.x;
	r12.xyz = r2.yxz * gCSMShaderVars_shared(6).xyz + gCSMShaderVars_shared(10).xyz;
	r8.xyz = r2.yxz * gCSMShaderVars_shared(4).xyz + gCSMShaderVars_shared(8).xyz;
	r10.xyz = r2.yxz * gCSMShaderVars_shared(5).xyz + gCSMShaderVars_shared(9).xyz;
	r2.xyz = r2.xyz * gCSMShaderVars_shared(7).yxz + gCSMShaderVars_shared(11).yxz;
	r9.z = max(abs(r12.x), abs(r12.y));
	ps = max(abs(r8.x), abs(r8.y));
	r9.y = ps;
	r11.x = -globalScalars2.z + c249.y;
	ps = max(abs(r10.x), abs(r10.y));
	r9.x = ps;
	r9.xyz = c248.zzz > r9.zxy;
	ps = max(abs(r2.y), abs(r2.x));
	r8.w = ps;
	r0.z = select(r9.x > 0.0, c249.x, c248.w);
	r2.xyz = select(r9.xxx > 0.0, r12.yxz, r2.xyz);
	r2.xyz = select(r9.yyy > 0.0, r10.yxz, r2.xyz);
	r0.z = select(r9.y > 0.0, c250.w, r0.z);
	r0.z = select(r9.z > 0.0, c253.w, r0.z);
	r8.xyz = select(r9.zzz > 0.0, r8.xyz, r2.yxz);
	r2.xyz = r8.xyw * c253.yxz;
	r10.w = r2.y + r0.z;
	ps = c255.w + r8.x;
	r10.x = ps;
	r12.yz = tfetch2D(BumpSampler_Texture2DDescriptorIndex, BumpSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xy;
	r11.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r10.xw, float2(0, 0)).x;
	r16.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r10.xw, float2(1, 1)).x;
	r16.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r10.xw, float2(-1, -1)).x;
	r16.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r10.xw, float2(-1, 1)).x;
	r16.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r10.xw, float2(1, -1)).x;
	r18.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r10.xw, float2(0, -1)).x;
	r18.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r10.xw, float2(0, 1)).x;
	r18.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r10.xw, float2(-1, 0)).x;
	r18.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r10.xw, float2(1, 0)).x;
	r1.w = -specularFresnel.x + c249.y;
	r15.z = globalFogParams(1).x * c255.x;
	r17.yz = r6.xy * globalScalars.zy;
	r9.xzw = r5.xyz + -gViewInverse(3).xyz;
	r6.x = dot(r9.wxz, r9.wxz);
	ps = max(r13.y, r13.y);
	r15.w = ps;
	r6.y = dot(r19.zxy, r19.zxy);
	ps = r13.x * r13.x;
	r15.x = ps;
	r2.w = saturate(r14.z * gCSMShaderVars_shared(0).w + gCSMShaderVars_shared(1).w);
	r18.xyzw = -r18.xyzw + c249.yyyy;
	ps = clamp(rsqrt(abs(r6.y)), FLT_MIN, FLT_MAX);
	r6.y = ps;
	r16.xyzw = -r16.xyzw + c249.yyyy;
	ps = sqrt(abs(r6.x));
	r6.z = ps;
	r13.xyz = r19.xyz * r6.yyy;
	ps = r13.w * r13.w;
	r15.y = ps;
	r6.y = dot(r15.xyw, specMapIntMask.xyz);
	ps = -globalFogParams(0).x - -r6.z;
	r6.z = ps;
	r9.y = max(r6.z, c247.y);
	ps = clamp(rsqrt(abs(r6.x)), FLT_MIN, FLT_MAX);
	r6.x = ps;
	r15.xyw = r13.xyz + -gDirectionalLight.xyz;
	ps = c255.x * r9.y;
	r0.z = ps;
	r14.z = dot(r14.xy, c254.yz) + c250.x;
	r6.z = dot(r15.wxy, r15.wxy);
	ps = max(r0.z, r0.z);
	r19.xyzw = r9.yxzw * r6.xxxx;
	ps = -globalFogParams(1).z * ps;
	r3.w = ps;
	r14.x = saturate(dot(r19.wyz, -gDirectionalLight.zxy));
	ps = r11.y + r11.z;
	r0.w = ps;
	r6.x = r19.x * r9.w;
	ps = clamp(rsqrt(abs(r6.z)), FLT_MIN, FLT_MAX);
	r0.z = ps;
	r10.yz = saturate(r0.ww * c251.zw);
	ps = globalFogParams(2).z * r6.x;
	r4.w = ps;
	r2.y = -r10.y * c251.x + c251.x;
	r6.z = -r4.w * c255.x;
	ps = exp2(r3.w);
	r11.z = ps;
	r17.x = r0.w + c251.y;
	ps = exp2(r6.z);
	r11.y = ps;
	r11.yzw = -r11.wyz + c249.yyy;
	r12.w = r11.y >= r8.z;
	r16.xyzw = r16.xyzw >= r8.zzzz;
	r18.xyzw = r18.xwyz >= r8.zzzz;
	r8.y = r10.w * c250.y;
	ps = c249.w + r2.x;
	r8.x = ps;
	r8.xw = frac(r8.xy);
	r8.yz = -r8.xw + c249.yy;
	r0.w = dot(r8.xyzw, r18.ywxz);
	r16.xyzw = r8.xxyy * r16.xwyz;
	r6.z = dot(r16.ywzx, r8.zwzw);
	ps = max(bumpiness.x, bumpiness.x);
	r8.x = ps;
	r12.x = r0.w + r6.z;
	ps = max(c252.w, c252.w);
	r8.y = ps;
	r16.yzw = r12.xyz + r12.wyz;
	ps = max(r8.x, r8.y);
	r8.z = ps;
	r8.xy = r16.zw + c247.xx;
	ps = max(r15.x, r15.x);
	r12.xyzw = r8.xyyx * r8.zzyx;
	ps = r0.z * ps;
	r8.x = ps;
	r6.z = r12.w + r12.z;
	ps = max(r15.y, r15.y);
	r0.w = -r6.z + c249.y;
	ps = r0.z * ps;
	r8.y = ps;
	r6.z = abs(r6.x) > c254.w;
	ps = sqrt(abs(r0.w));
	r6.x = ps;
	r1.xyz = r6.xxx * r1.xyz;
	ps = max(r15.w, r15.w);
	r1.xyz = r12.yyy * r4.xzy + r1.xzy;
	r3.xyz = r12.xxx * r3.xzy + r1.xyz;
	r6.x = dot(r3.yxz, r3.yxz);
	ps = r0.z * ps;
	r8.z = ps;
	r1.y = saturate(dot(r8.zxy, -gDirectionalLight.zxy));
	ps = clamp(rsqrt(abs(r6.x)), FLT_MIN, FLT_MAX);
	r6.x = ps;
	r12.xyz = r3.xzy * r6.xxx;
	r1.x = saturate(dot(r13.zxy, r12.zxy));
	ps = -globalFogParams(2).x - -r9.y;
	r6.x = ps;
	r0.z = dot(-r13.zxy, r12.zxy);
	ps = max(r6.x, r6.x);
	r3.x = ps;
	r6.x = dot(r12.zxy, r8.zxy);
	ps = max(c247.y, c247.y);
	r3.y = ps;
	r0.z = min(r0.z, c247.y);
	ps = max(r3.x, r3.y);
	r15.w = ps;
	r15.xy = -r1.xy + c249.yy;
	ps = saturate(c251.y + r6.x);
	r6.x = ps;
	r1.xyz = r12.zxy * r0.zzz;
	ps = clamp(log2(r6.x), FLT_MIN, FLT_MAX);
	r17.w = ps;
	r13.yzw = r1.xyz * c247.zzz + -r13.zxy;
	r1.y = saturate(dot(r12.zxy, -gDirectionalLight.zxy));
	ps = r17.x * r17.w;
	r8.x = ps;
	r3.xyw = r15.xyz * r15.xyw;
	ps = r17.y * r17.y;
	r8.y = ps;
	r0.zw = r3.xy * r15.xy;
	ps = r17.z * r17.z;
	r8.z = ps;
	r1.xz = r0.zw * r15.xy;
	ps = exp2(r8.x);
	r16.x = ps;
	r0.zw = r16.yx * c253.xw;
	r1.xz = r1.xz * r15.xy;
	ps = saturate(specularIntensityMult.x * r6.y);
	r4.z = ps;
	r6.xy = r1.xz * specularFresnel.xx + r1.ww;
	r1.x = -r4.z * r6.x + c249.y;
	r14.y = r0.w * r6.y;
	r4.xy = r14.xy * r14.xz;
	ps = max(r9.y, r9.y);
	r1.zw = r4.yx * r4.zx;
	ps = globalFogParams(1).w * ps;
	r6.y = ps;
	r3.xyz = r1.wyz * r1.wxy;
	ps = clamp(rcp(r4.w), FLT_MIN, FLT_MAX);
	r4.x = ps;
	r4.yzw = r3.xxx * globalFogColor.xyz + globalFogColorE.xyz;
	r9.xyzw = r11.wwwz * r4.ywzx;
	ps = max(abs(r13.y), abs(r13.y));
	r6.x = select(r6.z > 0.0, r9.w, c249.y);
	r13.x = r6.y * r6.x;
	ps = c249.y + ps;
	r6.x = ps;
	r4.xyzw = r13.xzzw * c255.xyzw;
	ps = clamp(rcp(r6.x), FLT_MIN, FLT_MAX);
	r6.y = ps;
	ps = saturate(exp2(r4.x));
	r6.x = ps;
	r4.yzw = -r4.wyz * r6.yyy + c252.zxy;
	r4.x = select(r13.y > 0.0, r4.z, r4.w);
	ps = c249.y - r6.x;
	r6.x = ps;
	r10.w = r6.x * globalFogParams(2).y;
	ps = exp2(r3.w);
	r10.x = ps;
	r6.xyz = -r10.wxy + c249.yyy;
	ps = globalFogParams(1).y * r6.x;
	r2.x = ps;
	r3.xw = r2.yx * r6.zy;
	r11.yzw = tfetch2D(ReflectionSampler_Texture2DDescriptorIndex, ReflectionSampler_SamplerDescriptorIndex, r4.xy, float2(0, 0)).xyz;
	r4.xyzw = tfetch2D(DiffuseSampler_Texture2DDescriptorIndex, DiffuseSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
	r6.x = saturate(r5.z * gCSMShaderVars_shared(3).x + gCSMShaderVars_shared(3).y);
	r0.xyw = abs(r11.yzw) * abs(r11.yzw);
	r7.xyz = r4.xyz * r7.xyz;
	ps = sqrt(r6.x);
	r6.x = ps;
	r4.xyz = r7.xyz * r7.xyz;
	ps = r0.x * r0.x;
	r7.y = ps;
	r6.z = r12.z + gLightNaturalAmbient0.w;
	ps = r0.y * r0.y;
	r6.y = ps;
	r7.x = r6.z * gLightNaturalAmbient1.w;
	ps = r0.w * r0.w;
	r6.z = ps;
	r12.w = max(r7.x, c247.y);
	ps = c248.x * r7.y;
	r7.x = ps;
	r11.yzw = r12.www * gLightNaturalAmbient0.xyz + gLightNaturalAmbient1.xyz;
	r7.yzw = r12.www * gLightArtificialIntAmbient0.xyz + gLightArtificialIntAmbient1.xyz;
	r5.xyz = r7.yzw * globalScalars2.zzz;
	ps = c248.x * r6.y;
	r7.y = ps;
	r13.xyzw = r12.ywww * gLightArtificialExtAmbient0.wxyz;
	ps = c248.x * r6.z;
	r7.z = ps;
	r7.w = r12.x * gLightArtificialIntAmbient1.w + r13.x;
	r13.xyz = r13.yzw + gLightArtificialExtAmbient1.xyz;
	ps = max(r8.y, r8.z);
	r6.y = ps;
	r5.xyz = r13.xyz * r11.xxx + r5.xyz;
	r0.x = saturate(r12.z * gLightArtificialExtAmbient1.w + r7.w);
	r12.xyz = r7.xyz * r6.yyy;
	r7.xyz = r12.xyz * c250.zzz;
	ps = max(r4.w, r4.w);
	r6.y = ps;
	r12.xyz = r12.xyz + -r7.xyz;
	ps = globalScalars.x * r6.y;
	r6.y = ps;
	r7.xyz = r10.zzz * r12.xzy + r7.xzy;
	r3.xyz = r4.xyz * r3.yyy + r3.zzz;
	r7.w = saturate(r3.w + r10.w);
	ps = gCSMShaderVars_shared(3).z * r6.x;
	r0.y = ps;
	r10.yzw = r0.xxx * gDirectionalAmbientColour.xyz;
	ps = saturate(-c248.y - -r2.z);
	r9.w = ps;
	r5.xyz = r8.zzz * r5.xyz;
	ps = c249.y - r1.x;
	r6.x = ps;
	r7.xyz = r7.xzy * r6.xxx;
	ps = c249.y - r2.x;
	r12.x = ps;
	r9.xyz = r9.xzy + globalFogColorN.xyz;
	ps = c249.y - r2.w;
	r12.y = ps;
	r9.xyzw = r12.xxxy * r9.xzyw;
	ps = gInvColorExpBias.x * r6.y;
	r0.w = ps;
	r3.xyz = r3.xzy * gDirectionalColour.xzy;
	ps = max(r9.x, r9.x);
	r6.x = ps;
	r0.z = r0.z + r9.w;
	ps = globalFogColor.w + r6.x;
	r0.x = ps;
	r11.x = saturate(r0.z * r0.z);
	ps = max(r9.z, r9.z);
	r6.x = ps;
	r10.x = r0.y * -r11.x;
	ps = globalFogColorE.w + r6.x;
	r0.y = ps;
	r2.xyzw = r11.xyzw + r10.xyzw;
	ps = max(r9.y, r9.y);
	r6.x = ps;
	r5.xyz = r8.yyy * r2.yzw + r5.xyz;
	r1.xyz = r5.xzy * r1.xxx;
	ps = globalFogColorN.w + r6.x;
	r0.z = ps;
	r7.xyz = r1.xyz * r4.xzy + r7.xzy;
	r7.xyz = r3.xyz * r2.xxx + r7.xyz;
	r0.xyz = -r7.xzy + r0.xyz;
	ps = max(r0.w, r0.w);
	r7.xyz = r0.xyz * r7.www + r7.xzy;
	oC0.xyz = r7.xyz * globalScalars3.zzz;
	ps = r6.w * ps;
	oC0.w = ps;
	[branch] if (g_SpecConstants() & SPEC_CONSTANT_ALPHA_TEST)	{		clip(oC0.w - g_AlphaThreshold);
	}	return;
}