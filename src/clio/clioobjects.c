/*
 * clioobjects.c - libCLIO reconstruction: intermediate ("dirty") mesh and
 * model management + sanity testers + debug printers.
 *
 * Reconstructed instruction-by-instruction from libCLIO.so:
 *   clio_new_mesh     @0x2f7c   clio_default_mesh @0x2f9c
 *   clio_print_mesh   @0x3010   clio_delete_mesh  @0x31bc
 *   clio_new_model    @0x3208   clio_default_model@0x3228
 *   clio_print_model  @0x3288   clio_delete_model @0x34c0
 *   cliomodel_add_cliomesh @0x3650  cliomodel_add_material @0x3690
 *   clioTestMesh @0x8a9c  clioTestModel @0x8c24  clioTestContext @0x8d10
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include "clio.h"

/* ------------------------------------------------------------------ */
/* CLIOMesh                                                             */
/* ------------------------------------------------------------------ */

CLIOMesh* clio_new_mesh(void)
{
    return (CLIOMesh*)malloc(sizeof(CLIOMesh));
}

CLIOMesh* clio_default_mesh(CLIOMesh* mesh)
{
    if (mesh == NULL) return NULL;

    mesh->material_index = 0xFFFFFFFFU;
    mesh->textured = 0;
    mesh->texture_index = 0xFFFFFFFFU;
    mesh->num_vertices = 0;
    mesh->vertices = NULL;
    mesh->num_colours = 0;
    mesh->colours = NULL;
    mesh->num_texcoords = 0;
    mesh->texcoords = NULL;
    mesh->primitiveset = clDefaultPrimitiveSet(clNewPrimitiveSet());

    return mesh;
}

void clio_delete_mesh(CLIOMesh* mesh)
{
    free(mesh->vertices);
    free(mesh->colours);
    free(mesh->texcoords);
    clDeletePrimitiveSet(mesh->primitiveset);
    free(mesh);
}

/* ------------------------------------------------------------------ */
/* CLIOModel                                                            */
/* ------------------------------------------------------------------ */

CLIOModel* clio_new_model(void)
{
    return (CLIOModel*)malloc(sizeof(CLIOModel));
}

CLIOModel* clio_default_model(CLIOModel* model)
{
    if (model == NULL) return NULL;

    model->num_vertices = 0;
    model->vertices = NULL;
    model->num_materials = 0;
    model->materials = NULL;
    model->material_names = NULL;
    model->material_texture_indices = NULL;
    model->texture_path = NULL;
    model->num_textures = 0;
    model->texture_paths = NULL;
    model->num_meshes = 0;
    model->meshes = NULL;

    return model;
}

void clio_delete_model(CLIOModel* model)
{
    unsigned int i;

    free(model->vertices);

    for (i = 0; i < model->num_materials; i++)
        clDeleteMaterial(model->materials[i]);
    free(model->materials);

    for (i = 0; i < model->num_meshes; i++)
        clio_delete_mesh(model->meshes[i]);
    free(model->meshes);

    free(model->material_texture_indices);

    for (i = 0; i < model->num_materials; i++)
        free(model->material_names[i]);
    free(model->material_names);

    free(model->texture_path);

    for (i = 0; i < model->num_textures; i++)
        free(model->texture_paths[i]);
    free(model->texture_paths);

    free(model);
}

/* ------------------------------------------------------------------ */
/* Growable arrays                                                      */
/* ------------------------------------------------------------------ */

void cliomodel_add_cliomesh(CLIOModel* model, CLIOMesh* mesh)
{
    model->num_meshes++;
    model->meshes = (CLIOMesh**)realloc(model->meshes,
                                        model->num_meshes * sizeof(CLIOMesh*));
    model->meshes[model->num_meshes - 1] = mesh;
}

