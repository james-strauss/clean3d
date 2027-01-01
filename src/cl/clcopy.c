/*
 * clcopy.c - copy operations (reconstructed)
 *
 * Proven semantics for the WHOLE clCopy* family:
 *  - if dst == NULL or src == NULL: NO field writes, return NULL
 *    (yes, NULL - not dst; proven from every copy function epilogue);
 *  - scalar/value types: field-wise copy, return dst;
 *  - compound types: clClear*(dst) first, then deep copy (see
 *    docs/FINDINGS.md phase 2/3 notes), return dst - with these
 *    documented original quirks reproduced faithfully:
 *      clCopyMesh        : arrays sized from counts (NULL when count 0
 *                          even if src array non-NULL); copy guarded on
 *                          src array; ps items deep-copied via
 *                          clNewPrimitiveSet+clCopyPrimitiveSet;
 *                          display_list reset to 0;
 *      clCopyModel       : meshes deep-copied via clNewMesh+clCopyMesh;
 *      clCopyTexture     : whole-struct word copy THEN clCopyImage on
 *                          the embedded image (the original's shared
 *                          data pointer is freed by the inner
 *                          clClearImage and then copied from the freed
 *                          source - faithful reproduction of the 2007
 *                          use-after-free; texture_object reset to 0);
 *      clCopyLight       : 104-byte copy, display_list reset to 0;
 *      clCopyMaterial    : 76-byte copy, display_list reset to 0;
 *      clCopyContext     : does NOT copy into dst at all - clears dst,
 *                          ALLOCATES A NEW CONTEXT, deep-copies src into
 *                          it and returns that (dst is only cleared);
 *      clCopyImage       : data = malloc(size), then byte-copy iff
 *                          src->data != NULL; size 0 -> data NULL.
 */
#include <stdlib.h>
#include <string.h>
#include <GL/gl.h>
#include <cl.h>

/* expanded manually for clarity (macro token pasting of CamelCase names) */

CLcolour* clCopyColour(CLcolour* dst, const CLcolour* src)
{
    if (dst == NULL || src == NULL) return NULL;
    *dst = *src;
    return dst;
}

CLvertex* clCopyVertex(CLvertex* dst, const CLvertex* src)
{
    if (dst == NULL || src == NULL) return NULL;
    *dst = *src;
    return dst;
}

CLnormal* clCopyNormal(CLnormal* dst, const CLnormal* src)
{
    if (dst == NULL || src == NULL) return NULL;
    *dst = *src;
    return dst;
}

CLtexcoord* clCopyTexCoord(CLtexcoord* dst, const CLtexcoord* src)
{
    if (dst == NULL || src == NULL) return NULL;
    *dst = *src;
    return dst;
}

CLedgeflag* clCopyEdgeFlag(CLedgeflag* dst, const CLedgeflag* src)
{
    if (dst == NULL || src == NULL) return NULL;
    *dst = *src;
    return dst;
}

CLmatrix* clCopyMatrix(CLmatrix* dst, const CLmatrix* src)
{
    if (dst == NULL || src == NULL) return NULL;
    *dst = *src;
    return dst;
}

/* ------------------------------------------------------------------ */

CLimage* clCopyImage(CLimage* dst, const CLimage* src)
{
    unsigned int size;

    if (dst == NULL || src == NULL) return NULL;

    clClearImage(dst);
    *dst = *src;

    size = clImageDataSize(dst);
    if (size == 0)
    {
        dst->data = NULL;
        return dst;
    }
    dst->data = malloc(size);
    if (dst->data != NULL && src->data != NULL)
    {
        memcpy(dst->data, src->data, size);
    }
    return dst;
}

CLtexture* clCopyTexture(CLtexture* dst, const CLtexture* src)
{
    if (dst == NULL || src == NULL) return NULL;

    clClearTexture(dst);
    *dst = *src;
    /* faithful: the original then runs clCopyImage over the embedded
     * image while dst->data still aliases src->data - the inner
     * clClearImage frees the shared buffer and the fresh copy reads
     * from the freed pointer (2007-era use-after-free). */
    clCopyImage(&dst->image, &src->image);
    dst->texture_object = 0;
    return dst;
}

CLlight* clCopyLight(CLlight* dst, const CLlight* src)
{
    if (dst == NULL || src == NULL) return NULL;
    clClearLight(dst);
    *dst = *src;
    dst->display_list = 0;
    return dst;
}

CLmaterial* clCopyMaterial(CLmaterial* dst, const CLmaterial* src)
{
    if (dst == NULL || src == NULL) return NULL;
    clClearMaterial(dst);
    *dst = *src;
    dst->display_list = 0;
    return dst;
}

CLprimitiveSet* clCopyPrimitiveSet(CLprimitiveSet* dst, const CLprimitiveSet* src)
{
    if (dst == NULL || src == NULL) return NULL;

    clClearPrimitiveSet(dst);
    dst->mode = src->mode;
    dst->num_indices = src->num_indices;

    if (src->num_indices != 0)
    {
        dst->indices = (GLuint*) malloc(src->num_indices * sizeof(GLuint));
        if (dst->indices == NULL) return dst;
        if (src->indices != NULL)
        {
            memcpy(dst->indices, src->indices,
                   src->num_indices * sizeof(GLuint));
        }
    }
    else
    {
        dst->indices = NULL;
    }
    return dst;
}

/* helper: mirrors the original clCopyMesh array handling exactly:
 * count 0 -> NULL; malloc fail -> NULL; source NULL -> the freshly
 * allocated buffer is LEAKED and the destination is set to NULL. */
