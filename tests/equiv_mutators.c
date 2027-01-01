/*
 * equiv_mutators.c - phase 2 equivalence battery.
 *
 * Exercises clEnable/clDisable/clIsEnabled, mesh vertex/primitiveset
 * mutators (with non-empty print output), model/context add functions,
 * and the clMeshOpaque/clMeshTranslucent predicates.
 *
 * Determinism notes:
 *  - vertex arrays are always fully specified so no printed slot is
 *    ever uninitialised heap;
 *  - attribute arrays that would receive a default-over-uninitialised
 *    slot are only triggered where BOTH libraries perform identical
 *    allocation sequences (they run the same call sequence), and the
 *    values are printed via the default path we reproduce; fresh
 *    slots from realloc of fresh mallocs are zero pages under glibc
 *    for these sizes, so clDefault* output matches.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <cl.h>
#include <clu.h>

static void states(void)
{
    int feature;
    printf("default enabled:");
    for (feature = 1; feature < 0x20000; feature <<= 1)
    {
        printf(" %d", clIsEnabled(feature));
    }
    printf("\n");

    clEnable(CL_VERBOSE);
    printf("after enable verbose: %d\n", clIsEnabled(CL_VERBOSE));
    clDisable(CL_VERBOSE);
    printf("after disable verbose: %d\n", clIsEnabled(CL_VERBOSE));
    clDisable(0x2);   /* CL_MATERIAL (default-enabled) */
    printf("after disable 0x2: %d\n", clIsEnabled(0x2));
    clEnable(0x2);
    printf("after re-enable 0x2: %d\n", clIsEnabled(0x2));
}

static void mesh_vertices(void)
{
    CLmesh mesh;
    CLvertex v; CLcolour c; CLnormal n; CLtexcoord t; CLedgeflag e;
    int i;

    memset(&mesh, 0, sizeof(mesh));
    clDefaultMesh(&mesh);

    for (i = 0; i < 3; i++)
    {
        int idx;
        cluSetVertex(&v, (float) i, (float) (i + 1), (float) (i + 2));
        cluSetColour(&c, i * 0.1f, i * 0.2f, i * 0.3f, 1.0f);
        cluSetNormal(&n, 0.0f, 0.0f, 1.0f);
        t.s = i * 0.5f; t.t = 1.0f - i * 0.5f;
        e = (CLedgeflag) i;
        idx = clMeshAddVertex(&mesh, &v, &c, &n, &t, &e);
        printf("added vertex idx=%d\n", idx);
        clPrintMesh(&mesh);
    }

    printf("-- remove vertex 1 --\n");
    printf("removed: %d\n", clMeshRemoveVertex(&mesh, 1));
    clPrintMesh(&mesh);

    printf("-- remove out of range --\n");
    printf("removed: %d\n", clMeshRemoveVertex(&mesh, 9));
    clPrintMesh(&mesh);

    clClearMesh(&mesh);   /* stack struct: clear only (clDeleteMesh would free() it) */

    /* vertices-only mesh (attribute arrays never allocated) */
    memset(&mesh, 0, sizeof(mesh));
    clDefaultMesh(&mesh);
    cluSetVertex(&v, 7.0f, 8.0f, 9.0f);
    clMeshAddVertex(&mesh, &v, NULL, NULL, NULL, NULL);
    clPrintMesh(&mesh);
    clClearMesh(&mesh);
}