void cliomodel_add_material(CLIOModel* model, CLmaterial* material,
                            char* name, unsigned int texture_index)
{
    model->num_materials++;

    if (model->materials != NULL)
    {
        model->materials = (CLmaterial**)realloc(
            model->materials, model->num_materials * sizeof(CLmaterial*));
    }
    else
    {
        /* original: fixed 0x4c byte allocation on first add */
        model->materials = (CLmaterial**)malloc(0x4c);
    }
    model->materials[model->num_materials - 1] = material;

    if (model->material_names != NULL)
    {
        model->material_names = (char**)realloc(
            model->material_names, model->num_materials * sizeof(char*));
    }
    else
    {
        model->material_names = (char**)malloc(sizeof *model->material_names);
    }
    model->material_names[model->num_materials - 1] = name;

    if (model->material_texture_indices != NULL)
    {
        model->material_texture_indices = (unsigned int*)realloc(
            model->material_texture_indices,
            model->num_materials * sizeof(unsigned int*));
    }
    else
    {
        model->material_texture_indices = (unsigned int*)malloc(sizeof *model->material_texture_indices);
    }
    model->material_texture_indices[model->num_materials - 1] =
        texture_index;
}

/* ------------------------------------------------------------------ */
/* Sanity testers                                                       */
/* ------------------------------------------------------------------ */

bool clioTestMesh(void* mesh_)
{
    /* MODERNIZED (post-v1.0.0): the original was type-agnostic - it read
     * fixed 32-bit slots (+0x0c/+0x14/+0x24/+0x2c/+0x30) whose MEANING
     * depended on whether the caller passed an intermediate CLIOMesh* or
     * a clean CLmesh*. That is only meaningful on the 32-bit layout,
     * frozen at v1.0.0. The only live caller (clioTestModel) passes a
     * clean CLmesh*, so it is typed as such; in CLmesh terms the checks
     * are exactly: texcoords present iff texture_index != 0xffffffff,
     * and every primitive index < num_vertices. */
    CLmesh*        mesh = (CLmesh*)mesh_;
    bool result = true;
    unsigned int   j, k;

    if (mesh->texcoords != NULL)
    {
        if (mesh->texture_index == 0xFFFFFFFFU)
        {
            if (clioIsEnabled(1))
                printf("%s() : ERROR : mesh contains texcoords but has "
                       "texture_index %u\n", "clioTestMesh",
                       (unsigned int)mesh->texture_index);
            result = false;
        }
    }
    else
    {
        if (mesh->texture_index != 0xFFFFFFFFU)
        {
            if (clioIsEnabled(1))
                printf("%s() : ERROR : mesh has texture_index %u, but no "
                       "texcoords\n", "clioTestMesh",
                       (unsigned int)mesh->texture_index);
            result = false;
        }
    }

    for (j = 0; j < mesh->num_primitivesets; j++)
    {
        CLprimitiveSet* ps = mesh->primitivesets[j];
        for (k = 0; k < ps->num_indices; k++)
        {
            if (ps->indices[k] < mesh->num_vertices)
                continue;
            printf("%s() : ERROR : mesh->primitivesets[%u]->indices[%u] = "
                   "%u, but mesh->num_vertices = %u\n",
                   "clioTestMesh", j, k, ps->indices[k],
                   (unsigned int)mesh->num_vertices);
            result = false;
        }
    }

    return result;
}

