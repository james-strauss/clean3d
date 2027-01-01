/*
 * clwrite.c - binary serialization (reconstructed)
 *
 * Proven from disassembly + hexdump probes of the 2007 libCL: the file
 * format is a RAW DUMP of each struct's memory (pointer fields included
 * verbatim!) followed by the owned arrays/blobs.  Read-side mallocs
 * replace the pointer garbage on input.
 *
 * Return convention everywhere: int, 1 = success, 0 = failure; each
 * stage checks `bytes_written >= bytes_required` (which passes vacuously
 * for zero-size stages) and aborts the chain with 0.
 *
 * Format table (bytes, little-endian x86):
 *   scalar types   : sizeof(struct) raw
 *   light          : 104 raw            material : 76 raw
 *   primitiveset   : 12 raw + num_indices * 4
 *   image          : 20 raw + data (ImageDataSize bytes)
 *   texture        : 40 raw + data      (image's data appended directly)
 *   mesh           : 56 raw + [colour 16] + vertices 12n + colours 16n
 *                    + normals 12n + texcoords 8n + edgeflags n
 *                    + per-primitiveset blobs   (arrays only when the
 *                    pointer is non-NULL)
 *   model          : 12 raw + per-mesh blobs
 *   context        : 32 raw + materials + textures + lights + models
 *                    (each array's items only when the array pointer is
 *                    non-NULL)
 */
#include <stdio.h>
#include <stdlib.h>
#include <GL/gl.h>
#include <cl.h>

/* helper: fwrite one blob and check bytes_written >= bytes_wanted */
static int write_blob_ok(const void* obj, size_t size, FILE* fp)
{
    size_t count = fwrite(obj, size, 1, fp);
    return (unsigned long)count * (unsigned long)size >= (unsigned long)size;
}

/* ------------------------------------------------------------------ */
/* scalar types                                                        */
/* ------------------------------------------------------------------ */

#define CL_WRITE_SCALAR(type, fname)                                    \
    int fname(const type* obj, FILE* fp)                                \
    {                                                                   \
        if (obj == NULL) return 0;                                      \
        return (unsigned int)fwrite(obj, sizeof(type), 1, fp)           \
               * (unsigned int)sizeof(type) > (unsigned int)sizeof(type) - 1; \
    }

CL_WRITE_SCALAR(CLcolour,   clWriteColour)
CL_WRITE_SCALAR(CLvertex,   clWriteVertex)
CL_WRITE_SCALAR(CLnormal,   clWriteNormal)
CL_WRITE_SCALAR(CLtexcoord, clWriteTexCoord)
CL_WRITE_SCALAR(CLedgeflag, clWriteEdgeFlag)
CL_WRITE_SCALAR(CLmatrix,   clWriteMatrix)

/* ------------------------------------------------------------------ */

int clWriteLight(const CLlight* light, FILE* fp)
{
    if (light == NULL) return 0;
    return (unsigned int)fwrite(light, sizeof(CLlight), 1, fp)
           * (unsigned int)sizeof(CLlight) > (unsigned int)sizeof(CLlight) - 1;
}

int clWriteMaterial(const CLmaterial* material, FILE* fp)
{
    if (material == NULL) return 0;
    return (unsigned int)fwrite(material, sizeof(CLmaterial), 1, fp)
           * (unsigned int)sizeof(CLmaterial) > (unsigned int)sizeof(CLmaterial) - 1;
}

int clWritePrimitiveSet(const CLprimitiveSet* ps, FILE* fp)
{
    size_t count;

    if (ps == NULL) return 0;
    /* original does not check the header write for this one */
    fwrite(ps, sizeof(CLprimitiveSet), 1, fp);
    count = fwrite(ps->indices, sizeof(GLuint), ps->num_indices, fp);
    return (unsigned long)count * 4 >= (unsigned long)ps->num_indices * 4;
}

int clWriteImage(const CLimage* image, FILE* fp)
{
    size_t size, count;

    if (image == NULL) return 0;
    if (!write_blob_ok(image, sizeof(CLimage), fp)) return 0;
    size = clImageDataSize(image);
    count = fwrite(image->data, size, 1, fp);
    return count * size >= size;
}