#define CL_COPY_ARRAY(dest, source, count, type) \
    do { \
        void* p_ = NULL; \
        if ((count) != 0) \
        { \
            p_ = malloc((count) * sizeof(type)); \
            if (p_ != NULL && (source) == NULL) \
            { \
                p_ = NULL;   /* leaked, faithful */ \
            } \
        } \
        (dest) = p_; \
        if (p_ != NULL) \
        { \
            memcpy((dest), (source), (count) * sizeof(type)); \
        } \
    } while (0)

CLmesh* clCopyMesh(CLmesh* dst, const CLmesh* src)
{
    unsigned int i;

    if (dst == NULL || src == NULL) return NULL;

    clClearMesh(dst);
    *dst = *src;   /* whole-struct word copy (14 dwords) */

    if (src->colour != NULL)
    {
        dst->colour = clCopyColour(clNewColour(), src->colour);
    }

    CL_COPY_ARRAY(dst->vertices, src->vertices, dst->num_vertices, CLvertex);
    CL_COPY_ARRAY(dst->colours, src->colours, dst->num_vertices, CLcolour);
    CL_COPY_ARRAY(dst->normals, src->normals, dst->num_vertices, CLnormal);
    CL_COPY_ARRAY(dst->texcoords, src->texcoords, dst->num_vertices, CLtexcoord);

    /* faithful reproduction of an ACTUAL BUG in the 2007 original: the
     * edgeflags buffer is malloc(n * sizeof(CLedgeflag)) but copied with
     * memcpy(dst, src, num_vertices * sizeof(CLcolour)) - a 16x heap
     * overflow which corrupts malloc state whenever a mesh with
     * non-NULL edgeflags is copied (proven: original asserts inside
     * malloc with "old_top" corruption; see docs/FINDINGS.md). */
    do {
        unsigned char* p_ = NULL;
        if (dst->num_vertices != 0)
        {
            p_ = (unsigned char*) malloc(dst->num_vertices * sizeof(CLedgeflag));
            if (p_ != NULL && src->edgeflags == NULL)
            {
                p_ = NULL;   /* leaked, faithful */
            }
        }
        dst->edgeflags = p_;
        if (p_ != NULL)
        {
            memcpy(p_, src->edgeflags,
                   dst->num_vertices * sizeof(CLcolour));   /* BUG (original) */
        }
    } while (0);

    if (dst->num_primitivesets != 0)
    {
        dst->primitivesets = (CLprimitiveSet**)
            malloc(dst->num_primitivesets * sizeof(CLprimitiveSet*));
        if (dst->primitivesets != NULL)
        {
            for (i = 0; i < dst->num_primitivesets; i++)
            {
                dst->primitivesets[i] =
                    clCopyPrimitiveSet(clNewPrimitiveSet(), src->primitivesets[i]);
            }
        }
    }
    else
    {
        dst->primitivesets = NULL;
    }

    dst->display_list = 0;
    return dst;
}

CLmodel* clCopyModel(CLmodel* dst, const CLmodel* src)
{
    unsigned int i;

    if (dst == NULL || src == NULL) return NULL;

    clClearModel(dst);
    dst->context = src->context;
    dst->num_meshes = src->num_meshes;

    if (dst->num_meshes != 0)
    {
        dst->meshes = (CLmesh**) malloc(dst->num_meshes * sizeof(CLmesh*));
        if (dst->meshes == NULL) return dst;
        for (i = 0; i < dst->num_meshes; i++)
        {
            dst->meshes[i] = clCopyMesh(clNewMesh(), src->meshes[i]);
        }
    }
    else
    {
        dst->meshes = NULL;
    }
    return dst;
}

CLcontext* clCopyContext(CLcontext* dst, const CLcontext* src)
{
    unsigned int i;
    CLcontext* copy;

    if (dst == NULL || src == NULL) return NULL;

    /* faithful original behaviour: dst is ONLY cleared; the copy lives
     * in a freshly allocated context which is what gets returned. */
    clClearContext(dst);
    copy = clNewContext();

    copy->num_materials = src->num_materials;
    if (src->num_materials != 0)
    {
        copy->materials = (CLmaterial**)
            malloc(src->num_materials * sizeof(CLmaterial*));
        for (i = 0; i < src->num_materials; i++)
        {
            copy->materials[i] = clCopyMaterial(clNewMaterial(), src->materials[i]);
        }
    }
    else
    {
        copy->materials = NULL;
    }

    copy->num_textures = src->num_textures;
    if (src->num_textures != 0)
    {
        copy->textures = (CLtexture**)
            malloc(src->num_textures * sizeof(CLtexture*));
        for (i = 0; i < src->num_textures; i++)
        {
            copy->textures[i] = clCopyTexture(clNewTexture(), src->textures[i]);
        }
    }
    else
    {
        copy->textures = NULL;
    }

    copy->num_lights = src->num_lights;
    if (src->num_lights != 0)
    {
        copy->lights = (CLlight**)
            malloc(src->num_lights * sizeof(CLlight*));
        for (i = 0; i < src->num_lights; i++)
        {
            copy->lights[i] = clCopyLight(clNewLight(), src->lights[i]);
        }
    }
    else
    {
        copy->lights = NULL;
    }

    copy->num_models = src->num_models;
    if (src->num_models != 0)
    {
        copy->models = (CLmodel**)
            malloc(src->num_models * sizeof(CLmodel*));
        for (i = 0; i < src->num_models; i++)
        {
            copy->models[i] = clCopyModel(clNewModel(), src->models[i]);
        }
    }
    else
    {
        copy->models = NULL;
    }

    return copy;
}
