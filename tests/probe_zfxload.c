#include <stdio.h>
#include <stdlib.h>
#include "cl.h"
#include "clu.h"
#include "clio.h"

int main(int argc, char **argv)
{
    CLcontext *ctx = clDefaultContext(clNewContext());
    CLmodel *m;
    unsigned int i, j;
    if (argc > 2 && argv[2][0] == 'x')
    {
        clEnable(0x10000);
        clioEnable(1);
    }
    m = clio_load_ZFX(ctx, argv[1]);
    if (m == NULL) { printf("MODEL NULL\n"); return 0; }
    printf("nm=%u nmat=%u ntex=%u nmod=%u mctx=%s\n",
           m->num_meshes, ctx->num_materials, ctx->num_textures,
           ctx->num_models, m->context == ctx ? "ctx" : "MISMATCH");
    for (i = 0; i < m->num_meshes; i++)
    {
        CLmesh *mesh = m->meshes[i];
        printf("mesh%u: mat=%u tex=%u tvmode=%u nv=%u nn=%u ntc=%u "
               "nps=%u ctx=%s\n", i, mesh->material_index,
               mesh->texture_index, mesh->texture_env_mode,
               mesh->num_vertices,
               mesh->normals ? mesh->num_vertices : 999,
               mesh->texcoords ? mesh->num_vertices : 999,
               mesh->num_primitivesets,
               mesh->context == ctx ? "ctx" : "MISMATCH");
        if (mesh->vertices)
            for (j = 0; j < mesh->num_vertices; j++)
                printf(" v%u %g %g %g\n", j, mesh->vertices[j].x,
                       mesh->vertices[j].y, mesh->vertices[j].z);
        if (mesh->normals)
            for (j = 0; j < mesh->num_vertices; j++)
                printf(" n%u %g %g %g\n", j, mesh->normals[j].i,
                       mesh->normals[j].j, mesh->normals[j].k);
        if (mesh->texcoords)
            for (j = 0; j < mesh->num_vertices; j++)
                printf(" t%u %g %g\n", j, mesh->texcoords[j].s,
                       mesh->texcoords[j].t);
        for (j = 0; j < mesh->num_primitivesets; j++)
        {
            CLprimitiveSet *ps = mesh->primitivesets[j];
            unsigned int k;
            printf(" ps%u: mode=%u ni=%u idx=", j, ps->mode,
                   ps->num_indices);
            for (k = 0; k < ps->num_indices; k++)
                printf(" %u", ps->indices[k]);
            printf("\n");
        }
    }
    for (i = 0; i < ctx->num_materials; i++)
    {
        CLmaterial *mat = ctx->materials[i];
        printf("mat%u face=%u amb=%g,%g,%g,%g dif=%g,%g,%g,%g "
               "spo=%g,%g,%g,%g emi=%g,%g,%g,%g shin=%g\n",
               i, mat->face,
               mat->ambient.r, mat->ambient.g, mat->ambient.b,
               mat->ambient.a, mat->diffuse.r, mat->diffuse.g,
               mat->diffuse.b, mat->diffuse.a, mat->specular.r,
               mat->specular.g, mat->specular.b, mat->specular.a,
               mat->emission.r, mat->emission.g, mat->emission.b,
               mat->emission.a, mat->shininess);
    }
    for (i = 0; i < ctx->num_textures; i++)
        printf("tex%u: min=%u mag=%u ws=%u wt=%u img=%ux%u\n", i,
               ctx->textures[i]->min_filter, ctx->textures[i]->mag_filter,
               ctx->textures[i]->wrap_s, ctx->textures[i]->wrap_t,
               ctx->textures[i]->image.width,
               ctx->textures[i]->image.height);
    return 0;
}
