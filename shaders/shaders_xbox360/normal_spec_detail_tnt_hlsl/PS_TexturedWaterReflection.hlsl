// Source: normal_spec_detail_tnt.fxc -> PS_TexturedWaterReflection

shader_common.h
#ifdef __spirv__

#define DiffuseSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 0)
#define DiffuseSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 64)
#define DiffuseSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 128)
#define DiffuseSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 192)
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

#else

cbuffer PixelShaderConstants : register(b1, space4)
{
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
};

cbuffer SharedConstants : register(b2, space4)
{
	uint DiffuseSampler_Texture2DDescriptorIndex : packoffset(c0.x);
	uint DiffuseSampler_Texture3DDescriptorIndex : packoffset(c4.x);
	uint DiffuseSampler_TextureCubeDescriptorIndex : packoffset(c8.x);
	uint DiffuseSampler_SamplerDescriptorIndex : packoffset(c12.x);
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
	float4 c248 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c249 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c250 = asfloat(uint4(0x3FB8AA3B, 0x3D000000, 0x0, 0x0));
	float4 c251 = asfloat(uint4(0x3F200000, 0x3F600000, 0x3A03126F, 0x41700000));
	float4 c252 = asfloat(uint4(0x3F800000, 0x3EFF6666, 0xC0C9999A, 0x0));
	float4 c253 = asfloat(uint4(0x3E800000, 0x44200000, 0x45200000, 0x3EC00000));
	float4 c254 = asfloat(uint4(0x3EFF999A, 0x3F003333, 0xB94CCCCD, 0x3E000000));
	float4 c255 = asfloat(uint4(0x3F000000, 0x43A04000, 0x394CCCCD, 0x3C23D70A));

	float4 r0 = iTexCoord0;
	float4 r1 = iTexCoord1;
	float4 r2 = iTexCoord2;
	float4 r3 = iColor0;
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

	r4.xyz = r2.zzz * gCSMShaderVars_shared(2).xzy;
	r5.xyz = -r2.xyz + gViewInverse(3).xyz;
	r0.z = dot(r5.zxy, gViewInverse(2).zxy);
	r4.xyz = r2.yyy * gCSMShaderVars_shared(1).xyz + r4.xzy;
	r6.xyw = r2.xxx * gCSMShaderVars_shared(0).xyz + r4.xyz;
	r6.z = -r0.z * c251.z + r6.w;
	r9.xyz = r6.xyz * gCSMShaderVars_shared(7).xyz + gCSMShaderVars_shared(11).xyz;
	r4.xyz = r6.xyz * gCSMShaderVars_shared(6).xyz + gCSMShaderVars_shared(10).xyz;
	r5.xyz = r6.xyz * gCSMShaderVars_shared(4).xyz + gCSMShaderVars_shared(8).xyz;
	r7.xyz = r6.xyz * gCSMShaderVars_shared(5).xyz + gCSMShaderVars_shared(9).xyz;
	r6.z = max(abs(r4.x), abs(r4.y));
	ps = max(abs(r5.x), abs(r5.y));
	r6.y = ps;
	r0.w = globalFogParams(1).x * c250.x;
	ps = max(abs(r7.x), abs(r7.y));
	r6.x = ps;
	r6.xyz = c252.yyy > r6.zxy;
	r1.w = select(r6.x > 0.0, c251.x, c251.y);
	r4.xyz = select(r6.xxx > 0.0, r4.xzy, r9.xzy);
	r4.xyz = select(r6.yyy > 0.0, r7.xzy, r4.xyz);
	r1.w = select(r6.y > 0.0, c253.w, r1.w);
	r7.w = select(r6.z > 0.0, c254.w, r1.w);
	r4.xyz = select(r6.zzz > 0.0, r5.zyx, r4.yzx);
	r7.yz = r4.yz * c253.xy;
	r4.w = r7.y + r7.w;
	r6.xyz = r4.zzw + c254.xyz;
	ps = c253.z * r4.w;
	r7.x = ps;
	r12.xyz = r7.xzw + c255.xyz;
	ps = c254.x + r4.z;
	r5.x = ps;
	r5.y = r12.z + r7.y;
	ps = c254.y + r4.z;
	r5.z = ps;
	r10.x = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r5.xy, float2(0, 0)).x;
	r10.y = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.xz, float2(0, 0)).x;
	r10.z = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r6.yz, float2(0, 0)).x;
	r10.w = tfetch2D(gCSMShadowTextureSamp_Texture2DDescriptorIndex, gCSMShadowTextureSamp_SamplerDescriptorIndex, r5.zy, float2(0, 0)).x;
	r5.xyzw = tfetch2D(DiffuseSampler_Texture2DDescriptorIndex, DiffuseSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyzw;
	r13.yz = r3.xy * globalScalars.zy;
	ps = max(-globalScalars2.z, -globalScalars2.z);
	r3.y = saturate(r2.z * gCSMShaderVars_shared(3).x + gCSMShaderVars_shared(3).y);
	r3.x = dot(r1.zxy, r1.zxy);
	ps = c252.x + ps;
	r7.w = ps;
	r2.xzw = r2.xyz + -gViewInverse(3).xyz;
	ps = clamp(rsqrt(abs(r3.x)), FLT_MIN, FLT_MAX);
	r3.x = ps;
	r7.xyz = r5.xyz * r5.xyz;
	ps = sqrt(r3.y);
	r3.y = ps;
	r8.x = dot(r2.wxz, r2.wxz);
	ps = gLightArtificialIntAmbient1.w * r3.x;
	r6.x = ps;
	r11.xyzw = -r10.xyzw + c252.xxxx;
	ps = gLightArtificialExtAmbient0.w * r3.x;
	r6.y = ps;
	r3.z = r3.x * r1.z + gLightNaturalAmbient0.w;
	r8.yzw = r3.xxx * -gDirectionalLight.xyz;
	ps = gLightArtificialExtAmbient1.w * r3.x;
	r6.z = ps;
	r0.z = saturate(r0.z * gCSMShaderVars_shared(0).w + gCSMShaderVars_shared(1).w);
	r3.x = saturate(dot(r8.wyz, r1.zxy));
	ps = sqrt(abs(r8.x));
	r0.y = ps;
	r6.w = saturate(dot(r6.zxy, r1.zxy));
	ps = -globalFogParams(0).x - -r0.y;
	r0.x = ps;
	r2.y = max(r0.x, c252.w);
	ps = gLightNaturalAmbient1.w * r3.z;
	r3.z = ps;
	r3.z = max(r3.z, c252.w);
	ps = gCSMShaderVars_shared(3).z * r3.y;
	r1.w = ps;
	r8.yzw = r3.zzz * gLightNaturalAmbient0.xyz + gLightNaturalAmbient1.xyz;
	r3.y = r2.y + -globalFogParams(2).x;
	ps = c252.x - r0.z;
	r13.x = ps;
	r1.xyz = r3.zzz * gLightArtificialExtAmbient0.xyz + gLightArtificialExtAmbient1.xyz;
	r0.xyz = r3.zzz * gLightArtificialIntAmbient0.xyz + gLightArtificialIntAmbient1.xyz;
	r6.xyz = r7.xyz * r3.xxx;
	ps = globalFogParams(1).w * r2.y;
	r10.y = ps;
	r6.xyz = r6.xyz * gDirectionalColour.xyz;
	ps = c250.x * r2.y;
	r3.x = ps;
	r0.xyz = r0.xyz * globalScalars2.zzz;
	ps = clamp(rsqrt(abs(r8.x)), FLT_MIN, FLT_MAX);
	r3.z = ps;
	r14.xyzw = r2.yxzw * r3.zzzz;
	ps = max(abs(r9.x), abs(r9.y));
	r3.z = ps;
	r9.xyz = r1.xyz * r7.www + r0.xyz;
	r13.w = saturate(r3.z * c251.w + c252.z);
	r0.y = saturate(dot(r14.wyz, -gDirectionalLight.zxy));
	ps = max(r3.x, r3.x);
	r3.x = r14.x * r2.w;
	ps = -globalFogParams(1).z * ps;
	r7.w = ps;
	r0.z = r3.x * globalFogParams(2).z;
	ps = max(r3.y, r3.y);
	r3.y = ps;
	r0.x = -r0.z * c250.x;
	ps = max(c252.w, c252.w);
	r3.z = ps;
	r3.x = abs(r3.x) > c255.w;
	ps = exp2(r0.x);
	r0.x = ps;
	r0.x = -r0.x + c252.x;
	ps = clamp(rcp(r0.z), FLT_MIN, FLT_MAX);
	r0.z = ps;
	r10.xw = r0.yx * r0.yz;
	ps = max(r3.y, r3.z);
	r0.z = ps;
	r10.z = select(r3.x > 0.0, r10.w, c252.x);
	r1.xyz = r13.xzy * r13.wzy;
	ps = r10.x * r10.x;
	r0.x = ps;
	r2.yz = frac(r12.xy);
	ps = r10.y * r10.z;
	r0.y = ps;
	r2.xw = -r2.zy + c252.xx;
	ps = c250.x * r0.y;
	r3.y = ps;
	r3.xz = r0.xw * r0.xz;
	ps = saturate(exp2(r3.y));
	r3.y = ps;
	r10.xyz = r3.xxx * globalFogColor.xyz + globalFogColorE.xyz;
	r0.xyzw = r11.xwyz >= r4.xxxx;
	ps = c252.x - r3.y;
	r3.x = ps;
	r2.xyzw = r2.xyww * r2.yzxz;
	ps = globalFogParams(2).y * r3.x;
	r3.y = ps;
	r3.x = -r3.y + c252.x;
	ps = exp2(r7.w);
	r4.y = ps;
	r0.x = dot(r2.yxwz, r0.yxwz);
	ps = globalFogParams(1).y * r3.x;
	r4.x = ps;
	r3.x = r0.x + r1.x;
	ps = exp2(r3.z);
	r4.z = ps;
	r2.yzw = r6.www * gDirectionalAmbientColour.xyz;
	ps = saturate(r3.x * r3.x);
	r8.x = ps;
	r0.xyw = -r4.xyz + c252.xxx;
	ps = max(-r8.x, -r8.x);
	r0.w = saturate(r4.x * r0.w + r3.y);
	r3.xyz = r0.yyy * r10.xyz + globalFogColorN.xyz;
	r3.xyz = r0.xxx * r3.xzy;
	ps = r1.w * ps;
	r2.x = ps;
	r0.xyz = r1.yyy * r9.xyz;
	ps = globalFogColorE.w + r3.z;
	r1.y = ps;
	r2.xyzw = r8.xyzw + r2.xyzw;
	ps = globalFogColor.w + r3.x;
	r1.x = ps;
	r0.xyz = r1.zzz * r2.ywz + r0.xzy;
	r0.xyz = r7.xyz * r0.xzy;
	ps = globalFogColorN.w + r3.y;
	r1.z = ps;
	r0.xyz = r6.xyz * r2.xxx + r0.xyz;
	r1.xyz = -r0.xyz + r1.xyz;
	r0.xyz = r1.xyz * r0.www + r0.xyz;
	r0.xyw = r0.zyx * c250.yyy;
	ps = sqrt(abs(r0.x));
	r0.x = ps;
	r1.x = r5.w * gInvColorExpBias.x;
	ps = sqrt(abs(r0.y));
	r0.z = ps;
	r0.y = r1.x * globalScalars.x;
	ps = sqrt(abs(r0.w));
	r0.w = ps;
	ps = sqrt(abs(r0.w));
	oC0.x = ps;
	ps = sqrt(abs(r0.z));
	oC0.y = ps;
	oC0.w = r0.y * r3.w;
	ps = sqrt(abs(r0.x));
	oC0.z = ps;
	[branch] if (g_SpecConstants() & SPEC_CONSTANT_ALPHA_TEST)	{		clip(oC0.w - g_AlphaThreshold);
	}	return;
}