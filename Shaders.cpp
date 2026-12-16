#include "Shaders.h"
#include "PluginLog.h"
#include <d3dx9.h>
#include "plugin.h"

#pragma comment(lib, "d3dx9.lib")

IDirect3DPixelShader9* g_pDecalAlphaPS = nullptr;
IDirect3DPixelShader9* g_pDecalMultiplyPS = nullptr;
IDirect3DPixelShader9* g_pTerrainBlendPS = nullptr;
IDirect3DPixelShader9* g_pCutoutPS = nullptr;
IDirect3DPixelShader9* g_pNormalSpecPS = nullptr;
IDirect3DPixelShader9* g_pDefaultPS = nullptr;
IDirect3DPixelShader9* g_pCablePS = nullptr;
IDirect3DVertexShader9* g_pNormalVS = nullptr;
IDirect3DVertexShader9* g_pTerrainVS = nullptr;
IDirect3DVertexShader9* g_pCableVS = nullptr;
IDirect3DPixelShader9* g_pTreesPS = nullptr;
IDirect3DVertexShader9* g_pTreesVS = nullptr;

static IDirect3DPixelShader9* LoadPSFromFile(IDirect3DDevice9* device, const char* relPath, const char* name, const char* target = "ps_2_0") {
    ID3DXBuffer* pShaderBuf = nullptr;
    ID3DXBuffer* pErrorBuf = nullptr;
    const char* fullPath = PLUGIN_PATH((char*)relPath);

    HRESULT hr = D3DXCompileShaderFromFileA(fullPath, nullptr, nullptr, "main", target, 0, &pShaderBuf, &pErrorBuf, nullptr);
    if (FAILED(hr)) {
        if (pErrorBuf) {
            WriteLog("[ERROR] %s compile failed (%s): %s", name, fullPath, (char*)pErrorBuf->GetBufferPointer());
            pErrorBuf->Release();
        }
        else {
            WriteLog("[ERROR] %s file not found: %s", name, fullPath);
        }
        return nullptr;
    }

    IDirect3DPixelShader9* ps = nullptr;
    device->CreatePixelShader((DWORD*)pShaderBuf->GetBufferPointer(), &ps);
    pShaderBuf->Release();
    if (ps) WriteLog("[OK] %s loaded from %s", name, fullPath);
    return ps;
}

static IDirect3DVertexShader9* LoadVSFromFile(IDirect3DDevice9* device, const char* relPath, const char* name) {
    ID3DXBuffer* pShaderBuf = nullptr;
    ID3DXBuffer* pErrorBuf = nullptr;
    const char* fullPath = PLUGIN_PATH((char*)relPath);

    HRESULT hr = D3DXCompileShaderFromFileA(fullPath, nullptr, nullptr, "main", "vs_3_0", 0, &pShaderBuf, &pErrorBuf, nullptr);
    if (FAILED(hr)) {
        if (pErrorBuf) {
            WriteLog("[ERROR] %s compile failed (%s): %s", name, fullPath, (char*)pErrorBuf->GetBufferPointer());
            pErrorBuf->Release();
        }
        return nullptr;
    }

    IDirect3DVertexShader9* vs = nullptr;
    device->CreateVertexShader((DWORD*)pShaderBuf->GetBufferPointer(), &vs);
    pShaderBuf->Release();
    if (vs) WriteLog("[OK] %s loaded from %s", name, fullPath); // проверьте: if (vs)
    return vs;
}

bool EnsureShadersCreated() {
    IDirect3DDevice9* device = *(IDirect3DDevice9**)0xC97C28;
    if (!device) return false;

    if (!g_pDecalAlphaPS)    g_pDecalAlphaPS = LoadPSFromFile(device, "shaders\\DecalAlphaPS.hlsl", "DecalAlphaPS", "ps_2_0");
    if (!g_pDecalMultiplyPS) g_pDecalMultiplyPS = LoadPSFromFile(device, "shaders\\DecalMultiplyPS.hlsl", "DecalMultiplyPS", "ps_2_0");
    if (!g_pTerrainVS)       g_pTerrainVS = LoadVSFromFile(device, "shaders\\TerrainVS.hlsl", "TerrainVS");
    if (!g_pTerrainBlendPS)  g_pTerrainBlendPS = LoadPSFromFile(device, "shaders\\TerrainBlendPS.hlsl", "TerrainBlendPS", "ps_3_0");
    if (!g_pNormalVS)     g_pNormalVS = LoadVSFromFile(device, "shaders\\NormalVS.hlsl", "NormalVS");
    if (!g_pNormalSpecPS) g_pNormalSpecPS = LoadPSFromFile(device, "shaders\\NormalSpecPS.hlsl", "NormalSpecPS", "ps_3_0");
    if (!g_pCutoutPS)  g_pCutoutPS = LoadPSFromFile(device, "shaders\\CutoutPS.hlsl", "CutoutPS", "ps_2_0");
    if (!g_pDefaultPS) g_pDefaultPS = LoadPSFromFile(device, "shaders\\DefaultPS.hlsl", "DefaultPS", "ps_2_0");
    if (!g_pCablePS)  g_pCablePS = LoadPSFromFile(device, "shaders\\CablePS.hlsl", "CablePS", "ps_2_0");
    if (!g_pCableVS)  g_pCableVS = LoadVSFromFile(device, "shaders\\CableVS.hlsl", "CableVS");
    if (!g_pTreesPS) g_pTreesPS = LoadPSFromFile(device, "shaders\\TreesPS.hlsl", "TreesPS", "ps_3_0");
    if (!g_pTreesVS) g_pTreesVS = LoadVSFromFile(device, "shaders\\TreesVS.hlsl", "TreesVS");

    // Возвращаем true, если загрузился хотя бы базовый шейдер декалей
    return (g_pDecalAlphaPS != nullptr);
}

void ReleaseAllShaders() {
    if (g_pDecalAlphaPS) { g_pDecalAlphaPS->Release();    g_pDecalAlphaPS = nullptr; }
    if (g_pDecalMultiplyPS) { g_pDecalMultiplyPS->Release(); g_pDecalMultiplyPS = nullptr; }
    if (g_pTerrainBlendPS) { g_pTerrainBlendPS->Release();  g_pTerrainBlendPS = nullptr; }
    if (g_pCutoutPS) { g_pCutoutPS->Release();        g_pCutoutPS = nullptr; }
    if (g_pNormalSpecPS) { g_pNormalSpecPS->Release();    g_pNormalSpecPS = nullptr; }
    if (g_pDefaultPS) { g_pDefaultPS->Release();       g_pDefaultPS = nullptr; }
    if (g_pTerrainVS) { g_pTerrainVS->Release(); g_pTerrainVS = nullptr; }
    if (g_pNormalVS) { g_pNormalVS->Release(); g_pNormalVS = nullptr; }
    if (g_pCablePS) { g_pCablePS->Release(); g_pCablePS = nullptr; }
    if (g_pCableVS) { g_pCableVS->Release(); g_pCableVS = nullptr; }
    if (g_pTreesPS) { g_pTreesPS->Release(); g_pTreesPS = nullptr; }
    if (g_pTreesVS) { g_pTreesVS->Release(); g_pTreesVS = nullptr; }
}