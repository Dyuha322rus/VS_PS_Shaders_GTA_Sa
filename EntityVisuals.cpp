#include "EntityVisuals.h"
#include "PluginLog.h"
#include <unordered_map>
#include <cstdio>
#include <cstring>
#include <queue>


static std::unordered_map<int, std::queue<CEntityVisualParams>> g_PendingQueueByModel;

using namespace plugin;

static std::unordered_map<CEntity*, CEntityVisualParams> g_EntityVisualMap;
static const CEntityVisualParams* g_pCurrentEntityParams = nullptr;

static bool g_HasPendingParams = false;
static CEntityVisualParams g_PendingParams = { 0, 255, 255 };
static int g_PendingModelId = -1;
static char g_PendingModelName[64] = { 0 };

typedef char* (__cdecl* LoadLine_t)(int fileHandle);
static LoadLine_t g_OrigLoadLine = nullptr;

typedef void(__cdecl* CWorldAdd_t)(CEntity* entity);
static CWorldAdd_t g_OrigWorldAdd = nullptr;

typedef void(__thiscall* CEntityRender_t)(CEntity* self);
static std::unordered_map<DWORD, CEntityRender_t> g_OrigVtableRenderMap;

typedef void(__thiscall* CEntityDtor_t)(CEntity* self);
static CEntityDtor_t g_OrigEntityDtor = nullptr;

static void* CreateJumpTrampolineSafe(DWORD targetAddr, void* hookFunc, size_t stealBytes) {
    BYTE* pTarget = (BYTE*)targetAddr;
    BYTE* pTrampoline = (BYTE*)VirtualAlloc(nullptr, stealBytes + 5, MEM_COMMIT | MEM_RESERVE, PAGE_EXECUTE_READWRITE);
    if (!pTrampoline) return nullptr;

    memcpy(pTrampoline, pTarget, stealBytes);
    pTrampoline[stealBytes] = 0xE9;
    *(DWORD*)(pTrampoline + stealBytes + 1) = (targetAddr + stealBytes) - ((DWORD)pTrampoline + stealBytes + 5);

    DWORD oldProtect = 0;
    VirtualProtect(pTarget, stealBytes, PAGE_EXECUTE_READWRITE, &oldProtect);
    pTarget[0] = 0xE9;
    *(DWORD*)(pTarget + 1) = (DWORD)hookFunc - (targetAddr + 5);
    for (size_t i = 5; i < stealBytes; i++) {
        pTarget[i] = 0x90;
    }
    VirtualProtect(pTarget, stealBytes, oldProtect, &oldProtect);

    return pTrampoline;
}

static void __fastcall Hooked_DynamicEntityRender(CEntity* self, void* edx) {
    if (!self) return;

    DWORD vtblAddr = *(DWORD*)self;
    CEntityRender_t origRender = nullptr;
    auto vIt = g_OrigVtableRenderMap.find(vtblAddr);
    if (vIt != g_OrigVtableRenderMap.end()) {
        origRender = vIt->second;
    }

    const CEntityVisualParams* prevParams = g_pCurrentEntityParams;
    if (!g_EntityVisualMap.empty()) {
        auto it = g_EntityVisualMap.find(self);
        g_pCurrentEntityParams = (it != g_EntityVisualMap.end()) ? &it->second : nullptr;
    }
    else {
        g_pCurrentEntityParams = nullptr;
    }

    if (origRender) {
        origRender(self);
    }

    g_pCurrentEntityParams = prevParams;
}

static void EnsureEntityVtableRenderHooked(CEntity* ent) {
    if (!ent) return;
    DWORD vtblAddr = *(DWORD*)ent;
    if (!(vtblAddr >= 0x400000)) return;

    if (g_OrigVtableRenderMap.find(vtblAddr) == g_OrigVtableRenderMap.end()) {
        DWORD* vtbl = (DWORD*)vtblAddr;
        DWORD origFn = vtbl[18];
        if (origFn != (DWORD)Hooked_DynamicEntityRender && origFn >= 0x400000) {
            g_OrigVtableRenderMap[vtblAddr] = (CEntityRender_t)origFn;
            DWORD oldProt = 0;
            VirtualProtect(&vtbl[18], 4, PAGE_READWRITE, &oldProt);
            vtbl[18] = (DWORD)Hooked_DynamicEntityRender;
            VirtualProtect(&vtbl[18], 4, oldProt, &oldProt);
            WriteLog("[OK] Hooked entity vtable 0x%08X slot[18] (orig=0x%08X)", vtblAddr, origFn);
        }
    }
}

static char* __cdecl Hooked_LoadLine(int fileHandle) {
    char* line = g_OrigLoadLine ? g_OrigLoadLine(fileHandle) : nullptr;
    if (!line || line[0] == '\0' || line[0] == '#') return line;

    int modelId = 0, interior = 0, lod = -1;
    char modelName[64] = { 0 };
    float px = 0.0f, py = 0.0f, pz = 0.0f;
    float rx = 0.0f, ry = 0.0f, rz = 0.0f, rw = 1.0f;
    uint32_t tintVal = 0, aoMult = 255, artAo = 255;

    int parsed = sscanf_s(line, "%d %63s %d %f %f %f %f %f %f %f %d %u %u %u",
        &modelId, modelName, (unsigned int)sizeof(modelName), &interior,
        &px, &py, &pz, &rx, &ry, &rz, &rw, &lod,
        &tintVal, &aoMult, &artAo);

    if (parsed >= 12) {
        CEntityVisualParams p;
        p.tintValue = tintVal;
        p.ambientOcclusionMultiplier = aoMult;
        p.artificialAmbientOcclusion = artAo;
        g_PendingQueueByModel[modelId].push(p);
    }


    return line;
}

