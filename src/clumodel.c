/*
 * clumodel.c - CLU model utilities (reconstructed).
 */
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "cl.h"
#include "clu.h"

/* gather extents across all meshes of a model */
static void model_extents(const CLmodel* model,
                          float* hix, float* lox, float* hiy, float* loy,
                          float* hiz, float* loz)
{
    unsigned int m, i;
    int first = 1;

    *hix = 3.40282347e+38f;  *lox = -3.40282347e+38f;
    *hiy = 3.40282347e+38f;  *loy = -3.40282347e+38f;
    *hiz = 3.40282347e+38f;  *loz = -3.40282347e+38f;

    for (m = 0; m < model->num_meshes; m++)
    {
        const CLmesh* mesh = model->meshes[m];
        if (mesh == NULL) continue;
        for (i = 0; i < mesh->num_vertices; i++)
        {
            const CLvertex* p = &mesh->vertices[i];
            if (first)
            {
                *hix = *lox = p->x;
                *hiy = *loy = p->y;
                *hiz = *loz = p->z;
                first = 0;
            }
            else
            {
                if (p->x > *hix) *hix = p->x;
                if (p->x < *lox) *lox = p->x;
                if (p->y > *hiy) *hiy = p->y;
                if (p->y < *loy) *loy = p->y;
                if (p->z > *hiz) *hiz = p->z;
                if (p->z < *loz) *loz = p->z;
            }
        }
    }

    if (first)
    {
        /* no vertices: model extent initialisation differs from mesh -
         * the original ends with (+FLT_MAX) - (-FLT_MAX) */
        *hix = -3.40282347e+38f; *lox = 3.40282347e+38f;
        *hiy = -3.40282347e+38f; *loy = 3.40282347e+38f;
        *hiz = -3.40282347e+38f; *loz = 3.40282347e+38f;
    }
}

float cluModelWidth(const CLmodel* model)
{
    float hix, lox, hiy, loy, hiz, loz;
    if (model == NULL) return 0.0f;
    model_extents(model, &hix, &lox, &hiy, &loy, &hiz, &loz);
    return hix - lox;   /* verified against live oracle (models section) */
}

float cluModelHeight(const CLmodel* model)
{
    float hix, lox, hiy, loy, hiz, loz;
    if (model == NULL) return 0.0f;
    model_extents(model, &hix, &lox, &hiy, &loy, &hiz, &loz);
    return hiy - loy;
}

float cluModelDepth(const CLmodel* model)
{
    float hix, lox, hiy, loy, hiz, loz;
    if (model == NULL) return 0.0f;
    model_extents(model, &hix, &lox, &hiy, &loy, &hiz, &loz);
    return hiz - loz;
}

CLvertex* cluModelLocalOrigin(CLvertex* origin, const CLmodel* model)
{
    float hix, lox, hiy, loy, hiz, loz;
    if (origin == NULL || model == NULL) return NULL;
    model_extents(model, &hix, &lox, &hiy, &loy, &hiz, &loz);
    return cluSetVertex(origin,
        0.5f * (hix + lox), 0.5f * (hiy + loy), 0.5f * (hiz + loz));
}

CLmodel* cluModelSetOrigin(CLmodel* model, const CLvertex* origin)
{
    CLvertex local, diff;
    unsigned int m, i;

    if (model == NULL || origin == NULL) return NULL;

    cluModelLocalOrigin(&local, model);

    diff.x = origin->x - local.x;
    diff.y = origin->y - local.y;
    diff.z = origin->z - local.z;

    for (m = 0; m < model->num_meshes; m++)
    {
        CLmesh* mesh = model->meshes[m];
        if (mesh == NULL) continue;
        for (i = 0; i < mesh->num_vertices; i++)
            cluVertexAdd(&mesh->vertices[i], &diff);
    }

    return model;
}

CLmodel* cluModelCentre(CLmodel* model)
{
    CLvertex zero;
    cluSetVertex(&zero, 0.0f, 0.0f, 0.0f);
    return cluModelSetOrigin(model, &zero);
}

CLmodel* cluModelResize(CLmodel* model, float sx, float sy, float sz)
{
    unsigned int m;
    if (model == NULL) return NULL;
    for (m = 0; m < model->num_meshes; m++)
        if (model->meshes[m] != NULL)
            cluMeshResize(model->meshes[m], sx, sy, sz);
    return model;
}

CLmodel* cluModelScale(CLmodel* model, const CLvertex* s)
{
    unsigned int m;
    if (model == NULL) return NULL;
    for (m = 0; m < model->num_meshes; m++)
        if (model->meshes[m] != NULL)
            cluMeshScale(model->meshes[m], s);
    return model;
}

