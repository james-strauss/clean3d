/*
 * clprint.c - diagnostics printing (reconstructed)
 *
 * All format strings and loop structures recovered byte-exactly from
 * the original .rodata and print-function disassembly, including:
 *  - print functions return int (1 success, 0 if a printf returned <0);
 *  - list items joined by ", " printed BEFORE each item after the
 *    first (the original prints header, item0, then (", ", item)*);
 *  - clPrintModel omits the closing brace;
 *  - array emptiness keyed on NULL pointers (colours/normals/texcoords/
 *    edgeflags) but num_vertices for the vertex array;
 *  - array item counts follow num_vertices / num_primitivesets.
 */
#include <stdio.h>
#include <GL/gl.h>
#include <cl.h>

int clPrintColour(const CLcolour* c)
{
    return printf("CLcolour{r = %f, g = %f, b = %f, a = %f}\n", c->r, c->g, c->b, c->a) >= 0;
}

int clPrintVertex(const CLvertex* v)
{
    return printf("CLvertex{x = %f, y = %f, z = %f}\n", v->x, v->y, v->z) >= 0;
}

int clPrintNormal(const CLnormal* n)
{
    return printf("CLnormal{i = %f, j = %f, k = %f}\n", n->i, n->j, n->k) >= 0;
}

int clPrintTexCoord(const CLtexcoord* t)
{
    return printf("CLtexcoord{s = %f, t = %f}\n", t->s, t->t) >= 0;
}

int clPrintEdgeFlag(const CLedgeflag* e)
{
    return printf("CLedgeflag{%u}\n", (unsigned int) *e) >= 0;
}

int clPrintMatrix(const CLmatrix* m)
{
    if (printf("CLmatrix{m00 = %f, m10 = %f, m20 = %f, m30 = %f,\n",
               m->m00, m->m10, m->m20, m->m30) < 0) return 0;
    if (printf("         m01 = %f, m11 = %f, m21 = %f, m31 = %f,\n",
               m->m01, m->m11, m->m21, m->m31) < 0) return 0;
    if (printf("         m02 = %f, m12 = %f, m22 = %f, m32 = %f,\n",
               m->m02, m->m12, m->m22, m->m32) < 0) return 0;
    return printf("         m03 = %f, m13 = %f, m23 = %f, m33 = %f}\n",
                  m->m03, m->m13, m->m23, m->m33) >= 0;
}

int clPrintImage(const CLimage* image)
{
    if (printf("CLimage\n{\n") < 0) return 0;
    if (printf("width = %u\n", image->width) < 0) return 0;
    if (printf("height = %u,\n", image->height) < 0) return 0;
    if (printf("format = 0x%x,\n", image->format) < 0) return 0;
    if (printf("type = 0x%x,\n", image->type) < 0) return 0;
    return printf("data = (not listed)\n}\n") >= 0;
}

int clPrintTexture(const CLtexture* texture)
{
    if (printf("CLtexture{\n") < 0) return 0;
    if (printf("image = ") < 0) return 0;
    clPrintImage(&texture->image);
    if (printf("min_filter = 0x%x\n", texture->min_filter) < 0) return 0;
    if (printf("mag_filter = 0x%x\n", texture->mag_filter) < 0) return 0;
    if (printf("wrap_s = 0x%x\n", texture->wrap_s) < 0) return 0;
    if (printf("wrap_t = 0x%x\n", texture->wrap_t) < 0) return 0;
    return printf("texture_object = %u\n}\n", texture->texture_object) >= 0;
}

