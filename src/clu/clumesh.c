/*
 * clumesh.c - CLU mesh utilities (reconstructed).
 */
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "cl.h"
#include "clu.h"

int cluMeshAddVertex(CLmesh* mesh, const CLvertex* v, const CLcolour* c,
                     const CLnormal* n, const CLtexcoord* t,
                     const CLedgeflag* e)
{
    unsigned int old;
    CLvertex* nv;

    if (mesh == NULL || v == NULL) return 0;

    old = mesh->num_vertices;
    mesh->num_vertices = old + 1;

    nv = (CLvertex*)realloc(mesh->vertices,
                            (size_t)(old + 1) * sizeof(CLvertex));
    mesh->vertices = nv;
    clCopyVertex(&nv[old], v);

    if (old != 1)
    {
        if (mesh->colours != NULL)
        {
            CLcolour* p = (CLcolour*)realloc(mesh->colours,
                                  (size_t)(old + 1) * sizeof(CLcolour));
            mesh->colours = p;
            if (c != NULL) clCopyColour(&p[old], c);
        }
        if (mesh->normals != NULL)
        {
            CLnormal* p = (CLnormal*)realloc(mesh->normals,
                                   (size_t)(old + 1) * sizeof(CLnormal));
            mesh->normals = p;
            if (n != NULL) clCopyNormal(&p[old], n);
        }
        if (mesh->texcoords != NULL)
        {
            CLtexcoord* p = (CLtexcoord*)realloc(mesh->texcoords,
                                      (size_t)(old + 1) * sizeof(CLtexcoord));
            mesh->texcoords = p;
            if (t != NULL) clCopyTexCoord(&p[old], t);
        }
        if (mesh->edgeflags != NULL)
        {
            CLedgeflag* p = (CLedgeflag*)realloc(mesh->edgeflags,
                                      (size_t)(old + 1) * sizeof(CLedgeflag));
            mesh->edgeflags = p;
            if (e != NULL) p[old] = *e;
        }
    }

    return (int)old;
}

int cluMeshRemoveVertex(CLmesh* mesh, int index)
{
    unsigned int i;

    if (mesh == NULL) return 0;

    for (i = (unsigned int)index; i + 1 < mesh->num_vertices; i++)
    {
        if (mesh->vertices != NULL)
            mesh->vertices[i] = mesh->vertices[i + 1];
        if (mesh->colours != NULL)
            mesh->colours[i] = mesh->colours[i + 1];
        if (mesh->normals != NULL)
            mesh->normals[i] = mesh->normals[i + 1];
        if (mesh->texcoords != NULL)
            mesh->texcoords[i] = mesh->texcoords[i + 1];
        if (mesh->edgeflags != NULL)
            mesh->edgeflags[i] = mesh->edgeflags[i + 1];
    }

    mesh->num_vertices--;

    return 0;
}

/* scale vertices by (sx, sy, sz) - the original "resize" */
CLmesh* cluMeshResize(CLmesh* mesh, float sx, float sy, float sz)
{
    CLvertex* v;
    unsigned int i;

    if (mesh == NULL) return NULL;

    for (i = 0, v = mesh->vertices; i < mesh->num_vertices; i++, v++)
    {
        v->x *= sx;
        v->y *= sy;
        v->z *= sz;
    }

    return mesh;
}

/* original cluMeshScale(mesh, float s) forwards its single scale factor
 * three times: cluMeshResize(mesh, s, s, s) - uniform scale.  (i386 code
 * pushes the same argument word thrice; flds reads them back as floats.) */
CLmesh* cluMeshScale(CLmesh* mesh, float s)
{
    if (mesh == NULL) return NULL;
    return cluMeshResize(mesh, s, s, s);
}

static void extents(const CLvertex* v, unsigned int n,
                    float* hix, float* lox, float* hiy, float* loy,
                    float* hiz, float* loz)
{
    unsigned int i;
    *hix = -3.40282347e+38f; *lox = 3.40282347e+38f;
    *hiy = -3.40282347e+38f; *loy = 3.40282347e+38f;
    *hiz = -3.40282347e+38f; *loz = 3.40282347e+38f;
    for (i = 0; i < n; i++)
    {
        if (v[i].x > *hix) *hix = v[i].x;
        if (v[i].x < *lox) *lox = v[i].x;
        if (v[i].y > *hiy) *hiy = v[i].y;
        if (v[i].y < *loy) *loy = v[i].y;
        if (v[i].z > *hiz) *hiz = v[i].z;
        if (v[i].z < *loz) *loz = v[i].z;
    }
}

