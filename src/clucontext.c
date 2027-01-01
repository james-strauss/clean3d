/*
 * clucontext.c - CLU context utilities (reconstructed).
 */
#include "cl.h"
#include "clu.h"

CLcontext* cluContextGenerateNormals(CLcontext* context)
{
    unsigned int i;

    if (context == NULL) return NULL;

    for (i = 0; i < context->num_models; i++)
        if (context->models[i] != NULL)
            context->models[i] = cluModelGenerateNormals(context->models[i]);

    return context;
}
