/*
 * clglrender.c - mesh/model/context GL setup, render and display-list
 *                update paths (reconstructed, faithful)
 *
 * Transcribed from the original disassembly.  Faithful details:
 *  - clRenderMesh/clRenderMeshVisible push ONLY GL_CLIENT_VERTEX_ARRAY_BIT
 *    before setting pointers (display lists do not);
 *  - glPushAttrib mask is GL_CURRENT_BIT (1);
 *  - material/texture loads via context indices are unconditional on
 *    the array pointer (index != -1 only);
 *  - texture_env_mode is uploaded with glTexEnvf after converting the
 *    int to float;
 *  - glDrawElements always uses GL_UNSIGNED_INT indices;
 *  - clRenderMeshVisible grouping table (from the original jump table):
 *      GL_LINES -> 2, GL_TRIANGLES -> 3, GL_QUADS -> 4,
 *      POINTS/LINE_LOOP/LINE_STRIP/TRIANGLE_STRIP/TRIANGLE_FAN/
 *      QUAD_STRIP -> 1, any other mode -> whole-set draw gated on
 *      visible[i][0];
 *    group j is drawn when visible[i][j] is non-zero.
 */
#include <GL/gl.h>
#include <cl.h>

static void clRawSetupMesh(const CLmesh* mesh)
{
    if (clIsEnabled(CL_VERTEX_ARRAY) && mesh->vertices != NULL)
    {
        glEnableClientState(GL_VERTEX_ARRAY);
        glVertexPointer(3, GL_FLOAT, 0, mesh->vertices);
    }
    else
    {
        glDisableClientState(GL_VERTEX_ARRAY);
    }

    if (clIsEnabled(CL_COLOUR_ARRAY) && mesh->colours != NULL)
    {
        glEnableClientState(GL_COLOR_ARRAY);
        glColorPointer(4, GL_FLOAT, 0, mesh->colours);
    }
    else
    {
        glDisableClientState(GL_COLOR_ARRAY);
    }

    if (clIsEnabled(CL_NORMAL_ARRAY) && mesh->normals != NULL)
    {
        glEnableClientState(GL_NORMAL_ARRAY);
        glNormalPointer(GL_FLOAT, 0, mesh->normals);
    }
    else
    {
        glDisableClientState(GL_NORMAL_ARRAY);
    }

    if (clIsEnabled(CL_TEXCOORD_ARRAY) && mesh->texcoords != NULL)
    {
        glEnableClientState(GL_TEXTURE_COORD_ARRAY);
        glTexCoordPointer(2, GL_FLOAT, 0, mesh->texcoords);
    }
    else
    {
        glDisableClientState(GL_TEXTURE_COORD_ARRAY);
    }

    if (clIsEnabled(CL_EDGEFLAG_ARRAY) && mesh->edgeflags != NULL)
    {
        glEnableClientState(GL_EDGE_FLAG_ARRAY);
        glEdgeFlagPointer(0, mesh->edgeflags);
    }
    else
    {
        glDisableClientState(GL_EDGE_FLAG_ARRAY);
    }
}

/* shared per-mesh state upload (colour/material/texture/env) */
static void clRawMeshState(const CLmesh* mesh)
{
    unsigned int i;

    glPushAttrib(GL_CURRENT_BIT);

    if (clIsEnabled(CL_COLOURS) && mesh->colour != NULL)
    {
        glColor4fv(&mesh->colour->r);
    }

    if (clIsEnabled(CL_MATERIAL_INDEX) && mesh->material_index != 0xffffffff)
    {
        clLoadMaterial(mesh->context->materials[mesh->material_index]);
    }

    if (clIsEnabled(CL_TEXTURE_INDEX) && mesh->texture_index != 0xffffffff)
    {
        clLoadTexture(mesh->context->textures[mesh->texture_index]);
    }

    if (clIsEnabled(CL_TEXTURE_ENV))
    {
        glTexEnvf(GL_TEXTURE_ENV, GL_TEXTURE_ENV_MODE,
                  (GLfloat)mesh->texture_env_mode);
    }

    for (i = 0; i < mesh->num_primitivesets; i++)
    {
        const CLprimitiveSet* ps = mesh->primitivesets[i];
        glDrawElements(ps->mode, ps->num_indices, GL_UNSIGNED_INT,
                       ps->indices);
    }

    glPopAttrib();
}

