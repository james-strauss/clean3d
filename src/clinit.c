/*
 * clinit.c - plain-struct initialisation (reconstructed)
 *
 * Verified semantics: clInit* neither frees nor allocates; it simply
 * zeroes (a subset of) fields of a plain struct.  Safe on a
 * zero-initialised struct, NOT on garbage memory (contrast clDefault*
 * which deletes previously owned memory first).
 *
 * Probed field coverage:
 *  - clInitImage  : width=height=0, data=NULL (format/type untouched)
 *  - clInitTexture: clInitImage + texture_object=0 (filters untouched)
 *  - clInitMesh   : everything zero EXCEPT material_index/texture_index
 *                   = 0xffffffff; texture_env_mode is NOT touched
 *  - clInitPrimitiveSet : mode=0, num_indices=0, indices=NULL
 *  - clInitModel/Context: all fields zero
 *  - clInitLight/Material: all fields zero (TODO verify vs probe)
 */
#include <stddef.h>
#include <cl.h>

void clInitImage(CLimage* image)
{
    image->width  = 0;
    image->height = 0;
    image->data   = NULL;
}

void clInitTexture(CLtexture* texture)
{
    clInitImage(&texture->image);
    texture->texture_object = 0;
}

void clInitLight(CLlight* light)
{
    light->id = 0;
    clDefaultColour(&light->ambient);   light->ambient.r = 0; light->ambient.g = 0;
                                        light->ambient.b = 0; light->ambient.a = 0;
    clDefaultColour(&light->diffuse);   light->diffuse = light->ambient;
    clDefaultColour(&light->specular);  light->specular = light->ambient;
    light->position[0] = 0; light->position[1] = 0;
    light->position[2] = 0; light->position[3] = 0;
    light->spot_direction.i = 0; light->spot_direction.j = 0; light->spot_direction.k = 0;
    light->spot_exponent = 0; light->spot_cutoff = 0;
    light->constant_attenuation = 0; light->linear_attenuation = 0;
    light->quadratic_attenuation = 0;
    light->display_list = 0;
}

void clInitMaterial(CLmaterial* material)
{
    material->face = 0;
    material->ambient.r = 0; material->ambient.g = 0;
    material->ambient.b = 0; material->ambient.a = 0;
    material->diffuse = material->ambient;
    material->specular = material->ambient;
    material->emission = material->ambient;
    material->shininess = 0;
    material->display_list = 0;
}

void clInitPrimitiveSet(CLprimitiveSet* ps)
{
    ps->mode        = 0;
    ps->num_indices = 0;
    ps->indices     = NULL;
}

void clInitMesh(CLmesh* mesh)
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
}

void clInitModel(CLmodel* model)
{
    model->context    = NULL;
    model->num_meshes = 0;
    model->meshes     = NULL;
}

void clInitContext(CLcontext* context)
{
    context->num_materials = 0; context->materials = NULL;
    context->num_textures  = 0; context->textures  = NULL;
    context->num_lights    = 0; context->lights    = NULL;
    context->num_models    = 0; context->models    = NULL;
}