int clPrintLight(const CLlight* light)
{
    if (printf("CLlight{\n") < 0) return 0;
    if (printf("id = %u\n", light->id) < 0) return 0;
    if (printf("ambient = ") < 0) return 0;
    clPrintColour(&light->ambient);
    if (printf("diffuse = ") < 0) return 0;
    clPrintColour(&light->diffuse);
    if (printf("specular = ") < 0) return 0;
    clPrintColour(&light->specular);
    if (printf("position = [%f %f %f %f]\n",
               light->position[0], light->position[1],
               light->position[2], light->position[3]) < 0) return 0;
    if (printf("spot_direction = ") < 0) return 0;
    clPrintNormal(&light->spot_direction);
    if (printf("spot_exponent = %f\n", light->spot_exponent) < 0) return 0;
    if (printf("spot_cutoff = %f\n", light->spot_cutoff) < 0) return 0;
    if (printf("constant_attenuation = %f\n", light->constant_attenuation) < 0) return 0;
    if (printf("linear_attenuation = %f\n", light->linear_attenuation) < 0) return 0;
    if (printf("quadratic_attenuation = %f\n", light->quadratic_attenuation) < 0) return 0;
    return printf("display_list = %u\n}\n", light->display_list) >= 0;
}

int clPrintMaterial(const CLmaterial* material)
{
    if (printf("CLmaterial{\n") < 0) return 0;
    if (printf("face = %u\n", material->face) < 0) return 0;
    if (printf("ambient = ") < 0) return 0;
    clPrintColour(&material->ambient);
    if (printf("diffuse = ") < 0) return 0;
    clPrintColour(&material->diffuse);
    if (printf("specular = ") < 0) return 0;
    clPrintColour(&material->specular);
    if (printf("emission = ") < 0) return 0;
    clPrintColour(&material->emission);
    if (printf("shininess = %f\n", material->shininess) < 0) return 0;
    return printf("display_list = %u\n}\n", material->display_list) >= 0;
}

int clPrintPrimitiveSet(const CLprimitiveSet* ps)
{
    unsigned int i;
    unsigned int n = ps->num_indices;

    if (printf("CLprimitiveset{\n") < 0) return 0;
    if (printf("mode = %u\n", ps->mode) < 0) return 0;
    if (printf("num_indices = %u\n", n) < 0) return 0;

    if (n == 0)
    {
        if (printf("indices = [(empty)]\n") < 0) return 0;
    }
    else
    {
        if (printf("indices = [%u, ", ps->indices[0]) < 0) return 0;
        for (i = 1; i + 1 < n; i++)
        {
            if (printf("%u, ", ps->indices[i]) < 0) return 0;
        }
        if (printf("%u]\n", ps->indices[n - 1]) < 0) return 0;
    }
    return 1;
}

/* list header + "[\n ", items joined by ", ", then "]\n" */
#define PRINT_LIST(header_str, count, base, printer)                    \
    do {                                                                \
        unsigned int i_;                                                \
        if (printf(header_str) < 0) return 0;                           \
        if (printf("\n[\n ") < 0) return 0;                             \
        printer(&(base)[0]);                                            \
        for (i_ = 1; i_ < (count); i_++)                                \
        {                                                               \
            if (printf(", ") < 0) return 0;                             \
            printer(&(base)[i_]);                                       \
        }                                                               \
        if (printf("]\n") < 0) return 0;                                \
    } while (0)