static void mesh_primitivesets(void)
{
    CLmesh mesh;
    CLprimitiveSet* ps1 = clNewPrimitiveSet();
    CLprimitiveSet* ps2 = clNewPrimitiveSet();
    unsigned int* idx1 = (unsigned int*) malloc(3 * sizeof(unsigned int));
    unsigned int* idx2 = (unsigned int*) malloc(2 * sizeof(unsigned int));

    idx1[0] = 5; idx1[1] = 2; idx1[2] = 9;
    idx2[0] = 0; idx2[1] = 1;

    memset(&mesh, 0, sizeof(mesh));
    clDefaultMesh(&mesh);

    memset(ps1, 0, sizeof(*ps1));
    clDefaultPrimitiveSet(ps1);
    ps1->mode = GL_TRIANGLES;
    ps1->num_indices = 3;
    ps1->indices = idx1;

    memset(ps2, 0, sizeof(*ps2));
    clDefaultPrimitiveSet(ps2);
    ps2->mode = GL_TRIANGLE_STRIP;
    ps2->num_indices = 2;
    ps2->indices = idx2;

    clPrintPrimitiveSet(ps1);
    clPrintPrimitiveSet(ps2);

    printf("add ps1: %d\n", clMeshAddPrimitiveSet(&mesh, ps1));
    printf("add ps1 dup: %d\n", clMeshAddPrimitiveSet(&mesh, ps1));
    printf("add ps2: %d\n", clMeshAddPrimitiveSet(&mesh, ps2));
    clPrintMesh(&mesh);

    printf("remove ps 0: %d\n", clMeshRemovePrimitiveSet(&mesh, 0));
    clPrintMesh(&mesh);

    /* clear deletes ps2 (still in mesh); ps1 was removed, we own it.
     * NOTE: original clClearPrimitiveSet frees ps->indices unconditionally,
     * so the indices arrays must be heap-allocated. */
    clClearMesh(&mesh);
    clDeletePrimitiveSet(ps1);
}

static void containers(void)
{
    CLcontext* ctx = clNewContext();
    CLmaterial* mat = clNewMaterial();
    CLlight* light = clNewLight();
    CLmodel* model = clNewModel();
    CLmesh* mesh = clNewMesh();
    CLvertex v;

    memset(mat, 0, sizeof(*mat));   clDefaultMaterial(mat);
    memset(light, 0, sizeof(*light));
    /* light default clears via glDeleteLists(display_list,1): display_list
     * is zero here; a context-less glDeleteLists(0,1) is a silent no-op */
    clDefaultLight(light);
    memset(mesh, 0, sizeof(*mesh)); clDefaultMesh(mesh);
    memset(model, 0, sizeof(*model)); clDefaultModel(model);
    printf("ctx dump: nm=%u mat=%p nt=%u nl=%u nom=%u\n",
           ctx->num_materials, (void*) ctx->materials,
           ctx->num_textures, ctx->num_lights, ctx->num_models);

    cluSetVertex(&v, 1.0f, 2.0f, 3.0f);
    clMeshAddVertex(mesh, &v, NULL, NULL, NULL, NULL);

    printf("add material: %d\n", clContextAddMaterial(ctx, mat));
    printf("add material dup: %d\n", clContextAddMaterial(ctx, mat));
    printf("add light: %d\n", clContextAddLight(ctx, light));
    printf("add model: %d\n", clContextAddModel(ctx, model));
    printf("add mesh: %d\n", clModelAddMesh(model, mesh));
    printf("add mesh dup: %d\n", clModelAddMesh(model, mesh));

    printf("context num_materials=%u num_lights=%u num_models=%u\n",
           ctx->num_materials, ctx->num_lights, ctx->num_models);
    printf("model num_meshes=%u\n", model->num_meshes);

    clPrintContextSummary(ctx);
    clPrintContext(ctx);
    clPrintModelSummary(model);
    clPrintModel(model);

    clDeleteContext(ctx);   /* deletes mat, light, model -> model deletes mesh */
}

