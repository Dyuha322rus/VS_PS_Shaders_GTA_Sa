#include "RenderHooks.h"
#include "RwDecalPlugin.h"
#include "Shaders.h"
#include "PluginLog.h"
#include <d3d9.h>
#include <vector>
#include <cstring>
#include <cmath>
#include "TangentGenerator.h"
#include <d3dx9.h>
#include "CTxdStore.h"
#include "EntityVisuals.h"
#include "CTimeCycle.h"
#include "CClock.h"

#pragma pack(push, 1)
struct RwMeshHeaderRaw {
    RwUInt32 flags;
    RwUInt16 numMeshes;
    RwUInt16 pad;
    RwUInt32 totalIndicesInMesh;
    RwUInt32 firstMeshOffset;
};
static_assert(sizeof(RwMeshHeaderRaw) == 16, "RwMeshHeaderRaw must be 16 bytes");

struct RwMeshRaw {
    void* indices;
    RwUInt32 numIndices;
    RpMaterial* material;
};
static_assert(sizeof(RwMeshRaw) == 12, "RwMeshRaw must be 12 bytes");
#pragma pack(pop)

struct ActiveShaderEntry {
    RpMaterial* material;
    RwUInt32 expectedStartIndex;
    RwUInt32 expectedPrimCount;
    int meshIndex;
    bool hasMeshBounds;

    IDirect3DBaseTexture9* baseD3DTex;
    unsigned int decalType;
    unsigned int flags;
    IDirect3DBaseTexture9* layerD3DTex[EXTRA_LAYERS_COUNT];
    IDirect3DBaseTexture9* normD3DTex[4];
    IDirect3DBaseTexture9* specD3DTex;
    GtaVShaderParams params;
    IDirect3DBaseTexture9* paletteD3DTex;
    IDirect3DBaseTexture9* lookupD3DTex;

    RwTexture* baseRwTex;
    RwTexture* layerRwTex[EXTRA_LAYERS_COUNT];
    RwTexture* normRwTex[4];
    RwTexture* specRwTex;
    RwTexture* paletteRwTex;
    RwTexture* detailRwTex;
    RwTexture* lookupRwTex;
};

static RpGeometry* g_pCurrentGeometry = nullptr;
static bool g_bCurrentGeometryHasMeshHeader = false;
static bool g_bIsDumpsterDebugTarget = false;

static inline IDirect3DBaseTexture9* GetLiveD3DTex(RwTexture* rwTex, IDirect3DBaseTexture9* fallback) {
    if (rwTex && rwTex->raster) {
        IDirect3DBaseTexture9* live = *(IDirect3DBaseTexture9**)((BYTE*)rwTex->raster + sizeof(RwRaster));
        if (live) return live;
    }
    return fallback;
}

struct ShaderVec4 {
    float x, y, z, w;
};

struct SceneLightingInfo {
    ShaderVec4 c6;
    ShaderVec4 c7;
    ShaderVec4 sunDir;
};

static SceneLightingInfo ComputeSceneLightingConstants() {
    SceneLightingInfo info;
    memset(&info, 0, sizeof(info));

    // Читаем точное время напрямую из памяти GTA SA 1.0 US (часы, минуты, секунды)
    uint8_t hours = *(uint8_t*)0xB70153;
    uint8_t minutes = *(uint8_t*)0xB70152;
    uint16_t seconds = *(uint16_t*)0xB70150;
    float hour = (float)hours + ((float)minutes + (float)seconds / 60.0f) / 60.0f;

    // Непрерывная плавная кривая суток без порогов (пик ночи в 01:30, пик дня в 13:30)
    // cos((hour - 1.5) * 2*PI / 24): +1.0 в 01:30 ночи, -1.0 в 13:30 дня
    float phase = cosf((hour - 1.5f) * 0.26179938f); // 2 * PI / 24 = 0.26179938
    // Растягиваем переход на широкие сумерки (примерно с 18:30 до 22:30 и с 04:30 до 08:30)
    float t = (phase + 0.35f) / 0.70f;
    if (t < 0.0f) t = 0.0f;
    if (t > 1.0f) t = 1.0f;
    float nightFactor = t * t * (3.0f - 2.0f * t);


    const int* tcCols = (const int*)0xB7C4A0;
    float ambR = (float)tcCols[0] / 255.0f;
    float ambG = (float)tcCols[1] / 255.0f;
    float ambB = (float)tcCols[2] / 255.0f;
    float ambLuma = ambR * 0.299f + ambG * 0.587f + ambB * 0.114f;

    float dirR = (float)tcCols[6] / 255.0f;
    float dirG = (float)tcCols[7] / 255.0f;
    float dirB = (float)tcCols[8] / 255.0f;
    float dirLuma = dirR * 0.299f + dirG * 0.587f + dirB * 0.114f;

    float maxAmb = (ambR > ambG) ? ((ambR > ambB) ? ambR : ambB) : ((ambG > ambB) ? ambG : ambB);
    if (maxAmb > 0.01f) {
        float tintStrength = 0.06f + nightFactor * 0.12f;
        info.c7.x = 1.0f + ((ambR / maxAmb) - 1.0f) * tintStrength;
        info.c7.y = 1.0f + ((ambG / maxAmb) - 1.0f) * tintStrength;
        info.c7.z = 1.0f + ((ambB / maxAmb) - 1.0f) * tintStrength;
    }
    else {
        info.c7.x = 0.92f;
        info.c7.y = 0.95f;
        info.c7.z = 1.00f;
    }
    info.c7.w = 1.0f;

    // Индивидуальные множители AO из .ipl (по умолчанию 255 -> 1.0)
    const CEntityVisualParams* entParams = GetCurrentRenderingEntityParams();
    float aoMult = entParams ? ((float)entParams->ambientOcclusionMultiplier / 255.0f) : 1.0f;
    float artAoMult = entParams ? ((float)entParams->artificialAmbientOcclusion / 255.0f) : 1.0f;

    // Естественный свет: ночью ~0.15 (комфортно читается геометрия в тон траве GTA SA), днём достигает ~0.95
    float naturalScale = 0.92f * (1.0f - nightFactor) + 0.15f * nightFactor;
    if (naturalScale < 0.14f) naturalScale = 0.14f;
    if (naturalScale > 1.00f) naturalScale = 1.00f;

    // Прямой солнечный свет и блики: днём ~0.85, ночью ~0.06
    float sunScale = dirLuma * (1.0f - nightFactor * 0.92f);

    // Искусственный свет фонарей/окон: днём почти отключён (0.05), ночью заметная подсветка от фонарей (0.72)
    float artificialScale = (0.05f + nightFactor * 0.72f) * artAoMult;


    info.c6.x = naturalScale * aoMult;
    info.c6.y = sunScale;
    info.c6.z = artificialScale;
    info.c6.w = nightFactor;

    int sunIdx = CTimeCycle::m_CurrentStoredValue;
    if (sunIdx >= 0 && sunIdx < 23) {
        CVector& sv = CTimeCycle::m_VectorToSun[sunIdx];
        float len = sqrtf(sv.x * sv.x + sv.y * sv.y + sv.z * sv.z);
        if (len > 0.001f) {
            info.sunDir.x = sv.x / len;
            info.sunDir.y = sv.y / len;
            info.sunDir.z = sv.z / len;
            info.sunDir.w = 0.0f;
            return info;
        }
    }

    info.sunDir.x = 0.45f;
    info.sunDir.y = 0.55f;
    info.sunDir.z = 0.70f;
    info.sunDir.w = 0.0f;
    return info;
}

