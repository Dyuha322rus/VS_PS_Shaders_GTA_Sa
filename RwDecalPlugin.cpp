#include "RwDecalPlugin.h"
#include "PluginLog.h"
#include <unordered_map>
#include <cstring>

RwInt32 g_nDecalMatPluginOffset = -1;
static std::unordered_map<RpMaterial*, GtaVMaterialData> g_MaterialDataMap;

static void* DecalPluginConstructor(void* object, RwInt32 offsetInObject, RwInt32 sizeInObject) {
    DecalMaterialExt* ext = (DecalMaterialExt*)((BYTE*)object + offsetInObject);
    ext->decalType = 0;
    return object;
}

static void* DecalPluginDestructor(void* object, RwInt32 offsetInObject, RwInt32 sizeInObject) {
    RpMaterial* mat = (RpMaterial*)object;
    auto it = g_MaterialDataMap.find(mat);
    if (it != g_MaterialDataMap.end()) {
        for (int i = 0; i < EXTRA_LAYERS_COUNT; i++) {
            if (it->second.extraRwTextures[i]) RwTextureDestroy(it->second.extraRwTextures[i]);
            if (it->second.extraNormalRwTextures[i]) RwTextureDestroy(it->second.extraNormalRwTextures[i]);
        }
        if (it->second.normalRwTexture) RwTextureDestroy(it->second.normalRwTexture);
        if (it->second.specRwTexture) RwTextureDestroy(it->second.specRwTexture);
        if (it->second.paletteRwTexture) RwTextureDestroy(it->second.paletteRwTexture);
        if (it->second.paletteRwTexture) RwTextureDestroy(it->second.paletteRwTexture);
        if (it->second.lookupRwTexture) RwTextureDestroy(it->second.lookupRwTexture);
        g_MaterialDataMap.erase(it);
    }
    return object;
}

static void* DecalPluginCopy(void* dstObject, const void* srcObject, RwInt32 offsetInObject, RwInt32 sizeInObject) {
    const DecalMaterialExt* src = (const DecalMaterialExt*)((const BYTE*)srcObject + offsetInObject);
    DecalMaterialExt* dst = (DecalMaterialExt*)((BYTE*)dstObject + offsetInObject);
    dst->decalType = src->decalType;

    auto it = g_MaterialDataMap.find((RpMaterial*)srcObject);
    if (it != g_MaterialDataMap.end()) {
        GtaVMaterialData copyData = it->second;
        memset(copyData.extraRwTextures, 0, sizeof(copyData.extraRwTextures));
        memset(copyData.extraNormalRwTextures, 0, sizeof(copyData.extraNormalRwTextures));
        copyData.normalRwTexture = nullptr;
        copyData.specRwTexture = nullptr;
        copyData.paletteRwTexture = nullptr;
        copyData.paletteRwTexture = nullptr;
        copyData.lookupRwTexture = nullptr;
        g_MaterialDataMap[(RpMaterial*)dstObject] = copyData;
    }
    return dstObject;
}

static RwStream* DecalPluginStreamRead(RwStream* stream, RwInt32 binaryLength, void* object, RwInt32 offsetInObject, RwInt32 sizeInObject) {
    DecalMaterialExt* ext = (DecalMaterialExt*)((BYTE*)object + offsetInObject);
    if (binaryLength == 348 || binaryLength == 344 || binaryLength == 312 || binaryLength == 376) {
        GtaVMatChunkDataV3 chunk;
        memset(&chunk, 0, sizeof(chunk));
        RwInt32 toRead = (binaryLength < (RwInt32)sizeof(chunk)) ? binaryLength : (RwInt32)sizeof(chunk);
        if (RwStreamRead(stream, &chunk, toRead) == toRead) {
            if (binaryLength > toRead) {
                RwStreamSkip(stream, binaryLength - toRead);
            }
            ext->decalType = chunk.decalType;

            GtaVMaterialData data;
            memset(&data, 0, sizeof(data));
            data.decalType = chunk.decalType;
            data.flags = chunk.flags;
            data.params = chunk.params;
            memcpy(data.extraTexNames, chunk.extraTexNames, sizeof(data.extraTexNames));
            memcpy(data.normalTexName, chunk.normalTexName, sizeof(data.normalTexName));
            memcpy(data.specTexName, chunk.specTexName, sizeof(data.specTexName));
            memcpy(data.extraNormalNames, chunk.extraNormalNames, sizeof(data.extraNormalNames));
            memcpy(data.paletteTexName, chunk.paletteTexName, sizeof(data.paletteTexName));
            memcpy(data.lookupTexName, chunk.lookupTexName, sizeof(data.lookupTexName));
            g_MaterialDataMap[(RpMaterial*)object] = data;
            WriteLog("[MAT CHUNK] dType=%u flags=0x%X norm=[%s] pal=[%s]",
                chunk.decalType, chunk.flags, chunk.normalTexName, chunk.paletteTexName);
            if (*chunk.paletteTexName != '\0') {
                WriteLog("[PALETTE CHUNK] len=%d name=[%s] selector=%.3f",
                    binaryLength, chunk.paletteTexName, chunk.params.tintSelector);
            }
            if (chunk.decalType == GTAV_MAT_TERRAIN_4LYR) {
                WriteLog("[TERRAIN V3] layers: [%s], [%s], [%s] | lookup=[%s]",
                    *(chunk.extraTexNames + 0), *(chunk.extraTexNames + 1), *(chunk.extraTexNames + 2),
                    chunk.lookupTexName);
            }
        }
    }
    else if (binaryLength >= 4) {
        RwStreamRead(stream, &ext->decalType, 4);
        if (binaryLength > 4) RwStreamSkip(stream, binaryLength - 4);
    }
    return stream;
}

static RwStream* DecalPluginStreamWrite(RwStream* stream, RwInt32 binaryLength, const void* object, RwInt32 offsetInObject, RwInt32 sizeInObject) {
    const DecalMaterialExt* ext = (const DecalMaterialExt*)((const BYTE*)object + offsetInObject);
    RwStreamWrite(stream, &ext->decalType, 4);
    return stream;
}

static RwInt32 DecalPluginStreamGetSize(const void* object, RwInt32 offsetInObject, RwInt32 sizeInObject) {
    const DecalMaterialExt* ext = (const DecalMaterialExt*)((const BYTE*)object + offsetInObject);
    return (ext->decalType != 0) ? 4 : 0;
}

void RegisterDecalMaterialPlugin() {
    g_nDecalMatPluginOffset = RpMaterialRegisterPlugin(
        sizeof(DecalMaterialExt), rwID_GTAV_DECAL_PLUGIN,
        DecalPluginConstructor, DecalPluginDestructor, DecalPluginCopy
    );
    if (g_nDecalMatPluginOffset >= 0) {
        RpMaterialRegisterPluginStream(
            rwID_GTAV_DECAL_PLUGIN, DecalPluginStreamRead, DecalPluginStreamWrite, DecalPluginStreamGetSize
        );
        WriteLog("[OK] RpMaterial plugin registered at offset %d", g_nDecalMatPluginOffset);
    }
}

unsigned int GetMaterialDecalType(RpMaterial* mat) {
    if (!mat || g_nDecalMatPluginOffset < 0) return 0;
    DecalMaterialExt* ext = (DecalMaterialExt*)((BYTE*)mat + g_nDecalMatPluginOffset);
    return ext->decalType;
}

GtaVMaterialData* GetMaterialData(RpMaterial* mat) {
    if (!mat) return nullptr;
    auto it = g_MaterialDataMap.find(mat);
    return (it != g_MaterialDataMap.end()) ? &it->second : nullptr;
}