static void predicates(void)
{
    CLcontext* ctx = clNewContext();
    CLmaterial* mat = clNewMaterial();
    CLmesh mesh;
    CLcolour col;
    int i;
    static const int combos[][3] = {
        { 1, 0, 0 }, { 0, 1, 0 }, { 0, 0, 1 }, { 1, 1, 0 }, { 0, 1, 1 }, { 0, 0, 0 }
    };

    memset(ctx, 0, sizeof(*ctx)); clDefaultContext(ctx);
    memset(mat, 0, sizeof(*mat)); clDefaultMaterial(mat);
    memset(&mesh, 0, sizeof(mesh)); clDefaultMesh(&mesh);
    mesh.context = ctx;
    clContextAddMaterial(ctx, mat);

    for (i = 0; i < 6; i++)
    {
        /* set ONLY the three relevant feature bits */
        clEnable(CL_TEXTURE_INDEX); clEnable(CL_MATERIAL_INDEX); clEnable(CL_COLOURS);
        if (!combos[i][0]) clDisable(CL_TEXTURE_INDEX);
        if (!combos[i][1]) clDisable(CL_MATERIAL_INDEX);
        if (!combos[i][2]) clDisable(CL_COLOURS);

        printf("combo %d: default mesh opaque=%d translucent=%d\n",
               i, clMeshOpaque(&mesh), clMeshTranslucent(&mesh));

        mesh.material_index = 0;   /* materials[0].diffuse.a == 1.0 */
        printf("combo %d: material-index opaque=%d translucent=%d\n",
               i, clMeshOpaque(&mesh), clMeshTranslucent(&mesh));

        mat->diffuse.a = 0.5f;
        printf("combo %d: alpha=0.5 opaque=%d translucent=%d\n",
               i, clMeshOpaque(&mesh), clMeshTranslucent(&mesh));
        mat->diffuse.a = 1.0f;

        mesh.material_index = 0xffffffff;
        mesh.texture_index = 0;      /* textured quirk path */
        printf("combo %d: textured opaque=%d translucent=%d\n",
               i, clMeshOpaque(&mesh), clMeshTranslucent(&mesh));
        mesh.texture_index = 0xffffffff;

        cluSetColour(&col, 1.0f, 1.0f, 1.0f, 0.25f);
        mesh.colour = &col;
        printf("combo %d: colour a=0.25 opaque=%d translucent=%d\n",
               i, clMeshOpaque(&mesh), clMeshTranslucent(&mesh));
        mesh.colour = NULL;
    }

    clDeleteContext(ctx);   /* deletes mat */
    clClearMesh(&mesh);
}

