/*
 * equiv_values.c - phase 1 equivalence battery.
 *
 * Compiled TWICE: once linked against the ORIGINAL 2007 libraries,
 * once against our reconstruction.  stdout must match byte-for-byte.
 *
 * Rules: deterministic output only; no pointer values (except NULL
 * which glibc prints as "(nil)" identically); non-empty container
 * printing avoided until those formats are recovered.
 */
#include <stdio.h>
#include <string.h>
#include <cl.h>
#include <clu.h>

static void scalar_defaults(void)
{
    CLcolour c;   memset(&c, 0, sizeof(c));
    CLvertex v;   memset(&v, 0, sizeof(v));
    CLnormal n;   memset(&n, 0, sizeof(n));
    CLtexcoord t; memset(&t, 0, sizeof(t));
    CLmatrix m;   memset(&m, 0, sizeof(m));
    CLedgeflag e = 7;

    clDefaultColour(&c);   clPrintColour(&c);
    clDefaultVertex(&v);   clPrintVertex(&v);
    clDefaultNormal(&n);   clPrintNormal(&n);
    clDefaultTexCoord(&t); clPrintTexCoord(&t);
    clDefaultMatrix(&m);   clPrintMatrix(&m);
    clDefaultEdgeFlag(&e); clPrintEdgeFlag(&e);
}

static void copies(void)
{
    CLcolour a, b;
    clDefaultColour(&a);
    b.r = 0.25f; b.g = 0.5f; b.b = 0.75f; b.a = 1.0f;
    clCopyColour(&b, &a); clPrintColour(&b);
    clCopyColour(&b, NULL); clPrintColour(&b);   /* unchanged */
    clCopyColour(NULL, &a);

    { CLvertex v1, v2;
      cluSetVertex(&v1, 1.5f, -2.5f, 3.25f);
      memset(&v2, 0, sizeof(v2));
      clCopyVertex(&v2, &v1); clPrintVertex(&v2); }

    { CLnormal n1, n2;
      cluSetNormal(&n1, 0.1f, 0.2f, 0.3f);
      memset(&n2, 0, sizeof(n2));
      clCopyNormal(&n2, &n1); clPrintNormal(&n2); }

    { CLtexcoord t1, t2;
      cluSetTexCoord(&t1, 0.5f, 1.5f);
      memset(&t2, 0, sizeof(t2));
      clCopyTexCoord(&t2, &t1); clPrintTexCoord(&t2); }

    { CLmatrix m1, m2;
      clDefaultMatrix(&m1);
      memset(&m2, 0, sizeof(m2));
      clCopyMatrix(&m2, &m1); clPrintMatrix(&m2); }

    { CLedgeflag e1 = 1, e2 = 0;
      clCopyEdgeFlag(&e2, &e1); clPrintEdgeFlag(&e2); }
}

static void resource_defaults(void)
{
    CLimage* img = clNewImage();     memset(img, 0, sizeof(*img));
    clDefaultImage(img);   clPrintImage(img);   clDeleteImage(img);

    CLtexture* tex = clNewTexture(); memset(tex, 0, sizeof(*tex));
    clDefaultTexture(tex); clPrintTexture(tex); clDeleteTexture(tex);

    CLlight* light = clNewLight();   memset(light, 0, sizeof(*light));
    clDefaultLight(light); clPrintLight(light); clDeleteLight(light);

    CLmaterial* mat = clNewMaterial(); memset(mat, 0, sizeof(*mat));
    clDefaultMaterial(mat); clPrintMaterial(mat); clDeleteMaterial(mat);

    CLprimitiveSet* ps = clNewPrimitiveSet(); memset(ps, 0, sizeof(*ps));
    clDefaultPrimitiveSet(ps); clPrintPrimitiveSet(ps); clDeletePrimitiveSet(ps);

    CLmesh* mesh = clNewMesh(); memset(mesh, 0, sizeof(*mesh));
    clDefaultMesh(mesh); clPrintMesh(mesh); clDeleteMesh(mesh);

    CLmodel* model = clNewModel(); memset(model, 0, sizeof(*model));
    clDefaultModel(model); clPrintModel(model); clDeleteModel(model);

    CLcontext* ctx = clNewContext(); memset(ctx, 0, sizeof(*ctx));
    clDefaultContext(ctx); clPrintContext(ctx); clDeleteContext(ctx);
}