int clPrintMesh(const CLmesh* mesh)
{
    if (printf("CLmesh{\n") < 0) return 0;
    if (printf("context = %p\n", (void*) mesh->context) < 0) return 0;

    if (mesh->colour == NULL)
    {
        if (printf("colour = [(empty)]\n") < 0) return 0;
    }
    else
    {
        if (printf("colour = ") < 0) return 0;
        clPrintColour(mesh->colour);
    }

    if (printf("material_index = %u\n", mesh->material_index) < 0) return 0;
    if (printf("texture_index = %u\n", mesh->texture_index) < 0) return 0;
    if (printf("texture_env_mode = %u\n", mesh->texture_env_mode) < 0) return 0;
    if (printf("num_vertices = %u\n", mesh->num_vertices) < 0) return 0;

    if (mesh->num_vertices == 0)
    {
        if (printf("vertices = [(empty)]\n") < 0) return 0;
    }
    else
    {
        unsigned int i;
        if (printf("vertices =\n[\n ") < 0) return 0;
        clPrintVertex(&mesh->vertices[0]);
        for (i = 1; i < mesh->num_vertices; i++)
        {
            if (printf(", ") < 0) return 0;
            clPrintVertex(&mesh->vertices[i]);
        }
        if (printf("]\n") < 0) return 0;
    }

    if (mesh->colours == NULL)
    {
        if (printf("colours = [(empty)]\n") < 0) return 0;
    }
    else
    {
        PRINT_LIST("colours = ", mesh->num_vertices, mesh->colours, clPrintColour);
    }

    if (mesh->normals == NULL)
    {
        if (printf("normals = [(empty)]\n") < 0) return 0;
    }
    else
    {
        PRINT_LIST("normals = ", mesh->num_vertices, mesh->normals, clPrintNormal);
    }

    if (mesh->texcoords == NULL)
    {
        if (printf("texcoords = [(empty)]\n") < 0) return 0;
    }
    else
    {
        PRINT_LIST("texcoords = ", mesh->num_vertices, mesh->texcoords, clPrintTexCoord);
    }

    if (mesh->edgeflags == NULL)
    {
        if (printf("edgeflags = [(empty)]\n") < 0) return 0;
    }
    else
    {
        PRINT_LIST("edgeflags = ", mesh->num_vertices, mesh->edgeflags, clPrintEdgeFlag);
    }

    if (printf("num_primitivesets = %u\n", mesh->num_primitivesets) < 0) return 0;
    if (mesh->num_primitivesets == 0)
    {
        if (printf("primitivesets = [(empty)]\n") < 0) return 0;
    }
    else
    {
        unsigned int i;
        if (printf("primitivesets =\n[\n ") < 0) return 0;
        clPrintPrimitiveSet(mesh->primitivesets[0]);
        for (i = 1; i < mesh->num_primitivesets; i++)
        {
            if (printf(", ") < 0) return 0;
            clPrintPrimitiveSet(mesh->primitivesets[i]);
        }
        if (printf("]\n") < 0) return 0;
    }

    return printf("display_list = %u\n}\n", mesh->display_list) >= 0;
}

int clPrintModel(const CLmodel* model)
{
    if (printf("CLmodel{\n") < 0) return 0;
    if (printf("context = %p\n", (void*) model->context) < 0) return 0;
    if (printf("num_meshes = %u\n", model->num_meshes) < 0) return 0;
    if (model->num_meshes == 0)
    {
        /* original quirk: no closing brace on the empty path */
        if (printf("meshes = [(empty)]\n") < 0) return 0;
    }
    else
    {
        unsigned int i;
        if (printf("meshes = \n[\n ") < 0) return 0;
        clPrintMesh(model->meshes[0]);
        for (i = 1; i < model->num_meshes; i++)
        {
            if (printf(", ") < 0) return 0;
            clPrintMesh(model->meshes[i]);
        }
        if (printf("]\n") < 0) return 0;
        if (printf("}\n") < 0) return 0;
    }
    return 1;
}