float cluMeshWidth(const CLmesh* mesh)
{
    float hix, lox, hiy, loy, hiz, loz;
    if (mesh == NULL) return 0.0f;
    extents(mesh->vertices, mesh->num_vertices, &hix, &lox, &hiy, &loy, &hiz, &loz);
    return hix - lox;
}

float cluMeshHeight(const CLmesh* mesh)
{
    float hix, lox, hiy, loy, hiz, loz;
    if (mesh == NULL) return 0.0f;
    extents(mesh->vertices, mesh->num_vertices, &hix, &lox, &hiy, &loy, &hiz, &loz);
    return hiy - loy;
}

float cluMeshDepth(const CLmesh* mesh)
{
    float hix, lox, hiy, loy, hiz, loz;
    if (mesh == NULL) return 0.0f;
    extents(mesh->vertices, mesh->num_vertices, &hix, &lox, &hiy, &loy, &hiz, &loz);
    return hiz - loz;
}

CLvertex* cluMeshLocalOrigin(CLvertex* origin, const CLmesh* mesh)
{
    float hix, lox, hiy, loy, hiz, loz;
    if (origin == NULL || mesh == NULL) return NULL;
    extents(mesh->vertices, mesh->num_vertices, &hix, &lox, &hiy, &loy, &hiz, &loz);
    return cluSetVertex(origin,
        0.5f * (hix + lox), 0.5f * (hiy + loy), 0.5f * (hiz + loz));
}

CLmesh* cluMeshSetOrigin(CLmesh* mesh, const CLvertex* origin)
{
    CLvertex local, diff;
    CLvertex* v;
    unsigned int i;

    if (mesh == NULL || origin == NULL) return NULL;

    cluMeshLocalOrigin(&local, mesh);

    diff.x = origin->x - local.x;
    diff.y = origin->y - local.y;
    diff.z = origin->z - local.z;

    for (i = 0, v = mesh->vertices; i < mesh->num_vertices; i++, v++)
        cluVertexAdd(v, &diff);

    return mesh;
}

CLmesh* cluMeshCentre(CLmesh* mesh)
{
    CLvertex zero;
    cluSetVertex(&zero, 0.0f, 0.0f, 0.0f);
    return cluMeshSetOrigin(mesh, &zero);
}

CLmesh* cluMeshScaleUnitCube(CLmesh* mesh)
{
    float w, h, d, s;
    CLvertex* v;
    unsigned int i;

    if (mesh == NULL) return NULL;

    w = cluMeshWidth(mesh);
    h = cluMeshHeight(mesh);
    d = cluMeshDepth(mesh);

    s = w;
    if (h > s) s = h;
    if (d > s) s = d;
    if (s == 0.0f) return mesh;

    s = 1.0f / s;

    for (i = 0, v = mesh->vertices; i < mesh->num_vertices; i++, v++)
    {
        v->x *= s;
        v->y *= s;
        v->z *= s;
    }

    return mesh;
}

/* ------------------------------------------------------------------ */
/* normal generation                                                   */
/* ------------------------------------------------------------------ */

static void add_face_normal(CLmesh* mesh, unsigned int i0, unsigned int i1,
                            unsigned int i2, int normalise_first)
{
    CLnormal n;
    cluSetNormalTriangle(&n, &mesh->vertices[i0], &mesh->vertices[i1],
                         &mesh->vertices[i2]);
    if (normalise_first) cluNormalNormalise(&n);
    cluNormalAdd(&mesh->normals[i0], &n);
    cluNormalAdd(&mesh->normals[i1], &n);
    cluNormalAdd(&mesh->normals[i2], &n);
}

