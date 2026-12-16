#pragma once
#include <d3d9.h>

extern IDirect3DPixelShader9* g_pDecalAlphaPS;
extern IDirect3DPixelShader9* g_pDecalMultiplyPS;
extern IDirect3DPixelShader9* g_pTerrainBlendPS;
extern IDirect3DPixelShader9* g_pCutoutPS;
extern IDirect3DPixelShader9* g_pNormalSpecPS;
extern IDirect3DPixelShader9* g_pDefaultPS;
extern IDirect3DPixelShader9* g_pCablePS;
extern IDirect3DPixelShader9* g_pTreesPS;

extern IDirect3DVertexShader9* g_pNormalVS;
extern IDirect3DVertexShader9* g_pTerrainVS;
extern IDirect3DVertexShader9* g_pCableVS;
extern IDirect3DVertexShader9* g_pTreesVS;

bool EnsureShadersCreated();
void ReleaseAllShaders();