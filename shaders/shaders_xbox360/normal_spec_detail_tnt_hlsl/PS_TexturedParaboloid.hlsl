// Source: normal_spec_detail_tnt.fxc -> PS_TexturedParaboloid

shader_common.h
#ifdef __spirv__

#define DiffuseSampler_Texture2DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 0)
#define DiffuseSampler_Texture3DDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 64)
#define DiffuseSampler_TextureCubeDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 128)
#define DiffuseSampler_SamplerDescriptorIndex vk::RawBufferLoad<uint>(g_PushConstants.SharedConstants + 192)
#define gDirectionalAmbientColour vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 688, 0x10)
#define gDirectionalColour vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 352, 0x10)
#define gDirectionalLight vk::RawBufferLoad<float4>(g_PushConstants.PixelShaderConstants + 336, 0x10)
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
	float4 gDirectionalAmbientColour : packoffset(c43);
	float4 gDirectionalColour : packoffset(c22);
	float4 gDirectionalLight : packoffset(c21);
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
	float4 c252 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c253 = asfloat(uint4(0x0, 0x0, 0x0, 0x0));
	float4 c254 = asfloat(uint4(0x3D000000, 0x0, 0x3C23D70A, 0x3F800000));
	float4 c255 = asfloat(uint4(0x3FB8AA3B, 0x0, 0x0, 0x0));

	float4 r0 = iTexCoord0;
	float4 r1 = iTexCoord1;
	float4 r2 = iTexCoord2;
	float4 r3 = iColor0;
	float4 r4 = iColor1;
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

	r2.xzw = r2.zxy + -gViewInverse(3).zxy;
	r3.z = r2.x * gViewInverse(2).z + c254.w;
	clip(any(c254.y > r3.z) ? -1 : 1);
	r5.yzw = tfetch2D(DiffuseSampler_Texture2DDescriptorIndex, DiffuseSampler_SamplerDescriptorIndex, r0.xy, float2(0, 0)).xyz;
	r3.z = dot(r1.zxy, r1.zxy);
	r0.z = dot(r2.xzw, r2.xzw);
	ps = clamp(rsqrt(abs(r3.z)), FLT_MIN, FLT_MAX);
	r3.z = ps;
	r6.w = r3.z * gLightArtificialExtAmbient1.w;
	ps = sqrt(abs(r0.z));
	r3.w = ps;
	r0.x = r3.z * r1.z + gLightNaturalAmbient0.w;
	r6.y = -globalScalars2.z + c254.w;
	ps = -globalFogParams(0).x - -r3.w;
	r0.y = ps;
	r2.y = max(r0.y, c254.y);
	r5.x = globalFogParams(1).x * c255.x;
	ps = c255.x * r2.y;
	r0.y = ps;
	r0.y = r0.y * -globalFogParams(1).z;
	ps = clamp(rsqrt(abs(r0.z)), FLT_MIN, FLT_MAX);
	r0.z = ps;
	r9.yz = r3.xy * globalScalars.zy;
	r3.xyw = r5.yzw * r4.xyz;
	r5.yzw = r3.xyw * r3.xyw;
	ps = gLightArtificialIntAmbient1.w * r3.z;
	r6.x = ps;
	r3.xyw = r3.zzz * -gDirectionalLight.xyz;
	ps = gLightArtificialExtAmbient0.w * r3.z;
	r6.z = ps;
	r4.z = saturate(dot(r3.wxy, r1.zxy));
	ps = gLightNaturalAmbient1.w * r0.x;
	r3.x = ps;
	r7.xyzw = r2.yzwx * r0.zzzz;
	ps = -globalFogParams(2).x - -r2.y;
	r3.y = ps;
	r0.z = saturate(dot(r6.wxz, r1.zxy));
	ps = max(r7.x, r7.x);
	r4.xy = max(r3.xy, c254.yy);
	ps = r2.x * ps;
	r3.x = ps;
	r3.yzw = r4.xxx * gLightArtificialIntAmbient0.xyz + gLightArtificialIntAmbient1.xyz;
	r8.yzw = r4.xxx * gLightArtificialExtAmbient0.xyz + gLightArtificialExtAmbient1.xyz;
	r0.x = saturate(dot(r7.wyz, -gDirectionalLight.zxy));
	ps = globalFogParams(2).z * r3.x;
	r4.w = ps;
	r1.xyz = r4.xxx * gLightNaturalAmbient0.xyz + gLightNaturalAmbient1.xyz;
	r7.xyz = r0.zzz * gDirectionalAmbientColour.xyz + r1.xyz;
	r0.z = -r4.w * c255.x;
	r3.x = abs(r3.x) > c254.z;
	ps = exp2(r0.z);
	r0.z = ps;
	r0.z = -r0.z + c254.w;
	ps = clamp(rcp(r4.w), FLT_MIN, FLT_MAX);
	r0.w = ps;
	r9.xw = r0.xz * r0.xw;
	r6.x = select(r3.x > 0.0, r9.w, c254.w);
	r0.xzw = r9.xyz * r9.xyz;
	ps = globalFogParams(1).w * r2.y;
	r8.x = ps;
	r4.xyzw = r5.yzwx * r4.zzzy;
	ps = r0.x * r0.x;
	r1.x = ps;
	r2.xyzw = r8.yzwx * r6.yyyx;
	ps = r0.z * r0.z;
	r3.x = ps;
	r1.xyz = r1.xxx * globalFogColor.xyz + globalFogColorE.xyz;
	r6.xyz = r3.yzw * globalScalars2.zzz + r2.xyz;
	ps = gDirectionalLight.w * r3.x;
	r3.x = ps;
	r2.xyz = r3.xxx * gDirectionalColour.xyz;
	ps = max(r2.w, r2.w);
	r3.y = ps;
	r6.xyz = r0.www * r6.xyz;
	ps = c255.x * r3.y;
	r3.x = ps;
	r2.xyz = r4.xzy * r2.xzy;
	ps = saturate(exp2(r3.x));
	r3.x = ps;
	r3.yzw = r0.zzz * r7.xzy + r6.xzy;
	ps = c254.w - r3.x;
	r3.x = ps;
	r3.yzw = r5.yzw * r3.ywz;
	ps = globalFogParams(2).y * r3.x;
	r3.x = ps;
	r4.xyz = r2.xyz * r0.zzz + r3.ywz;
	r3.y = -r3.x + c254.w;
	ps = exp2(r0.y);
	r3.z = ps;
	r3.w = r3.y * globalFogParams(1).y;
	ps = exp2(r4.w);
	r3.y = ps;
	r0.xyz = -r3.wyz + c254.www;
	r3.w = saturate(r3.w * r0.y + r3.x);
	r3.xyz = r0.zzz * r1.xyz + globalFogColorN.xyz;
	r3.xyz = r0.xxx * r3.xyz;
	ps = globalFogColor.w + r3.x;
	r0.x = ps;
	r0.z = r3.z + globalFogColorN.w;
	ps = globalFogColorE.w + r3.y;
	r0.y = ps;
	r3.xyz = -r4.xzy + r0.xyz;
	r3.xyz = r3.xyz * r3.www + r4.xzy;
	r3.xyz = r3.zyx * c254.xxx;
	ps = sqrt(abs(r3.x));
	r3.x = ps;
	ps = sqrt(abs(r3.y));
	r3.y = ps;
	ps = sqrt(abs(r3.z));
	r3.z = ps;
	ps = sqrt(abs(r3.z));
	oC0.x = ps;
	oC0.y = 0.0;
	oC0.z = 0.0;
	oC0.w = 1.0;
	ps = sqrt(abs(r3.y));
	oC0.y = ps;
	ps = sqrt(abs(r3.x));
	oC0.z = ps;
	[branch] if (g_SpecConstants() & SPEC_CONSTANT_ALPHA_TEST)	{		clip(oC0.w - g_AlphaThreshold);
	}	return;
}