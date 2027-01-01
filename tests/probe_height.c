/*
 * probe_height.c - clioLoadHeightmap equivalence probe.
 *
 * Loads a heightmap image through libCLIO and dumps every vertex,
 * texcoord-free summary and the full index list of the resulting
 * CLmodel.  Raw pointers are never printed.
 */

#include <stdio.h>

#include "cl.h"
#include "clio.h"

int main(int argc, char** argv)
{
    CLcontext context;
    CLmodel* model;
    unsigned int i, j;

    setbuf(stdout, NULL);

    clDefaultContext(clInitContext(&context));

    model = clioLoadHeightmap(&context, argv[argc - 1]);

    printf("model=%s nm=%u\n", model ? "nonnull" : "null",
           model ? model->num_meshes : 0u);
    if (model == NULL)
        return 0;

    for (i = 0; i < model->num_meshes; i++)
    {
        CLmesh* mesh = model->meshes[i];
        printf("mesh%u nv=%u nps=%u mi=%u ti=%u\n", i,
               mesh->num_vertices, mesh->num_primitivesets,
               mesh->material_index, mesh->texture_index);
        for (j = 0; j < mesh->num_vertices; j++)
        {
            printf(" v%u=(%g,%g,%g)\n", j, mesh->vertices[j].x,
                   mesh->vertices[j].y, mesh->vertices[j].z);
            if (j < 8 || j % 1009 == 0 || mesh->num_vertices - j <= 4)
                printf(" t%u=(%g,%g)\n", j, mesh->texcoords[j].s,
                       mesh->texcoords[j].t);
        }
        for (j = 0; j < mesh->num_primitivesets; j++)
        {
            CLprimitiveSet* ps = mesh->primitivesets[j];
            unsigned int k;
            printf(" ps%u mode=%x ni=%u idx=", j, ps->mode,
                   ps->num_indices);
            for (k = 0; k < ps->num_indices; k++)
                printf("%u,", ps->indices[k]);
            printf("\n");
        }
    }

    return 0;
}
