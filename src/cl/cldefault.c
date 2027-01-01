/*
 * cldefault.c - default initialisation (reconstructed)
 *
 * Verified semantics: for resource types, clDefaultX first calls
 * clClearX (releasing previously owned memory!), then installs the
 * default field values.  Default values recovered by runtime probe.
 * Notable originals: normal default (0,0,1), edgeflag default 0,
 * light position default (0,0,1,0) [w=0], image default 2x2 RGBA bytes
 * with freshly malloc'd data.
 */
#include <string.h>
#include <stdlib.h>
#include <GL/gl.h>
#include <cl.h>

CLcolour* clDefaultColour(CLcolour* c)
{
    c->r = 1.0f; c->g = 1.0f; c->b = 1.0f; c->a = 1.0f;
    return c;
}

CLvertex* clDefaultVertex(CLvertex* v)
{
    v->x = 0.0f; v->y = 0.0f; v->z = 0.0f;
    return v;
}

CLnormal* clDefaultNormal(CLnormal* n)
{
    n->i = 0.0f; n->j = 0.0f; n->k = 1.0f;
    return n;
}

CLtexcoord* clDefaultTexCoord(CLtexcoord* t)
{
    t->s = 0.0f; t->t = 0.0f;
    return t;
}

CLedgeflag* clDefaultEdgeFlag(CLedgeflag* e)
{
    *e = 0;
    return e;
}

CLmatrix* clDefaultMatrix(CLmatrix* m)
{
    m->m00 = 1.0f; m->m01 = 0.0f; m->m02 = 0.0f; m->m03 = 0.0f;
    m->m10 = 0.0f; m->m11 = 1.0f; m->m12 = 0.0f; m->m13 = 0.0f;
    m->m20 = 0.0f; m->m21 = 0.0f; m->m22 = 1.0f; m->m23 = 0.0f;
    m->m30 = 0.0f; m->m31 = 0.0f; m->m32 = 0.0f; m->m33 = 1.0f;
    return m;
}

CLimage* clDefaultImage(CLimage* image)
{
    clClearImage(image);

    image->width  = 2;
    image->height = 2;
    image->format = GL_RGBA;
    image->type   = GL_UNSIGNED_BYTE;
    image->data   = malloc(0x10);
    if (image->data != NULL)
    {
        /* the original's 2x2 white/red/green/blue checker, verbatim */
        static unsigned char const checker[16] =
        {
            0xff, 0xff, 0xff, 0xff,   /* white */
            0xff, 0x00, 0x00, 0xff,   /* red   */
            0x00, 0xff, 0x00, 0xff,   /* green */
            0x00, 0x00, 0xff, 0xff    /* blue  */
        };
        memcpy(image->data, checker, 16);
    }
    return image;
}

CLtexture* clDefaultTexture(CLtexture* texture)
{
    clClearTexture(texture);

    clDefaultImage(&texture->image);
    texture->min_filter     = GL_NEAREST;
    texture->mag_filter     = GL_NEAREST;
    texture->wrap_s         = 0x2901; /* GL_MODULATE, sic */

    texture->wrap_t         = 0x2901; /* sic */
    texture->texture_object = 0;
    return texture;
}

CLlight* clDefaultLight(CLlight* light)
{
    clClearLight(light);

    clDefaultColour(&light->ambient);   light->ambient.r = 0.0f;
                                        light->ambient.g = 0.0f;
                                        light->ambient.b = 0.0f;
    clDefaultColour(&light->diffuse);
    clDefaultColour(&light->specular);

    light->position[0] = 0.0f;
    light->position[1] = 0.0f;
    light->position[2] = 1.0f;
    light->position[3] = 0.0f;

    clDefaultNormal(&light->spot_direction);
    light->spot_direction.k = -1.0f;

    light->spot_exponent  = 0.0f;
    light->spot_cutoff    = 180.0f;
    light->constant_attenuation  = 1.0f;
    light->linear_attenuation    = 0.0f;
    light->quadratic_attenuation = 0.0f;

    light->id           = GL_LIGHT0;
    light->display_list = 0;
    return light;
}

CLmaterial* clDefaultMaterial(CLmaterial* material)
{
    clClearMaterial(material);

    material->face = GL_FRONT;   /* the original's default is GL_FRONT (1028),
                                  * NOT GL_FRONT_AND_BACK (1032) */

    clDefaultColour(&material->ambient);
    material->ambient.r = 0.2f;
    material->ambient.g = 0.2f;
    material->ambient.b = 0.2f;

    clDefaultColour(&material->diffuse);
    material->diffuse.r = 0.8f;
    material->diffuse.g = 0.8f;
    material->diffuse.b = 0.8f;

    clDefaultColour(&material->specular);
    material->specular.r = 0.0f;
    material->specular.g = 0.0f;
    material->specular.b = 0.0f;

    clDefaultColour(&material->emission);
    material->emission.r = 0.0f;
    material->emission.g = 0.0f;
    material->emission.b = 0.0f;

    material->shininess   = 0.0f;
    material->display_list = 0;
    return material;
}

CLprimitiveSet* clDefaultPrimitiveSet(CLprimitiveSet* ps)
{
    clClearPrimitiveSet(ps);

    ps->mode        = GL_TRIANGLES;
    ps->num_indices = 0;
    ps->indices     = NULL;
    return ps;
}

CLmesh* clDefaultMesh(CLmesh* mesh)
{
    clClearMesh(mesh);

    mesh->context          = NULL;
    mesh->colour           = NULL;
    mesh->material_index   = 0xffffffff;
    mesh->texture_index    = 0xffffffff;
    mesh->texture_env_mode = GL_MODULATE;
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

CLmodel* clDefaultModel(CLmodel* model)
{
    clClearModel(model);

    model->context    = NULL;
    model->num_meshes = 0;
    model->meshes     = NULL;
    return model;
}

CLcontext* clDefaultContext(CLcontext* context)
{
    clClearContext(context);

    context->num_materials = 0; context->materials = NULL;
    context->num_textures  = 0; context->textures  = NULL;
    context->num_lights    = 0; context->lights    = NULL;
    context->num_models    = 0; context->models    = NULL;
    return context;
}