static void __cdecl Hooked_CWorldAdd(CEntity* entity) {
    if (entity && !g_PendingQueueByModel.empty()) {
        int mId = (int)entity->m_nModelIndex;
        auto qIt = g_PendingQueueByModel.find(mId);
        if (qIt != g_PendingQueueByModel.end() && !qIt->second.empty()) {
            CEntityVisualParams p = qIt->second.front();
            qIt->second.pop();
            if (qIt->second.empty()) {
                g_PendingQueueByModel.erase(qIt);
            }

            if (p.tintValue != 0 || p.ambientOcclusionMultiplier != 255 || p.artificialAmbientOcclusion != 255) {
                EnsureEntityVtableRenderHooked(entity);
                g_EntityVisualMap[entity] = p;
            }
        }
    }

    if (g_OrigWorldAdd) {
        g_OrigWorldAdd(entity);
    }
}


static void __fastcall Hooked_CEntityDtor(CEntity* self, void* edx) {
    if (self && !g_EntityVisualMap.empty()) {
        g_EntityVisualMap.erase(self);
    }
    if (g_OrigEntityDtor) g_OrigEntityDtor(self);
}

void InstallEntityVisualHooks() {
    static bool s_Installed = false;
    if (s_Installed) return;
    s_Installed = true;

    BYTE* pLoadLine = (BYTE*)0x536F80;
    if (pLoadLine[0] == 0x56 && pLoadLine[1] == 0x8B && pLoadLine[2] == 0x74 && pLoadLine[3] == 0x24) {
        g_OrigLoadLine = (LoadLine_t)CreateJumpTrampolineSafe(0x536F80, Hooked_LoadLine, 5);
        WriteLog("[OK] Hooked CFileLoader::LoadLine at 0x536F80 (5 bytes)");
    }
    else if (pLoadLine[0] == 0x8B && pLoadLine[1] == 0x44 && pLoadLine[2] == 0x24 && pLoadLine[4] == 0x56) {
        g_OrigLoadLine = (LoadLine_t)CreateJumpTrampolineSafe(0x536F80, Hooked_LoadLine, 5);
        WriteLog("[OK] Hooked CFileLoader::LoadLine at 0x536F80 (5 bytes alt)");
    }
    else if (pLoadLine[0] == 0xE9) {
        DWORD origTarget = *(DWORD*)(pLoadLine + 1) + 0x536F80 + 5;
        g_OrigLoadLine = (LoadLine_t)origTarget;
        DWORD oldProt = 0;
        VirtualProtect(pLoadLine, 5, PAGE_EXECUTE_READWRITE, &oldProt);
        *(DWORD*)(pLoadLine + 1) = (DWORD)Hooked_LoadLine - (0x536F80 + 5);
        VirtualProtect(pLoadLine, 5, oldProt, &oldProt);
        WriteLog("[OK] Hooked JMP at 0x536F80 (target=0x%08X)", origTarget);
    }

    // CWorld::Add(CEntity*) at 0x563220
    BYTE* pWorldAdd = (BYTE*)0x563220;
    WriteLog("[DIAG 0x563220] %02X %02X %02X %02X %02X %02X %02X %02X",
        pWorldAdd[0], pWorldAdd[1], pWorldAdd[2], pWorldAdd[3], pWorldAdd[4], pWorldAdd[5], pWorldAdd[6], pWorldAdd[7]);

    if (pWorldAdd[0] == 0x56 && pWorldAdd[1] == 0x8B && pWorldAdd[2] == 0x74 && pWorldAdd[3] == 0x24 && pWorldAdd[4] == 0x08) {
        g_OrigWorldAdd = (CWorldAdd_t)CreateJumpTrampolineSafe(0x563220, Hooked_CWorldAdd, 5);
        WriteLog("[OK] Hooked CWorld::Add at 0x563220 (5 bytes)");
    }
    else if (pWorldAdd[0] == 0xE9) {
        DWORD origTarget = *(DWORD*)(pWorldAdd + 1) + 0x563220 + 5;
        g_OrigWorldAdd = (CWorldAdd_t)origTarget;
        DWORD oldProt = 0;
        VirtualProtect(pWorldAdd, 5, PAGE_EXECUTE_READWRITE, &oldProt);
        *(DWORD*)(pWorldAdd + 1) = (DWORD)Hooked_CWorldAdd - (0x563220 + 5);
        VirtualProtect(pWorldAdd, 5, oldProt, &oldProt);
        WriteLog("[OK] Hooked JMP at 0x563220 (target=0x%08X)", origTarget);
    }

    // Деструктор CEntity::~CEntity (56 8B F1 C7 06 XX XX XX XX -> 9 байт)
    BYTE* pDtor = (BYTE*)0x535E90;
    if (pDtor[0] == 0x56 && pDtor[1] == 0x8B && pDtor[2] == 0xF1 && pDtor[3] == 0xC7 && pDtor[4] == 0x06) {
        g_OrigEntityDtor = (CEntityDtor_t)CreateJumpTrampolineSafe(0x535E90, Hooked_CEntityDtor, 9);
        WriteLog("[OK] Hooked CEntity::~CEntity at 0x535E90");
    }
}

void ClearEntityVisuals() {
    g_EntityVisualMap.clear();
    g_pCurrentEntityParams = nullptr;
    g_HasPendingParams = false;
}

const CEntityVisualParams* GetCurrentRenderingEntityParams() {
    return g_pCurrentEntityParams;
}
