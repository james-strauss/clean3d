/*
 * equiv_gl.c - GL-bound libCL equivalence battery (trace-diffed).
 *
 * Link the SAME source against the original 2007 libCL and against the
 * reconstruction, both against the recording mock GL, and diff stdout.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <GL/gl.h>
#include <cl.h>
#include <clu.h>

static CLmesh* make_mesh(int with_arrays, int n_ps)
{
    CLmesh* m = clNewMesh();
    int i;
    m->material_index = 0xffffffff;
    m->texture_index  = 0xffffffff;
    for (i = 0; i < 4; i++)
    {
        CLvertex v; CLcolour c; CLnormal n; CLtexcoord t;
        cluSetVertex(&v, (float)i, (float)(i * 2), (float)(i + 1));
        cluSetColour(&c, 0.1f * i, 0.2f, 0.3f, 1.0f);
        cluSetNormal(&n, 0.0f, 1.0f, (float)i * 0.1f);
        t.s = 0.25f * i; t.t = 0.5f;
        if (with_arrays) clMeshAddVertex(m, &v, &c, &n, &t, NULL);
        else             clMeshAddVertex(m, &v, NULL, NULL, NULL, NULL);
    }
    /* edgeflags: add manually so the array exists */
    if (with_arrays)
    {
        m->edgeflags = (CLedgeflag*) malloc(m->num_vertices * sizeof(CLedgeflag));
        for (i = 0; i < (int)m->num_vertices; i++) m->edgeflags[i] = (i & 1) ? 1 : 0;
    }
    for (i = 0; i < n_ps; i++)
    {
        CLprimitiveSet* ps = clNewPrimitiveSet();
        static const GLenum modes[] = { GL_TRIANGLES, GL_LINES, 0x1234,
                                        GL_TRIANGLE_STRIP, GL_POINTS, GL_QUADS };
        static const int counts[]   = { 3, 2, 3, 4, 3, 8 };
        int k;
        ps->mode = modes[i % 6];
        ps->num_indices = counts[i % 6];
        if (ps->num_indices > (int)m->num_vertices && modes[i % 6] != 0x1234)
            ps->num_indices = m->num_vertices;
        ps->indices = (GLuint*) malloc(ps->num_indices * sizeof(GLuint));
        for (k = 0; k < (int)ps->num_indices; k++) ps->indices[k] = (GLuint)k;
        clMeshAddPrimitiveSet(m, ps);
    }
    return m;
}

static CLtexture* make_texture(void)
{
    CLtexture* t = clNewTexture();
    clDefaultTexture(t);
    t->image.width = 2; t->image.height = 2;
    t->image.data = malloc(16);
    memset(t->image.data, 0x3C, 16);
    return t;
}

static void sec_lights(void)
{
    CLlight* l = clNewLight();
    clDefaultLight(l);
    printf("-- update (flag on)\n"); clUpdateLight(l);
    printf("-- load (uses list)\n"); clLoadLight(l);
    printf("-- disable, update (delete)\n"); clDisable(1); clUpdateLight(l);
    printf("-- load raw\n"); clLoadLight(l);
    printf("-- enable, update (regen)\n"); clEnable(1); clUpdateLight(l);
    printf("-- load\n"); clLoadLight(l);
    /* light with custom id and no display list */
    {
        CLlight l2;
        memset(&l2, 0, sizeof l2);
        clDefaultLight(&l2); l2.id = GL_LIGHT3; l2.display_list = 0;
        clDisable(1);
        printf("-- raw light3 (id offset)\n"); clLoadLight(&l2);
    }
}

static void sec_materials(void)
{
    CLmaterial* m = clNewMaterial();
    clDefaultMaterial(m);
    printf("-- update (flag on)\n"); clUpdateMaterial(m);
    printf("-- load (list)\n"); clLoadMaterial(m);
    printf("-- disable, update\n"); clDisable(2); clUpdateMaterial(m);
    printf("-- load raw\n"); clLoadMaterial(m);
    {
        CLmaterial m2; memset(&m2, 0, sizeof m2);
        clDefaultMaterial(&m2);
        m2.face = GL_FRONT_AND_BACK; m2.shininess = 64.0f; m2.display_list = 0;
        printf("-- raw front_and_back\n"); clLoadMaterial(&m2);
    }
}

static void sec_textures(void)
{
    CLtexture* t = make_texture();
    printf("-- update (on, nearest)\n"); clUpdateTexture(t);
    printf("-- load (binds obj)\n"); clLoadTexture(t);
    printf("-- mipmap filter update\n");
    t->min_filter = GL_LINEAR_MIPMAP_LINEAR;
    clUpdateTexture(t);
    printf("-- disable, update (delete)\n"); clDisable(4); clUpdateTexture(t);
    printf("-- load with obj 0 (bind 0 + upload)\n"); clLoadTexture(t);
    printf("-- enable, update regen\n"); clEnable(4); clUpdateTexture(t);
    printf("-- load again\n"); clLoadTexture(t);
}