static void copies(void)
{
    CLvertex v, w;
    CLimage* im;
    CLimage im2;
    CLprimitiveSet* ps;
    CLprimitiveSet ps2;
    CLmesh* m;
    CLmesh* mc;
    CLmodel* mod;
    CLmodel* modc;
    CLlight* li;
    CLlight li2;
    CLmaterial* ma;
    CLmaterial ma2;
    CLtexture* tx;
    CLtexture tx2;
    CLcontext* ctxA;
    CLcontext ctxB;
    CLcontext* ctxC;

    /* scalar copy NULL semantics (return value!) */
    cluSetVertex(&v, 1.0f, 2.0f, 3.0f);
    printf("copy ok: %d\n", clCopyVertex(&w, &v) == &w);
    printf("null dst: %d\n", clCopyVertex(NULL, &v) == NULL);
    printf("null src: %d\n", clCopyVertex(&w, NULL) == NULL);
    clPrintVertex(&w);

    /* image deep copy */
    im = clNewImage();
    im->width = 2; im->height = 2;
    im->format = GL_RGBA; im->type = GL_UNSIGNED_BYTE;
    im->data = malloc(clImageDataSize(im));
    memset(im->data, 0xAB, clImageDataSize(im));
    printf("imgsize: %u\n", clImageDataSize(im));
    memset(&im2, 0, sizeof(im2));
    clInitImage(&im2);
    clCopyImage(&im2, im);
    clPrintImage(&im2);
    printf("imgdata: %02x %02x\n",
           ((unsigned char*) im2.data)[0],
           ((unsigned char*) im2.data)[clImageDataSize(im) - 1]);
    free(im2.data); im2.data = NULL;
    clDeleteImage(im);

    /* primitiveset deep copy */
    ps = clNewPrimitiveSet();
    ps->mode = GL_TRIANGLES;
    ps->num_indices = 3;
    ps->indices = (unsigned int*) malloc(3 * sizeof(unsigned int));
    ps->indices[0] = 7; ps->indices[1] = 8; ps->indices[2] = 9;
    memset(&ps2, 0, sizeof(ps2));
    clInitPrimitiveSet(&ps2);
    clCopyPrimitiveSet(&ps2, ps);
    clPrintPrimitiveSet(&ps2);
    printf("ps arrays differ: %d\n", ps2.indices != ps->indices);
    free(ps->indices);
    ps->indices = NULL;   /* our copy owns its own array; avoid double free */
    free(ps2.indices);
    clDeletePrimitiveSet(ps);

    /* mesh deep copy (display_list must reset to 0).
     * NOTE: we deliberately pass edgeflag = NULL here. The original
     * clCopyMesh memcpy's num_vertices * 16 bytes into its
     * malloc(num_vertices) edgeflags buffer (faithfully reproduced in
     * src/cl/clcopy.c); exercising that path corrupts the heap in ways
     * whose downstream malloc behaviour is not stably comparable. */
    m = clNewMesh();
    {
        CLcolour c; CLnormal n; CLtexcoord t;
        int i;
        for (i = 0; i < 2; i++)
        {
            cluSetVertex(&v, (float) i, 0.0f, 0.0f);
            cluSetColour(&c, 1.0f, 0.0f, 0.0f, 1.0f);
            cluSetNormal(&n, 0.0f, 1.0f, 0.0f);
            t.s = 0.25f; t.t = 0.75f;
            clMeshAddVertex(m, &v, &c, &n, &t, NULL);
        }
    }
    m->colour = (CLcolour*) malloc(sizeof(CLcolour));
    cluSetColour(m->colour, 0.5f, 0.5f, 0.5f, 1.0f);
    m->material_index = 7;
    m->display_list = 999;
    mc = clNewMesh();
    clCopyMesh(mc, m);
    clPrintMesh(mc);
    printf("colour ptrs differ: %d\n", mc->colour != m->colour);
    printf("delta mc-colour vs m-colour: %ld\n",
           (long)((char*) mc->colour - (char*) m->colour));
    printf("delta mc-colour vs mc-colours0: %ld\n",
           (long)((char*) mc->colour - (char*) mc->colours));
    printf("delta mc-colours vs m-colours: %ld\n",
           (long)((char*) mc->colours - (char*) m->colours));
    clDeleteMesh(mc);
    clDeleteMesh(m);

    /* model deep copy */
    mod = clNewModel();
    modc = clNewModel();
    clModelAddMesh(mod, m ? clNewMesh() : NULL);
    {
        CLmesh* mm = clNewMesh();
        cluSetVertex(&v, 4.0f, 5.0f, 6.0f);
        clMeshAddVertex(mm, &v, NULL, NULL, NULL, NULL);
        /* reuse: add a fresh mesh with content */
        clModelAddMesh(mod, mm);
    }
    clCopyModel(modc, mod);
    clPrintModelSummary(modc);
    printf("modc num_meshes=%u differ=%d\n", modc->num_meshes,
           modc->meshes != mod->meshes);
    clDeleteModel(modc);
    clDeleteModel(mod);

    /* light/material copy: display_list must reset to 0.
     * (clDefault* applied so the copy sources are FULLY defined -
     * clNew* is zero-init but the heap chunk may carry unreferenced
     * leftovers from libGL/Mesa allocations in full-run heap state) */
    li = clNewLight();
    clDefaultLight(li);
    li->id = 3;
    li->display_list = 123;
    li->position[3] = 1.0f;
    memset(&li2, 0, sizeof(li2));
    clInitLight(&li2);
    clCopyLight(&li2, li);
    clPrintLight(&li2);
    clDeleteLight(li);

    ma = clNewMaterial();
    clDefaultMaterial(ma);
    ma->display_list = 55;
    memset(&ma2, 0, sizeof(ma2));
    clInitMaterial(&ma2);
    clCopyMaterial(&ma2, ma);
    clPrintMaterial(&ma2);
    clDeleteMaterial(ma);

    /* texture copy (with the original's shared-pointer handling; src->data
     * is nulled after the copy since the inner clCopyImage frees it) */
    tx = clNewTexture();
    tx->image.width = 2; tx->image.height = 2;
    tx->image.format = GL_RGBA; tx->image.type = GL_UNSIGNED_BYTE;
    tx->image.data = malloc(16);
    memset(tx->image.data, 0xCD, 16);
    tx->texture_object = 42;
    memset(&tx2, 0, sizeof(tx2));
    clInitTexture(&tx2);
    clCopyTexture(&tx2, tx);
    printf("tx obj reset: %u\n", tx2.texture_object);
    tx->image.data = NULL;   /* freed by the copy's inner clear (quirk) */
    free(tx2.image.data); tx2.image.data = NULL;
    clDeleteTexture(tx);

    /* context copy: dst only CLEARED; new context returned */
    ctxA = clNewContext();
    clContextAddMaterial(ctxA, clNewMaterial());
    clContextAddLight(ctxA, clNewLight());
    memset(&ctxB, 0, sizeof(ctxB));
    clInitContext(&ctxB);
    clContextAddMaterial(&ctxB, clNewMaterial());   /* to be cleared away */
    ctxC = clCopyContext(&ctxB, ctxA);
    printf("ctxC != &ctxB: %d\n", ctxC != &ctxB);
    printf("ctxB emptied: %u\n", ctxB.num_materials);
    printf("ctxC counts: %u %u\n", ctxC->num_materials, ctxC->num_lights);
    clPrintContextSummary(ctxC);
    clDeleteContext(ctxC);
    clDeleteContext(ctxA);
    /* ctxB already cleared; nothing owned */
}

