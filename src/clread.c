/*
 * clread.c - binary deserialization (reconstructed)
 *
 * Counterpart of clwrite.c; format is the raw struct dump followed by
 * owned arrays. The pointer fields read from the file are replaced:
 * arrays are (re)allocated from the counts, and non-NULL pointer fields
 * in the blob trigger fresh allocation + item read.
 *
 * Faithful details proven from disassembly:
 *  - every function returns int (1 = ok, 0 = failed header read or
 *    failed item);
 *  - a failed short read leaves a partially populated object;
 *  - clReadMesh forces mesh->context = 0 and mesh->display_list = 0;
 *  - clReadModel forces model->context = 0;
 *  - clReadTexture forces texture_object = 0;
 *  - clReadMesh frees nothing and stores NULL for arrays whose count
 *    is zero; mesh attribute arrays are only filled when the blob
 *    pointer field was non-NULL;
 *  - clReadContext stores NULL for arrays whose read count is zero;
 *  - clReadLight/clReadMaterial reset display_list = 0 after a
 *    successful blob read;
 *  - clReadColour result is ignored by clReadMesh (faithful).
 */
#include <stdio.h>
#include <stdlib.h>
#include <GL/gl.h>
#include <cl.h>

/* blob reads use the scalar pattern: bytes_read > size-1 */

#define CL_READ_SCALAR(type, fname)                                     \
    int fname(type* obj, FILE* fp)                                      \
    {                                                                   \
        if (obj == NULL) return 0;                                      \
        return (unsigned int)fread(obj, sizeof(type), 1, fp)            \
               * (unsigned int)sizeof(type) > (unsigned int)sizeof(type) - 1; \
    }

CL_READ_SCALAR(CLcolour,   clReadColour)
CL_READ_SCALAR(CLvertex,   clReadVertex)
CL_READ_SCALAR(CLnormal,   clReadNormal)
CL_READ_SCALAR(CLtexcoord, clReadTexCoord)
CL_READ_SCALAR(CLedgeflag, clReadEdgeFlag)
CL_READ_SCALAR(CLmatrix,   clReadMatrix)

/* ------------------------------------------------------------------ */

int clReadLight(CLlight* light, FILE* fp)
{
    if (light == NULL) return 0;
    if ((unsigned int)fread(light, sizeof(CLlight), 1, fp)
        * (unsigned int)sizeof(CLlight) <= (unsigned int)sizeof(CLlight) - 1)
    {
        return 0;
    }
    light->display_list = 0;   /* faithful: the original resets it post-read */
    return 1;
}

int clReadMaterial(CLmaterial* material, FILE* fp)
{
    if (material == NULL) return 0;
    if ((unsigned int)fread(material, sizeof(CLmaterial), 1, fp)
        * (unsigned int)sizeof(CLmaterial) <= (unsigned int)sizeof(CLmaterial) - 1)
    {
        return 0;
    }
    material->display_list = 0;   /* faithful post-read reset */
    return 1;
}

int clReadPrimitiveSet(CLprimitiveSet* ps, FILE* fp)
{
    size_t count;

    if (ps == NULL) return 0;
    if ((unsigned int)fread(ps, sizeof(CLprimitiveSet), 1, fp)
        * (unsigned int)sizeof(CLprimitiveSet) <= (unsigned int)sizeof(CLprimitiveSet) - 1)
    {
        return 0;
    }

    ps->indices = (GLuint*)(ps->num_indices != 0
        ? malloc(ps->num_indices * sizeof(GLuint)) : NULL);

    count = fread(ps->indices, sizeof(GLuint), ps->num_indices, fp);
    return (unsigned long)count * 4 >= (unsigned long)ps->num_indices * 4;
}

int clReadImage(CLimage* image, FILE* fp)
{
    size_t size, count;

    if (image == NULL) return 0;
    if ((unsigned int)fread(image, sizeof(CLimage), 1, fp)
        * (unsigned int)sizeof(CLimage) <= (unsigned int)sizeof(CLimage) - 1)
    {
        return 0;
    }

    size = clImageDataSize(image);
    image->data = size != 0 ? malloc(size) : NULL;
    count = fread(image->data, size, 1, fp);
    return count * size >= size;
}

int clReadTexture(CLtexture* texture, FILE* fp)
{
    size_t size, count;

    if (texture == NULL) return 0;
    if ((unsigned int)fread(texture, sizeof(CLtexture), 1, fp)
        * (unsigned int)sizeof(CLtexture) <= (unsigned int)sizeof(CLtexture) - 1)
    {
        return 0;
    }

    size = clImageDataSize(&texture->image);
    texture->image.data = size != 0 ? malloc(size) : NULL;
    count = fread(texture->image.data, size, 1, fp);
    texture->texture_object = 0;
    return count * size >= size;
}