void clRenderMesh(const CLmesh* mesh)
{
    if (mesh->display_list != 0)
    {
        glCallList(mesh->display_list);
        return;
    }

    glPushClientAttrib(GL_CLIENT_VERTEX_ARRAY_BIT);
    clRawSetupMesh(mesh);
    clRawMeshState(mesh);
    glPopClientAttrib();
}

void clRenderMeshVisible(const CLmesh* mesh,
                         const GLboolean* const* visible)
{
    unsigned int i;
    unsigned int carry = 0;   /* faithful stack-leak quirk, see below */

    glPushClientAttrib(GL_CLIENT_VERTEX_ARRAY_BIT);
    clRawSetupMesh(mesh);

    glPushAttrib(GL_CURRENT_BIT);

    if (clIsEnabled(CL_COLOURS) && mesh->colour != NULL)
    {
        glColor4fv(&mesh->colour->r);
    }
    if (clIsEnabled(CL_MATERIAL_INDEX) && mesh->material_index != 0xffffffff)
    {
        clLoadMaterial(mesh->context->materials[mesh->material_index]);
    }
    if (clIsEnabled(CL_TEXTURE_INDEX) && mesh->texture_index != 0xffffffff)
    {
        clLoadTexture(mesh->context->textures[mesh->texture_index]);
    }
    if (clIsEnabled(CL_TEXTURE_ENV))
    {
        glTexEnvf(GL_TEXTURE_ENV, GL_TEXTURE_ENV_MODE,
                  (GLfloat)mesh->texture_env_mode);
    }

    for (i = 0; i < mesh->num_primitivesets; i++)
    {
        const CLprimitiveSet* ps = mesh->primitivesets[i];
        const GLboolean* vis = visible[i];
        unsigned int group, groups;

        switch (ps->mode)
        {
            case GL_POINTS: case GL_LINE_LOOP: case GL_LINE_STRIP:
            case GL_TRIANGLE_STRIP: case GL_TRIANGLE_FAN:
            case GL_QUAD_STRIP:
                group = 1;
                break;
            case GL_LINES:
                group = 2;
                break;
            case GL_TRIANGLES:
                group = 3;
                break;
            case GL_QUADS:
                group = 4;
                break;
            default:
                /* faithful quirk: the original tests visible[i][j] with j
                 * being the LEFTOVER group counter from the previous
                 * primitive set's loop (0 before the first group loop) */
                if (vis[carry] != 0)
                {
                    glDrawElements(ps->mode, ps->num_indices,
                                   GL_UNSIGNED_INT, ps->indices);
                }
                continue;
        }

        groups = ps->num_indices / group;
        for (carry = 0; carry < groups; carry++)
        {
            if (vis[carry] != 0)
            {
                glDrawElements(ps->mode, group, GL_UNSIGNED_INT,
                               ps->indices + carry * group);
            }
        }
        /* carry ends at groups - carried into the next iteration */
    }

    glPopAttrib();
    glPopClientAttrib();
}

/* ------------------------------------------------------------------ */

void clUpdateMesh(CLmesh* mesh)
{
    if (clIsEnabled(CL_MESH_DISPLAY_LIST))
    {
        if (mesh->display_list == 0)
        {
            mesh->display_list = glGenLists(1);
        }
        glPushClientAttrib(GL_CLIENT_VERTEX_ARRAY_BIT);
        clRawSetupMesh(mesh);
        glNewList(mesh->display_list, GL_COMPILE);
        clRawMeshState(mesh);
        glEndList();
        glPopClientAttrib();
    }
    else
    {
        glDeleteLists(mesh->display_list, 1);
        mesh->display_list = 0;
    }
}

void clUpdateModel(CLmodel* model)
{
    unsigned int i;

    for (i = 0; i < model->num_meshes; i++)
    {
        clUpdateMesh(model->meshes[i]);
    }
}

void clRenderModel(const CLmodel* model)
{
    unsigned int i;

    for (i = 0; i < model->num_meshes; i++)
    {
        clRenderMesh(model->meshes[i]);
    }
}

void clUpdateContext(CLcontext* context)
{
    unsigned int i;

    for (i = 0; i < context->num_materials; i++)
    {
        clUpdateMaterial(context->materials[i]);
    }
    for (i = 0; i < context->num_textures; i++)
    {
        clUpdateTexture(context->textures[i]);
    }
    for (i = 0; i < context->num_lights; i++)
    {
        clUpdateLight(context->lights[i]);
    }
    for (i = 0; i < context->num_models; i++)
    {
        clUpdateModel(context->models[i]);
    }
}
