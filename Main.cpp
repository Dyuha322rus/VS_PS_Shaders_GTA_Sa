#include "plugin.h"
#include "RwDecalPlugin.h"
#include "RenderHooks.h"
#include "Shaders.h"
#include "PluginLog.h"
#include <cstdio>
#include "TangentGenerator.h"
#include "EntityVisuals.h"

using namespace plugin;

class DecalPipelinePlugin {
public:
    DecalPipelinePlugin() {
        FILE* f = fopen("TestPlugin_log.txt", "w");
        if (f) {
            fprintf(f, "=== GTAV Decal & Terrain Pipeline Started ===\n");
            fclose(f);
        }
        InstallEntityVisualHooks();
        Events::attachRwPluginsEvent += [] {
            RegisterDecalMaterialPlugin();
            };
        Events::initRwEvent += [] {
            InstallRenderHook();
  
            };
        Events::d3dLostEvent += [] {
            ReleaseAllShaders();
            ClearTangentCache();
            };
        Events::gameProcessEvent += [] {
            if (FindPlayerPed()) {
                InstallDIPHook();
            }
            if (GetAsyncKeyState(VK_F10) & 1) {
                ReleaseAllShaders();
                EnsureShadersCreated();
                WriteLog("[HOT-RELOAD] Shaders reloaded via F10!");
            }
            };
    }
} decalPlugin;