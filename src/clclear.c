/*
 * clclear.c - release owned memory (reconstructed)
 *
 * Verified semantics (disassembly of the 2007 libCL):
 *  - clClear frees owned memory but does NOT reset fields and does NOT
 *    re-default.  (Faithfully reproduced, including the original's
 *    unconditional frees and lack of NULL-ing of freed pointers.)
 *  - clClearImage      : free(data) if non-NULL
 *  - clClearTexture    : clClearImage(&image)
 *  - clClearLight      : glDeleteLists(display_list, 1) unconditionally
 *  - clClearMaterial   : no owned memory (empty)
 *  - clClearPrimitiveSet: free(indices) unconditionally
 *  - clClearMesh       : free colour, vertices, colours, normals,
 *                        texcoords, edgeflags (unconditional);
 *                        if num_primitivesets: clDeletePrimitiveSet each;
 *                        free(primitivesets); if display_list: glDeleteLists
 *  - clClearModel      : if num_meshes: clDeleteMesh each; free(meshes)
 *  - clClearContext    : per array: if count: clDelete* each; free(array)
 */
#include <stdlib.h>
#include <GL/gl.h>
#include <cl.h>

CLimage* clClearImage(CLimage* image)
{
    if (image->data != NULL)
    {
        free(image->data);
    }
    return image;
}

CLtexture* clClearTexture(CLtexture* texture)
{
    clClearImage(&texture->image);
    return texture;
}

CLlight* clClearLight(CLlight* light)
{
    glDeleteLists(light->display_list, 1);
    return light;
}

CLmaterial* clClearMaterial(CLmaterial* material)
{
    /* no owned memory */
    return material;
}

CLprimitiveSet* clClearPrimitiveSet(CLprimitiveSet* ps)
{
    free(ps->indices);
    return ps;
}

CLmesh* clClearMesh(CLmesh* mesh)
{
    GLuint i;

    free(mesh->colour);
    free(mesh->vertices);
    free(mesh->colours);
    free(mesh->normals);
    free(mesh->texcoords);
    free(mesh->edgeflags);

    for (i = 0; i < mesh->num_primitivesets; i++)
    {
        clDeletePrimitiveSet(mesh->primitivesets[i]);
    }
    free(mesh->primitivesets);

    if (mesh->display_list != 0)
    {
        glDeleteLists(mesh->display_list, 1);
    }
    return mesh;
}

CLmodel* clClearModel(CLmodel* model)
{
    GLuint i;

    for (i = 0; i < model->num_meshes; i++)
    {
        clDeleteMesh(model->meshes[i]);
    }
    free(model->meshes);
    return model;
}

CLcontext* clClearContext(CLcontext* context)
{
    GLuint i;

    for (i = 0; i < context->num_materials; i++)
    {
        clDeleteMaterial(context->materials[i]);
    }
    free(context->materials);

    for (i = 0; i < context->num_textures; i++)
    {
        clDeleteTexture(context->textures[i]);
    }
    free(context->textures);

    for (i = 0; i < context->num_lights; i++)
    {
        clDeleteLight(context->lights[i]);
    }
    free(context->lights);

    for (i = 0; i < context->num_models; i++)
    {
        clDeleteModel(context->models[i]);
    }
    free(context->models);
    return context;
}
