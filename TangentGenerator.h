#pragma once
#include "plugin.h"
#include <d3d9.h>
#include <d3dx9.h>
#include <unordered_map>
#include <unordered_set>
#include <cstring>
#include <vector>
#include <cmath>
#include "PluginLog.h"

struct GeometryTangentData {
    IDirect3DVertexBuffer9* pTangentVB;
    IDirect3DVertexDeclaration9* pDecl;
    UINT numVertices;
};

static std::unordered_map<RpGeometry*, GeometryTangentData> g_TangentCache;

inline void ClearTangentCache() {
    for (auto& kv : g_TangentCache) {
        if (kv.second.pTangentVB) kv.second.pTangentVB->Release();
        if (kv.second.pDecl) kv.second.pDecl->Release();
    }
    g_TangentCache.clear();
}

inline GeometryTangentData* GetOrCreateGeometryTangents(IDirect3DDevice9* device, RpGeometry* geom, IDirect3DVertexDeclaration9* baseDecl) {
    if (!device || !geom || !baseDecl) return nullptr;
    static std::unordered_set<RpGeometry*> s_LoggedTangentFailures;

    auto it = g_TangentCache.find(geom);
    if (it != g_TangentCache.end()) {
        return &it->second;
    }

    UINT numVerts = geom->numVertices;
    UINT numTris = geom->numTriangles;
    RpMorphTarget* mt = geom->morphTarget;
    RwTexCoords* uvs = *geom->texCoords;

    if (numVerts == 0 || !mt || !mt->verts || !mt->normals || !uvs) {
        if (s_LoggedTangentFailures.insert(geom).second) {
            WriteLog("[TANGENT_CREATE_FAIL] geom=%p verts=%u tris=%u morph=%p positions=%p normals=%p uv0=%p",
                geom, numVerts, numTris, mt, mt ? mt->verts : nullptr, mt ? mt->normals : nullptr, uvs);
        }
        return nullptr;
    }

    std::vector<D3DXVECTOR3> tan1(numVerts, D3DXVECTOR3(0.0f, 0.0f, 0.0f));
    std::vector<D3DXVECTOR3> tan2(numVerts, D3DXVECTOR3(0.0f, 0.0f, 0.0f));

    for (UINT t = 0; t < numTris; t++) {
        UINT i1 = *geom->triangles[t].vertIndex;
        UINT i2 = *(geom->triangles[t].vertIndex + 1);
        UINT i3 = *(geom->triangles[t].vertIndex + 2);
        if (i1 >= numVerts || i2 >= numVerts || i3 >= numVerts) continue;

        const RwV3d& v1 = mt->verts[i1];
        const RwV3d& v2 = mt->verts[i2];
        const RwV3d& v3 = mt->verts[i3];

        const RwTexCoords& w1 = uvs[i1];
        const RwTexCoords& w2 = uvs[i2];
        const RwTexCoords& w3 = uvs[i3];

        float x1 = v2.x - v1.x, x2 = v3.x - v1.x;
        float y1 = v2.y - v1.y, y2 = v3.y - v1.y;
        float z1 = v2.z - v1.z, z2 = v3.z - v1.z;

        float s1 = w2.u - w1.u, s2 = w3.u - w1.u;
        float t1 = w2.v - w1.v, t2 = w3.v - w1.v;

        float denom = (s1 * t2 - s2 * t1);
        float r = (fabsf(denom) > 1e-6f) ? (1.0f / denom) : 0.0f;

        D3DXVECTOR3 sdir((t2 * x1 - t1 * x2) * r, (t2 * y1 - t1 * y2) * r, (t2 * z1 - t1 * z2) * r);
        D3DXVECTOR3 tdir((s1 * x2 - s2 * x1) * r, (s1 * y2 - s2 * y1) * r, (s1 * z2 - s2 * z1) * r);

        tan1[i1] += sdir; tan1[i2] += sdir; tan1[i3] += sdir;
        tan2[i1] += tdir; tan2[i2] += tdir; tan2[i3] += tdir;
    }

    std::vector<D3DXVECTOR4> outTangents(numVerts);
    for (UINT v = 0; v < numVerts; v++) {
        D3DXVECTOR3 n(mt->normals[v].x, mt->normals[v].y, mt->normals[v].z);
        D3DXVECTOR3 t = tan1[v];

        D3DXVECTOR3 tangent = t - n * D3DXVec3Dot(&n, &t);
        if (D3DXVec3LengthSq(&tangent) > 1e-6f) {
            D3DXVec3Normalize(&tangent, &tangent);
        }
        else {
            tangent = D3DXVECTOR3(1.0f, 0.0f, 0.0f);
        }

        D3DXVECTOR3 crossNT;
        D3DXVec3Cross(&crossNT, &n, &t);
        float handedness = (D3DXVec3Dot(&crossNT, &tan2[v]) < 0.0f) ? -1.0f : 1.0f;
        outTangents[v] = D3DXVECTOR4(tangent.x, tangent.y, tangent.z, handedness);
    }

    IDirect3DVertexBuffer9* pVB = nullptr;
    HRESULT createHr = device->CreateVertexBuffer(numVerts * sizeof(D3DXVECTOR4), D3DUSAGE_WRITEONLY, 0, D3DPOOL_MANAGED, &pVB, nullptr);
    if (FAILED(createHr) || !pVB) {
        if (s_LoggedTangentFailures.insert(geom).second) {
            WriteLog("[TANGENT_VB_CREATE_FAIL] geom=%p verts=%u hr=0x%08X", geom, numVerts, (unsigned int)createHr);
        }
        return nullptr;
    }
    void* pLocked = nullptr;
    HRESULT lockHr = pVB->Lock(0, 0, &pLocked, 0);
    if (FAILED(lockHr) || !pLocked) {
        if (s_LoggedTangentFailures.insert(geom).second) {
            WriteLog("[TANGENT_VB_LOCK_FAIL] geom=%p verts=%u hr=0x%08X", geom, numVerts, (unsigned int)lockHr);
        }
        pVB->Release();
        return nullptr;
    }
    memcpy(pLocked, outTangents.data(), numVerts * sizeof(D3DXVECTOR4));
    HRESULT unlockHr = pVB->Unlock();
    if (FAILED(unlockHr)) {
        if (s_LoggedTangentFailures.insert(geom).second) {
            WriteLog("[TANGENT_VB_UNLOCK_FAIL] geom=%p verts=%u hr=0x%08X", geom, numVerts, (unsigned int)unlockHr);
        }
        pVB->Release();
        return nullptr;
    }

    std::vector<D3DVERTEXELEMENT9> elems(32);
    UINT numElems = 0;
    baseDecl->GetDeclaration(elems.data(), &numElems);

    std::vector<D3DVERTEXELEMENT9> newElems;
    for (UINT i = 0; i < numElems; i++) {
        if (elems[i].Stream == 0xFF) break;
        newElems.push_back(elems[i]);
    }
    D3DVERTEXELEMENT9 tanElem = { 1, 0, D3DDECLTYPE_FLOAT4, D3DDECLMETHOD_DEFAULT, D3DDECLUSAGE_TANGENT, 0 };
    D3DVERTEXELEMENT9 endElem = D3DDECL_END();
    newElems.push_back(tanElem);
    newElems.push_back(endElem);

    IDirect3DVertexDeclaration9* pNewDecl = nullptr;
    HRESULT declHr = device->CreateVertexDeclaration(newElems.data(), &pNewDecl);
    if (FAILED(declHr) || !pNewDecl) {
        if (s_LoggedTangentFailures.insert(geom).second) {
            WriteLog("[TANGENT_DECL_CREATE_FAIL] geom=%p verts=%u hr=0x%08X declElements=%u", geom, numVerts, (unsigned int)declHr, (unsigned int)newElems.size());
        }
        pVB->Release();
        return nullptr;
    }

    GeometryTangentData data = { pVB, pNewDecl, numVerts };
    g_TangentCache[geom] = data;
    WriteLog("[TANGENT_CREATED] geom=%p verts=%u tris=%u vb=%p decl=%p", geom, numVerts, numTris, pVB, pNewDecl);
    return &g_TangentCache[geom];
}