/* ------------------------------------------------------------------ */
/* binary IO: format bytes (pointer words masked) + round-trip print   */

static void dump_masked(FILE* f, const long* offs, int n_off)
{
    long sz = ftell(f);
    unsigned char b[8192];
    size_t n;
    int o;
    rewind(f);
    n = fread(b, 1, sizeof b, f);
    for (o = 0; o < n_off; o++)
    {
        long p = offs[o];
        if (p + 3 < (long)n) { b[p] = b[p+1] = b[p+2] = b[p+3] = 'P'; }
    }
    printf("size=%lu:", (unsigned long)n);
    for (n = 0; n < (size_t)sz && n < sizeof b; n++) printf(" %02x", b[n]);
    printf("\n");
    rewind(f);
}

static void io_scalars(void)
{
    FILE* f;
    CLvertex v, v2; CLcolour c, c2; CLnormal n, n2; CLtexcoord t, t2;
    CLedgeflag e, e2; CLmatrix m, m2;

    cluSetVertex(&v, 1.5f, 2.5f, 3.5f);
    cluSetColour(&c, 0.25f, 0.5f, 0.75f, 1.0f);
    cluSetNormal(&n, 0.0f, 1.0f, 0.0f);
    t.s = 2.0f; t.t = 4.0f;
    e = 1;
    memset(&m, 0, sizeof(m)); m.m00 = 3.0f; m.m33 = 7.0f;

    f = tmpfile(); clWriteVertex(&v, f);
    printf("vtx file:"); dump_masked(f, NULL, 0);
    printf("vtx rt: %d\n", clReadVertex(&v2, f)); clPrintVertex(&v2); fclose(f);

    f = tmpfile(); clWriteColour(&c, f);
    printf("col file:"); dump_masked(f, NULL, 0);
    printf("col rt: %d\n", clReadColour(&c2, f)); clPrintColour(&c2); fclose(f);

    f = tmpfile(); clWriteNormal(&n, f);
    printf("nrm file:"); dump_masked(f, NULL, 0);
    printf("nrm rt: %d\n", clReadNormal(&n2, f)); clPrintNormal(&n2); fclose(f);

    f = tmpfile(); clWriteTexCoord(&t, f);
    printf("tex file:"); dump_masked(f, NULL, 0);
    printf("tex rt: %d\n", clReadTexCoord(&t2, f)); clPrintTexCoord(&t2); fclose(f);

    f = tmpfile(); clWriteEdgeFlag(&e, f);
    printf("edg file:"); dump_masked(f, NULL, 0);
    printf("edg rt: %d\n", clReadEdgeFlag(&e2, f)); clPrintEdgeFlag(&e2); fclose(f);

    f = tmpfile(); clWriteMatrix(&m, f);
    printf("mat file:"); dump_masked(f, NULL, 0);
    printf("mat rt: %d\n", clReadMatrix(&m2, f)); clPrintMatrix(&m2); fclose(f);

    /* NULL-object writes must write nothing */
    f = tmpfile();
    printf("null writes: %d %d %d\n",
           clWriteVertex(NULL, f), clWriteColour(NULL, f), clWriteMatrix(NULL, f));
    printf("null file size: %ld\n", ftell(f));
    printf("null reads: %d %d\n", clReadVertex(NULL, f), clReadColour(NULL, f));
    fclose(f);
}