/* accumulate one raw (un-normalised) triangle normal into three slots */
static void accumulate_face(CLmesh* mesh, unsigned int i0, unsigned int i1,
                            unsigned int i2,
                            unsigned int a, unsigned int b, unsigned int c)
{
    CLnormal n;
    cluSetNormalTriangle(&n, &mesh->vertices[i0], &mesh->vertices[i1],
                         &mesh->vertices[i2]);
    cluNormalAdd(&mesh->normals[a], &n);
    cluNormalAdd(&mesh->normals[b], &n);
    cluNormalAdd(&mesh->normals[c], &n);
}

CLmesh* cluMeshGenerateNormals(CLmesh* mesh)
{
    unsigned int p, i, faceflag = 0;

    if (mesh == NULL) return NULL;

    for (p = 0; p < mesh->num_primitivesets; p++)
    {
        unsigned int mode = mesh->primitivesets[p]->mode;
        if (mode - 4 <= 5) faceflag = 1;        /* modes GL_TRIANGLES..GL_POLYGON */
    }

    if (!faceflag)
    {
        mesh->normals = NULL;                   /* faithful: leaks old array */
        return mesh;
    }

    mesh->normals = (CLnormal*)realloc(mesh->normals,
                        (size_t)mesh->num_vertices * sizeof(CLnormal));

    for (i = 0; i < mesh->num_vertices; i++)
    {
        mesh->normals[i].i = 0.0f;
        mesh->normals[i].j = 0.0f;
        mesh->normals[i].k = 0.0f;
    }

    for (p = 0; p < mesh->num_primitivesets; p++)
    {
        CLprimitiveSet* ps = mesh->primitivesets[p];
        unsigned int n = ps->num_indices;
        const GLuint* ix = ps->indices;

        if (n <= 2) continue;             /* faithful: <= 2 or > 5000 skipped */
        if (n > 5000) continue;
        if (!(ps->mode - 4 <= 5)) continue;

        switch (ps->mode)
        {
            case 4: /* GL_TRIANGLES */
                for (i = 0; i + 2 < n; i += 3)
                    accumulate_face(mesh, ix[i], ix[i+1], ix[i+2],
                                    ix[i], ix[i+1], ix[i+2]);
                break;

            case 5: /* GL_TRIANGLE_STRIP - alternate winding each face */
            {
                int flip = 0;
                for (i = 0; i + 2 < n; i++)
                {
                    if (!flip)
                        accumulate_face(mesh, ix[i], ix[i+1], ix[i+2],
                                        ix[i], ix[i+1], ix[i+2]);
                    else
                        accumulate_face(mesh, ix[i], ix[i+2], ix[i+1],
                                        ix[i], ix[i+1], ix[i+2]);
                    flip ^= 1;
                }
                break;
            }

            case 6: /* GL_TRIANGLE_FAN - faithful quirk: steps by TWO */
                for (i = 1; i < n; i += 2)
                    accumulate_face(mesh, ix[0], ix[i], ix[i+1],
                                    ix[0], ix[i], ix[i+1]);
                break;

            case 7: /* GL_QUADS - faithful quirk: only one triangle per quad,
                      * its normal added to all four vertices */
                for (i = 0; i + 3 < n; i += 4)
                {
                    CLnormal qn;
                    cluSetNormalTriangle(&qn, &mesh->vertices[ix[i]],
                                         &mesh->vertices[ix[i+1]],
                                         &mesh->vertices[ix[i+2]]);
                    cluNormalAdd(&mesh->normals[ix[i]], &qn);
                    cluNormalAdd(&mesh->normals[ix[i+1]], &qn);
                    cluNormalAdd(&mesh->normals[ix[i+2]], &qn);
                    cluNormalAdd(&mesh->normals[ix[i+3]], &qn);
                }
                break;

            case 8: /* GL_QUAD_STRIP - faithful quirk: skipped entirely */
                break;

            case 9: /* GL_POLYGON - faithful quirk: a SINGLE triangle from
                      * the FIRST THREE INDICES, its (unnormalised) normal
                      * added to every indexed vertex.  (The original reads
                      * indices[1] where it looks like a count - the b-vertex
                      * is &vertices[indices[1]], not &vertices[num].) */
            {
                CLnormal pn;
                cluSetNormalTriangle(&pn, &mesh->vertices[ix[0]],
                                     &mesh->vertices[ix[1]],
                                     &mesh->vertices[ix[2]]);
                for (i = 0; i < n; i++)
                    cluNormalAdd(&mesh->normals[ix[i]], &pn);
                break;
            }

            default:
                break;
        }
    }

    for (i = 0; i < mesh->num_vertices; i++)
        cluNormalNormalise(&mesh->normals[i]);

    (void)add_face_normal;

    return mesh;
}

