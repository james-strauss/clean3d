/*
 * libCLIO - intermediate -> clean model translation.
 *
 * Reconstructed from libCLIO.so clio_translate_model @ 0x3ac4.
 *
 * Converts the loader-built CLIOModel into a clean CLmodel registered on
 * the context:
 *   - every CLIOMesh becomes a fresh CLmesh whose vertices are gathered
 *     through the mesh index array (word-wise 12-byte copies),
 *   - colours / texture coordinates are compacted into flat arrays with
 *     clCopyColour / clCopyTexCoord,
 *   - the primitive set is copied wholesale,
 *   - material and texture references are remapped through the indices
 *     returned by clContextAddMaterial / clContextAddTexture,
 *   - the finished model is added to the context.
 *
 * Faithful quirks:
 *   - clNewMaterial / clNewPrimitiveSet are called with a spurious
 *     (ignored) argument, exactly as the 2007 object code does;
 *   - a texture that fails to load aborts the whole translation and
 *     the function returns NULL, leaking everything built so far;
 *   - the temporary maps are raw mallocs (uninitialised if the source
 *     model references an index the map does not cover).
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "clio.h"

/* MODERNIZED (post-v1.0.0): the 2007 object code passed an extra, always
 * ignored argument to these constructors through cast prototypes
 * (clNewMaterialX / clNewPrimitiveSetX macros lived here). The argument
 * was dead, so the calls are simply direct now; the faithful form is
 * preserved at the v1.0.0 freeze tag. */

CLmodel* clio_translate_model(CLcontext* context, CLIOModel* model)
{
    CLmodel* newmodel;
    unsigned int* material_map;
    unsigned int* texture_map;
    unsigned int i, j;

    if (clioIsEnabled(1))
        printf("%s() : START\n", "clio_translate_model");

    newmodel = clDefaultModel(clNewModel());

    if (clioIsEnabled(1))
        printf("%s() : add %u materials\n", "clio_translate_model",
               model->num_materials);

    material_map = (unsigned int*)malloc(model->num_materials * sizeof(unsigned int));

    if (clioIsEnabled(1))
        printf("%s() : malloced\n", "clio_translate_model");

    for (i = 0; i < model->num_materials; i++)
    {
        if (clioIsEnabled(1))
            printf("%s() : material %u\n", "clio_translate_model", i);
        material_map[i] = (unsigned int)clContextAddMaterial(context,
            clCopyMaterial(clNewMaterial(), model->materials[i]));
    }

    if (clioIsEnabled(1))
        printf("%s() : add %u textures\n", "clio_translate_model",
               model->num_textures);

    texture_map = NULL;
    if (model->num_textures != 0)
    {
        texture_map = (unsigned int*)malloc(model->num_textures * sizeof(unsigned int));
        for (i = 0; i < model->num_textures; i++)
        {
            CLtexture* texture = clioLoadTexture(model->texture_paths[i]);
            if (texture == NULL)
            {
                printf("%s() : problem loading texture : %s\n",
                       "clio_translate_model", model->texture_paths[i]);
                return NULL;
            }
            texture_map[i] = (unsigned int)clContextAddTexture(context, texture);
        }
    }

    if (clioIsEnabled(1))
        printf("%s() : add %u meshes\n", "clio_translate_model",
               model->num_meshes);

    for (i = 0; i < model->num_meshes; i++)
    {
        CLIOMesh* m = model->meshes[i];
        CLmesh* newmesh = clDefaultMesh(clNewMesh());

        if (m->material_index != 0xFFFFFFFFU)
            newmesh->material_index = material_map[m->material_index];

        if (model->material_texture_indices != NULL &&
            m->material_index != 0xFFFFFFFFU &&
            model->material_texture_indices[m->material_index] != 0xFFFFFFFFU)
            newmesh->texture_index =
                texture_map[model->material_texture_indices[m->material_index]];

        newmesh->num_vertices = m->num_vertices;
        newmesh->vertices =
            (CLvertex*)malloc(m->num_vertices * sizeof(CLvertex));
        for (j = 0; j < m->num_vertices; j++)
        {
            CLvertex* src = &model->vertices[m->vertices[j]];
            CLvertex* dst = &newmesh->vertices[j];
            /* original copies three raw words, no FPU */
            ((unsigned int*)dst)[0] = ((unsigned int*)src)[0];
            ((unsigned int*)dst)[1] = ((unsigned int*)src)[1];
            ((unsigned int*)dst)[2] = ((unsigned int*)src)[2];
        }

        if (m->num_colours != 0)
        {
            newmesh->colours =
                (CLcolour*)malloc(m->num_colours * sizeof(CLcolour));
            for (j = 0; j < m->num_colours; j++)
                clCopyColour(&newmesh->colours[j], &m->colours[j]);
        }

        if (m->num_texcoords != 0)
        {
            newmesh->texcoords =
                (CLtexcoord*)malloc(m->num_texcoords * sizeof(CLtexcoord));
            for (j = 0; j < m->num_texcoords; j++)
                clCopyTexCoord(&newmesh->texcoords[j], &m->texcoords[j]);
        }

        clMeshAddPrimitiveSet(newmesh,
            clCopyPrimitiveSet(
                clDefaultPrimitiveSet(clNewPrimitiveSet()),
                m->primitiveset));

        clModelAddMesh(newmodel, newmesh);
    }

    if (clioIsEnabled(1))
        printf("%s() : add model to context\n", "clio_translate_model");

    clContextAddModel(context, newmodel);

    free(material_map);
    free(texture_map);

    if (clioIsEnabled(1))
        printf("%s() : END\n", "clio_translate_model");

    return newmodel;
}
