/*
 * clprint.c - diagnostics printing (reconstructed)
 *
 * All format strings recovered byte-exactly from the original .rodata.
 * Container (mesh/model/context) printing of NON-empty arrays is not yet
 * recovered (loop item formats unknown); those paths are marked TODO and
 * must not be exercised by the equivalence battery yet.
 */
#include <stdio.h>
#include <GL/gl.h>
#include <cl.h>

void clPrintColour(const CLcolour* c)
{
    printf("CLcolour{r = %f, g = %f, b = %f, a = %f}\n", c->r, c->g, c->b, c->a);
}

void clPrintVertex(const CLvertex* v)
{
    printf("CLvertex{x = %f, y = %f, z = %f}\n", v->x, v->y, v->z);
}

void clPrintNormal(const CLnormal* n)
{
    printf("CLnormal{i = %f, j = %f, k = %f}\n", n->i, n->j, n->k);
}

void clPrintTexCoord(const CLtexcoord* t)
{
    printf("CLtexcoord{s = %f, t = %f}\n", t->s, t->t);
}

void clPrintEdgeFlag(const CLedgeflag* e)
{
    printf("CLedgeflag{%u}\n", (unsigned int) *e);
}

void clPrintMatrix(const CLmatrix* m)
{
    printf("CLmatrix{m00 = %f, m10 = %f, m20 = %f, m30 = %f,\n",
           m->m00, m->m10, m->m20, m->m30);
    printf("         m01 = %f, m11 = %f, m21 = %f, m31 = %f,\n",
           m->m01, m->m11, m->m21, m->m31);
    printf("         m02 = %f, m12 = %f, m22 = %f, m32 = %f,\n",
           m->m02, m->m12, m->m22, m->m32);
    printf("         m03 = %f, m13 = %f, m23 = %f, m33 = %f}\n",
           m->m03, m->m13, m->m23, m->m33);
}

void clPrintImage(const CLimage* image)
{
    printf("CLimage\n{\n");
    printf("width = %u\n", image->width);
    printf("height = %u,\n", image->height);
    printf("format = 0x%x,\n", image->format);
    printf("type = 0x%x,\n", image->type);
    printf("data = (not listed)\n}\n");
}

void clPrintTexture(const CLtexture* texture)
{
    printf("CLtexture{\n");
    printf("image = ");
    clPrintImage(&texture->image);
    printf("min_filter = 0x%x\n", texture->min_filter);
    printf("mag_filter = 0x%x\n", texture->mag_filter);
    printf("wrap_s = 0x%x\n", texture->wrap_s);
    printf("wrap_t = 0x%x\n", texture->wrap_t);
    printf("texture_object = %u\n}\n", texture->texture_object);
}

void clPrintLight(const CLlight* light)
{
    printf("CLlight{\n");
    printf("id = %u\n", light->id);
    printf("ambient = ");
    clPrintColour(&light->ambient);
    printf("diffuse = ");
    clPrintColour(&light->diffuse);
    printf("specular = ");
    clPrintColour(&light->specular);
    printf("position = [%f %f %f %f]\n",
           light->position[0], light->position[1],
           light->position[2], light->position[3]);
    printf("spot_direction = ");
    clPrintNormal(&light->spot_direction);
    printf("spot_exponent = %f\n", light->spot_exponent);
    printf("spot_cutoff = %f\n", light->spot_cutoff);
    printf("constant_attenuation = %f\n", light->constant_attenuation);
    printf("linear_attenuation = %f\n", light->linear_attenuation);
    printf("quadratic_attenuation = %f\n", light->quadratic_attenuation);
    printf("display_list = %u\n}\n", light->display_list);
}

void clPrintMaterial(const CLmaterial* material)
{
    printf("CLmaterial{\n");
    printf("face = %u\n", material->face);
    printf("ambient = ");
    clPrintColour(&material->ambient);
    printf("diffuse = ");
    clPrintColour(&material->diffuse);
    printf("specular = ");
    clPrintColour(&material->specular);
    printf("emission = ");
    clPrintColour(&material->emission);
    printf("shininess = %f\n", material->shininess);
    printf("display_list = %u\n}\n", material->display_list);
}