int clPrintContext(const CLcontext* context)
{
    if (printf("CLcontext{\n") < 0) return 0;

    if (printf("num_materials = %u\n", context->num_materials) < 0) return 0;
    if (context->num_materials == 0)
    {
        if (printf("materials = [(empty)]\n") < 0) return 0;
    }
    else
    {
        unsigned int i;
        if (printf("materials =\n[\n ") < 0) return 0;
        clPrintMaterial(context->materials[0]);
        for (i = 1; i < context->num_materials; i++)
        {
            if (printf(", ") < 0) return 0;
            clPrintMaterial(context->materials[i]);
        }
        if (printf("]\n") < 0) return 0;
    }

    if (printf("num_textures = %u\n", context->num_textures) < 0) return 0;
    if (context->num_textures == 0)
    {
        if (printf("textures = [(empty)]\n") < 0) return 0;
    }
    else
    {
        unsigned int i;
        if (printf("textures =\n[\n ") < 0) return 0;
        clPrintTexture(context->textures[0]);
        for (i = 1; i < context->num_textures; i++)
        {
            if (printf(", ") < 0) return 0;
            clPrintTexture(context->textures[i]);
        }
        if (printf("]\n") < 0) return 0;
    }

    if (printf("num_lights = %u\n", context->num_lights) < 0) return 0;
    if (context->num_lights == 0)
    {
        if (printf("lights = [(empty)]\n") < 0) return 0;
    }
    else
    {
        unsigned int i;
        if (printf("lights =\n[\n ") < 0) return 0;
        clPrintLight(context->lights[0]);
        for (i = 1; i < context->num_lights; i++)
        {
            if (printf(", ") < 0) return 0;
            clPrintLight(context->lights[i]);
        }
        if (printf("]\n") < 0) return 0;
    }

    if (printf("num_models = %u\n", context->num_models) < 0) return 0;
    if (context->num_models == 0)
    {
        if (printf("models = [(empty)]\n}\n") < 0) return 0;
    }
    else
    {
        unsigned int i;
        if (printf("models =\n[\n ") < 0) return 0;
        clPrintModel(context->models[0]);
        for (i = 1; i < context->num_models; i++)
        {
            if (printf(", ") < 0) return 0;
            clPrintModel(context->models[i]);
        }
        if (printf("]\n") < 0) return 0;
        if (printf("}\n") < 0) return 0;
    }
    return 1;
}

int clPrintContextSummary(const CLcontext* context)
{
    unsigned int i;

    /* original quirk: only materials are summarised */
    if (printf("context has %u materials\n", context->num_materials) < 0) return 0;
    for (i = 0; i < context->num_materials; i++)
    {
        if (printf(" - material %u : %p\n", i, (void*) context->materials[i]) < 0) return 0;
    }
    return 1;
}

static int iszero_f(float f) { return f == 0.0f; }

int clPrintModelSummary(const CLmodel* model)
{
    unsigned int i;

    if (printf("Model Summary\n") < 0) return 0;
    if (printf("context = %p\n", (void*) model->context) < 0) return 0;
    if (printf("num_meshes = %u\n", model->num_meshes) < 0) return 0;

    for (i = 0; i < model->num_meshes; i++)
    {
        CLmesh* mesh = model->meshes[i];
        unsigned int n = mesh->num_vertices;
        unsigned int j;
        unsigned int zero_verts = 0;
        unsigned int present_cols = (mesh->colours != NULL) ? n : 0;
        unsigned int zero_cols = 0;
        unsigned int present_norms = (mesh->normals != NULL) ? n : 0;
        unsigned int present_texs = (mesh->texcoords != NULL) ? n : 0;
        unsigned int zero_texs = 0;

        for (j = 0; j < n; j++)
        {
            if (iszero_f(mesh->vertices[j].x) && iszero_f(mesh->vertices[j].y) &&
                iszero_f(mesh->vertices[j].z))
            {
                zero_verts++;
            }
        }
        for (j = 0; j < present_cols; j++)
        {
            if (iszero_f(mesh->colours[j].r) && iszero_f(mesh->colours[j].g) &&
                iszero_f(mesh->colours[j].b) && iszero_f(mesh->colours[j].a))
            {
                zero_cols++;
            }
        }
        for (j = 0; j < present_texs; j++)
        {
            if (iszero_f(mesh->texcoords[j].s) && iszero_f(mesh->texcoords[j].t))
            {
                zero_texs++;
            }
        }
        /* original quirk: the normals "zero" count is never computed; the
         * present count is printed in its place (faithful reproduction) */
        if (printf("mesh %u has %u verts (%u zero)\t%u colours(%u zero)\t%u normals (%u zero)\t%u texcoords (%u zero), tex_index %u\n",
                   i, n, zero_verts,
                   present_cols, zero_cols,
                   present_norms, present_norms,
                   present_texs, zero_texs,
                   mesh->texture_index) < 0) return 0;
    }
    return 1;
}