static std::vector<ActiveShaderEntry> g_ActiveShaders;
static bool g_bIsCustomAtomic = false;

typedef void(__cdecl* RwDefaultRenderCallBack_t)(RwResEntry* repEntry, void* object, RwUInt8 type, RwUInt32 flags);
static RwDefaultRenderCallBack_t g_TrampolineDefaultRenderCB = nullptr;

typedef HRESULT(WINAPI* DrawIndexedPrimitive_t)(
    IDirect3DDevice9* device, D3DPRIMITIVETYPE Type, INT BaseVertexIndex,
    UINT MinVertexIndex, UINT NumVertices, UINT startIndex, UINT primCount
    );
static DrawIndexedPrimitive_t g_OriginalDrawIndexedPrimitive = nullptr;

static HRESULT WINAPI Hooked_DrawIndexedPrimitive(
    IDirect3DDevice9* device, D3DPRIMITIVETYPE Type, INT BaseVertexIndex,
    UINT MinVertexIndex, UINT NumVertices, UINT startIndex, UINT primCount)
{
    if (g_bIsCustomAtomic && !g_ActiveShaders.empty()) {
        IDirect3DBaseTexture9* currentTex = nullptr;
        device->GetTexture(0, &currentTex);
        ActiveShaderEntry matched;
        memset(&matched, 0, sizeof(matched));

        bool found = false;

        if (g_bCurrentGeometryHasMeshHeader) {
            for (size_t i = 0; i < g_ActiveShaders.size(); i++) {
                const ActiveShaderEntry& ent = g_ActiveShaders[i];
                if (ent.hasMeshBounds &&
                    ent.expectedStartIndex == (RwUInt32)startIndex &&
                    ent.expectedPrimCount == (RwUInt32)primCount) {
                    matched = ent;
                    found = true;
                    break;
                }
            }
        }
        else if (currentTex) {
            for (size_t i = 0; i < g_ActiveShaders.size(); i++) {
                const ActiveShaderEntry& ent = g_ActiveShaders[i];
                IDirect3DBaseTexture9* liveBase = GetLiveD3DTex(ent.baseRwTex, ent.baseD3DTex);
                if (currentTex == ent.baseD3DTex || currentTex == liveBase) {
                    matched = ent;
                    found = true;
                    break;
                }
            }
        }

        if (found && matched.baseD3DTex) {
            matched.baseD3DTex = GetLiveD3DTex(matched.baseRwTex, matched.baseD3DTex);
            matched.specD3DTex = GetLiveD3DTex(matched.specRwTex, matched.specD3DTex);
            matched.paletteD3DTex = GetLiveD3DTex(matched.paletteRwTex, matched.paletteD3DTex);
            matched.lookupD3DTex = GetLiveD3DTex(matched.lookupRwTex, matched.lookupD3DTex);
            for (int k = 0; k < EXTRA_LAYERS_COUNT; k++) {
                matched.layerD3DTex[k] = GetLiveD3DTex(matched.layerRwTex[k], matched.layerD3DTex[k]);
            }
            for (int k = 0; k < 4; k++) {
                matched.normD3DTex[k] = GetLiveD3DTex(matched.normRwTex[k], matched.normD3DTex[k]);
            }
        }

        if (currentTex) currentTex->Release();

        if (!found) {
            return g_OriginalDrawIndexedPrimitive(device, Type, BaseVertexIndex, MinVertexIndex, NumVertices, startIndex, primCount);
        }

        SceneLightingInfo sceneLight = ComputeSceneLightingConstants();
        device->SetPixelShaderConstantF(6, (const float*)&sceneLight.c6, 1);
        device->SetPixelShaderConstantF(7, (const float*)&sceneLight.c7, 1);

        // РЕЖИМ 3: 4-СЛОЙНЫЙ БЛЕНДИНГ ЗЕМЛИ / АСФАЛЬТА
        if (matched.decalType == GTAV_MAT_TERRAIN_4LYR && g_pTerrainBlendPS && g_pTerrainVS && g_pCurrentGeometry) {
            IDirect3DVertexDeclaration9* prevDecl = nullptr;
            device->GetVertexDeclaration(&prevDecl);

            GeometryTangentData* tanData = GetOrCreateGeometryTangents(device, g_pCurrentGeometry, prevDecl);
            if (tanData && tanData->pTangentVB && tanData->pDecl) {
                IDirect3DPixelShader9* prevPS = nullptr;
                IDirect3DVertexShader9* prevVS = nullptr;
                IDirect3DVertexBuffer9* prevStream1 = nullptr;
                UINT prevOffset1 = 0, prevStride1 = 0;

                IDirect3DBaseTexture9* prevTex[9] = { nullptr };
                DWORD prevTexCoordIdx[9] = { 0 };
                DWORD prevColorVertex = 0, prevDiffuseSrc = 0;

                device->GetPixelShader(&prevPS);
                device->GetVertexShader(&prevVS);
                device->GetStreamSource(1, &prevStream1, &prevOffset1, &prevStride1);
                device->GetRenderState(D3DRS_COLORVERTEX, &prevColorVertex);
                device->GetRenderState(D3DRS_DIFFUSEMATERIALSOURCE, &prevDiffuseSrc);

                for (int s = 1; s <= 9; s++) {
                    device->GetTexture(s, &prevTex[s - 1]);
                    device->GetTextureStageState(s, D3DTSS_TEXCOORDINDEX, &prevTexCoordIdx[s - 1]);
                }

                for (int l = 0; l < EXTRA_LAYERS_COUNT; l++) {
                    IDirect3DBaseTexture9* layerTex = matched.layerD3DTex[l];
                    device->SetTexture(l + 1, layerTex ? layerTex : matched.baseD3DTex);
                    device->SetTextureStageState(l + 1, D3DTSS_TEXCOORDINDEX, 1);
                }
                for (int n = 0; n < 4; n++) {
                    IDirect3DBaseTexture9* normTex = matched.normD3DTex[n];
                    device->SetTexture(n + 4, normTex ? normTex : matched.baseD3DTex);
                    device->SetTextureStageState(n + 4, D3DTSS_TEXCOORDINDEX, (n == 0) ? 0 : 1);
                }
                device->SetTexture(8, matched.lookupD3DTex ? matched.lookupD3DTex : matched.baseD3DTex);
                device->SetTextureStageState(8, D3DTSS_TEXCOORDINDEX, 1);
                device->SetSamplerState(8, D3DSAMP_ADDRESSU, D3DTADDRESS_WRAP);
                device->SetSamplerState(8, D3DSAMP_ADDRESSV, D3DTADDRESS_WRAP);
                device->SetSamplerState(8, D3DSAMP_MINFILTER, D3DTEXF_LINEAR);
                device->SetSamplerState(8, D3DSAMP_MAGFILTER, D3DTEXF_LINEAR);
                device->SetSamplerState(8, D3DSAMP_MIPFILTER, D3DTEXF_LINEAR);
                device->SetTexture(9, matched.paletteD3DTex ? matched.paletteD3DTex : matched.baseD3DTex);
                device->SetTextureStageState(9, D3DTSS_TEXCOORDINDEX, 0);
                device->SetSamplerState(9, D3DSAMP_ADDRESSU, D3DTADDRESS_CLAMP);
                device->SetSamplerState(9, D3DSAMP_ADDRESSV, D3DTADDRESS_CLAMP);
                for (int s = 0; s < 8; s++) {
                    device->SetSamplerState(s, D3DSAMP_ADDRESSU, D3DTADDRESS_WRAP);
                    device->SetSamplerState(s, D3DSAMP_ADDRESSV, D3DTADDRESS_WRAP);
                }
                device->SetStreamSource(1, tanData->pTangentVB, 0, sizeof(D3DXVECTOR4));
                device->SetVertexDeclaration(tanData->pDecl);
                D3DXMATRIX matWorld, matView, matProj, matWV, matWVP;
                device->GetTransform(D3DTS_WORLD, &matWorld);
                device->GetTransform(D3DTS_VIEW, &matView);
                device->GetTransform(D3DTS_PROJECTION, &matProj);
                D3DXMatrixMultiply(&matWV, &matWorld, &matView);
                D3DXMatrixMultiply(&matWVP, &matWV, &matProj);
                D3DXMATRIX matWVP_T, matWorld_T;
                D3DXMatrixTranspose(&matWVP_T, &matWVP);
                D3DXMatrixTranspose(&matWorld_T, &matWorld);
                device->SetVertexShaderConstantF(0, (const float*)&matWVP_T, 4);
                device->SetVertexShaderConstantF(4, (const float*)&matWorld_T, 4);
                D3DXMATRIX matInvView;
                D3DXMatrixInverse(&matInvView, nullptr, &matView);
                ShaderVec4 camPos = { matInvView._41, matInvView._42, matInvView._43, 1.0f };
                ShaderVec4 terrainFlags = {
                matched.lookupD3DTex ? 1.0f : 0.0f,
                matched.paletteD3DTex ? 1.0f : 0.0f,
                matched.params.tintSelector,
                0.0f
                };
                device->SetPixelShaderConstantF(0, (const float*)&matched.params, 1);
                device->SetPixelShaderConstantF(1, (const float*)&camPos, 1);
                device->SetPixelShaderConstantF(2, (const float*)&sceneLight.sunDir, 1);
                device->SetPixelShaderConstantF(3, (const float*)&terrainFlags, 1);
                device->SetRenderState(D3DRS_COLORVERTEX, TRUE);
                device->SetRenderState(D3DRS_DIFFUSEMATERIALSOURCE, D3DMCS_COLOR1);
                device->SetVertexShader(g_pTerrainVS);
                device->SetPixelShader(g_pTerrainBlendPS);
                HRESULT hr = g_OriginalDrawIndexedPrimitive(device, Type, BaseVertexIndex, MinVertexIndex, NumVertices, startIndex, primCount);
                for (int s = 1; s <= 9; s++) {
                    device->SetTexture(s, prevTex[s - 1]);
                    if (prevTex[s - 1]) prevTex[s - 1]->Release();
                    device->SetTextureStageState(s, D3DTSS_TEXCOORDINDEX, prevTexCoordIdx[s - 1]);
                }
                device->SetStreamSource(1, prevStream1, prevOffset1, prevStride1);
                if (prevStream1) prevStream1->Release();
                device->SetVertexDeclaration(prevDecl);
                if (prevDecl) prevDecl->Release();
                device->SetRenderState(D3DRS_COLORVERTEX, prevColorVertex);
                device->SetRenderState(D3DRS_DIFFUSEMATERIALSOURCE, prevDiffuseSrc);
                device->SetVertexShader(prevVS);
                if (prevVS) prevVS->Release();
                device->SetPixelShader(prevPS);
                if (prevPS) prevPS->Release();
                return hr;
            }
            if (prevDecl) prevDecl->Release();
        }
        // РЕЖИМ 4: CUTOUT
        if (matched.decalType == GTAV_MAT_CUTOUT) {
            IDirect3DPixelShader9* prevPS = nullptr;
            DWORD prevAlphaTest = 0, prevAlphaFunc = 0, prevAlphaRef = 0, prevCull = 0, prevZWrite = 0;
            device->GetPixelShader(&prevPS);
            device->GetRenderState(D3DRS_ALPHATESTENABLE, &prevAlphaTest);
            device->GetRenderState(D3DRS_ALPHAFUNC, &prevAlphaFunc);
            device->GetRenderState(D3DRS_ALPHAREF, &prevAlphaRef);
            device->GetRenderState(D3DRS_CULLMODE, &prevCull);
            device->GetRenderState(D3DRS_ZWRITEENABLE, &prevZWrite);
            device->SetRenderState(D3DRS_ALPHATESTENABLE, TRUE);
            device->SetRenderState(D3DRS_ALPHAFUNC, D3DCMP_GREATEREQUAL);
            device->SetRenderState(D3DRS_ALPHAREF, 128);
            device->SetRenderState(D3DRS_ZWRITEENABLE, TRUE);
            device->SetRenderState(D3DRS_CULLMODE, D3DCULL_NONE);
            if (g_pCutoutPS) device->SetPixelShader(g_pCutoutPS);
            HRESULT hr = g_OriginalDrawIndexedPrimitive(device, Type, BaseVertexIndex, MinVertexIndex, NumVertices, startIndex, primCount);
            device->SetRenderState(D3DRS_ALPHATESTENABLE, prevAlphaTest);
            device->SetRenderState(D3DRS_ALPHAFUNC, prevAlphaFunc);
            device->SetRenderState(D3DRS_ALPHAREF, prevAlphaRef);
            device->SetRenderState(D3DRS_CULLMODE, prevCull);
            device->SetRenderState(D3DRS_ZWRITEENABLE, prevZWrite);
            device->SetPixelShader(prevPS);
            if (prevPS) prevPS->Release();
            return hr;
        }
        // РЕЖИМЫ 1 и 2: ДЕКАЛИ (Alpha и Multiply)
        if (matched.decalType == GTAV_MAT_DECAL_ALPHA || matched.decalType == GTAV_MAT_DECAL_DIRT) {
            IDirect3DPixelShader9* prevPS = nullptr;
            DWORD prevAlphaBlend = 0, prevSrcBlend = 0, prevDestBlend = 0, prevZWrite = 0, prevAlphaTest = 0, prevCull = 0;
            DWORD prevAddrU = 0, prevAddrV = 0, prevFog = 0, prevColorVertex = 0, prevDiffuseSrc = 0;
            device->GetPixelShader(&prevPS);
            device->GetRenderState(D3DRS_ALPHABLENDENABLE, &prevAlphaBlend);
            device->GetRenderState(D3DRS_SRCBLEND, &prevSrcBlend);
            device->GetRenderState(D3DRS_DESTBLEND, &prevDestBlend);
            device->GetRenderState(D3DRS_ZWRITEENABLE, &prevZWrite);
            device->GetRenderState(D3DRS_ALPHATESTENABLE, &prevAlphaTest);
            device->GetRenderState(D3DRS_CULLMODE, &prevCull);
            device->GetRenderState(D3DRS_FOGENABLE, &prevFog);
            device->GetRenderState(D3DRS_COLORVERTEX, &prevColorVertex);
            device->GetRenderState(D3DRS_DIFFUSEMATERIALSOURCE, &prevDiffuseSrc);
            device->GetSamplerState(0, D3DSAMP_ADDRESSU, &prevAddrU);
            device->GetSamplerState(0, D3DSAMP_ADDRESSV, &prevAddrV);
            device->SetRenderState(D3DRS_ALPHABLENDENABLE, TRUE);
            device->SetRenderState(D3DRS_ALPHATESTENABLE, FALSE);
            device->SetRenderState(D3DRS_ZWRITEENABLE, FALSE);
            device->SetRenderState(D3DRS_CULLMODE, D3DCULL_NONE);
            device->SetRenderState(D3DRS_FOGENABLE, FALSE);
            device->SetRenderState(D3DRS_COLORVERTEX, TRUE);
            device->SetRenderState(D3DRS_DIFFUSEMATERIALSOURCE, D3DMCS_COLOR1);
            device->SetSamplerState(0, D3DSAMP_ADDRESSU, D3DTADDRESS_WRAP);
            device->SetSamplerState(0, D3DSAMP_ADDRESSV, D3DTADDRESS_WRAP);
            float bias = -0.0001f;
            device->SetRenderState(D3DRS_DEPTHBIAS, *(DWORD*)&bias);
            if (matched.decalType == GTAV_MAT_DECAL_DIRT && g_pDecalMultiplyPS) {
                device->SetRenderState(D3DRS_SRCBLEND, D3DBLEND_DESTCOLOR);
                device->SetRenderState(D3DRS_DESTBLEND, D3DBLEND_ZERO);
                device->SetPixelShader(g_pDecalMultiplyPS);
            }
            else if (g_pDecalAlphaPS) {
                device->SetRenderState(D3DRS_SRCBLEND, D3DBLEND_SRCALPHA);
                device->SetRenderState(D3DRS_DESTBLEND, D3DBLEND_INVSRCALPHA);
                ShaderVec4 decalFlags = {
                (matched.paletteD3DTex != nullptr || (matched.flags & 0x14) != 0) ? 1.0f : 0.0f,
                0.0f,
                0.0f,
                0.0f
                };
                device->SetPixelShaderConstantF(0, (const float*)&decalFlags, 1);
                device->SetPixelShader(g_pDecalAlphaPS);
            }
            HRESULT hr = g_OriginalDrawIndexedPrimitive(device, Type, BaseVertexIndex, MinVertexIndex, NumVertices, startIndex, primCount);
            device->SetRenderState(D3DRS_DEPTHBIAS, 0);
            device->SetRenderState(D3DRS_CULLMODE, prevCull);
            device->SetRenderState(D3DRS_ALPHABLENDENABLE, prevAlphaBlend);
            device->SetRenderState(D3DRS_ALPHATESTENABLE, prevAlphaTest);
            device->SetRenderState(D3DRS_SRCBLEND, prevSrcBlend);
            device->SetRenderState(D3DRS_DESTBLEND, prevDestBlend);
            device->SetRenderState(D3DRS_ZWRITEENABLE, prevZWrite);
            device->SetRenderState(D3DRS_FOGENABLE, prevFog);
            device->SetRenderState(D3DRS_COLORVERTEX, prevColorVertex);
            device->SetRenderState(D3DRS_DIFFUSEMATERIALSOURCE, prevDiffuseSrc);
            device->SetSamplerState(0, D3DSAMP_ADDRESSU, prevAddrU);
            device->SetSamplerState(0, D3DSAMP_ADDRESSV, prevAddrV);
            device->SetPixelShader(prevPS);
            if (prevPS) prevPS->Release();
            return hr;
        }
        // РЕЖИМ 0: СТАНДАРТНЫЕ МАТЕРИАЛЫ GTA V (включая default_tnt.sps)
        if (matched.decalType == 0 && matched.baseD3DTex && g_pDefaultPS) {
            IDirect3DPixelShader9* prevPS = nullptr;
            IDirect3DBaseTexture9* prevTex3 = nullptr;
            DWORD prevAddrU3 = 0, prevAddrV3 = 0, prevMin3 = 0, prevMag3 = 0, prevMip3 = 0;
            device->GetPixelShader(&prevPS);
            device->GetTexture(3, &prevTex3);
            device->GetSamplerState(3, D3DSAMP_ADDRESSU, &prevAddrU3);
            device->GetSamplerState(3, D3DSAMP_ADDRESSV, &prevAddrV3);
            device->GetSamplerState(3, D3DSAMP_MINFILTER, &prevMin3);
            device->GetSamplerState(3, D3DSAMP_MAGFILTER, &prevMag3);
            device->GetSamplerState(3, D3DSAMP_MIPFILTER, &prevMip3);
            device->SetPixelShader(g_pDefaultPS);
            device->SetTexture(3, matched.paletteD3DTex ? matched.paletteD3DTex : matched.baseD3DTex);
            device->SetSamplerState(3, D3DSAMP_ADDRESSU, D3DTADDRESS_CLAMP);
            device->SetSamplerState(3, D3DSAMP_ADDRESSV, D3DTADDRESS_CLAMP);
            device->SetSamplerState(3, D3DSAMP_MINFILTER, D3DTEXF_POINT);
            device->SetSamplerState(3, D3DSAMP_MAGFILTER, D3DTEXF_POINT);
            device->SetSamplerState(3, D3DSAMP_MIPFILTER, D3DTEXF_NONE);
            ShaderVec4 defaultFlags = {
            0.0f,
            0.0f,
            matched.paletteD3DTex ? 1.0f : 0.0f,
            matched.params.tintSelector
            };
            device->SetPixelShaderConstantF(3, (const float*)&defaultFlags, 1);
            HRESULT hr = g_OriginalDrawIndexedPrimitive(device, Type, BaseVertexIndex, MinVertexIndex, NumVertices, startIndex, primCount);
            device->SetTexture(3, prevTex3);
            if (prevTex3) prevTex3->Release();
            device->SetSamplerState(3, D3DSAMP_ADDRESSU, prevAddrU3);
            device->SetSamplerState(3, D3DSAMP_ADDRESSV, prevAddrV3);
            device->SetSamplerState(3, D3DSAMP_MINFILTER, prevMin3);
            device->SetSamplerState(3, D3DSAMP_MAGFILTER, prevMag3);
            device->SetSamplerState(3, D3DSAMP_MIPFILTER, prevMip3);
            device->SetPixelShader(prevPS);
            if (prevPS) prevPS->Release();
            return hr;
        }
        // РЕЖИМ 7: ПРОВОДА ЛЭП (cable.sps)
        if (matched.decalType == GTAV_MAT_CABLE && g_pCableVS && g_pCablePS) {
            IDirect3DPixelShader9* prevPS = nullptr;
            IDirect3DVertexShader9* prevVS = nullptr;
            DWORD prevCull = 0, prevAlphaBlend = 0, prevSrcBlend = 0, prevDstBlend = 0;
            device->GetPixelShader(&prevPS);
            device->GetVertexShader(&prevVS);
            device->GetRenderState(D3DRS_CULLMODE, &prevCull);
            device->GetRenderState(D3DRS_ALPHABLENDENABLE, &prevAlphaBlend);
            device->GetRenderState(D3DRS_SRCBLEND, &prevSrcBlend);
            device->GetRenderState(D3DRS_DESTBLEND, &prevDstBlend);
            D3DXMATRIX matWorld, matView, matProj, matWV, matWVP;
            device->GetTransform(D3DTS_WORLD, &matWorld);
            device->GetTransform(D3DTS_VIEW, &matView);
            device->GetTransform(D3DTS_PROJECTION, &matProj);
            D3DXMatrixMultiply(&matWV, &matWorld, &matView);
            D3DXMatrixMultiply(&matWVP, &matWV, &matProj);
            D3DXMATRIX matWVP_T, matWorld_T, matInvView;
            D3DXMatrixTranspose(&matWVP_T, &matWVP);
            D3DXMatrixTranspose(&matWorld_T, &matWorld);
            D3DXMatrixInverse(&matInvView, nullptr, &matView);
            ShaderVec4 camPos = { matInvView._41, matInvView._42, matInvView._43, 1.0f };
            device->SetVertexShaderConstantF(0, (const float*)&matWVP_T, 4);
            device->SetVertexShaderConstantF(4, (const float*)&matWorld_T, 4);
            device->SetVertexShaderConstantF(8, (const float*)&camPos, 1);
            device->SetRenderState(D3DRS_CULLMODE, D3DCULL_NONE);
            device->SetRenderState(D3DRS_ALPHABLENDENABLE, TRUE);
            device->SetRenderState(D3DRS_SRCBLEND, D3DBLEND_SRCALPHA);
            device->SetRenderState(D3DRS_DESTBLEND, D3DBLEND_INVSRCALPHA);
            device->SetVertexShader(g_pCableVS);
            device->SetPixelShader(g_pCablePS);
            HRESULT hr = g_OriginalDrawIndexedPrimitive(device, Type, BaseVertexIndex, MinVertexIndex, NumVertices, startIndex, primCount);
            device->SetRenderState(D3DRS_CULLMODE, prevCull);
            device->SetRenderState(D3DRS_ALPHABLENDENABLE, prevAlphaBlend);
            device->SetRenderState(D3DRS_SRCBLEND, prevSrcBlend);
            device->SetRenderState(D3DRS_DESTBLEND, prevDstBlend);
            device->SetVertexShader(prevVS);
            if (prevVS) prevVS->Release();
            device->SetPixelShader(prevPS);
            if (prevPS) prevPS->Release();
            return hr;
        }
        // РЕЖИМ 8: ДЕРЕВЬЯ И ЛИСТВА (trees*.sps)
        if (matched.decalType == GTAV_MAT_TREES) {
            IDirect3DPixelShader9* prevPS = nullptr;
            IDirect3DVertexShader9* prevVS = nullptr;
            DWORD prevAlphaTest = 0, prevAlphaFunc = 0, prevAlphaRef = 0, prevCull = 0, prevZWrite = 0;
            device->GetPixelShader(&prevPS);
            device->GetVertexShader(&prevVS);
            device->GetRenderState(D3DRS_ALPHATESTENABLE, &prevAlphaTest);
            device->GetRenderState(D3DRS_ALPHAFUNC, &prevAlphaFunc);
            device->GetRenderState(D3DRS_ALPHAREF, &prevAlphaRef);
            device->GetRenderState(D3DRS_CULLMODE, &prevCull);
            device->GetRenderState(D3DRS_ZWRITEENABLE, &prevZWrite);
            device->SetRenderState(D3DRS_ALPHATESTENABLE, TRUE);
            device->SetRenderState(D3DRS_ALPHAFUNC, D3DCMP_GREATEREQUAL);
            device->SetRenderState(D3DRS_ALPHAREF, 128);
            device->SetRenderState(D3DRS_ZWRITEENABLE, TRUE);
            device->SetRenderState(D3DRS_CULLMODE, D3DCULL_NONE);
            IDirect3DBaseTexture9* prevTex1 = nullptr;
            IDirect3DBaseTexture9* prevTex2 = nullptr;
            IDirect3DBaseTexture9* prevTex3 = nullptr;
            device->GetTexture(1, &prevTex1);
            device->GetTexture(2, &prevTex2);
            device->GetTexture(3, &prevTex3);
            IDirect3DBaseTexture9* normTex = matched.normD3DTex[0];
            device->SetTexture(1, normTex ? normTex : matched.baseD3DTex);
            device->SetTexture(2, matched.specD3DTex ? matched.specD3DTex : matched.baseD3DTex);
            device->SetTexture(3, matched.paletteD3DTex ? matched.paletteD3DTex : matched.baseD3DTex);
            if (g_pTreesPS && g_pTreesVS) {
                D3DXMATRIX matWorld, matView, matProj, matWV, matWVP, matWVP_T, matWorld_T;
                device->GetTransform(D3DTS_WORLD, &matWorld);
                device->GetTransform(D3DTS_VIEW, &matView);
                device->GetTransform(D3DTS_PROJECTION, &matProj);
                D3DXMatrixMultiply(&matWV, &matWorld, &matView);
                D3DXMatrixMultiply(&matWVP, &matWV, &matProj);
                D3DXMatrixTranspose(&matWVP_T, &matWVP);
                D3DXMatrixTranspose(&matWorld_T, &matWorld);
                device->SetVertexShaderConstantF(0, (const float*)&matWVP_T, 4);
                device->SetVertexShaderConstantF(4, (const float*)&matWorld_T, 4);
                ShaderVec4 treeFlags = {
                matched.specD3DTex ? 1.0f : 0.0f,
                normTex ? 1.0f : 0.0f,
                matched.paletteD3DTex ? 1.0f : 0.0f,
                matched.params.tintSelector
                };
                device->SetPixelShaderConstantF(0, (const float*)&matched.params, 1);
                device->SetPixelShaderConstantF(3, (const float*)&treeFlags, 1);
                device->SetVertexShader(g_pTreesVS);
                device->SetPixelShader(g_pTreesPS);
            }
            else if (g_pCutoutPS) {
                device->SetPixelShader(g_pCutoutPS);
            }
            HRESULT hr = g_OriginalDrawIndexedPrimitive(device, Type, BaseVertexIndex, MinVertexIndex, NumVertices, startIndex, primCount);
            device->SetTexture(1, prevTex1);
            if (prevTex1) prevTex1->Release();
            device->SetTexture(2, prevTex2);
            if (prevTex2) prevTex2->Release();
            device->SetTexture(3, prevTex3);
            if (prevTex3) prevTex3->Release();
            device->SetRenderState(D3DRS_ALPHATESTENABLE, prevAlphaTest);
            device->SetRenderState(D3DRS_ALPHAFUNC, prevAlphaFunc);
            device->SetRenderState(D3DRS_ALPHAREF, prevAlphaRef);
            device->SetRenderState(D3DRS_CULLMODE, prevCull);
            device->SetRenderState(D3DRS_ZWRITEENABLE, prevZWrite);
            device->SetVertexShader(prevVS);
            if (prevVS) prevVS->Release();
            device->SetPixelShader(prevPS);
            if (prevPS) prevPS->Release();
            return hr;
        }
        // РЕЖИМ 5: NORMAL MAP + SPECULAR + NORMAL DECAL + DETAIL
        if ((matched.decalType == GTAV_MAT_NORMAL_SPEC || matched.decalType == GTAV_MAT_NORMAL_DECAL) &&
            g_pNormalSpecPS && g_pNormalVS && g_pCurrentGeometry) {
            IDirect3DVertexDeclaration9* prevDecl = nullptr;
            device->GetVertexDeclaration(&prevDecl);
            GeometryTangentData* tanData = GetOrCreateGeometryTangents(device, g_pCurrentGeometry, prevDecl);
            if (tanData && tanData->pTangentVB && tanData->pDecl) {
                bool isNormalDecal = (matched.decalType == GTAV_MAT_NORMAL_DECAL);
                DWORD prevAlphaBlend = 0, prevZWrite = 0, prevSrcBlend = 0, prevDstBlend = 0;
                if (isNormalDecal) {
                    device->GetRenderState(D3DRS_ALPHABLENDENABLE, &prevAlphaBlend);
                    device->GetRenderState(D3DRS_ZWRITEENABLE, &prevZWrite);
                    device->GetRenderState(D3DRS_SRCBLEND, &prevSrcBlend);
                    device->GetRenderState(D3DRS_DESTBLEND, &prevDstBlend);
                    device->SetRenderState(D3DRS_ALPHABLENDENABLE, TRUE);
                    device->SetRenderState(D3DRS_ZWRITEENABLE, FALSE);
                    device->SetRenderState(D3DRS_SRCBLEND, D3DBLEND_SRCALPHA);
                    device->SetRenderState(D3DRS_DESTBLEND, D3DBLEND_INVSRCALPHA);
                }
                IDirect3DPixelShader9* prevPS = nullptr;
                IDirect3DVertexShader9* prevVS = nullptr;
                IDirect3DVertexBuffer9* prevStream1 = nullptr;
                UINT prevOffset1 = 0, prevStride1 = 0;
                IDirect3DBaseTexture9* prevTex1 = nullptr;
                IDirect3DBaseTexture9* prevTex2 = nullptr;
                IDirect3DBaseTexture9* prevTex3 = nullptr;
                IDirect3DBaseTexture9* prevTex4 = nullptr;
                DWORD prevTexCoordIdx1 = 0, prevTexCoordIdx2 = 0, prevTexCoordIdx3 = 0, prevTexCoordIdx4 = 0;
                DWORD prevAddrU3 = 0, prevAddrV3 = 0;
                DWORD prevColorVertex = 0, prevDiffuseSrc = 0;
                device->GetPixelShader(&prevPS);
                device->GetVertexShader(&prevVS);
                device->GetStreamSource(1, &prevStream1, &prevOffset1, &prevStride1);
                device->GetRenderState(D3DRS_COLORVERTEX, &prevColorVertex);
                device->GetRenderState(D3DRS_DIFFUSEMATERIALSOURCE, &prevDiffuseSrc);
                device->GetTexture(1, &prevTex1);
                device->GetTexture(2, &prevTex2);
                device->GetTexture(3, &prevTex3);
                device->GetTexture(4, &prevTex4);
                device->GetTextureStageState(1, D3DTSS_TEXCOORDINDEX, &prevTexCoordIdx1);
                device->GetTextureStageState(2, D3DTSS_TEXCOORDINDEX, &prevTexCoordIdx2);
                device->GetTextureStageState(3, D3DTSS_TEXCOORDINDEX, &prevTexCoordIdx3);
                device->GetTextureStageState(4, D3DTSS_TEXCOORDINDEX, &prevTexCoordIdx4);
                device->GetSamplerState(3, D3DSAMP_ADDRESSU, &prevAddrU3);
                device->GetSamplerState(3, D3DSAMP_ADDRESSV, &prevAddrV3);
                IDirect3DBaseTexture9* normTex = matched.normD3DTex[0];
                IDirect3DBaseTexture9* detailTex = matched.layerD3DTex[0];
                device->SetTexture(1, normTex ? normTex : matched.baseD3DTex);
                device->SetTexture(2, matched.specD3DTex ? matched.specD3DTex : matched.baseD3DTex);
                device->SetTexture(3, matched.paletteD3DTex ? matched.paletteD3DTex : matched.baseD3DTex);
                device->SetTexture(4, detailTex ? detailTex : matched.baseD3DTex);
                device->SetTextureStageState(1, D3DTSS_TEXCOORDINDEX, 0);
                device->SetTextureStageState(2, D3DTSS_TEXCOORDINDEX, 0);
                device->SetTextureStageState(3, D3DTSS_TEXCOORDINDEX, 0);
                device->SetTextureStageState(4, D3DTSS_TEXCOORDINDEX, 0);
                for (int s = 0; s < 3; s++) {
                    device->SetSamplerState(s, D3DSAMP_ADDRESSU, D3DTADDRESS_WRAP);
                    device->SetSamplerState(s, D3DSAMP_ADDRESSV, D3DTADDRESS_WRAP);
                }
                device->SetSamplerState(3, D3DSAMP_ADDRESSU, D3DTADDRESS_CLAMP);
                device->SetSamplerState(3, D3DSAMP_ADDRESSV, D3DTADDRESS_CLAMP);
                device->SetSamplerState(4, D3DSAMP_ADDRESSU, D3DTADDRESS_WRAP);
                device->SetSamplerState(4, D3DSAMP_ADDRESSV, D3DTADDRESS_WRAP);
                device->SetStreamSource(1, tanData->pTangentVB, 0, sizeof(D3DXVECTOR4));
                device->SetVertexDeclaration(tanData->pDecl);
                D3DXMATRIX matWorld, matView, matProj, matWV, matWVP;
                device->GetTransform(D3DTS_WORLD, &matWorld);
                device->GetTransform(D3DTS_VIEW, &matView);
                device->GetTransform(D3DTS_PROJECTION, &matProj);
                D3DXMatrixMultiply(&matWV, &matWorld, &matView);
                D3DXMatrixMultiply(&matWVP, &matWV, &matProj);
                D3DXMATRIX matWVP_T, matWorld_T;
                D3DXMatrixTranspose(&matWVP_T, &matWVP);
                D3DXMatrixTranspose(&matWorld_T, &matWorld);
                device->SetVertexShaderConstantF(0, (const float*)&matWVP_T, 4);
                device->SetVertexShaderConstantF(4, (const float*)&matWorld_T, 4);
                D3DXMATRIX matInvView;
                D3DXMatrixInverse(&matInvView, nullptr, &matView);
                ShaderVec4 camPos = { matInvView._41, matInvView._42, matInvView._43, 1.0f };
                ShaderVec4 flags = {
                matched.specD3DTex ? 1.0f : 0.0f,
                normTex ? 1.0f : 0.0f,
                matched.paletteD3DTex ? 1.0f : 0.0f,
                matched.params.tintSelector
                };
                bool hasDetail = ((matched.flags & GTAV_FLAG_HAS_DETAIL) != 0);
                ShaderVec4 decalMode = {
                isNormalDecal ? 1.0f : 0.0f,
                hasDetail ? 1.0f : 0.0f,
                detailTex ? 1.0f : 0.0f,
                0.0f
                };
                ShaderVec4 detailParams = {
                matched.params.dirtMask[0],
                matched.params.dirtMask[1],
                matched.params.dirtMask[2],
                matched.params.hardAlphaBlend
                };
                device->SetPixelShaderConstantF(0, (const float*)&matched.params, 1);
                device->SetPixelShaderConstantF(1, (const float*)&camPos, 1);
                device->SetPixelShaderConstantF(2, (const float*)&sceneLight.sunDir, 1);
                device->SetPixelShaderConstantF(3, (const float*)&flags, 1);
                device->SetPixelShaderConstantF(4, (const float*)&decalMode, 1);
                device->SetPixelShaderConstantF(5, (const float*)&detailParams, 1);
                device->SetRenderState(D3DRS_COLORVERTEX, TRUE);
                device->SetRenderState(D3DRS_DIFFUSEMATERIALSOURCE, D3DMCS_COLOR1);
                device->SetVertexShader(g_pNormalVS);
                device->SetPixelShader(g_pNormalSpecPS);
                DWORD prevMin3 = 0, prevMag3 = 0, prevMip3 = 0;
                device->GetSamplerState(3, D3DSAMP_MINFILTER, &prevMin3);
                device->GetSamplerState(3, D3DSAMP_MAGFILTER, &prevMag3);
                device->GetSamplerState(3, D3DSAMP_MIPFILTER, &prevMip3);
                device->SetSamplerState(3, D3DSAMP_MINFILTER, D3DTEXF_POINT);
                device->SetSamplerState(3, D3DSAMP_MAGFILTER, D3DTEXF_POINT);
                device->SetSamplerState(3, D3DSAMP_MIPFILTER, D3DTEXF_NONE);
                HRESULT hr = g_OriginalDrawIndexedPrimitive(device, Type, BaseVertexIndex, MinVertexIndex, NumVertices, startIndex, primCount);
                device->SetSamplerState(3, D3DSAMP_MINFILTER, prevMin3);
                device->SetSamplerState(3, D3DSAMP_MAGFILTER, prevMag3);
                device->SetSamplerState(3, D3DSAMP_MIPFILTER, prevMip3);
                if (isNormalDecal) {
                    device->SetRenderState(D3DRS_ALPHABLENDENABLE, prevAlphaBlend);
                    device->SetRenderState(D3DRS_ZWRITEENABLE, prevZWrite);
                    device->SetRenderState(D3DRS_SRCBLEND, prevSrcBlend);
                    device->SetRenderState(D3DRS_DESTBLEND, prevDstBlend);
                }
                device->SetTexture(1, prevTex1);
                if (prevTex1) prevTex1->Release();
                device->SetTexture(2, prevTex2);
                if (prevTex2) prevTex2->Release();
                device->SetTexture(3, prevTex3);
                if (prevTex3) prevTex3->Release();
                device->SetTexture(4, prevTex4);
                if (prevTex4) prevTex4->Release();
                device->SetTextureStageState(1, D3DTSS_TEXCOORDINDEX, prevTexCoordIdx1);
                device->SetTextureStageState(2, D3DTSS_TEXCOORDINDEX, prevTexCoordIdx2);
                device->SetTextureStageState(3, D3DTSS_TEXCOORDINDEX, prevTexCoordIdx3);
                device->SetTextureStageState(4, D3DTSS_TEXCOORDINDEX, prevTexCoordIdx4);
                device->SetSamplerState(3, D3DSAMP_ADDRESSU, prevAddrU3);
                device->SetSamplerState(3, D3DSAMP_ADDRESSV, prevAddrV3);
                device->SetStreamSource(1, prevStream1, prevOffset1, prevStride1);
                if (prevStream1) prevStream1->Release();
                device->SetVertexDeclaration(prevDecl);
                if (prevDecl) prevDecl->Release();
                device->SetRenderState(D3DRS_COLORVERTEX, prevColorVertex);
                device->SetRenderState(D3DRS_DIFFUSEMATERIALSOURCE, prevDiffuseSrc);
                device->SetVertexShader(prevVS);
                if (prevVS) prevVS->Release();
                device->SetPixelShader(prevPS);
                if (prevPS) prevPS->Release();
                return hr;
            }
            if (prevDecl) prevDecl->Release();
        }
    }
    return g_OriginalDrawIndexedPrimitive(device, Type, BaseVertexIndex, MinVertexIndex, NumVertices, startIndex, primCount);
}
void InstallDIPHook() {
    IDirect3DDevice9* device = *(IDirect3DDevice9**)0xC97C28;
    if (!device) return;
    DWORD* vtable = *(DWORD**)device;
    if (!vtable) return;
    DWORD* pDIPEntry = vtable + 82;
    if (*pDIPEntry != (DWORD)Hooked_DrawIndexedPrimitive) {
        DWORD oldProtect = 0;
        VirtualProtect(pDIPEntry, sizeof(DWORD), PAGE_READWRITE, &oldProtect);
        g_OriginalDrawIndexedPrimitive = (DrawIndexedPrimitive_t)(*pDIPEntry);
        *pDIPEntry = (DWORD)Hooked_DrawIndexedPrimitive;
        VirtualProtect(pDIPEntry, sizeof(DWORD), oldProtect, &oldProtect);
    }
}
static RwTexture* FindTextureInTxdChain(const char* name)
{
    if (!name || name[0] == '\0') return nullptr;
    RwTexture* tex = RwTextureRead(name, nullptr);
    if (tex) return tex;
    if (CTxdStore::ms_pTxdPool) {
        int poolSize = CTxdStore::ms_pTxdPool->m_nSize;
        for (int i = 0; i < poolSize; i++) {
            TxdDef* def = CTxdStore::ms_pTxdPool->GetAt(i);
            if (def && def->m_pRwDictionary) {
                tex = RwTexDictionaryFindNamedTexture(def->m_pRwDictionary, name);
                if (tex) {
                    RwTextureAddRef(tex);
                    return tex;
                }
            }
        }
    }
    return nullptr;
}
static ActiveShaderEntry BuildShaderEntryForMaterial(RpMaterial* mat) {
    ActiveShaderEntry entry;
    memset(&entry, 0, sizeof(entry));
    if (!mat || !mat->texture || !mat->texture->raster) return entry;
    IDirect3DBaseTexture9* d3dTex = *(IDirect3DBaseTexture9**)((BYTE*)mat->texture->raster + sizeof(RwRaster));
    if (!d3dTex) return entry;
    unsigned int dType = GetMaterialDecalType(mat);
    entry.material = mat;
    entry.baseD3DTex = d3dTex;
    entry.baseRwTex = mat->texture;
    entry.decalType = dType;
    GtaVMaterialData* mData = GetMaterialData(mat);
    if (mData) {
        entry.flags = mData->flags;
        entry.params = mData->params;
        if (dType == GTAV_MAT_TERRAIN_4LYR) {
            for (int l = 0; l < EXTRA_LAYERS_COUNT; l++) {
                if (!mData->extraRwTextures[l] && mData->extraTexNames[l][0] != '\0') {
                    mData->extraRwTextures[l] = FindTextureInTxdChain(mData->extraTexNames[l]);
                }
                entry.layerRwTex[l] = mData->extraRwTextures[l];
                if (mData->extraRwTextures[l] && mData->extraRwTextures[l]->raster) {
                    entry.layerD3DTex[l] = *(IDirect3DBaseTexture9**)((BYTE*)mData->extraRwTextures[l]->raster + sizeof(RwRaster));
                }
            }
            if (!mData->normalRwTexture && mData->normalTexName[0] != '\0') {
                mData->normalRwTexture = FindTextureInTxdChain(mData->normalTexName);
            }
            entry.normRwTex[0] = mData->normalRwTexture;
            if (mData->normalRwTexture && mData->normalRwTexture->raster) {
                entry.normD3DTex[0] = *(IDirect3DBaseTexture9**)((BYTE*)mData->normalRwTexture->raster + sizeof(RwRaster));
            }
            for (int n = 0; n < EXTRA_LAYERS_COUNT; n++) {
                if (!mData->extraNormalRwTextures[n] && mData->extraNormalNames[n][0] != '\0') {
                    mData->extraNormalRwTextures[n] = FindTextureInTxdChain(mData->extraNormalNames[n]);
                }
                entry.normRwTex[n + 1] = mData->extraNormalRwTextures[n];
                if (mData->extraNormalRwTextures[n] && mData->extraNormalRwTextures[n]->raster) {
                    entry.normD3DTex[n + 1] = *(IDirect3DBaseTexture9**)((BYTE*)mData->extraNormalRwTextures[n]->raster + sizeof(RwRaster));
                }
            }
            if (!mData->lookupRwTexture && mData->lookupTexName[0] != '\0') {
                mData->lookupRwTexture = FindTextureInTxdChain(mData->lookupTexName);
            }
            entry.lookupRwTex = mData->lookupRwTexture;
            if (mData->lookupRwTexture && mData->lookupRwTexture->raster) {
                entry.lookupD3DTex = *(IDirect3DBaseTexture9**)((BYTE*)mData->lookupRwTexture->raster + sizeof(RwRaster));
            }
        }
        if (dType == GTAV_MAT_NORMAL_SPEC || dType == GTAV_MAT_NORMAL_DECAL || dType == GTAV_MAT_TREES) {
            if (!mData->normalRwTexture && mData->normalTexName[0] != '\0') {
                mData->normalRwTexture = FindTextureInTxdChain(mData->normalTexName);
            }
            entry.normRwTex[0] = mData->normalRwTexture;
            if (mData->normalRwTexture && mData->normalRwTexture->raster) {
                entry.normD3DTex[0] = *(IDirect3DBaseTexture9**)((BYTE*)mData->normalRwTexture->raster + sizeof(RwRaster));
            }
            if (!mData->specRwTexture && mData->specTexName[0] != '\0') {
                mData->specRwTexture = FindTextureInTxdChain(mData->specTexName);
            }
            entry.specRwTex = mData->specRwTexture;
            if (mData->specRwTexture && mData->specRwTexture->raster) {
                entry.specD3DTex = *(IDirect3DBaseTexture9**)((BYTE*)mData->specRwTexture->raster + sizeof(RwRaster));
            }
            if ((mData->flags & GTAV_FLAG_HAS_DETAIL) != 0 && mData->extraTexNames[0][0] != '\0') {
                if (!mData->extraRwTextures[0]) {
                    mData->extraRwTextures[0] = FindTextureInTxdChain(mData->extraTexNames[0]);
                }
                entry.layerRwTex[0] = mData->extraRwTextures[0];
                if (mData->extraRwTextures[0] && mData->extraRwTextures[0]->raster) {
                    entry.layerD3DTex[0] = *(IDirect3DBaseTexture9**)((BYTE*)mData->extraRwTextures[0]->raster + sizeof(RwRaster));
                }
            }
        }
        if (!mData->paletteRwTexture && mData->paletteTexName[0] != '\0' && !mData->paletteTried) {
            mData->paletteRwTexture = FindTextureInTxdChain(mData->paletteTexName);
            mData->paletteTried = true;
        }
        entry.paletteRwTex = mData->paletteRwTexture;
        if (mData->paletteRwTexture && mData->paletteRwTexture->raster) {
            entry.paletteD3DTex = *(IDirect3DBaseTexture9**)((BYTE*)mData->paletteRwTexture->raster + sizeof(RwRaster));
        }
    }
    return entry;
}
static void __cdecl Hooked_RwD3D9DefaultRenderCallBack(RwResEntry* repEntry, void* object, RwUInt8 type, RwUInt32 flags) {
    std::vector<ActiveShaderEntry> localList;
    RpGeometry* geom = nullptr;
    bool hasValidMeshHeader = false;
    bool isDumpster = false;
    if (object && type == rpATOMIC && g_nDecalMatPluginOffset >= 0) {
        RpAtomic* atomic = (RpAtomic*)object;
        geom = atomic->geometry;
        if (geom) {
            RwMeshHeaderRaw* meshHdr = *(RwMeshHeaderRaw**)((BYTE*)geom + 0x54);
            if ((DWORD)meshHdr > 0x10000 &&
                !IsBadReadPtr(meshHdr, sizeof(RwMeshHeaderRaw) + sizeof(RwMeshRaw)) &&
                (meshHdr->flags & 0xFF) == 0 &&
                meshHdr->numMeshes > 0 && meshHdr->numMeshes < 256 &&
                meshHdr->totalIndicesInMesh > 0 && meshHdr->totalIndicesInMesh < 500000 &&
                !IsBadReadPtr(meshHdr, sizeof(RwMeshHeaderRaw) + meshHdr->numMeshes * sizeof(RwMeshRaw)))
            {
                hasValidMeshHeader = true;
                RwMeshRaw* meshes = (RwMeshRaw*)((BYTE*)meshHdr + sizeof(RwMeshHeaderRaw));
                RwUInt32 accumStartIndex = 0;
                for (RwUInt16 m = 0; m < meshHdr->numMeshes; m++) {
                    RwUInt32 numIdx = meshes[m].numIndices;
                    RpMaterial* mat = meshes[m].material;
                    RwUInt32 expStart = accumStartIndex;
                    RwUInt32 expPrims = numIdx / 3;
                    accumStartIndex += numIdx;
                    if (!mat || IsBadReadPtr(mat, sizeof(RpMaterial))) continue;
                    ActiveShaderEntry entry = BuildShaderEntryForMaterial(mat);
                    const CEntityVisualParams* entParams = GetCurrentRenderingEntityParams();
                    if (entry.paletteD3DTex) {
                        D3DSURFACE_DESC palDesc;
                        memset(&palDesc, 0, sizeof(palDesc));
                        if (entry.paletteD3DTex->GetType() == D3DRTYPE_TEXTURE) {
                            ((IDirect3DTexture9*)entry.paletteD3DTex)->GetLevelDesc(0, &palDesc);
                        }
                        uint32_t palHeight = (palDesc.Height > 0) ? palDesc.Height : 16;
                        uint32_t tintIdx = entParams ? entParams->tintValue : 0;
                        float rowY = (float)(tintIdx * 4) + 0.5f;
                        if (rowY >= (float)palHeight) rowY = (float)palHeight - 0.5f;
                        entry.params.tintSelector = rowY / (float)palHeight;
                    }
                    if (entry.baseD3DTex) {
                        entry.expectedStartIndex = expStart;
                        entry.expectedPrimCount = expPrims;
                        entry.meshIndex = (int)m;
                        entry.hasMeshBounds = true;
                        localList.push_back(entry);
                    }
                }
            }
            else if (geom->matList.materials) {
                for (int i = 0; i < geom->matList.numMaterials; i++) {
                    RpMaterial* mat = *(geom->matList.materials + i);
                    ActiveShaderEntry entry = BuildShaderEntryForMaterial(mat);
                    if (entry.baseD3DTex) {
                        localList.push_back(entry);
                    }
                }
            }
        }
    }
    if (!localList.empty() && g_TrampolineDefaultRenderCB && EnsureShadersCreated()) {
        g_ActiveShaders = localList;
        g_pCurrentGeometry = geom;
        g_bCurrentGeometryHasMeshHeader = hasValidMeshHeader;
        g_bIsDumpsterDebugTarget = isDumpster;
        g_bIsCustomAtomic = true;
        g_TrampolineDefaultRenderCB(repEntry, object, type, flags);
        g_bIsCustomAtomic = false;
        g_bIsDumpsterDebugTarget = false;
        g_bCurrentGeometryHasMeshHeader = false;
        g_pCurrentGeometry = nullptr;
        g_ActiveShaders.clear();
        return;
    }
    if (g_TrampolineDefaultRenderCB) {
        g_TrampolineDefaultRenderCB(repEntry, object, type, flags);
    }
}

void InstallRenderHook() {
    DWORD targetAddr = 0x756DF0;
    BYTE* pTarget = (BYTE*)targetAddr;
    if (*pTarget != 0xA1) return;
    BYTE* pTrampoline = (BYTE*)VirtualAlloc(nullptr, 16, MEM_COMMIT | MEM_RESERVE, PAGE_EXECUTE_READWRITE);
    if (!pTrampoline) return;
    memcpy(pTrampoline, pTarget, 5);
    *(pTrampoline + 5) = 0xE9;
    *(DWORD*)(pTrampoline + 6) = (targetAddr + 5) - ((DWORD)pTrampoline + 10);
    g_TrampolineDefaultRenderCB = (RwDefaultRenderCallBack_t)pTrampoline;
    DWORD oldProtect = 0;
    VirtualProtect(pTarget, 5, PAGE_EXECUTE_READWRITE, &oldProtect);
    *pTarget = 0xE9;
    *(DWORD*)(pTarget + 1) = (DWORD)Hooked_RwD3D9DefaultRenderCallBack - (targetAddr + 5);
    VirtualProtect(pTarget, 5, oldProtect, &oldProtect);
}