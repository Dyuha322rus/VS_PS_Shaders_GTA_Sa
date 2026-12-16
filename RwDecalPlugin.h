#pragma once
#include "plugin.h"
#include <cstdint>

#define rwID_GTAV_DECAL_PLUGIN 0x00475435
#define GTAV_CHUNK_SIZE_V3     376
#define EXTRA_LAYERS_COUNT     3
#define TEX_NAME_LEN           32

enum GtaVMatType {
    GTAV_MAT_DEFAULT = 0,
    GTAV_MAT_DECAL_ALPHA = 1,
    GTAV_MAT_DECAL_DIRT = 2,
    GTAV_MAT_TERRAIN_4LYR = 3,
    GTAV_MAT_CUTOUT = 4,
    GTAV_MAT_NORMAL_SPEC = 5,
    GTAV_MAT_NORMAL_DECAL = 6,
    GTAV_MAT_CABLE = 7,
    GTAV_MAT_TREES = 8
};

enum GtaVMatFlags : uint32_t {
    GTAV_FLAG_HAS_NORMAL = (1 << 0),
    GTAV_FLAG_HAS_SPECULAR = (1 << 1),
    GTAV_FLAG_HAS_TINT = (1 << 2),
    GTAV_FLAG_HARD_ALPHA = (1 << 3),
    GTAV_FLAG_HAS_PALETTE = (1 << 4),
    GTAV_FLAG_HAS_DETAIL = (1 << 5),
    GTAV_FLAG_HAS_LOOKUP = (1 << 6)
};

#pragma pack(push, 1)
struct GtaVShaderParams {
    float specIntensity;    // c0.x
    float specFalloff;      // c0.y
    float specFresnel;      // c0.z
    float bumpiness;        // c0.w

    float dirtMask[3];      // c1.xyz
    float hardAlphaBlend;   // c1.w

    float specMask[3];      // c2.xyz
    float tintSelector;     // c2.w
};

struct GtaVMatChunkDataV3 {
    uint32_t decalType;
    uint32_t flags;
    GtaVShaderParams params;
    char extraTexNames[EXTRA_LAYERS_COUNT][32];
    char normalTexName[32];
    char specTexName[32];
    char extraNormalNames[EXTRA_LAYERS_COUNT][32];
    char paletteTexName[32];
    char lookupTexName[32];
};
#pragma pack(pop)

struct DecalMaterialExt {
    unsigned int decalType;
};

struct GtaVMaterialData {
    uint32_t         decalType;
    uint32_t         flags;
    uint32_t uniqueId;
    GtaVShaderParams params;
    char             extraTexNames[EXTRA_LAYERS_COUNT][TEX_NAME_LEN];
    RwTexture* extraRwTextures[EXTRA_LAYERS_COUNT];
    char             normalTexName[TEX_NAME_LEN];
    RwTexture* normalRwTexture;
    char             specTexName[TEX_NAME_LEN];
    RwTexture* specRwTexture;
    char             extraNormalNames[EXTRA_LAYERS_COUNT][TEX_NAME_LEN];
    RwTexture* extraNormalRwTextures[EXTRA_LAYERS_COUNT];
    char             paletteTexName[TEX_NAME_LEN];
    RwTexture* paletteRwTexture;
    bool             paletteTried;
    char             lookupTexName[TEX_NAME_LEN];
    RwTexture* lookupRwTexture;
};

extern RwInt32 g_nDecalMatPluginOffset;

void RegisterDecalMaterialPlugin();
unsigned int GetMaterialDecalType(RpMaterial* mat);
GtaVMaterialData* GetMaterialData(RpMaterial* mat);