#include "RenderHooks.h"
#include "RwDecalPlugin.h"
#include "Shaders.h"
#include "PluginLog.h"
#include <d3d9.h>
#include <vector>
#include <cstring>
#include <cstdio>
#include <climits>
#include <unordered_set>
#include "TangentGenerator.h"
#include <d3dx9.h>
#include "CTxdStore.h" 
#include "EntityVisuals.h"

// Ýòàï 1. Òî÷íûå 32-áèòíûå ñòðóêòóðû RenderWare 3.6 áåç çàâèñèìîñòè îò çàãîëîâêîâ plugin-sdk
#pragma pack(push, 1)
struct RwMeshHeaderRaw {
    RwUInt32 flags;              // 0 = TriangleList, 1 = TriStrip
    RwUInt16 numMeshes;
    RwUInt16 pad;
    RwUInt32 totalIndicesInMesh;
    RwUInt32 firstMeshOffset;    // 0 â GTA SA 1.0 US
};
static_assert(sizeof(RwMeshHeaderRaw) == 16, "RwMeshHeaderRaw must be 16 bytes");

struct RwMeshRaw {
    void* indices;         // RxVertexIndex*
    RwUInt32    numIndices;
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

static void LogActivePipelineState(const char* phase, IDirect3DDevice9* device,
    const ActiveShaderEntry& entry, RpGeometry* geom, UINT startIndex, UINT primCount)
{
    if (!device) return;
    static std::unordered_set<size_t> s_LoggedPipelineKeys;
    size_t key = ((size_t)entry.material >> 4) ^
        ((size_t)geom >> 7) ^
        ((size_t)entry.meshIndex * 0x9E3779B1u) ^
        ((size_t)startIndex * 0x85EBCA6Bu) ^
        ((size_t)primCount * 0xC2B2AE35u);
    if (!s_LoggedPipelineKeys.insert(key).second) return;
    IDirect3DPixelShader9* ps = nullptr;
    IDirect3DVertexShader9* vs = nullptr;
    IDirect3DBaseTexture9* tex[5] = { nullptr, nullptr, nullptr, nullptr, nullptr };
    DWORD alphaBlend = 0, srcBlend = 0, dstBlend = 0, alphaTest = 0, zWrite = 0, cull = 0;
    device->GetPixelShader(&ps);
    device->GetVertexShader(&vs);
    for (DWORD i = 0; i < 5; ++i) device->GetTexture(i, &tex[i]);
    device->GetRenderState(D3DRS_ALPHABLENDENABLE, &alphaBlend);
    device->GetRenderState(D3DRS_SRCBLEND, &srcBlend);
    device->GetRenderState(D3DRS_DESTBLEND, &dstBlend);
    device->GetRenderState(D3DRS_ALPHATESTENABLE, &alphaTest);
    device->GetRenderState(D3DRS_ZWRITEENABLE, &zWrite);
    device->GetRenderState(D3DRS_CULLMODE, &cull);
    WriteLog("[MAT_PIPELINE_%s] mat=%p geom=%p mesh=%d start=%u prims=%u type=%u flags=0x%08X tint=%.6f PS=%p VS=%p tex0=%p tex1=%p tex2=%p tex3=%p tex4=%p blend=%u src=%u dst=%u alphaTest=%u zWrite=%u cull=%u",
        phase, entry.material, geom, entry.meshIndex, startIndex, primCount,
        entry.decalType, entry.flags, entry.params.tintSelector, ps, vs,
        tex[0], tex[1], tex[2], tex[3], tex[4],
        alphaBlend, srcBlend, dstBlend, alphaTest, zWrite, cull);
    if (ps) ps->Release();
    if (vs) vs->Release();
    for (DWORD i = 0; i < 5; ++i) if (tex[i]) tex[i]->Release();
}


static void LogTintVertexInput(IDirect3DDevice9* device, RpGeometry* geom,
    const ActiveShaderEntry& entry)
{
    if (!device || !geom) return;

    static std::unordered_set<size_t> s_LoggedTintInputs;
    size_t key = ((size_t)entry.material >> 4) ^ ((size_t)geom >> 7);
    if (!s_LoggedTintInputs.insert(key).second) return;

    const char* baseName = (entry.baseRwTex && entry.baseRwTex->name[0])
        ? entry.baseRwTex->name : "<unnamed>";

    D3DSURFACE_DESC paletteDesc;
    memset(&paletteDesc, 0, sizeof(paletteDesc));
    if (entry.paletteD3DTex && entry.paletteD3DTex->GetType() == D3DRTYPE_TEXTURE) {
        ((IDirect3DTexture9*)entry.paletteD3DTex)->GetLevelDesc(0, &paletteDesc);
    }

    if (!geom->preLitLum || geom->numVertices <= 0) {
        WriteLog("[TINT_COLOR0_STATS] mat=%p geom=%p base=%s verts=%d preLit=%p palette=%ux%u status=NO_PRELIT",
            entry.material, geom, baseName, geom->numVertices, geom->preLitLum,
            paletteDesc.Width, paletteDesc.Height);
    }
    else {
        unsigned int minR = 255, minG = 255, minB = 255, minA = 255;
        unsigned int maxR = 0, maxG = 0, maxB = 0, maxA = 0;
        unsigned int uniqueB = 0;
        unsigned char seenB[256] = {};
        unsigned int uniquePaletteColumns = 0;
        unsigned char seenColumns[256] = {};

        for (int i = 0; i < geom->numVertices; ++i) {
            const RwRGBA& c = geom->preLitLum[i];
            minR = (c.red < minR) ? c.red : minR;
            minG = (c.green < minG) ? c.green : minG;
            minB = (c.blue < minB) ? c.blue : minB;
            minA = (c.alpha < minA) ? c.alpha : minA;
            maxR = (c.red > maxR) ? c.red : maxR;
            maxG = (c.green > maxG) ? c.green : maxG;
            maxB = (c.blue > maxB) ? c.blue : maxB;
            maxA = (c.alpha > maxA) ? c.alpha : maxA;
            if (!seenB[c.blue]) {
                seenB[c.blue] = 1;
                ++uniqueB;
            }
            if (paletteDesc.Width > 0) {
                unsigned int column = ((unsigned int)c.blue * paletteDesc.Width) / 255u;
                if (column >= paletteDesc.Width) column = paletteDesc.Width - 1;
                if (column < 256 && !seenColumns[column]) {
                    seenColumns[column] = 1;
                    ++uniquePaletteColumns;
                }
            }
        }

        WriteLog("[TINT_COLOR0_STATS] mat=%p geom=%p base=%s verts=%d palette=%ux%u RGBAmin=%u,%u,%u,%u RGBAmax=%u,%u,%u,%u uniqueB=%u uniquePaletteColumns=%u",
            entry.material, geom, baseName, geom->numVertices,
            paletteDesc.Width, paletteDesc.Height,
            minR, minG, minB, minA, maxR, maxG, maxB, maxA,
            uniqueB, uniquePaletteColumns);

        char sample[256] = {};
        size_t used = 0;
        int sampleCount = (geom->numVertices < 16) ? geom->numVertices : 16;
        for (int i = 0; i < sampleCount; ++i) {
            const RwRGBA& c = geom->preLitLum[i];
            int written = snprintf(sample + used, sizeof(sample) - used,
                "%s%u,%u,%u,%u", (i == 0) ? "" : " ",
                c.red, c.green, c.blue, c.alpha);
            if (written <= 0 || (size_t)written >= sizeof(sample) - used) break;
            used += (size_t)written;
        }
        WriteLog("[TINT_COLOR0_SAMPLE] mat=%p geom=%p firstRGBA=%s",
            entry.material, geom, sample);
    }

    IDirect3DVertexDeclaration9* decl = nullptr;
    HRESULT declHr = device->GetVertexDeclaration(&decl);
    if (FAILED(declHr) || !decl) {
        WriteLog("[TINT_VERTEX_DECL] mat=%p geom=%p hr=0x%08X decl=NULL",
            entry.material, geom, (unsigned int)declHr);
    }
    else {
        D3DVERTEXELEMENT9 elements[32];
        UINT count = 32;
        HRESULT elementsHr = decl->GetDeclaration(elements, &count);
        bool hasColor0 = false;
        if (SUCCEEDED(elementsHr)) {
            for (UINT i = 0; i < count && i < 32; ++i) {
                const D3DVERTEXELEMENT9& e = elements[i];
                if (e.Stream == 0xFF) break;
                if (e.Usage == D3DDECLUSAGE_COLOR && e.UsageIndex == 0) {
                    hasColor0 = true;
                    WriteLog("[TINT_VERTEX_DECL_COLOR0] mat=%p geom=%p stream=%u offset=%u type=%u method=%u",
                        entry.material, geom, (unsigned int)e.Stream,
                        (unsigned int)e.Offset, (unsigned int)e.Type, (unsigned int)e.Method);
                }
            }
        }
        WriteLog("[TINT_VERTEX_DECL] mat=%p geom=%p decl=%p hr=0x%08X elementsHr=0x%08X count=%u hasColor0=%u",
            entry.material, geom, decl, (unsigned int)declHr,
            (unsigned int)elementsHr, count, hasColor0 ? 1u : 0u);
        decl->Release();
    }

    IDirect3DVertexBuffer9* stream0 = nullptr;
    IDirect3DVertexBuffer9* stream1 = nullptr;
    UINT offset0 = 0, stride0 = 0, offset1 = 0, stride1 = 0;
    HRESULT stream0Hr = device->GetStreamSource(0, &stream0, &offset0, &stride0);
    HRESULT stream1Hr = device->GetStreamSource(1, &stream1, &offset1, &stride1);
    WriteLog("[TINT_VERTEX_STREAMS] mat=%p geom=%p stream0=%p hr0=0x%08X offset0=%u stride0=%u stream1=%p hr1=0x%08X offset1=%u stride1=%u",
        entry.material, geom, stream0, (unsigned int)stream0Hr, offset0, stride0,
        stream1, (unsigned int)stream1Hr, offset1, stride1);
    if (stream0) stream0->Release();
    if (stream1) stream1->Release();
}



// Read-only diagnostics for the exact indexed draw. This never changes render state or buffer contents.
static void LogIndexedTintBuffer(
    IDirect3DDevice9* device, RpMaterial* material, RpGeometry* geom, int meshIndex,
    D3DPRIMITIVETYPE primitiveType, INT baseVertexIndex, UINT minVertexIndex,
    UINT numVertices, UINT startIndex, UINT primCount)
{
    if (!device) return;

    IDirect3DIndexBuffer9* indexBuffer = nullptr;
    HRESULT getIbHr = device->GetIndices(&indexBuffer);
    if (FAILED(getIbHr) || !indexBuffer) {
        WriteLog("[TINT_GPU_IB] mat=%p geom=%p mesh=%d getHr=0x%08X ib=NULL",
            material, geom, meshIndex, (unsigned int)getIbHr);
        return;
    }

    D3DINDEXBUFFER_DESC ibDesc = {};
    HRESULT ibDescHr = indexBuffer->GetDesc(&ibDesc);
    UINT indexSize = (ibDesc.Format == D3DFMT_INDEX16) ? 2u :
        ((ibDesc.Format == D3DFMT_INDEX32) ? 4u : 0u);
    UINT indexCount = 0;
    if (primitiveType == D3DPT_TRIANGLELIST) indexCount = primCount * 3u;
    else if (primitiveType == D3DPT_TRIANGLESTRIP || primitiveType == D3DPT_TRIANGLEFAN)
        indexCount = primCount + 2u;
    else if (primitiveType == D3DPT_LINELIST) indexCount = primCount * 2u;
    else if (primitiveType == D3DPT_LINESTRIP) indexCount = primCount + 1u;
    else if (primitiveType == D3DPT_POINTLIST) indexCount = primCount;

    WriteLog("[TINT_GPU_IB] mat=%p geom=%p mesh=%d type=%u baseVertex=%d minVertex=%u numVertices=%u startIndex=%u primCount=%u ib=%p descHr=0x%08X format=%u size=%u indices=%u",
        material, geom, meshIndex, (unsigned int)primitiveType, baseVertexIndex,
        minVertexIndex, numVertices, startIndex, primCount, indexBuffer,
        (unsigned int)ibDescHr, (unsigned int)ibDesc.Format, ibDesc.Size, indexCount);

    if (FAILED(ibDescHr) || !indexSize || !indexCount ||
        startIndex > (UINT_MAX / indexSize) ||
        (unsigned long long)(startIndex + (unsigned long long)indexCount) * indexSize > ibDesc.Size) {
        WriteLog("[TINT_GPU_IB_READ] mat=%p status=INVALID_RANGE", material);
        indexBuffer->Release();
        return;
    }

    const UINT sampleCount = (indexCount < 96u) ? indexCount : 96u;
    const UINT byteOffset = startIndex * indexSize;
    const UINT byteCount = sampleCount * indexSize;
    void* indexData = nullptr;
    HRESULT lockIbHr = indexBuffer->Lock(byteOffset, byteCount, &indexData, D3DLOCK_READONLY);
    if (FAILED(lockIbHr) || !indexData) {
        WriteLog("[TINT_GPU_IB_READ] mat=%p lockHr=0x%08X status=LOCK_FAILED",
            material, (unsigned int)lockIbHr);
        indexBuffer->Release();
        return;
    }

    IDirect3DVertexBuffer9* vertexBuffer = nullptr;
    UINT streamOffset = 0, stride = 0;
    HRESULT getVbHr = device->GetStreamSource(0, &vertexBuffer, &streamOffset, &stride);
    D3DVERTEXBUFFER_DESC vbDesc = {};
    HRESULT vbDescHr = (vertexBuffer) ? vertexBuffer->GetDesc(&vbDesc) : E_POINTER;
    void* vertexData = nullptr;
    HRESULT lockVbHr = E_FAIL;
    if (vertexBuffer && SUCCEEDED(vbDescHr) && stride >= 28u) {
        unsigned long long firstByte = 0;
        unsigned long long lastByte = 0;
        bool rangeValid = true;
        const unsigned char* rawIndices = (const unsigned char*)indexData;
        unsigned int minEffective = UINT_MAX, maxEffective = 0;
        for (UINT i = 0; i < sampleCount; ++i) {
            unsigned int rawIndex = 0;
            if (indexSize == 2u) {
                unsigned short v;
                memcpy(&v, rawIndices + i * 2u, 2u);
                rawIndex = v;
            } else {
                memcpy(&rawIndex, rawIndices + i * 4u, 4u);
            }
            long long effective = (long long)baseVertexIndex + rawIndex;
            if (effective < 0 || effective > UINT_MAX) { rangeValid = false; continue; }
            if ((unsigned int)effective < minEffective) minEffective = (unsigned int)effective;
            if ((unsigned int)effective > maxEffective) maxEffective = (unsigned int)effective;
        }
        if (minEffective != UINT_MAX) {
            firstByte = (unsigned long long)streamOffset + (unsigned long long)minEffective * stride + 24u;
            lastByte = (unsigned long long)streamOffset + (unsigned long long)maxEffective * stride + 28u;
            rangeValid = rangeValid && lastByte <= vbDesc.Size;
        }
        if (rangeValid && minEffective != UINT_MAX && lastByte > firstByte) {
            // Lock the full vertex buffer to avoid assumptions about the driver's range-lock alignment.
            lockVbHr = vertexBuffer->Lock(0, 0, &vertexData, D3DLOCK_READONLY);
            if (SUCCEEDED(lockVbHr) && vertexData) {
                char samples[1024] = {};
                size_t used = 0;
                unsigned int colorMinB = 255, colorMaxB = 0, uniqueB = 0;
                unsigned char seenB[256] = {};
                for (UINT i = 0; i < sampleCount; ++i) {
                    unsigned int rawIndex = 0;
                    if (indexSize == 2u) {
                        unsigned short v;
                        memcpy(&v, rawIndices + i * 2u, 2u);
                        rawIndex = v;
                    } else memcpy(&rawIndex, rawIndices + i * 4u, 4u);
                    long long effective = (long long)baseVertexIndex + rawIndex;
                    if (effective < 0 || (unsigned long long)streamOffset +
                        (unsigned long long)effective * stride + 28u > vbDesc.Size) continue;
                    const unsigned char* p = (const unsigned char*)vertexData +
                        streamOffset + (unsigned long long)effective * stride + 24u;
                    // Preserve raw memory byte order and DWORD so D3DCOLOR/RwRGBA layout is unambiguous.
                    unsigned int packed = 0;
                    memcpy(&packed, p, 4u);
                    unsigned int b = p[2];
                    if (b < colorMinB) colorMinB = b;
                    if (b > colorMaxB) colorMaxB = b;
                    if (!seenB[b]) { seenB[b] = 1; ++uniqueB; }
                    if (i < 16u) {
                        int n = snprintf(samples + used, sizeof(samples) - used,
                            "%sidx=%u/v=%lld/bytes=%02X-%02X-%02X-%02X/dword=%08X",
                            i ? " " : "", rawIndex, effective, p[0], p[1], p[2], p[3], packed);
                        if (n > 0 && (size_t)n < sizeof(samples) - used) used += (size_t)n;
                    }
                }
                WriteLog("[TINT_GPU_VB_READ] mat=%p geom=%p mesh=%d vb=%p getHr=0x%08X descHr=0x%08X lockHr=0x%08X pool=%u usage=0x%08X size=%u streamOffset=%u stride=%u colorOffset=24 sampleIndices=%u Bmin=%u Bmax=%u uniqueB=%u samples={%s}",
                    material, geom, meshIndex, vertexBuffer, (unsigned int)getVbHr,
                    (unsigned int)vbDescHr, (unsigned int)lockVbHr, (unsigned int)vbDesc.Pool,
                    (unsigned int)vbDesc.Usage, vbDesc.Size, streamOffset, stride,
                    sampleCount, colorMinB, colorMaxB, uniqueB, samples);
                vertexBuffer->Unlock();
            } else {
                WriteLog("[TINT_GPU_VB_READ] mat=%p geom=%p mesh=%d vb=%p getHr=0x%08X descHr=0x%08X lockHr=0x%08X pool=%u usage=0x%08X size=%u streamOffset=%u stride=%u status=LOCK_FAILED",
                    material, geom, meshIndex, vertexBuffer, (unsigned int)getVbHr,
                    (unsigned int)vbDescHr, (unsigned int)lockVbHr,
                    (unsigned int)vbDesc.Pool, (unsigned int)vbDesc.Usage,
                    vbDesc.Size, streamOffset, stride);
            }
        } else {
            WriteLog("[TINT_GPU_VB_READ] mat=%p geom=%p mesh=%d vb=%p status=VERTEX_RANGE_INVALID minEffective=%u maxEffective=%u size=%u streamOffset=%u stride=%u",
                material, geom, meshIndex, vertexBuffer, minEffective, maxEffective,
                vbDesc.Size, streamOffset, stride);
        }
    } else {
        WriteLog("[TINT_GPU_VB_READ] mat=%p geom=%p mesh=%d vb=%p getHr=0x%08X descHr=0x%08X stride=%u status=NO_VB_OR_BAD_DESC",
            material, geom, meshIndex, vertexBuffer, (unsigned int)getVbHr,
            (unsigned int)vbDescHr, stride);
    }

    if (vertexBuffer) vertexBuffer->Release();
    indexBuffer->Unlock();
    indexBuffer->Release();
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

        // Ýòàï 3. Åñëè ó òåêóùåé ãåîìåòðèè ïðî÷èòàí RpMeshHeader — èùåì ÒÎËÜÊÎ ïî (expectedStartIndex, expectedPrimCount)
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
            // Ôîëëáýê ïî áàçîâîé òåêñòóðå ñîõðàíÿåòñÿ òîëüêî äëÿ ãåîìåòðèé áåç RpMeshHeader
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

        // Full-pipeline diagnostics: log every unique RpMaterial once, without a global first-N cutoff.
        static std::unordered_set<RpMaterial*> s_LoggedRouteMaterials;
        if (found && matched.material && s_LoggedRouteMaterials.insert(matched.material).second) {
            const char* baseName = (matched.baseRwTex && matched.baseRwTex->name[0]) ? matched.baseRwTex->name : "<unnamed>";
            const char* palName = (matched.paletteRwTex && matched.paletteRwTex->name[0]) ? matched.paletteRwTex->name : "<none>";
            const char* route = "ORIGINAL_OR_UNHANDLED";
            switch (matched.decalType) {
            case GTAV_MAT_DEFAULT: route = g_pDefaultPS ? "DEFAULT_PS_CANDIDATE" : "DEFAULT_PS_MISSING"; break;
            case GTAV_MAT_DECAL_ALPHA: route = g_pDecalAlphaPS ? "DECAL_ALPHA_PS_CANDIDATE" : "DECAL_ALPHA_PS_MISSING"; break;
            case GTAV_MAT_DECAL_DIRT: route = g_pDecalMultiplyPS ? "DECAL_DIRT_PS_CANDIDATE" : "DECAL_DIRT_FALLBACK"; break;
            case GTAV_MAT_TERRAIN_4LYR: route = (g_pTerrainBlendPS && g_pTerrainVS) ? "TERRAIN_4LYR_CANDIDATE" : "TERRAIN_SHADER_MISSING"; break;
            case GTAV_MAT_CUTOUT: route = g_pCutoutPS ? "CUTOUT_PS_CANDIDATE" : "CUTOUT_PS_MISSING"; break;
            case GTAV_MAT_NORMAL_SPEC:
            case GTAV_MAT_NORMAL_DECAL: route = (g_pNormalSpecPS && g_pNormalVS) ? "NORMAL_SPEC_CANDIDATE" : "NORMAL_SPEC_SHADER_MISSING"; break;
            case GTAV_MAT_CABLE: route = (g_pCablePS && g_pCableVS) ? "CABLE_CANDIDATE" : "CABLE_SHADER_MISSING"; break;
            case GTAV_MAT_TREES: route = (g_pTreesPS && g_pTreesVS) ? "TREES_CANDIDATE" : "TREES_FALLBACK"; break;
            default: break;
            }
            IDirect3DPixelShader9* livePS = nullptr;
            IDirect3DVertexShader9* liveVS = nullptr;
            device->GetPixelShader(&livePS);
            device->GetVertexShader(&liveVS);
            D3DSURFACE_DESC palDesc;
            memset(&palDesc, 0, sizeof(palDesc));
            HRESULT palDescHr = E_FAIL;
            if (matched.paletteD3DTex && matched.paletteD3DTex->GetType() == D3DRTYPE_TEXTURE)
                palDescHr = ((IDirect3DTexture9*)matched.paletteD3DTex)->GetLevelDesc(0, &palDesc);
            WriteLog("[MAT_ROUTE] mat=%p geom=%p mesh=%d start=%u prims=%u base=%s type=%u flags=0x%08X routeCandidate=%s tintSelector=%.6f baseTex=%p palName=%s palTex=%p palDescHR=0x%08X palSize=%ux%u palFmt=%u prePS=%p preVS=%p",
                matched.material, g_pCurrentGeometry, matched.meshIndex, startIndex, primCount,
                baseName, matched.decalType, matched.flags, route, matched.params.tintSelector,
                matched.baseD3DTex, palName, matched.paletteD3DTex, (unsigned int)palDescHr,
                palDesc.Width, palDesc.Height, (unsigned int)palDesc.Format, livePS, liveVS);
            if (livePS) livePS->Release();
            if (liveVS) liveVS->Release();
        }

        // Ýòàï 4. Äèàãíîñòè÷åñêîå ëîãèðîâàíèå DrawIndexedPrimitive äëÿ prop_dumpster_02b
        static int s_LogDipCount = 0;
        if (g_bIsDumpsterDebugTarget && s_LogDipCount < 40) {
            s_LogDipCount++;
            const char* palName = (found && matched.paletteRwTex && matched.paletteRwTex->name) ? matched.paletteRwTex->name : "none";
            if (found) {
                WriteLog("[DUMPSTER DIP #%d] geom=0x%p startIdx=%u prims=%u -> MATCH meshIdx=%d dType=%u pal=[%s]",
                    s_LogDipCount, g_pCurrentGeometry, startIndex, primCount,
                    matched.meshIndex, matched.decalType, palName);
            }
            else {
                WriteLog("[DUMPSTER DIP #%d] geom=0x%p startIdx=%u prims=%u -> NO MATCH",
                    s_LogDipCount, g_pCurrentGeometry, startIndex, primCount);
            }
        }

        if (currentTex) currentTex->Release();

        if (!found) {
            static std::unordered_set<size_t> s_LoggedUnmatchedDraws;
            size_t unmatchedKey = ((size_t)g_pCurrentGeometry >> 4) ^
                ((size_t)startIndex * 0x9E3779B1u) ^ ((size_t)primCount * 0x85EBCA6Bu);
            if (s_LoggedUnmatchedDraws.insert(unmatchedKey).second) {
                WriteLog("[MAT_DRAW_UNMATCHED] geom=%p start=%u prims=%u type=%u baseTex0=%p activeMaterialCount=%u hasMeshHeader=%u",
                    g_pCurrentGeometry, startIndex, primCount, (unsigned int)Type, currentTex,
                    (unsigned int)g_ActiveShaders.size(), g_bCurrentGeometryHasMeshHeader ? 1u : 0u);
            }
            return g_OriginalDrawIndexedPrimitive(device, Type, BaseVertexIndex, MinVertexIndex, NumVertices, startIndex, primCount);
        }

        // ÐÅÆÈÌ 3: 4-ÑËÎÉÍÛÉ ÁËÅÍÄÈÍÃ ÇÅÌËÈ / ÀÑÔÀËÜÒÀ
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
                float camPos[4] = { matInvView._41, matInvView._42, matInvView._43, 1.0f };
                float sunDir[4] = { 0.45f, 0.55f, 0.70f, 0.0f };
                device->SetPixelShaderConstantF(0, (const float*)&matched.params, 1);
                device->SetPixelShaderConstantF(1, camPos, 1);
                device->SetPixelShaderConstantF(2, sunDir, 1);
                float terrainFlags[4] = {
                matched.lookupD3DTex ? 1.0f : 0.0f,
                matched.paletteD3DTex ? 1.0f : 0.0f,
                matched.params.tintSelector, 0.0f
                };
                device->SetPixelShaderConstantF(3, terrainFlags, 1);
                device->SetRenderState(D3DRS_COLORVERTEX, TRUE);
                device->SetRenderState(D3DRS_DIFFUSEMATERIALSOURCE, D3DMCS_COLOR1);
                device->SetVertexShader(g_pTerrainVS);
                device->SetPixelShader(g_pTerrainBlendPS);
                LogActivePipelineState("BEFORE_DRAW", device, matched, g_pCurrentGeometry, startIndex, primCount);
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
        // ÐÅÆÈÌ 4: CUTOUT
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
            LogActivePipelineState("BEFORE_DRAW", device, matched, g_pCurrentGeometry, startIndex, primCount);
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
        // ÐÅÆÈÌÛ 1 è 2: ÄÅÊÀËÈ (Alpha è Multiply)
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
                float decalFlags[4] = {
                (matched.paletteD3DTex != nullptr || (matched.flags & 0x14) != 0) ? 1.0f : 0.0f,
                0.0f, 0.0f, 0.0f
                };
                device->SetPixelShaderConstantF(0, decalFlags, 1);
                device->SetPixelShader(g_pDecalAlphaPS);
            }
            LogActivePipelineState("BEFORE_DRAW", device, matched, g_pCurrentGeometry, startIndex, primCount);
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
        // ÐÅÆÈÌ 0: ÑÒÀÍÄÀÐÒÍÛÅ ÌÀÒÅÐÈÀËÛ GTA V (âêëþ÷àÿ default_tnt.sps)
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
            float defaultFlags[4] = {
            0.0f,
            0.0f,
            matched.paletteD3DTex ? 1.0f : 0.0f,
            matched.params.tintSelector
            };
            device->SetPixelShaderConstantF(3, defaultFlags, 1);
            LogActivePipelineState("BEFORE_DRAW", device, matched, g_pCurrentGeometry, startIndex, primCount);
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
        // ÐÅÆÈÌ 7: ÏÐÎÂÎÄÀ ËÝÏ (cable.sps)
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
            float camPos[4] = { matInvView._41, matInvView._42, matInvView._43, 1.0f };
            device->SetVertexShaderConstantF(0, (const float*)&matWVP_T, 4);
            device->SetVertexShaderConstantF(4, (const float*)&matWorld_T, 4);
            device->SetVertexShaderConstantF(8, camPos, 1);
            device->SetRenderState(D3DRS_CULLMODE, D3DCULL_NONE);
            device->SetRenderState(D3DRS_ALPHABLENDENABLE, TRUE);
            device->SetRenderState(D3DRS_SRCBLEND, D3DBLEND_SRCALPHA);
            device->SetRenderState(D3DRS_DESTBLEND, D3DBLEND_INVSRCALPHA);
            device->SetVertexShader(g_pCableVS);
            device->SetPixelShader(g_pCablePS);
            LogActivePipelineState("BEFORE_DRAW", device, matched, g_pCurrentGeometry, startIndex, primCount);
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
        // ÐÅÆÈÌ 8: ÄÅÐÅÂÜß È ËÈÑÒÂÀ (trees*.sps)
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
                float treeFlags[4] = {
                matched.specD3DTex ? 1.0f : 0.0f,
                normTex ? 1.0f : 0.0f,
                matched.paletteD3DTex ? 1.0f : 0.0f,
                matched.params.tintSelector
                };
                device->SetPixelShaderConstantF(0, (const float*)&matched.params, 1);
                device->SetPixelShaderConstantF(3, treeFlags, 1);
                device->SetVertexShader(g_pTreesVS);
                device->SetPixelShader(g_pTreesPS);
            }
            else if (g_pCutoutPS) {
                device->SetPixelShader(g_pCutoutPS);
            }
            LogActivePipelineState("BEFORE_DRAW", device, matched, g_pCurrentGeometry, startIndex, primCount);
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
        // ÐÅÆÈÌ 5: NORMAL MAP + SPECULAR + NORMAL DECAL + DETAIL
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
                float camPos[4] = { matInvView._41, matInvView._42, matInvView._43, 1.0f };
                float sunDir[4] = { 0.45f, 0.55f, 0.70f, 0.0f };
                float flags[4] = {
                matched.specD3DTex ? 1.0f : 0.0f,
                normTex ? 1.0f : 0.0f,
                matched.paletteD3DTex ? 1.0f : 0.0f,
                matched.params.tintSelector
                };
                bool hasDetail = ((matched.flags & GTAV_FLAG_HAS_DETAIL) != 0);
                float decalMode[4] = {
                isNormalDecal ? 1.0f : 0.0f,
                hasDetail ? 1.0f : 0.0f,
                detailTex ? 1.0f : 0.0f,
                0.0f
                };
                float detailParams[4] = {
                matched.params.dirtMask[0],
                matched.params.dirtMask[1],
                matched.params.dirtMask[2],
                matched.params.hardAlphaBlend
                };
                device->SetPixelShaderConstantF(0, (const float*)&matched.params, 1);
                device->SetPixelShaderConstantF(1, camPos, 1);
                device->SetPixelShaderConstantF(2, sunDir, 1);
                device->SetPixelShaderConstantF(3, flags, 1);
                DWORD diagAddrU = 0, diagAddrV = 0, diagMin = 0, diagMag = 0, diagMip = 0;
                device->GetSamplerState(3, D3DSAMP_ADDRESSU, &diagAddrU);
                device->GetSamplerState(3, D3DSAMP_ADDRESSV, &diagAddrV);
                device->GetSamplerState(3, D3DSAMP_MINFILTER, &diagMin);
                device->GetSamplerState(3, D3DSAMP_MAGFILTER, &diagMag);
                device->GetSamplerState(3, D3DSAMP_MIPFILTER, &diagMip);
                WriteLog("[TINT_GPU_SHADER_INPUT] mat=%p geom=%p mesh=%d c3={%.6f,%.6f,%.6f,%.6f} sampler3BeforeOverride={addrU=%u,addrV=%u,min=%u,mag=%u,mip=%u}",
                    matched.material, g_pCurrentGeometry, matched.meshIndex,
                    flags[0], flags[1], flags[2], flags[3],
                    diagAddrU, diagAddrV, diagMin, diagMag, diagMip);
                device->SetPixelShaderConstantF(4, decalMode, 1);
                device->SetPixelShaderConstantF(5, detailParams, 1);
                device->SetRenderState(D3DRS_COLORVERTEX, TRUE);
                device->SetRenderState(D3DRS_DIFFUSEMATERIALSOURCE, D3DMCS_COLOR1);
                device->SetVertexShader(g_pNormalVS);
                device->SetPixelShader(g_pNormalSpecPS);
                LogTintVertexInput(device, g_pCurrentGeometry, matched);
                DWORD prevMin3 = 0, prevMag3 = 0, prevMip3 = 0;
                device->GetSamplerState(3, D3DSAMP_MINFILTER, &prevMin3);
                device->GetSamplerState(3, D3DSAMP_MAGFILTER, &prevMag3);
                device->GetSamplerState(3, D3DSAMP_MIPFILTER, &prevMip3);

                device->SetSamplerState(3, D3DSAMP_MINFILTER, D3DTEXF_POINT);
                device->SetSamplerState(3, D3DSAMP_MAGFILTER, D3DTEXF_POINT);
                device->SetSamplerState(3, D3DSAMP_MIPFILTER, D3DTEXF_NONE);
                device->GetSamplerState(3, D3DSAMP_ADDRESSU, &diagAddrU);
                device->GetSamplerState(3, D3DSAMP_ADDRESSV, &diagAddrV);
                device->GetSamplerState(3, D3DSAMP_MINFILTER, &diagMin);
                device->GetSamplerState(3, D3DSAMP_MAGFILTER, &diagMag);
                device->GetSamplerState(3, D3DSAMP_MIPFILTER, &diagMip);
                WriteLog("[TINT_GPU_SAMPLER_ACTIVE] mat=%p geom=%p mesh=%d addrU=%u addrV=%u min=%u mag=%u mip=%u",
                    matched.material, g_pCurrentGeometry, matched.meshIndex,
                    diagAddrU, diagAddrV, diagMin, diagMag, diagMip);
                IDirect3DPixelShader9* activePS = nullptr;
                IDirect3DVertexShader9* activeVS = nullptr;
                IDirect3DBaseTexture9* activeTex0 = nullptr;
                IDirect3DBaseTexture9* activeTex1 = nullptr;
                IDirect3DBaseTexture9* activeTex2 = nullptr;
                IDirect3DBaseTexture9* activeTex3 = nullptr;
                IDirect3DBaseTexture9* activeTex4 = nullptr;
                device->GetPixelShader(&activePS);
                device->GetVertexShader(&activeVS);
                device->GetTexture(0, &activeTex0);
                device->GetTexture(1, &activeTex1);
                device->GetTexture(2, &activeTex2);
                device->GetTexture(3, &activeTex3);
                device->GetTexture(4, &activeTex4);
                static std::unordered_set<size_t> s_LoggedNormalActive;
                size_t normalKey = ((size_t)matched.material >> 4) ^ ((size_t)g_pCurrentGeometry >> 7) ^
                    ((size_t)matched.meshIndex * 0x9E3779B1u);
                if (s_LoggedNormalActive.insert(normalKey).second) {
                    WriteLog("[MAT_ACTIVE_NORMAL] mat=%p geom=%p mesh=%d base=%s tanVB=%p tanDecl=%p tintSelector=%.6f flags=0x%08X PS=%p VS=%p tex0=%p tex1=%p tex2=%p tex3=%p tex4=%p",
                        matched.material, g_pCurrentGeometry, matched.meshIndex,
                        (matched.baseRwTex && matched.baseRwTex->name[0]) ? matched.baseRwTex->name : "<unnamed>",
                        tanData->pTangentVB, tanData->pDecl, matched.params.tintSelector, matched.flags,
                        activePS, activeVS, activeTex0, activeTex1, activeTex2, activeTex3, activeTex4);
                }
                if (activePS) activePS->Release();
                if (activeVS) activeVS->Release();
                if (activeTex0) activeTex0->Release();
                if (activeTex1) activeTex1->Release();
                if (activeTex2) activeTex2->Release();
                if (activeTex3) activeTex3->Release();
                if (activeTex4) activeTex4->Release();
                LogActivePipelineState("BEFORE_DRAW", device, matched, g_pCurrentGeometry, startIndex, primCount);
                LogIndexedTintBuffer(device, matched.material, g_pCurrentGeometry, matched.meshIndex,
                    Type, BaseVertexIndex, MinVertexIndex, NumVertices, startIndex, primCount);
                HRESULT hr = g_OriginalDrawIndexedPrimitive(device, Type, BaseVertexIndex, MinVertexIndex, NumVertices, startIndex, primCount);
                static std::unordered_set<size_t> s_LoggedDrawResults;
                size_t resultKey = ((size_t)matched.material >> 4) ^ ((size_t)g_pCurrentGeometry >> 7) ^
                    ((size_t)matched.meshIndex * 0x9E3779B1u) ^ ((size_t)startIndex * 0x85EBCA6Bu);
                if (s_LoggedDrawResults.insert(resultKey).second) {
                    WriteLog("[MAT_DRAW_RESULT] mat=%p geom=%p mesh=%d start=%u prims=%u hr=0x%08X",
                        matched.material, g_pCurrentGeometry, matched.meshIndex, startIndex, primCount, (unsigned int)hr);
                }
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
            else {
                static std::unordered_set<size_t> s_LoggedTangentRouteFailures;
                size_t failKey = ((size_t)matched.material >> 4) ^ ((size_t)g_pCurrentGeometry >> 7) ^
                    ((size_t)matched.meshIndex * 0x9E3779B1u);
                if (s_LoggedTangentRouteFailures.insert(failKey).second) {
                    WriteLog("[MAT_TANGENT_FAIL] mat=%p geom=%p mesh=%d base=%s type=%u flags=0x%08X decl=%p numVerts=%u numTris=%u",
                        matched.material, g_pCurrentGeometry, matched.meshIndex,
                        (matched.baseRwTex && matched.baseRwTex->name[0]) ? matched.baseRwTex->name : "<unnamed>",
                        matched.decalType, matched.flags, prevDecl,
                        g_pCurrentGeometry ? g_pCurrentGeometry->numVertices : 0,
                        g_pCurrentGeometry ? g_pCurrentGeometry->numTriangles : 0);
                }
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
    if (!mat) return entry;

    static std::unordered_set<RpMaterial*> s_LoggedMaterials;
    unsigned int dType = GetMaterialDecalType(mat);
    GtaVMaterialData* mData = GetMaterialData(mat);
    entry.material = mat;
    entry.decalType = dType;
    if (mData) entry.flags = mData->flags;

    if (!mat->texture || !mat->texture->raster) {
        if (s_LoggedMaterials.insert(mat).second) {
            const char* palName = (mData && mData->paletteTexName[0]) ? mData->paletteTexName : "<none>";
            WriteLog("[MAT_LOAD_NO_BASE] mat=%p type=%u flags=0x%08X texture=%p raster=%p palName=%s",
                mat, dType, entry.flags, mat->texture,
                mat->texture ? mat->texture->raster : nullptr, palName);
        }
        return entry;
    }

    IDirect3DBaseTexture9* d3dTex = *(IDirect3DBaseTexture9**)((BYTE*)mat->texture->raster + sizeof(RwRaster));
    if (!d3dTex) {
        if (s_LoggedMaterials.insert(mat).second) {
            const char* palName = (mData && mData->paletteTexName[0]) ? mData->paletteTexName : "<none>";
            WriteLog("[MAT_LOAD_NO_D3D] mat=%p type=%u flags=0x%08X base=%s raster=%p palName=%s",
                mat, dType, entry.flags, mat->texture->name, mat->texture->raster, palName);
        }
        return entry;
    }

    entry.baseD3DTex = d3dTex;
    entry.baseRwTex = mat->texture;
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

    // Log each RpMaterial once, including failed palette lookup.
    if (s_LoggedMaterials.insert(mat).second) {
        const char* baseName = (mat->texture && mat->texture->name[0]) ? mat->texture->name : "<unnamed>";
        const char* palName = (entry.paletteRwTex && entry.paletteRwTex->name[0]) ? entry.paletteRwTex->name :
            ((mData && mData->paletteTexName[0]) ? mData->paletteTexName : "<none>");
        WriteLog("[MAT_LOAD] mat=%p type=%u flags=0x%08X base=%s baseD3D=%p palName=%s palRW=%p palD3D=%p",
            mat, entry.decalType, entry.flags, baseName, entry.baseD3DTex,
            palName, entry.paletteRwTex, entry.paletteD3DTex);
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
                    if (entry.baseRwTex && _stricmp(entry.baseRwTex->name, "prop_dumpster_02_tintb") == 0)
                        isDumpster = true;
                    const CEntityVisualParams* entParams = GetCurrentRenderingEntityParams();
                    if (entry.paletteD3DTex) {
                        D3DSURFACE_DESC palDesc;
                        memset(&palDesc, 0, sizeof(palDesc));
                        if (entry.paletteD3DTex->GetType() == D3DRTYPE_TEXTURE) {
                            ((IDirect3DTexture9*)entry.paletteD3DTex)->GetLevelDesc(0, &palDesc);
                        }
                        uint32_t palHeight = (palDesc.Height > 0) ? palDesc.Height : 16;
                        uint32_t tintIdx = entParams ? entParams->tintValue : 0;
                        float rowY = (float)tintIdx + 0.5f;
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