static void sec_drawimage(void)
{
    CLimage im;
    memset(&im, 0, sizeof im);
    clDefaultImage(&im);
    printf("-- default 2x2\n"); clDrawImage(&im);
    im.width = 3; im.height = 1; im.format = GL_LUMINANCE; im.type = GL_UNSIGNED_BYTE;
    printf("-- 3x1 luminance\n"); clDrawImage(&im);
}

static void sec_printenum(void)
{
    unsigned int v;
    v = 0x00000000u; printf("e0: "); clPrintEnum(&v);
    v = 0x000000A5u; printf("e1: "); clPrintEnum(&v);
    v = 0x000000FFu; printf("e2: "); clPrintEnum(&v);
    v = 0xDEADB347u; printf("e3: "); clPrintEnum(&v);
}

static void sec_rendermesh(void)
{
    CLcontext* ctx = clNewContext();
    CLmesh* m = make_mesh(1, 2);   /* TRIANGLES + LINES */
    CLmaterial* mat = clNewMaterial(); clDefaultMaterial(mat);
    CLtexture* tex = make_texture();

    clContextAddMaterial(ctx, mat);
    clContextAddTexture(ctx, tex);
    m->context = ctx;
    m->material_index = 0;
    m->texture_index = 0;
    m->texture_env_mode = GL_DECAL;
    m->colour = (CLcolour*) malloc(sizeof(CLcolour));
    cluSetColour(m->colour, 0.25f, 0.5f, 0.75f, 0.5f);

    printf("-- render, no dl (full state on)\n"); clRenderMesh(m);
    printf("-- update mesh (build dl)\n"); clUpdateMesh(m);
    printf("-- render (call list)\n"); clRenderMesh(m);
    printf("-- disable colours+env, render dl again (dl replay unchanged)\n");
    clDisable(0x48); clRenderMesh(m);
    printf("-- disable dl flag, update (delete), render inline\n");
    clDisable(0x1000); clUpdateMesh(m); clRenderMesh(m);
    printf("-- all features off, render inline\n");
    clDisable(0xFFFFFFFFu); clRenderMesh(m);
    printf("-- minimal arrays only (vertex)\n");
    clEnable(CL_VERTEX_ARRAY);
    {
        CLmesh* m2 = make_mesh(0, 1);   /* vertices only, TRIANGLES */
        m2->colour = NULL;
        clRenderMesh(m2);
    }
    printf("-- mesh visible\n");
    clEnable(0xFFFFFFFFu);
    {
        CLmesh* mv = make_mesh(1, 6);   /* all six modes incl 0x1234 */
        GLboolean g1[] = {1,0,1};
        GLboolean g2[] = {1,1};
        GLboolean g3[] = {0,1,1};
        GLboolean g4[] = {1,1,0,0};
        GLboolean g5[] = {0,1,0};
        GLboolean g6[] = {1,0};
        const GLboolean* vis[6];
        vis[0]=g1; vis[1]=g2; vis[2]=g3; vis[3]=g4; vis[4]=g5; vis[5]=g6;
        mv->context = ctx; mv->material_index = 0; mv->texture_index = 0;
        clRenderMeshVisible(mv, vis);
    }
    printf("-- mesh visible, features off\n");
    clDisable(0xFFFFFFFFu);
    {
        CLmesh* mv = make_mesh(1, 6);
        GLboolean g1[] = {1,0,1};
        const GLboolean* vis[6]; int i;
        for (i = 0; i < 6; i++) vis[i] = g1;
        mv->context = ctx; mv->material_index = 5; /* out of bounds index! */
        mv->material_index = 0xffffffff; mv->texture_index = 0xffffffff;
        clRenderMeshVisible(mv, vis);
        (void)i;
    }
    clEnable(0xFFFFFFFFu);
}

static void sec_context(void)
{
    CLcontext* ctx = clNewContext();
    CLmodel* mod = clNewModel();
    CLmesh* m1 = make_mesh(1, 1);
    CLmesh* m2 = make_mesh(1, 1);
    m2->display_list = 0x999;    /* pretend prebuilt list */
    clContextAddMaterial(ctx, clNewMaterial());
    clContextAddTexture(ctx, make_texture());
    clContextAddLight(ctx, clNewLight());
    clContextAddModel(ctx, mod);
    clModelAddMesh(mod, m1);
    clModelAddMesh(mod, m2);
    printf("-- update context (all on)\n"); clUpdateContext(ctx);
    printf("-- render model (m2 has dl)\n"); clRenderModel(mod);
    printf("-- update context (all off)\n"); clDisable(0xFFFFFFFFu);
    clUpdateContext(ctx);
    printf("-- render model inline\n"); clRenderModel(mod);
    printf("-- empty context/model\n");
    { CLcontext* e = clNewContext(); CLmodel* em = clNewModel();
      clEnable(0xFFFFFFFFu);
      clUpdateContext(e); clUpdateModel(em); clRenderModel(em); }
}

int main(void)
{
    printf("== lights ==\n");   sec_lights();
    printf("== materials ==\n");sec_materials();
    printf("== textures ==\n"); sec_textures();
    printf("== drawimage ==\n");sec_drawimage();
    printf("== printenum ==\n");sec_printenum();
    printf("== rendermesh ==\n");sec_rendermesh();
    printf("== context ==\n");  sec_context();
    printf("== done ==\n");
    return 0;
}
