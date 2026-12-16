#pragma once
#include "plugin.h"
#include <cstdint>

struct CEntityVisualParams {
    uint32_t tintValue;
    uint32_t ambientOcclusionMultiplier;
    uint32_t artificialAmbientOcclusion;
};

void InstallEntityVisualHooks();
void ClearEntityVisuals();
const CEntityVisualParams* GetCurrentRenderingEntityParams();