static void io_compounds(void)
{
    FILE* f;
    long offs[32];
    int no;
    CLprimitiveSet* ps;
    CLprimitiveSet* ps2;
    CLprimitiveSet* psB;
    CLimage* im;
    CLimage* im2;
    CLtexture* tx;
    CLtexture* tx2;
    CLlight* li;
    CLlight* li2;
    CLmaterial* ma;
    CLmaterial* ma2;
    CLmesh* m;
    CLmesh* m2;
    CLmodel* mod;
    CLmodel* mod2;
    CLcontext* ctx;
    CLcontext* ctx2;

    /* primitiveset */
    ps = clNewPrimitiveSet();
    ps->mode = GL_TRIANGLES;
    ps->num_indices = 3;
    ps->indices = (unsigned int*) malloc(3 * sizeof(unsigned int));
    ps->indices[0] = 10; ps->indices[1] = 20; ps->indices[2] = 30;
    f = tmpfile();
    printf("ps write: %d\n", clWritePrimitiveSet(ps, f));
    offs[0] = 8;
    printf("ps file:"); dump_masked(f, offs, 1);
    ps2 = clNewPrimitiveSet();
    printf("ps rt: %d\n", clReadPrimitiveSet(ps2, f));
    clPrintPrimitiveSet(ps2);
    free(ps->indices); ps->indices = NULL;
    free(ps2->indices); ps2->indices = NULL;
    clDeletePrimitiveSet(ps); clDeletePrimitiveSet(ps2);

    /* image */
    im = clNewImage();
    im->width = 2; im->height = 1;
    im->format = GL_RGBA; im->type = GL_UNSIGNED_BYTE;
    im->data = malloc(8); memset(im->data, 0xA5, 8);
    f = tmpfile();
    printf("img write: %d\n", clWriteImage(im, f));
    offs[0] = 16;
    printf("img file:"); dump_masked(f, offs, 1);
    im2 = clNewImage();
    printf("img rt: %d size: %u\n", clReadImage(im2, f), clImageDataSize(im2));
    printf("img bytes: %02x %02x\n",
           ((unsigned char*) im2->data)[0], ((unsigned char*) im2->data)[7]);
    clDeleteImage(im);    /* frees im->data */
    clDeleteImage(im2);   /* frees the read-allocated data */

    /* texture */
    tx = clNewTexture();
    tx->image.width = 1; tx->image.height = 1;
    tx->image.format = GL_RGBA; tx->image.type = GL_UNSIGNED_BYTE;
    tx->image.data = malloc(4); memset(tx->image.data, 0x5C, 4);
    tx->min_filter = GL_NEAREST; tx->mag_filter = GL_LINEAR;
    tx->wrap_s = GL_REPEAT; tx->wrap_t = GL_CLAMP;
    tx->texture_object = 99;
    f = tmpfile();
    printf("tx write: %d\n", clWriteTexture(tx, f));
    offs[0] = 16;
    printf("tx file:"); dump_masked(f, offs, 1);
    tx2 = clNewTexture();
    printf("tx rt: %d obj: %u\n", clReadTexture(tx2, f), tx2->texture_object);
    clDeleteTexture(tx);    /* frees tx's own data */
    clDeleteTexture(tx2);   /* frees the read-allocated data */

    /* light + material (no pointers in dumps) */
    li = clNewLight(); clDefaultLight(li); li->id = 5;
    f = tmpfile();
    printf("light write: %d\n", clWriteLight(li, f));
    printf("light file:"); dump_masked(f, NULL, 0);
    li2 = clNewLight();
    { int rc = clReadLight(li2, f); printf("light rt: %d id: %u dl: %u\n", rc, li2->id, li2->display_list); }
    clDeleteLight(li); clDeleteLight(li2);

    ma = clNewMaterial(); clDefaultMaterial(ma); ma->shininess = 33.0f;
    f = tmpfile();
    printf("material write: %d\n", clWriteMaterial(ma, f));
    printf("material file:"); dump_masked(f, NULL, 0);   /* no pointers */
    ma2 = clNewMaterial(); ma2->display_list = 77;
    { int rc = clReadMaterial(ma2, f); printf("material rt: %d shin: %f dl: %u\n", rc, ma2->shininess, ma2->display_list); }
    clDeleteMaterial(ma); clDeleteMaterial(ma2);

    /* mesh: 2 verts, colour + all arrays + 1 primitiveset.
     * pointer words: header {context,colour,vertices,colours,normals,
     * texcoords,edgeflags,primitivesets}; ps blob word 2. */
    m = clNewMesh();
    {
        CLvertex v; CLcolour c; CLnormal nrm; CLtexcoord tc;
        int i;
        for (i = 0; i < 2; i++)
        {
            cluSetVertex(&v, (float) i + 0.5f, 1.0f, 2.0f);
            cluSetColour(&c, 0.125f, 0.25f, 0.5f, 1.0f);
            cluSetNormal(&nrm, 0.0f, 0.0f, 1.0f);
            tc.s = 0.75f; tc.t = 0.25f;
            clMeshAddVertex(m, &v, &c, &nrm, &tc, NULL);
        }
    }
    m->colour = (CLcolour*) malloc(sizeof(CLcolour));
    cluSetColour(m->colour, 0.0625f, 0.0f, 0.0f, 1.0f);
    m->material_index = 42;
    psB = clNewPrimitiveSet();
    psB->mode = GL_TRIANGLE_STRIP;
    psB->num_indices = 2;
    psB->indices = (unsigned int*) malloc(2 * sizeof(unsigned int));
    psB->indices[0] = 1; psB->indices[1] = 0;
    clMeshAddPrimitiveSet(m, psB);

    f = tmpfile();
    printf("mesh write: %d\n", clWriteMesh(m, f));
    /* header pointer words */
    no = 0;
    offs[no++] = 0;  offs[no++] = 4;
    offs[no++] = 0x18; offs[no++] = 0x1c; offs[no++] = 0x20; offs[no++] = 0x24;
    offs[no++] = 0x28; offs[no++] = 0x30;
    /* ps blob after: hdr56 + colour16 + verts24 + cols32 + norms24 +
       texcoords16 + edgeflags0(NULL) = 168; ps blob pointer word at +8 */
    offs[no] = 56 + 16 + 24 + 32 + 24 + 16 + 8;
    no++;
    printf("mesh file:"); dump_masked(f, offs, no);
    m2 = clNewMesh();
    printf("mesh rt: %d num=%u mi=%u nps=%u\n",
           clReadMesh(m2, f), m2->num_vertices, m2->material_index,
           m2->num_primitivesets);
    clPrintMesh(m2);
    clDeleteMesh(m2);   /* frees its own arrays + ps (read-side owned) */
    /* m cleanup matching the original ownership rules: clear frees the
     * arrays, the colour pointer and deletes the primitivesets; we then
     * free the struct itself without a second clear. */
    free(m->colour);
    m->colour = NULL;
    clClearMesh(m);
    free(m);

    /* model with one mesh (reuse a fresh 1-vertex mesh) */
    mod = clNewModel();
    {
        CLmesh* mm = clNewMesh();
        CLvertex v;
        cluSetVertex(&v, 9.0f, 8.0f, 7.0f);
        clMeshAddVertex(mm, &v, NULL, NULL, NULL, NULL);
        clModelAddMesh(mod, mm);
    }
    f = tmpfile();
    printf("model write: %d\n", clWriteModel(mod, f));
    no = 0;
    offs[no++] = 0; offs[no++] = 8;              /* model header */
    offs[no++] = 12 + 0;   offs[no++] = 12 + 4;  /* mesh hdr ctx, colour */
    offs[no++] = 12 + 0x18; offs[no++] = 12 + 0x1c; offs[no++] = 12 + 0x20;
    offs[no++] = 12 + 0x24; offs[no++] = 12 + 0x28; offs[no++] = 12 + 0x30;
    printf("model file:"); dump_masked(f, offs, no);
    mod2 = clNewModel();
    printf("model rt: %d nm=%u\n", clReadModel(mod2, f), mod2->num_meshes);
    clDeleteModel(mod2);
    clDeleteModel(mod);

    /* context with material + light only (materials stage of the
     * ORIGINAL is a do-while; a non-empty materials array is required
     * to exercise it safely) */
    ctx = clNewContext();
    { CLmaterial* mm2 = clNewMaterial(); clDefaultMaterial(mm2);
      CLlight* ll2 = clNewLight(); clDefaultLight(ll2);
      clContextAddMaterial(ctx, mm2);
      clContextAddLight(ctx, ll2); }
    f = tmpfile();
    printf("ctx write: %d\n", clWriteContext(ctx, f));
    offs[0] = 4; offs[1] = 0xc; offs[2] = 0x14; offs[3] = 0x1c;
    printf("ctx file:"); dump_masked(f, offs, 4);
    ctx2 = clNewContext();
    printf("ctx rt: %d nmat=%u nlight=%u nmod=%u\n",
           clReadContext(ctx2, f), ctx2->num_materials,
           ctx2->num_lights, ctx2->num_models);
    clDeleteContext(ctx2);
    clDeleteContext(ctx);
}

int main(int argc, char** argv)
{
    /* section selector: any of states verts ps cont pred, default all */
    int want(const char* name)
    {
        int a;
        for (a = 1; a < argc; a++)
        {
            if (!strcmp(argv[a], name) || !strcmp(argv[a], "all")) return 1;
        }
        return argc == 1;
    }

    setvbuf(stdout, NULL, _IOLBF, 0);
    if (want("states"))
    { printf("== states ==\n");        states(); }
    if (want("verts"))
    { printf("== mesh vertices ==\n"); mesh_vertices(); }
    if (want("ps"))
    { printf("== mesh ps ==\n");       mesh_primitivesets(); }
    if (want("cont"))
    { printf("== containers ==\n");    containers(); }
    if (want("copies"))
    { printf("== copies ==\n");        copies(); }
    if (want("io"))
    { printf("== io ==\n");            io_scalars(); io_compounds(); }
    if (want("pred"))
    { printf("== predicates ==\n");    predicates(); }
    printf("== done ==\n");
    return 0;
}