bool clioTestModel(void* model_)
{
    /* MODERNIZED (post-v1.0.0): the original read three raw 32-bit words
     * at +0/+4/+8 (context pointer, mesh count, mesh array) - i.e. the
     * 32-bit prefix of struct CLmodel, accessed type-agnostically. Typed
     * now; every live call site passes a CLmodel. Raw-word version frozen
     * at v1.0.0. */
    CLmodel*       m = (CLmodel*)model_;
    bool result = true;
    unsigned int   i;

    if (m->context == 0)
        printf("%s() : ERROR : model has null context pointer\n",
               "clioTestModel");

    for (i = 0; i < m->num_meshes; i++)
    {
        CLmesh* mesh = m->meshes[i];
        if (mesh->context != m->context)
        {
            printf("%s() : ERROR : model->meshes[%u] has invalid context "
                   "pointer %p, should be %p\n", "clioTestModel", i,
                   (void*)mesh->context, (void*)m->context);
            result = false;
        }
    }

    for (i = 0; i < m->num_meshes; i++)
    {
        CLmesh* mesh = m->meshes[i];
        if (!clioTestMesh(mesh))
        {
            if (clioIsEnabled(1))
                printf("%s() : ERROR : model->meshes[%u] failed\n",
                       "clioTestModel", i);
            result = false;
        }
    }

    return result;
}

bool clioTestContext(CLcontext* context)
{
    bool result = true;
    unsigned int i;

    for (i = 0; i < context->num_models; i++)
    {
        CLmodel* model = context->models[i];

        if (model->context != context)
        {
            printf("%s() : ERROR : context->models[%u] has invalid context "
                   "pointer %p, should be %p\n", "clioTestContext", i,
                   (void*)model->context, (void*)context);
            result = false;
        }

        if (!clioTestModel(model))
        {
            if (clioIsEnabled(1))
                printf("%s() : ERROR : context->models[%u] failed\n",
                       "clioTestContext", i);
            result = false;
        }
    }

    return result;
}

/* keep compiler quiet about the cast above matching the prototype */

/* ------------------------------------------------------------------ */
/* Debug printers (internal format; used by loaders and probes)         */
/* ------------------------------------------------------------------ */

void clio_print_mesh(const CLIOMesh* mesh)
{
    unsigned int i;

    printf("mesh->material_index = %u\n", mesh->material_index);
    if (mesh->textured)
        puts("mesh->textured = GL_TRUE");
    else
        puts("mesh->textured = GL_FALSE");
    printf("mesh->texture_index = %u\n", mesh->texture_index);
    printf("mesh->num_vertices = %u\n", mesh->num_vertices);
    for (i = 0; i < mesh->num_vertices; i++)
        printf("%u, ", mesh->vertices[i]);
    putchar('\n');
    printf("mesh->num_colours = %u\n", mesh->num_colours);
    for (i = 0; i < mesh->num_colours; i++)
        clPrintColour(&mesh->colours[i]);
    putchar('\n');
    printf("mesh->num_texcoords = %u\n", mesh->num_texcoords);
    for (i = 0; i < mesh->num_texcoords; i++)
        clPrintTexCoord(&mesh->texcoords[i]);
    putchar('\n');
    puts("mesh->primitiveset");
    clPrintPrimitiveSet(mesh->primitiveset);
    putchar('\n');
}

void clio_print_model(const CLIOModel* del)
{
    unsigned int i;

    printf("del->num_vertices = %u\n", del->num_vertices);
    printf("del->num_meshes = %u\n", del->num_meshes);
    printf("del->num_materials = %u\n", del->num_materials);
    printf("del->num_textures = %u\n", del->num_textures);

    puts("del->vertices");
    for (i = 0; i < del->num_vertices; i++)
        clPrintVertex(&del->vertices[i]);

    puts("del->materials");
    for (i = 0; i < del->num_materials; i++)
        clPrintMaterial(del->materials[i]);

    puts("del->meshes");
    for (i = 0; i < del->num_meshes; i++)
        clio_print_mesh(del->meshes[i]);

    puts("del->material_texture_indices");
    for (i = 0; i < del->num_materials; i++)
        printf("%u, ", del->material_texture_indices[i]);
    putchar('\n');

    puts("del->material_names");
    for (i = 0; i < del->num_materials; i++)
        printf("%s, ", del->material_names[i]);
    putchar('\n');

    printf("del->texture_path:%s\n", del->texture_path);

    for (i = 0; i < del->num_textures; i++)
        puts(del->texture_paths[i]);
}