void clPrintPrimitiveSet(const CLprimitiveSet* ps)
{
    GLuint i;

    printf("CLprimitiveset{\n");
    printf("mode = %u\n", ps->mode);
    printf("num_indices = %u\n", ps->num_indices);

    if (ps->num_indices == 0)
    {
        printf("indices = [(empty)]\n");
    }
    else
    {
        /* TODO: item separator format recovered as "indices = [%u, "
         * then continuing items; exact continuation string unverified */
        printf("indices = [%u, ", ps->indices[0]);
        for (i = 1; i < ps->num_indices; i++)
        {
            printf("%u, ", ps->indices[i]);
        }
        printf("]\n");
    }
}

void clPrintMesh(const CLmesh* mesh)
{
    printf("CLmesh{\n");
    printf("context = %p\n", (void*) mesh->context);

    if (mesh->colour == NULL)
    {
        printf("colour = [(empty)]\n");
    }
    else
    {
        printf("colour = ");
        clPrintColour(mesh->colour);
    }

    printf("material_index = %u\n", mesh->material_index);
    printf("texture_index = %u\n", mesh->texture_index);
    printf("texture_env_mode = %u\n", mesh->texture_env_mode);
    printf("num_vertices = %u\n", mesh->num_vertices);

    if (mesh->num_vertices == 0)
    {
        printf("vertices = [(empty)]\n");
    }
    else
    {
        GLuint i;
        printf("vertices =\n[\n ");
        /* TODO: per-item format not yet recovered from original */
        for (i = 0; i < mesh->num_vertices; i++)
        {
            clPrintVertex(&mesh->vertices[i]);
        }
        printf("]\n");
    }

    if (mesh->num_vertices == 0)
    {
        printf("colours = [(empty)]\n");
        printf("normals = [(empty)]\n");
        printf("texcoords = [(empty)]\n");
        printf("edgeflags = [(empty)]\n");
    }
    else
    {
        /* TODO: non-empty per-array formats not yet recovered */
        printf("colours = \n");
        printf("normals = \n");
        printf("texcoords = \n");
        printf("edgeflags = \n");
    }

    printf("num_primitivesets = %u\n", mesh->num_primitivesets);
    if (mesh->num_primitivesets == 0)
    {
        printf("primitivesets = [(empty)]\n");
    }
    else
    {
        GLuint i;
        printf("primitivesets =\n[\n ");
        /* TODO: per-item format not yet recovered */
        for (i = 0; i < mesh->num_primitivesets; i++)
        {
            clPrintPrimitiveSet(mesh->primitivesets[i]);
        }
        printf("]\n");
    }
    printf("display_list = %u\n}\n", mesh->display_list);
}

void clPrintModel(const CLmodel* model)
{
    printf("CLmodel{\n");
    printf("context = %p\n", (void*) model->context);
    printf("num_meshes = %u\n", model->num_meshes);
    if (model->num_meshes == 0)
    {
        printf("meshes = [(empty)]\n");
    }
    else
    {
        GLuint i;
        printf("meshes = \n[\n ");
        /* TODO: per-item format not yet recovered */
        for (i = 0; i < model->num_meshes; i++)
        {
            clPrintMesh(model->meshes[i]);
        }
        printf("]\n");
    }
    /* no closing brace: the original clPrintModel omits it */
}

void clPrintContext(const CLcontext* context)
{
    printf("CLcontext{\n");
    printf("num_materials = %u\n", context->num_materials);
    printf("materials = [(empty)]\n");   /* TODO non-empty */
    printf("num_textures = %u\n", context->num_textures);
    printf("textures = [(empty)]\n");    /* TODO non-empty */
    printf("num_lights = %u\n", context->num_lights);
    printf("lights = [(empty)]\n");      /* TODO non-empty */
    printf("num_models = %u\n", context->num_models);
    printf("models = [(empty)]\n");      /* TODO non-empty */
    printf("}\n");
}