static void inits(void)
{
    CLimage img;  memset(&img, 0, sizeof(img));
    img.format = GL_RGBA; img.type = GL_UNSIGNED_BYTE;
    clInitImage(&img);  clPrintImage(&img);

    CLtexture tex; memset(&tex, 0, sizeof(tex));
    clDefaultTexture(&tex);      /* set defaults... */
    clClearTexture(&tex);        /* ...then free owned memory (malloc'd data) */
    tex.image.format = GL_RGBA; tex.image.type = GL_UNSIGNED_BYTE;
    clInitTexture(&tex); clPrintTexture(&tex);

    CLprimitiveSet ps; memset(&ps, 0, sizeof(ps));
    clInitPrimitiveSet(&ps); clPrintPrimitiveSet(&ps);

    CLmesh mesh; memset(&mesh, 0, sizeof(mesh));
    clInitMesh(&mesh); clPrintMesh(&mesh);

    CLmodel model; memset(&model, 0, sizeof(model));
    clInitModel(&model); clPrintModel(&model);

    CLcontext ctx; memset(&ctx, 0, sizeof(ctx));
    clInitContext(&ctx); clPrintContext(&ctx);
}

static void clu_values(void)
{
    CLUquaternion q; memset(&q, 0, sizeof(q));
    cluDefaultQuaternion(&q); cluPrintQuaternion(&q);
    cluSetQuaternion(&q, 1.0f, 2.0f, 3.0f, 4.0f); cluPrintQuaternion(&q);

    CLUplane p; memset(&p, 0, sizeof(p));
    cluDefaultPlane(&p); cluPrintPlane(&p);

    CLUsphere sp; memset(&sp, 0, sizeof(sp));
    cluDefaultSphere(&sp); cluPrintSphere(&sp);

    CLUcone c; memset(&c, 0, sizeof(c));
    cluDefaultCone(&c); cluPrintCone(&c);

    CLUray r; memset(&r, 0, sizeof(r));
    cluDefaultRay(&r); cluPrintRay(&r);

    CLUalignedbox b; memset(&b, 0, sizeof(b));
    cluDefaultAlignedBox(&b); cluPrintAlignedBox(&b);

    /* heap lifecycle */
    { CLUsphere* s2 = cluNewSphere();
      cluDefaultSphere(s2); cluPrintSphere(s2);
      { CLvertex o; cluSetVertex(&o, 1.0f, 2.0f, 3.0f);
        s2->origin = o; s2->radius = 5.0f; }
      { CLUsphere* s3 = cluNewSphere();
        cluCopySphere(s3, s2); cluPrintSphere(s3);
        cluDeleteSphere(s3); }
      cluDeleteSphere(s2); }

    { CLUcone* c2 = cluNewCone();  cluDefaultCone(c2);  cluPrintCone(c2);
      { CLUcone* c3 = cluNewCone(); cluCopyCone(c3, c2); cluPrintCone(c3);
        cluDeleteCone(c3); }
      cluDeleteCone(c2); }

    { CLUray* r2 = cluNewRay(); cluDefaultRay(r2); cluPrintRay(r2);
      { CLUray* r3 = cluNewRay(); cluCopyRay(r3, r2); cluPrintRay(r3);
        cluDeleteRay(r3); }
      cluDeleteRay(r2); }

    { CLUquaternion* q2 = cluNewQuaternion(); cluDefaultQuaternion(q2);
      { CLUquaternion* q3 = cluNewQuaternion(); cluCopyQuaternion(q3, q2);
        cluPrintQuaternion(q3); cluDeleteQuaternion(q3); }
      cluDeleteQuaternion(q2); }

    { CLUplane* p2 = cluNewPlane(); cluDefaultPlane(p2);
      { CLUplane* p3 = cluNewPlane(); cluCopyPlane(p3, p2);
        cluPrintPlane(p3); cluDeletePlane(p3); }
      cluDeletePlane(p2); }

    { CLUalignedbox* b2 = cluNewAlignedBox(); cluDefaultAlignedBox(b2);
      { CLUalignedbox* b3 = cluNewAlignedBox(); cluCopyAlignedBox(b3, b2);
        cluPrintAlignedBox(b3); cluDeleteAlignedBox(b3); }
      cluDeleteAlignedBox(b2); }

    /* setters */
    { CLcolour c2; cluSetColour(&c2, 0.1f, 0.2f, 0.3f, 0.4f);
      clPrintColour(&c2); }
    { CLvertex v; cluSetVertex(&v, -1.5f, 0.0f, 1e10f); clPrintVertex(&v); }
}

int main(void)
{
    printf("== scalar defaults ==\n");    scalar_defaults();
    printf("== copies ==\n");             copies();
    printf("== resource defaults ==\n");  resource_defaults();
    printf("== inits ==\n");              inits();
    printf("== clu values ==\n");         clu_values();
    printf("== done ==\n");
    return 0;
}
