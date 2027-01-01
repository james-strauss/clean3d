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
        model->material_names = (char**)malloc(4);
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
        model->material_texture_indices = (unsigned int*)malloc(4);
    }
    model->material_texture_indices[model->num_materials - 1] =
        texture_index;
}

/* ------------------------------------------------------------------ */
/* Sanity testers                                                       */
/* ------------------------------------------------------------------ */

int clioTestMesh(void* mesh_)
{
    /*
     * The original is type-agnostic: it is called with both the
     * intermediate CLIOMesh* and the clean CLmesh*, testing generic
     * slots:
     *   +0x0c  CLIOMesh:num_vertices   / CLmesh:texture_index
     *   +0x14  CLIOMesh:num_colours    / CLmesh:num_vertices
     *   +0x24  CLIOMesh:primitiveset   / CLmesh:texcoords
     *   +0x2c  (beyond CLIOMesh)       / CLmesh:num_primitivesets
     *   +0x30  (beyond CLIOMesh)       / CLmesh:primitivesets
     * Reproduced with raw word access.
     */
    unsigned char* mesh = (unsigned char*)mesh_;
    unsigned char result = 1;
    unsigned int j, k, ps_count, num_vertices;
    CLprimitiveSet** ps_array;

#define SLOT32(o) (*(unsigned int*)(mesh + (o)))

    if (*(void**)(mesh + 0x24) != NULL)
    {
        if (SLOT32(0x0c) == 0xFFFFFFFFU)
        {
            if (clioIsEnabled(1))
                printf("%s() : ERROR : mesh contains texcoords but has "
                       "texture_index %u\n", "clioTestMesh", SLOT32(0x0c));
            result = 0;
        }
    }
    else
    {
        if (SLOT32(0x0c) != 0xFFFFFFFFU)
        {
            if (clioIsEnabled(1))
                printf("%s() : ERROR : mesh has texture_index %u, but no "
                       "texcoords\n", "clioTestMesh", SLOT32(0x0c));
            result = 0;
        }
    }

    ps_count     = SLOT32(0x2c);
    ps_array     = *(CLprimitiveSet***)(mesh + 0x30);
    num_vertices = SLOT32(0x14);

    for (j = 0; j < ps_count; j++)
    {
        CLprimitiveSet* ps = ps_array[j];
        for (k = 0; k < ps->num_indices; k++)
        {
            if (ps->indices[k] < num_vertices)
                continue;
            printf("%s() : ERROR : mesh->primitivesets[%u]->indices[%u] = "
                   "%u, but mesh->num_vertices = %u\n",
                   "clioTestMesh", j, k, ps->indices[k], num_vertices);
            result = 0;
        }
    }

#undef SLOT32

    return result;
}

int clioTestModel(void* model_)
{
    /* The original is type-agnostic: it reads three unsigned words at
     * +0 (a "context pointer"), +4 (mesh count) and +8 (mesh array).
     * It is called both with intermediate CLIOModel* and with clean
     * CLmodel*.  Reproduced with raw word access. */
    unsigned int* m = (unsigned int*)model_;
    unsigned char result = 1;
    unsigned int i;

    if (m[0] == 0)
        printf("%s() : ERROR : model has null context pointer\n",
               "clioTestModel");

    for (i = 0; i < m[1]; i++)
    {
        unsigned int* mesh = (unsigned int*)((void**)m[2])[i];
        if (mesh[0] != m[0])
        {
            printf("%s() : ERROR : model->meshes[%u] has invalid context "
                   "pointer %p, should be %p\n", "clioTestModel", i,
                   (void*)(uintptr_t)mesh[0], (void*)(uintptr_t)m[0]);
            result = 0;
        }
    }

    for (i = 0; i < m[1]; i++)
    {
        CLIOMesh* mesh = ((CLIOMesh**)m[2])[i];
        if (!clioTestMesh(mesh))
        {
            if (clioIsEnabled(1))
                printf("%s() : ERROR : model->meshes[%u] failed\n",
                       "clioTestModel", i);
            result = 0;
        }
    }

    return result;
}

int clioTestContext(CLcontext* context)
{
    unsigned char result = 1;
    unsigned int i;

    for (i = 0; i < context->num_models; i++)
    {
        CLmodel* model = context->models[i];

        if (model->context != context)
        {
            printf("%s() : ERROR : context->models[%u] has invalid context "
                   "pointer %p, should be %p\n", "clioTestContext", i,
                   (void*)model->context, (void*)context);
            result = 0;
        }

        if (!clioTestModel((CLIOModel*)model))
        {
            if (clioIsEnabled(1))
                printf("%s() : ERROR : context->models[%u] failed\n",
                       "clioTestContext", i);
            result = 0;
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
