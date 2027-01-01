/*
 * clinit.c - plain-struct initialisation (reconstructed)
 *
 * Verified semantics (from disassembly - the originals are MINIMAL:
 * every untouched field keeps whatever malloc left in memory):
 *  - clInitImage       : width=height=0, data=NULL (format/type untouched)
 *  - clInitTexture     : clInitImage + texture_object=0 (filters/wraps untouched)
 *  - clInitLight       : display_list=0 ONLY
 *  - clInitMaterial    : display_list=0 ONLY
 *  - clInitPrimitiveSet: num_indices=0, indices=NULL (mode untouched)
 *  - clInitMesh        : all fields EXCEPT texture_env_mode untouched;
 *                        material_index/texture_index = 0xffffffff
 *  - clInitModel/Context: all fields zero
 */
#include <stddef.h>
#include <cl.h>

CLimage* clInitImage(CLimage* image)
{
    image->width  = 0;
    image->height = 0;
    image->data   = NULL;
    return image;
}

CLtexture* clInitTexture(CLtexture* texture)
{
    clInitImage(&texture->image);
    texture->texture_object = 0;
    return texture;
}

CLlight* clInitLight(CLlight* light)
{
    /* the original touches exactly one field */
    light->display_list = 0;
    return light;
}

CLmaterial* clInitMaterial(CLmaterial* material)
{
    /* the original touches exactly one field */
    material->display_list = 0;
    return material;
}

CLprimitiveSet* clInitPrimitiveSet(CLprimitiveSet* ps)
{
    /* mode deliberately untouched (matches original) */
    ps->num_indices = 0;
    ps->indices     = NULL;
    return ps;
}

CLmesh* clInitMesh(CLmesh* mesh)
{
    mesh->context          = NULL;
    mesh->colour           = NULL;
    mesh->material_index   = 0xffffffff;
    mesh->texture_index    = 0xffffffff;
    /* texture_env_mode deliberately untouched (matches original) */
    mesh->num_vertices     = 0;
    mesh->vertices         = NULL;
    mesh->colours          = NULL;
    mesh->normals          = NULL;
    mesh->texcoords        = NULL;
    mesh->edgeflags        = NULL;
    mesh->num_primitivesets = 0;
    mesh->primitivesets    = NULL;
    mesh->display_list     = 0;
    return mesh;
}

CLmodel* clInitModel(CLmodel* model)
{
    model->context    = NULL;
    model->num_meshes = 0;
    model->meshes     = NULL;
    return model;
}

CLcontext* clInitContext(CLcontext* context)
{
    context->num_materials = 0; context->materials = NULL;
    context->num_textures  = 0; context->textures  = NULL;
    context->num_lights    = 0; context->lights    = NULL;
    context->num_models    = 0; context->models    = NULL;
    return context;
}