/* ------------------------------------------------------------------ */
/* primitive set merging / unused vertex removal                       */
/* ------------------------------------------------------------------ */

CLmesh* cluMeshMergePrimitiveSets(CLmesh* mesh)
{
    unsigned int p, i, out;

    if (mesh == NULL) return NULL;
    if (mesh->num_primitivesets == 0)
    {
        fprintf(stderr, "cluMeshMergePrimitiveSets() - No merging necessary\n");
        return mesh;
    }

    /* check whether any adjacent pair shares a mode */
    {
        int mergeable = 0;
        for (p = 1; p < mesh->num_primitivesets; p++)
            if (mesh->primitivesets[p]->mode ==
                mesh->primitivesets[p-1]->mode) mergeable = 1;
        if (!mergeable)
        {
            fprintf(stderr, "cluMeshMergePrimitiveSets() - No merging necessary\n");
            return mesh;
        }
    }

    out = 0;
    for (p = 0; p < mesh->num_primitivesets; p++)
    {
        CLprimitiveSet* src = mesh->primitivesets[p];
        CLprimitiveSet* prev = (out > 0) ? mesh->primitivesets[out - 1] : NULL;

        if (prev != NULL && prev->mode == src->mode)
        {
            unsigned int j, oldn = prev->num_indices;
            unsigned int* ni = (unsigned int*)realloc(
                prev->indices, (oldn + src->num_indices) * sizeof(unsigned int));
            prev->indices = ni;
            for (j = 0; j < src->num_indices; j++)
                ni[oldn + j] = src->indices[j];
            prev->num_indices = oldn + src->num_indices;
            free(src->indices);
            mesh->primitivesets[p] = NULL;
        }
        else
        {
            if (out != p) mesh->primitivesets[out] = src;
            out++;
        }
    }
    mesh->num_primitivesets = out;

    return mesh;
}

CLmesh* cluMeshRemoveUnusedVertices(CLmesh* mesh)
{
    unsigned char* used;
    unsigned int* map;
    unsigned int p, i, k, n;

    if (mesh == NULL) return NULL;

    n = mesh->num_vertices;
    if (n == 0) return mesh;

    used = (unsigned char*)calloc(n, 1);
    if (used == NULL) return mesh;

    for (p = 0; p < mesh->num_primitivesets; p++)
    {
        CLprimitiveSet* ps = mesh->primitivesets[p];
        for (i = 0; i < ps->num_indices; i++)
        {
            unsigned int vi = ps->indices[i];
            if (vi < n) used[vi] = 1;
        }
    }

    map = (unsigned int*)malloc(n * sizeof(unsigned int));

    k = 0;
    for (i = 0; i < n; i++)
    {
        if (used[i])
        {
            map[i] = k;
            if (k != i)
            {
                if (mesh->vertices != NULL) mesh->vertices[k] = mesh->vertices[i];
                if (mesh->colours  != NULL) mesh->colours[k]  = mesh->colours[i];
                if (mesh->normals  != NULL) mesh->normals[k]  = mesh->normals[i];
                if (mesh->texcoords != NULL) mesh->texcoords[k] = mesh->texcoords[i];
                if (mesh->edgeflags != NULL) mesh->edgeflags[k] = mesh->edgeflags[i];
            }
            k++;
        }
    }

    for (p = 0; p < mesh->num_primitivesets; p++)
    {
        CLprimitiveSet* ps = mesh->primitivesets[p];
        for (i = 0; i < ps->num_indices; i++)
        {
            unsigned int vi = ps->indices[i];
            if (vi < n) ps->indices[i] = map[vi];
        }
    }

    free(map);
    free(used);

    printf("%u vertices removed from mesh\n", n - k);

    mesh->num_vertices = k;

    return mesh;
}