CLmodel* cluModelScaleUnitCube(CLmodel* model)
{
    float w, h, d, s;
    unsigned int m, i;

    if (model == NULL) return NULL;

    w = cluModelWidth(model);
    h = cluModelHeight(model);
    d = cluModelDepth(model);

    s = w;
    if (h > s) s = h;
    if (d > s) s = d;
    if (s == 0.0f) return model;

    s = 1.0f / s;

    for (m = 0; m < model->num_meshes; m++)
    {
        CLmesh* mesh = model->meshes[m];
        if (mesh == NULL) continue;
        for (i = 0; i < mesh->num_vertices; i++)
        {
            mesh->vertices[i].x *= s;
            mesh->vertices[i].y *= s;
            mesh->vertices[i].z *= s;
        }
    }

    return model;
}

CLmodel* cluModelGenerateNormals(CLmodel* model)
{
    unsigned int m;
    if (model == NULL) return NULL;
    for (m = 0; m < model->num_meshes; m++)
        if (model->meshes[m] != NULL)
            model->meshes[m] = cluMeshGenerateNormals(model->meshes[m]);
    return model;
}

CLmodel* cluModelRemoveUnusedVertices(CLmodel* model)
{
    unsigned int m;
    if (model == NULL) return NULL;
    for (m = 0; m < model->num_meshes; m++)
        if (model->meshes[m] != NULL)
            model->meshes[m] = cluMeshRemoveUnusedVertices(model->meshes[m]);
    return model;
}

/* Merge all meshes of a model into a single mesh.  Meshes without any
 * array data contribute vertices and primitive sets only.  Prints the
 * original "no merging" notice for degenerate models. */
CLmodel* cluModelMergeMeshes(CLmodel* model)
{
    CLmesh* merged;
    unsigned int m, i, total_v = 0, total_ps = 0;
    int has_c = 0, has_n = 0, has_t = 0, has_e = 0;
    unsigned int vc = 0, pc = 0;

    if (model == NULL) return NULL;

    if (model->num_meshes <= 1)
    {
        fprintf(stderr, "%s() - No merging necessary\n", "cluModelMergeMeshes");
        return model;
    }

    for (m = 0; m < model->num_meshes; m++)
    {
        CLmesh* mesh = model->meshes[m];
        total_v += mesh->num_vertices;
        total_ps += mesh->num_primitivesets;
        if (mesh->colours   != NULL) has_c = 1;
        if (mesh->normals   != NULL) has_n = 1;
        if (mesh->texcoords != NULL) has_t = 1;
        if (mesh->edgeflags != NULL) has_e = 1;
    }

    merged = clNewMesh();
    clDefaultMesh(merged);

    merged->num_vertices = total_v;
    merged->vertices  = (CLvertex*)malloc((size_t)total_v * sizeof(CLvertex));
    if (has_c) merged->colours   = (CLcolour*)malloc((size_t)total_v * sizeof(CLcolour));
    if (has_n) merged->normals   = (CLnormal*)malloc((size_t)total_v * sizeof(CLnormal));
    if (has_t) merged->texcoords = (CLtexcoord*)malloc((size_t)total_v * sizeof(CLtexcoord));
    if (has_e) merged->edgeflags = (CLedgeflag*)malloc((size_t)total_v * sizeof(CLedgeflag));

    merged->num_primitivesets  = total_ps;
    merged->primitivesets = (CLprimitiveSet**)malloc(
        (size_t)(total_ps + 1) * sizeof(CLprimitiveSet*));

    for (m = 0; m < model->num_meshes; m++)
    {
        CLmesh* mesh = model->meshes[m];
        for (i = 0; i < mesh->num_vertices; i++, vc++)
        {
            merged->vertices[vc] = mesh->vertices[i];
            if (has_c) merged->colours[vc]   = (mesh->colours   != NULL) ? mesh->colours[i]   : *(CLcolour*)calloc(1, sizeof(CLcolour));
            if (has_n) merged->normals[vc]   = (mesh->normals   != NULL) ? mesh->normals[i]   : *(CLnormal*)calloc(1, sizeof(CLnormal));
            if (has_t) merged->texcoords[vc] = (mesh->texcoords != NULL) ? mesh->texcoords[i] : *(CLtexcoord*)calloc(1, sizeof(CLtexcoord));
            if (has_e) merged->edgeflags[vc] = (mesh->edgeflags != NULL) ? mesh->edgeflags[i] : 0;
        }
        for (i = 0; i < mesh->num_primitivesets; i++, pc++)
            merged->primitivesets[pc] = mesh->primitivesets[i];
    }
    merged->primitivesets[pc] = NULL;

    /* detach primitive sets from the old meshes before deletion so the
     * merged mesh keeps them alive */
    for (m = 0; m < model->num_meshes; m++)
        model->meshes[m]->num_primitivesets = 0;

    for (m = 0; m < model->num_meshes; m++)
        clDeleteMesh(model->meshes[m]);

    free(model->meshes);
    model->meshes = (CLmesh**)malloc(sizeof(CLmesh*));
    model->meshes[0] = merged;
    model->num_meshes = 1;

    return model;
}
