#include "PluginLog.h"
#include <cstdio>
#include <cstdarg>

void InitLog() {
    FILE* f = fopen("TestPlugin_log.txt", "w");
    if (f) {
        fprintf(f, "=== GTAV Decal & Terrain Pipeline Started ===\n");
        fclose(f);
    }
}

void WriteLog(const char* format, ...) {
    FILE* f = fopen("TestPlugin_log.txt", "a");
    if (f) {
        va_list args;
        va_start(args, format);
        vfprintf(f, format, args);
        va_end(args);
        fprintf(f, "\n");
        fflush(f);
        fclose(f);
    }
}