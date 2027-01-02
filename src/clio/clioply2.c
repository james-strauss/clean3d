/*
 * libCLIO - PLY2 ("ply2"/"PLY2" extension) loader.
 *
 * Reconstructed from libCLIO.so clio_load_PLY2 @ 0x86c4.
 *
 * The internal diagnostics name this reader "clioReadPLY2".  The format
 * is a bare-line format (no PLY header):
 *   line 1: vertex count            (strtol)
 *   line 2: face count              (strtol)
 *   nv lines: "x y z"               (space-strtok, strtod, floats)
 *   nf lines: "a b c"               (strtol)
 *
 * The file layout is reproduced exactly, including a genuine defect in
 * the 2007 original: the parsed face triples are stored through a
 * pointer that is initialised to NULL (so nf > 0 segfaults), and the
 * mesh/primitive-set index arrays that the rest of the pipeline uses
 * are instead filled with identity indices.  PLY2 files with faces
 * were evidently never usable; no .ply2 assets exist in the surviving
 * projects.
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "clio.h"

CLIOModel* clio_load_PLY2(const char* filename)
{
    CLIOModel* model;
    CLIOMesh* mesh;
    char* line;
    char* token;
    FILE* file;
    unsigned int num_faces;
    unsigned int i;
    float* v;
    int* f;

    if (clioIsEnabled(1))
        printf("clioReadPLY2(%s)\n", filename);

    line = (char*)malloc(0x96);

    model = clio_default_model(clio_new_model());
    model->num_meshes = 1;
    model->meshes = (CLIOMesh**)malloc(sizeof *model->meshes);
    mesh = clio_default_mesh(clio_new_mesh());
    mesh->material_index = 0;
    mesh->texture_index = 0xFFFFFFFFU;
    model->meshes[0] = mesh;
    model->num_materials = 1;
    model->materials = (CLmaterial**)malloc(sizeof *model->materials);
    model->materials[0] = clDefaultMaterial(clNewMaterial());
    model->num_textures = 0;

    file = fopen(filename, "r");
    if (file == NULL)
    {
        puts("clioReadPLY2() : Could not open model file");
        exit(1);
    }

    fgets(line, 0x96, file);
    model->num_vertices = (unsigned int)strtol(line, NULL, 10);
    if (clioIsEnabled(1))
        printf("clioReadPLY2() : num_vertices = %u\n", model->num_vertices);

    fgets(line, 0x96, file);
    num_faces = (unsigned int)strtol(line, NULL, 10);
    if (clioIsEnabled(1))
        printf("clioReadPLY2() : num_faces = %u\n", num_faces);

    model->vertices = (CLvertex*)malloc(model->num_vertices * 3 * sizeof(float));
    v = (float*)model->vertices;
    for (i = 0; i < model->num_vertices; i++)
    {
        fgets(line, 0x96, file);
        token = strtok(line, " ");
        v[0] = (float)strtod(token, NULL);
        token = strtok(NULL, " ");
        v[1] = (float)strtod(token, NULL);
        token = strtok(NULL, " ");
        v[2] = (float)strtod(token, NULL);
        v += 3;
    }

    if (num_faces != 0)
    {
        /* Faithful reproduction of the original defect: the face array
         * pointer is never assigned. */
        f = NULL;
        for (i = 0; i < num_faces; i++)
        {
            fgets(line, 0x96, file);
            token = strtok(line, " ");
            f[0] = (int)strtol(token, NULL, 10);
            token = strtok(NULL, " ");
            f[1] = (int)strtol(token, NULL, 10);
            token = strtok(NULL, " ");
            f[2] = (int)strtol(token, NULL, 10);
            f += 3;
        }
    }

    if (fclose(file) != 0)
        puts("clioReadPLY2() : Error closing file");

    mesh->num_vertices = model->num_vertices;
    mesh->vertices = (unsigned int*)malloc(model->num_vertices * sizeof(unsigned int));
    for (i = 0; i < mesh->num_vertices; i++)
        mesh->vertices[i] = i;

    mesh->primitiveset->num_indices = num_faces;
    mesh->primitiveset->indices =
        (unsigned int*)malloc(num_faces * sizeof(unsigned int));
    for (i = 0; i < mesh->primitiveset->num_indices; i++)
        mesh->primitiveset->indices[i] = i;

    free(line);

    return model;
}
