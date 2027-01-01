/*
 * clurender.c - CLU rendering (reconstructed).
 */
#include "GL/gl.h"
#include "cl.h"
#include "clu.h"

void cluRenderMesh(CLmesh* mesh)
{
    glPushAttrib(0x2000 /* GL_ENABLE_BIT */);
    clIsEnabled(0x110 /* GL_LIGHTING */);
    clIsEnabled(0x460 /* GL_FOG */);
    clRenderMesh(mesh);
    glPopAttrib();
}

void cluRenderModel(CLmodel* model)
{
    unsigned int i;
    if (model == NULL) return;
    for (i = 0; i < model->num_meshes; i++)
        if (model->meshes[i] != NULL)
            cluRenderMesh(model->meshes[i]);
}