int clReadMesh(CLmesh* mesh, FILE* fp)
{
    unsigned int i;
    size_t count;

    if (mesh == NULL) return 0;
    if ((unsigned int)fread(mesh, sizeof(CLmesh), 1, fp)
        * (unsigned int)sizeof(CLmesh) <= (unsigned int)sizeof(CLmesh) - 1)
    {
        return 0;
    }

    if (mesh->colour != NULL)
    {
        mesh->colour = clNewColour();
        clReadColour(mesh->colour, fp);   /* result ignored, faithful */
    }

    mesh->vertices = (CLvertex*)(mesh->num_vertices != 0
        ? malloc(mesh->num_vertices * sizeof(CLvertex)) : NULL);
    count = fread(mesh->vertices, sizeof(CLvertex), mesh->num_vertices, fp);
    if (count * sizeof(CLvertex) < (size_t)mesh->num_vertices * sizeof(CLvertex))
    {
        return 0;
    }

    if (mesh->colours != NULL)
    {
        mesh->colours = (CLcolour*)(mesh->num_vertices != 0
            ? malloc(mesh->num_vertices * sizeof(CLcolour)) : NULL);
        count = fread(mesh->colours, sizeof(CLcolour), mesh->num_vertices, fp);
        if (count * sizeof(CLcolour) < (size_t)mesh->num_vertices * sizeof(CLcolour))
        {
            return 0;
        }
    }
    if (mesh->normals != NULL)
    {
        mesh->normals = (CLnormal*)(mesh->num_vertices != 0
            ? malloc(mesh->num_vertices * sizeof(CLnormal)) : NULL);
        count = fread(mesh->normals, sizeof(CLnormal), mesh->num_vertices, fp);
        if (count * sizeof(CLnormal) < (size_t)mesh->num_vertices * sizeof(CLnormal))
        {
            return 0;
        }
    }
    if (mesh->texcoords != NULL)
    {
        mesh->texcoords = (CLtexcoord*)(mesh->num_vertices != 0
            ? malloc(mesh->num_vertices * sizeof(CLtexcoord)) : NULL);
        count = fread(mesh->texcoords, sizeof(CLtexcoord), mesh->num_vertices, fp);
        if (count * sizeof(CLtexcoord) < (size_t)mesh->num_vertices * sizeof(CLtexcoord))
        {
            return 0;
        }
    }
    if (mesh->edgeflags != NULL)
    {
        mesh->edgeflags = (CLedgeflag*)(mesh->num_vertices != 0
            ? malloc(mesh->num_vertices * sizeof(CLedgeflag)) : NULL);
        count = fread(mesh->edgeflags, sizeof(CLedgeflag), mesh->num_vertices, fp);
        if (count < mesh->num_vertices) return 0;
    }

    mesh->primitivesets = (CLprimitiveSet**)(mesh->num_primitivesets != 0
        ? malloc(mesh->num_primitivesets * sizeof(CLprimitiveSet*)) : NULL);
    for (i = 0; i < mesh->num_primitivesets; i++)
    {
        CLprimitiveSet* ps = clNewPrimitiveSet();
        mesh->primitivesets[i] = ps;
        if (!clReadPrimitiveSet(ps, fp)) return 0;
    }

    mesh->context = NULL;
    mesh->display_list = 0;
    return 1;
}

int clReadModel(CLmodel* model, FILE* fp)
{
    unsigned int i;

    if (model == NULL) return 0;
    if ((unsigned int)fread(model, sizeof(CLmodel), 1, fp)
        * (unsigned int)sizeof(CLmodel) <= (unsigned int)sizeof(CLmodel) - 1)
    {
        return 0;
    }

    model->meshes = (CLmesh**)(model->num_meshes != 0
        ? malloc(model->num_meshes * sizeof(CLmesh*)) : NULL);
    for (i = 0; i < model->num_meshes; i++)
    {
        CLmesh* mesh = clNewMesh();
        model->meshes[i] = mesh;
        if (!clReadMesh(mesh, fp)) return 0;
    }

    model->context = NULL;
    return 1;
}

int clReadContext(CLcontext* context, FILE* fp)
{
    unsigned int i, j;

    if (context == NULL) return 0;
    if ((unsigned int)fread(context, sizeof(CLcontext), 1, fp)
        * (unsigned int)sizeof(CLcontext) <= (unsigned int)sizeof(CLcontext) - 1)
    {
        return 0;
    }

    context->materials = (CLmaterial**)(context->num_materials != 0
        ? malloc(context->num_materials * sizeof(CLmaterial*)) : NULL);
    for (i = 0; i < context->num_materials; i++)
    {
        CLmaterial* material = clNewMaterial();
        context->materials[i] = material;
        if (!clReadMaterial(material, fp)) return 0;
    }

    context->textures = (CLtexture**)(context->num_textures != 0
        ? malloc(context->num_textures * sizeof(CLtexture*)) : NULL);
    for (i = 0; i < context->num_textures; i++)
    {
        CLtexture* texture = clNewTexture();
        context->textures[i] = texture;
        if (!clReadTexture(texture, fp)) return 0;
    }

    context->lights = (CLlight**)(context->num_lights != 0
        ? malloc(context->num_lights * sizeof(CLlight*)) : NULL);
    for (i = 0; i < context->num_lights; i++)
    {
        CLlight* light = clNewLight();
        context->lights[i] = light;
        if (!clReadLight(light, fp)) return 0;
    }

    context->models = (CLmodel**)(context->num_models != 0
        ? malloc(context->num_models * sizeof(CLmodel*)) : NULL);
    for (i = 0; i < context->num_models; i++)
    {
        CLmodel* model = clNewModel();
        context->models[i] = model;
        if (!clReadModel(model, fp)) return 0;

        /* the original back-patches the context pointer into every
         * freshly read model and all of its meshes */
        model->context = context;
        for (j = 0; j < model->num_meshes; j++)
            model->meshes[j]->context = context;
    }

    return 1;
}