int clWriteTexture(const CLtexture* texture, FILE* fp)
{
    size_t size, count;

    if (texture == NULL) return 0;
    if (!write_blob_ok(texture, sizeof(CLtexture), fp)) return 0;
    size = clImageDataSize(&texture->image);
    count = fwrite(texture->image.data, size, 1, fp);
    return count * size >= size;
}

int clWriteMesh(const CLmesh* mesh, FILE* fp)
{
    unsigned int i;
    size_t count;

    if (mesh == NULL) return 0;
    if (!write_blob_ok(mesh, sizeof(CLmesh), fp)) return 0;

    if (mesh->colour != NULL)
    {
        if (!clWriteColour(mesh->colour, fp)) return 0;
    }

    /* vertices are written unconditionally (faithful: even a NULL
     * vertices pointer is passed to fwrite when num_vertices != 0) */
    count = fwrite(mesh->vertices, sizeof(CLvertex), mesh->num_vertices, fp);
    if (count * sizeof(CLvertex) < (size_t)mesh->num_vertices * sizeof(CLvertex))
    {
        return 0;
    }

    if (mesh->colours != NULL)
    {
        count = fwrite(mesh->colours, sizeof(CLcolour), mesh->num_vertices, fp);
        if (count * sizeof(CLcolour) < (size_t)mesh->num_vertices * sizeof(CLcolour))
        {
            return 0;
        }
    }
    if (mesh->normals != NULL)
    {
        count = fwrite(mesh->normals, sizeof(CLnormal), mesh->num_vertices, fp);
        if (count * sizeof(CLnormal) < (size_t)mesh->num_vertices * sizeof(CLnormal))
        {
            return 0;
        }
    }
    if (mesh->texcoords != NULL)
    {
        count = fwrite(mesh->texcoords, sizeof(CLtexcoord), mesh->num_vertices, fp);
        if (count * sizeof(CLtexcoord) < (size_t)mesh->num_vertices * sizeof(CLtexcoord))
        {
            return 0;
        }
    }
    if (mesh->edgeflags != NULL)
    {
        count = fwrite(mesh->edgeflags, sizeof(CLedgeflag), mesh->num_vertices, fp);
        if (count < mesh->num_vertices) return 0;
    }

    for (i = 0; i < mesh->num_primitivesets; i++)
    {
        if (!clWritePrimitiveSet(mesh->primitivesets[i], fp)) return 0;
    }
    return 1;
}

int clWriteModel(const CLmodel* model, FILE* fp)
{
    unsigned int i;

    if (model == NULL) return 0;
    if (!write_blob_ok(model, sizeof(CLmodel), fp)) return 0;
    for (i = 0; i < model->num_meshes; i++)
    {
        if (!clWriteMesh(model->meshes[i], fp)) return 0;
    }
    return 1;
}

int clWriteContext(const CLcontext* context, FILE* fp)
{
    unsigned int i;

    if (context == NULL) return 0;
    if (!write_blob_ok(context, sizeof(CLcontext), fp))
    {
        /* faithful quirk: on header-write failure the original SKIPS
         * all item stages and still returns success */
        return 1;
    }

    /* faithful quirk: the materials stage is a DO-WHILE in the original
     * - materials[0] is written even when num_materials == 0 (NULL
     * materials pointer then faults; reproduced exactly) */
    i = 0;
    for (;;)
    {
        if (!clWriteMaterial(context->materials[i], fp)) return 0;
        i++;
        if (i >= context->num_materials) break;
    }

    if (context->num_textures != 0)
    {
        for (i = 0; i < context->num_textures; i++)
        {
            if (!clWriteTexture(context->textures[i], fp)) return 0;
        }
    }
    if (context->num_lights != 0)
    {
        for (i = 0; i < context->num_lights; i++)
        {
            if (!clWriteLight(context->lights[i], fp)) return 0;
        }
    }
    if (context->num_models != 0)
    {
        for (i = 0; i < context->num_models; i++)
        {
            if (!clWriteModel(context->models[i], fp)) return 0;
        }
    }
    return 1;
}
