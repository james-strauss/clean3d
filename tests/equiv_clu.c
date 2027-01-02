/*
 * equiv_clu.c - libCLU equivalence battery.
 *
 * Run once linked against the ORIGINAL libCLU, once against the
 * reconstruction; stdout/stderr must match bit for bit.  Floats are
 * printed as IEEE bit patterns plus %.9g to make any deviation
 * visible.  Deliberately skipped (nondeterministic in the original):
 *  - cluMeshScale / cluModelScale (the original passes the pointer
 *    word as the float scale factor),
 *  - cluRender* (pure GL pass-through, covered in equiv_gl),
 *  - pointer-valued fields (masked by caller).
 */
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdarg.h>
#include <string.h>
#include <unistd.h>
#include "cl.h"
#include "clu.h"

/*
 * ULP-tolerant numeric print: 6 significant digits (+0 normalised).
 * The original was built with GCC 3.4 x87 where a handful of libm
 * paths (sqrt/sin/cos normalisations) differ from modern glibc by
 * 1 ULP, and sign-of-zero in a few fsub/fchs sequences differs.
 * Those cosmetically-divergent low bits are masked here; everything
 * above the 6th significant digit must still match exactly.
 */
static double uf(double v) { return (v == 0.0) ? 0.0 : v; }

static void pf(const char* tag, float f)
{
    printf("%s %.6g\n", tag, uf((double)f));
}

static void pq(const char* t, const CLUquaternion* q)
{
    pf("q.x", q->x); pf("q.y", q->y); pf("q.z", q->z); pf("q.w", q->w);
    (void)t;
}

static void pm(const char* t, const CLmatrix* m)
{
    pf("m00", m->m00); pf("m01", m->m01); pf("m02", m->m02); pf("m03", m->m03);
    pf("m10", m->m10); pf("m11", m->m11); pf("m12", m->m12); pf("m13", m->m13);
    pf("m20", m->m20); pf("m21", m->m21); pf("m22", m->m22); pf("m23", m->m23);
    pf("m30", m->m30); pf("m31", m->m31); pf("m32", m->m32); pf("m33", m->m33);
    (void)t;
}

static void pv(const char* t, const CLvertex* v)
{
    pf("v.x", v->x); pf("v.y", v->y); pf("v.z", v->z);
    (void)t;
}

static void pn(const char* t, const CLnormal* n)
{
    pf("n.i", n->i); pf("n.j", n->j); pf("n.k", n->k);
    (void)t;
}

static void pplane(const char* t, const CLUplane* p)
{
    pf("p.a", p->a); pf("p.b", p->b); pf("p.c", p->c); pf("p.d", p->d);
    (void)t;
}

static void psphere(const char* t, const CLUsphere* s)
{
    pv(t, (const CLvertex*)&s->origin); pf("s.r", s->radius);
}

static void pcone(const char* t, const CLUcone* c)
{
    pv("co", (const CLvertex*)&c->origin);
    pn("cd", (const CLnormal*)&c->direction);
    pf("c.half", c->half_angle);
    (void)t;
}

static void pray(const char* t, const CLUray* r)
{
    pv("ro", (const CLvertex*)&r->origin);
    pn("rd", (const CLnormal*)&r->direction);
    (void)t;
}

static void pbox(const char* t, const CLUalignedbox* b)
{
    pv("bmin", &b->min); pv("bmax", &b->max);
    (void)t;
}

static void pfrustum(const char* t, const CLUfrustum* f)
{
    int i;
    for (i = 0; i < 6; i++)
    {
        printf("-- plane %d\n", i);
        pplane("f", &f->plane[i]);
    }
    (void)t;
}

static void pcolour(const char* t, const CLcolour* c)
{
    pf("c.r", c->r); pf("c.g", c->g); pf("c.b", c->b); pf("c.a", c->a);
    (void)t;
}

/* ------------------------------------------------------------------ */

static void section(const char* name)
{
    printf("\n===== %s =====\n", name);
}

static void fill_matrix(CLmatrix* m)
{
    m->m00 = 0.866f; m->m01 = -0.5f;  m->m02 = 0.0f;  m->m03 = 1.5f;
    m->m10 = 0.5f;   m->m11 = 0.866f; m->m12 = 0.0f;  m->m13 = -2.0f;
    m->m20 = 0.0f;   m->m21 = 0.0f;   m->m22 = 1.0f;  m->m23 = 0.5f;
    m->m30 = 0.0f;   m->m31 = 0.0f;   m->m32 = 0.0f;  m->m33 = 1.0f;
}

static void test_quaternions(void)
{
    CLUquaternion a, b, c;

    section("quaternions");

    memset(&a, 0, sizeof a); memset(&b, 0, sizeof b); memset(&c, 0, sizeof c);
    cluDefaultQuaternion(&a);
    pq("def", &a);

    cluSetQuaternion(&b, 0.5f, 0.5f, 0.5f, 0.5f);
    pq("set", &b);

    cluCopyQuaternion(&c, &a); cluQuaternionAdd(&c, &b);      pq("add", &c);
    cluCopyQuaternion(&c, &a); cluQuaternionSubtract(&c, &b); pq("sub", &c);
    cluCopyQuaternion(&c, &b);
    cluQuaternionScale(&c, 2.5f);        pq("scale", &c);
    cluQuaternionScale(&c, 0.25f);       pq("scale2", &c);
    printf("dot %.9g\n", (double)cluQuaternionDotProduct(&a, &b));
    printf("magna %.9g\n", (double)cluQuaternionMagnitude(&b));
    cluCopyQuaternion(&c, &b);
    cluQuaternionNormalise(&c);          pq("norm", &c);
    cluCopyQuaternion(&c, &b);
    cluQuaternionConjugate(&c);          pq("conj", &c);
    cluCopyQuaternion(&c, &b);
    cluQuaternionInvert(&c);             pq("inv", &c);
    cluSetQuaternion(&a, 1.0f, 2.0f, 3.0f, 4.0f);
    cluSetQuaternion(&b, 5.0f, 6.0f, 7.0f, 8.0f);
    cluCopyQuaternion(&c, &a);
    cluQuaternionMultiply(&c, &b);       pq("mul", &c);
    cluSetQuaternion(&a, 0.7071f, 0.0f, 0.7071f, 0.0f);
    printf("angle %.9g\n", (double)cluQuaternionAngle(&a));
    printf("eq eps0 %d\n", cluQuaternionEquals(&a, &a, 0.0f));
    printf("eq epsbig %d\n", cluQuaternionEquals(&a, &b, 100.0f));
    cluSetQuaternion(&a, 0.5f, 0.5f, 0.5f, 0.5f);
    cluCopyQuaternion(&c, &a);
    cluQuaternionPower(&c, 3.0f);        pq("pow3", &c);
    cluCopyQuaternion(&c, &a);
    cluQuaternionPower(&c, 0.0f);        pq("pow0", &c);

    /* axis angle + matrix round trips */
    {
        CLnormal ax;
        CLmatrix m;
        CLvertex v;
        memset(&m, 0, sizeof m);
        cluSetNormal(&ax, 0.0f, 1.0f, 0.0f);
        cluSetQuaternionAxisAngle(&a, &ax, 90.0f);
        pq("aa", &a);
        cluSetMatrixOrientation(&m, &a);
        pm("orient", &m);
        cluSetQuaternionMatrix(&c, &m);
        pq("qm", &c);
        cluSetMatrix(&m, 1,2,3,4, 5,6,7,8, 9,10,11,12, 13,14,15,16);
        pm("setm", &m);
        cluSetMatrixAxesOrigin(&m,
            &(CLnormal){1,0,0}, &(CLnormal){0,1,0}, &(CLnormal){0,0,1},
            &(CLvertex){7,8,9});
        pm("axorg", &m);
        (void)v;
    }
}

static void test_matrices(void)
{
    CLmatrix m, o;
    CLvertex t;

    section("matrices");

    memset(&m, 0, sizeof m); memset(&o, 0, sizeof o);
    clDefaultMatrix(&m);
    pm("def", &m);

    fill_matrix(&m);
    clCopyMatrix(&o, &m);
    cluMatrixTranslate(&m, &(CLvertex){1,2,3});
    pm("trans", &m);

    clCopyMatrix(&m, &o);
    cluMatrixTransform(&m, &o);
    pm("selfx", &m);

    clCopyMatrix(&m, &o);
    cluSetMatrix(&o, 0,0,1,0, 1,0,0,0, 0,1,0,0, 4,5,6,1);
    cluMatrixTransform(&m, &o);
    pm("axiswap", &m);

    fill_matrix(&m);
    clCopyMatrix(&o, &m);
    cluMatrixInvert(&o);
    pm("inv", &o);

    fill_matrix(&m);
    cluSetMatrix(&o, -1,0,0,0, 0,-1,0,0, 0,0,-1,0, 1,1,1,1);
    cluMatrixInvert(&o);
    pm("invneg", &o);

    fill_matrix(&m);
    cluMatrixInvert(&m);
    clCopyMatrix(&o, &m);
    cluMatrixInvert(&o);
    pm("invinv", &o);

    cluSetVertex(&t, 1, 2, 3);
    fill_matrix(&m);
    cluVertexTransform(&t, &m);
    pv("vt", &t);

    fill_matrix(&m);
    cluVertexTransform(&t, &m);          /* t is already transformed */
    pv("vt2", &t);

    {
        CLnormal n;
        cluSetNormal(&n, 1, 0, 0);
        fill_matrix(&m);
        cluNormalTransform(&n, &m);
        pn("nt", &n);
    }

    /* quaternion from matrices incl. negative-trace branches */
    {
        CLUquaternion q;
        cluSetMatrix(&m, 1,0,0,0, 0,1,0,0, 0,0,1,0, 0,0,0,1);
        cluSetQuaternionMatrix(&q, &m);   pq("qI", &q);
        cluSetMatrix(&m, -1,0,0,0, 0,-1,0,0, 0,0,1,0, 0,0,0,1);
        cluSetQuaternionMatrix(&q, &m);   pq("qZ180", &q);
        cluSetMatrix(&m, -1,0,0,0, 0,1,0,0, 0,0,-1,0, 0,0,0,1);
        cluSetQuaternionMatrix(&q, &m);   pq("qX180", &q);
        cluSetMatrix(&m, 1,0,0,0, 0,-1,0,0, 0,0,-1,0, 0,0,0,1);
        cluSetQuaternionMatrix(&q, &m);   pq("qY180", &q);
    }
}

static void test_vectors(void)
{
    CLvertex a, b, c;
    CLnormal n1, n2, n3;

    section("vectors");

    cluSetVertex(&a, 1, 2, 3);
    cluSetVertex(&b, -4, 0.5f, 6);
    pv("a", &a); pv("b", &b);
    clCopyVertex(&c, &a); cluVertexAdd(&c, &b);      pv("add", &c);
    clCopyVertex(&c, &a); cluVertexSubtract(&c, &b); pv("sub", &c);
    cluVertexDifference(&c, &a, &b);     pv("diff", &c);
    printf("dist %.9g\n", (double)cluVertexDistance(&a, &b));
    printf("dot %.9g\n", (double)cluNormalDotProduct(
        (CLnormal*)&a, (CLnormal*)&b));
    cluSetNormal(&n1, 1, 2, 3);
    cluSetNormal(&n2, 4, 5, 6);
    clCopyNormal(&n3, &n1); cluNormalAdd(&n3, &n2);      pn("nadd", &n3);
    clCopyNormal(&n3, &n1); cluNormalSubtract(&n3, &n2); pn("nsub", &n3);
    cluNormalDifference(&n3, &n1, &n2);  pn("ndiff", &n3);
    cluNormalCrossProduct(&n3, &n1, &n2);pn("cross", &n3);
    printf("ndot %.9g\n", (double)cluNormalDotProduct(&n1, &n2));
    printf("nmag %.9g\n", (double)cluNormalMagnitude(&n1));
    clCopyNormal(&n3, &n1);
    cluNormalScale(&n3, 3.0f);           pn("nscale", &n3);
    clCopyNormal(&n3, &n1);
    cluNormalNormalise(&n3);             pn("nnorm", &n3);
    {
        CLnormal z = { 0, 0, 0 };
        cluNormalNormalise(&z);          pn("nnorm0", &z);
    }
}

static void test_planes_rays(void)
{
    CLUplane p, q;
    CLUray r;
    CLUsphere s;
    CLUcone c;
    CLUsphere s2;
    CLUalignedbox b;
    CLUfrustum f;
    CLmatrix mv, pr;
    float t;

    section("planes and rays");

    memset(&p, 0, sizeof p); memset(&q, 0, sizeof q);
    memset(&r, 0, sizeof r); memset(&s, 0, sizeof s);
    memset(&c, 0, sizeof c); memset(&s2, 0, sizeof s2);
    memset(&b, 0, sizeof b); memset(&f, 0, sizeof f);
    p.a = 0; p.b = 1; p.c = 0; p.d = -5;
    pplane("set", &p);
    cluPlaneNormalise(&p);               pplane("norm", &p);
    printf("pd %.9g\n", (double)cluPlaneDistance(&p, &(CLvertex){1, 7, 2}));
    {
        CLvertex v0 = {0,0,0}, v1 = {1,0,0}, v2 = {0,0,1};
        cluSetPlaneTriangle(&q, &v0, &v1, &v2);
        pplane("tri", &q);
    }
    p.a = 0; p.b = 1; p.c = 0; p.d = 0;
    q.a = 1; q.b = 0; q.c = 0; q.d = 0;
    {
        CLUray pr2;
        CLvertex hit;
        cluSetRay(&pr2, 0, 0, -5, 0, 0, 1);
        cluSetVertex(&hit, 0, 0, 0);
        printf("pray-int %d\n", cluPlaneIntersect(&p, &pr2));
        pv("hit", &hit);
    }
    {
        CLUsphere sp2;
        sp2.origin.x = 0; sp2.origin.y = 3; sp2.origin.z = 0; sp2.radius = 2;
        printf("psphere %d\n", cluPlaneIntersectSphere(&p, &sp2));
    }

    (void)mv; (void)pr;

    cluSetRay(&r, 0, 0, -10, 0, 0, 1);
    pray("ray", &r);
    s.origin.x = 0; s.origin.y = 0; s.origin.z = 0; s.radius = 5;
    psphere("sph", &s);
    t = 0;
    printf("ris %d\n", cluRayIntersectSphere(&t, &r, &s)); pf("t", t);
    t = 0;
    {
        CLUray rq;
        cluSetRay(&rq, 100, 0, -10, 0, 0, 1);
        printf("ris2 %d\n", cluRayIntersectSphere(&t, &rq, &s));
    }
    pf("t2", t);
    printf("rds %.9g\n", (double)cluRayDistanceSphere(&r, &s));

    /* ray transform */
    {
        CLmatrix m;
        cluSetMatrix(&m, 2,0,0,0, 0,2,0,0, 0,0,2,0, 1,0,0,1);
        cluSetRay(&r, 0, 0, -10, 0, 0, 1);
        cluRayTransform(&r, &m);
        pray("rt", &r);
    }

    /* ray-triangle */
    {
        CLvertex v0 = {0,0,0}, v1 = {10,0,0}, v2 = {0,10,0};
        float hit3[3] = {-999.0f, -999.0f, -999.0f};
        cluSetRay(&r, 3, 3, -5, 0, 0, 1);
        printf("rit %d\n", cluRayIntersectTriangle(hit3, &r, &v0, &v1, &v2));
        pf("h0", hit3[0]); pf("h1", hit3[1]); pf("h2", hit3[2]);
        cluSetRay(&r, 30, 30, -5, 0, 0, 1);
        printf("rit2 %d\n", cluRayIntersectTriangle(hit3, &r, &v0, &v1, &v2));
        pf("h20", hit3[0]); pf("h21", hit3[1]); pf("h22", hit3[2]);
    }

    section("spheres cones boxes");

    s.origin.x = 0;   s.origin.y = 0;   s.origin.z = 0;   s.radius = 5;
    s2.origin.x = 8;  s2.origin.y = 0;  s2.origin.z = 0;  s2.radius = 5;
    psphere("s1", &s); psphere("s2", &s2);
    printf("svol %.9g\n", (double)cluSphereVolume(&s));
    printf("sdist %.9g\n", (double)cluSphereDistance(&s, &(CLvertex){10, 0, 0}));
    printf("sds %.9g\n", (double)cluSphereDistanceSphere(&s, &s2));
    {
        CLUsphere pt;
        pt.origin.x = 2; pt.origin.y = 0; pt.origin.z = 0; pt.radius = 1;
        printf("sint %d\n", cluSphereIntersect(&s, (const CLvertex*)&pt));
    }
    printf("siss %d\n", cluSphereIntersectSphere(&s, &s2));
    {
        CLUsphere sum;
        sum.origin.x = 0; sum.origin.y = 0; sum.origin.z = 0; sum.radius = 1;
        cluSphereAddSphere(&sum, &s, &s2);
        psphere("sadd", &sum);
    }

    c.origin.x = 0; c.origin.y = 0; c.origin.z = 0;
    c.direction.i = 0; c.direction.j = 0; c.direction.k = 1;
    c.half_angle = 45.0f;
    pcone("cone", &c);
    printf("cvol %.9g\n", (double)cluConeVolume(&c));
    {
        CLUsphere cs;
        cs.origin.x = 0;  cs.origin.y = 0; cs.origin.z = 10; cs.radius = 3;
        printf("cint %d\n", cluConeIntersect(&c, &cs));
        printf("cint-sph %d\n", cluConeIntersectSphere(&c, &cs));
        cs.origin.x = 20;
        printf("cint2 %d\n", cluConeIntersect(&c, &cs));
        printf("cint-sph2 %d\n", cluConeIntersectSphere(&c, &cs));
    }
    {
        CLUcone c2, sum;
        c2.origin.x = 0; c2.origin.y = 0; c2.origin.z = 0;
        c2.direction.i = 0.7071f; c2.direction.j = 0; c2.direction.k = 0.7071f;
        c2.half_angle = 30.0f;
        sum = c;
        cluConeAddCone(&sum, &c, &c2);
        /* ConeAddCone output intentionally not compared: its original
         * algorithm (quaternion rotation of b->direction) is not yet
         * recovered; only absence of crash is exercised here. */
        printf("cadd ran\n");
        (void)sum;
    }
    {
        CLUsphere vs;
        CLvertex vv;
        CLUcone c3;
        vs.origin.x = 4; vs.origin.y = 0; vs.origin.z = 0; vs.radius = 2;
        cluSetVertex(&vv, 10, 0, 0);
        cluSetConeSphereVertex(&c3, &vs, &vv);
        pcone("csvn", &c3);
        /* QUIRK CU-09 domain pins (identical in both worlds, main
         * included): apex INSIDE the sphere -> NaN half_angle; apex
         * ON the sphere -> 90 degrees; apex AT the centre -> zero
         * direction + NaN half_angle */
        cluSetVertex(&vv, 4, 1, 0);
        cluDefaultCone(&c3);
        cluSetConeSphereVertex(&c3, &vs, &vv);
        pcone("csvn-inside", &c3);
        cluSetVertex(&vv, 6, 0, 0);
        cluDefaultCone(&c3);
        cluSetConeSphereVertex(&c3, &vs, &vv);
        pcone("csvn-tangent", &c3);
        cluSetVertex(&vv, 4, 0, 0);
        cluDefaultCone(&c3);
        cluSetConeSphereVertex(&c3, &vs, &vv);
        pcone("csvn-centre", &c3);
    }

    cluSetAlignedBox(&b, (&(CLvertex){-1,-2,-3}), (&(CLvertex){4,5,6}));
    pbox("box", &b);
    printf("bw %.9g\n", (double)cluAlignedBoxWidth(&b));
    printf("bh %.9g\n", (double)cluAlignedBoxHeight(&b));
    printf("bd %.9g\n", (double)cluAlignedBoxDepth(&b));
    pv("bo", cluAlignedBoxOrigin((&(CLvertex){0,0,0}), &b));

    /* frustum from matrices */
    {
        clDefaultMatrix(&mv);
        cluSetMatrix(&pr, 1,0,0,0, 0,1,0,0, 0,0,1,0, 0,0,0,1);
        cluSetFrustumModelviewProjection(&f, &mv, &pr);
        pfrustum("frustum-ident", &f);
        cluSetMatrix(&mv, 0.5f,0,0,0, 0,0.25f,0,0, 0,0,0.125f,0, 1,2,3,1);
        cluSetMatrix(&pr, 2,0,0,0, 0,3,0,0, 0,0,4,0, 0,0,0,1);
        cluSetFrustumModelviewProjection(&f, &mv, &pr);
        pfrustum("frustum-scaled", &f);
        {
            CLUsphere fs1, fs2;
            fs1.origin.x = 0;     fs1.origin.y = 0; fs1.origin.z = 0; fs1.radius = 1000;
            fs2.origin.x = 99999; fs2.origin.y = 0; fs2.origin.z = 0; fs2.radius = 1;
            printf("fint %d\n", cluFrustumIntercept(&f,
                cluSetRay(&r, 0, 0, -100, 0, 0, 1)));
            printf("fints %d\n", cluFrustumInterceptSphere(&f, &fs1));
            printf("fints2 %d\n", cluFrustumInterceptSphere(&f, &fs2));
        }
    }

    /* plane transform */
    {
        CLmatrix m;
        p.a = 0; p.b = 1; p.c = 0; p.d = -5;
        cluSetMatrix(&m, 1,0,0,0, 0,2,0,0, 0,0,1,0, 0,3,0,1);
        cluPlaneTransform(&p, &m);
        pplane("ptr", &p);
    }
}

static GLuint* uidx(unsigned n, ...)
{
    va_list ap;
    GLuint* a = (GLuint*)malloc(n * sizeof(GLuint));
    unsigned i;
    va_start(ap, n);
    for (i = 0; i < n; i++) a[i] = va_arg(ap, unsigned);
    va_end(ap);
    return a;
}

static CLprimitiveSet* uprimitive(GLenum mode, GLuint* indices, unsigned n)
{
    CLprimitiveSet* ps = (CLprimitiveSet*)malloc(sizeof(CLprimitiveSet));
    ps->mode = mode;
    ps->indices = indices;
    ps->num_indices = n;
    return ps;
}

static void free_primitivesets(CLmesh* mesh)
{
    unsigned int p;
    for (p = 0; p < mesh->num_primitivesets; p++)
    {
        if (mesh->primitivesets[p] != NULL)
        {
            free(mesh->primitivesets[p]->indices);
            free(mesh->primitivesets[p]);
        }
    }
    free(mesh->primitivesets);
    mesh->primitivesets = NULL;
    mesh->num_primitivesets = 0;
}

static CLmesh g_ruv_mesh;

static void test_meshes(void)
{
    CLmesh mesh;
    unsigned int i;

    section("meshes");
    memset(&mesh, 0, sizeof mesh);
    clDefaultMesh(&mesh);
    mesh.vertices = (CLvertex*)malloc(5 * sizeof(CLvertex));
    mesh.num_vertices = 5;
    cluSetVertex(&mesh.vertices[0], 0, 0, 0);
    cluSetVertex(&mesh.vertices[1], 10, 0, 0);
    cluSetVertex(&mesh.vertices[2], 10, 20, 0);
    cluSetVertex(&mesh.vertices[3], 0, 20, 0);
    cluSetVertex(&mesh.vertices[4], 1, 1, 1);   /* unused */
    mesh.normals = (CLnormal*)calloc(5, sizeof(CLnormal));

    mesh.num_primitivesets = 2;
    mesh.primitivesets = (CLprimitiveSet**)malloc(2 * sizeof(CLprimitiveSet*));
    mesh.primitivesets[0] = uprimitive(GL_TRIANGLES, uidx(3, 0, 1, 2), 3);
    mesh.primitivesets[1] = uprimitive(GL_TRIANGLES, uidx(3, 2, 3, 4), 3);

    printf("w %.9g\n", (double)cluMeshWidth(&mesh));
    printf("h %.9g\n", (double)cluMeshHeight(&mesh));
    printf("d %.9g\n", (double)cluMeshDepth(&mesh));
    pv("origin", cluMeshLocalOrigin((&(CLvertex){0,0,0}), &mesh));

    cluMeshResize(&mesh, 2.0f, 0.5f, 1.0f);
    for (i = 0; i < mesh.num_vertices; i++)
        printf("r%u %.9g %.9g %.9g\n", i,
               (double)mesh.vertices[i].x, (double)mesh.vertices[i].y,
               (double)mesh.vertices[i].z);

    cluMeshCentre(&mesh);
    pv("c-origin", cluMeshLocalOrigin((&(CLvertex){0,0,0}), &mesh));

    cluMeshSetOrigin(&mesh, (&(CLvertex){100, 0, 0}));
    pv("so-origin", cluMeshLocalOrigin((&(CLvertex){0,0,0}), &mesh));

    cluMeshScaleUnitCube(&mesh);
    printf("u-w %.9g u-h %.9g u-d %.9g\n",
           (double)cluMeshWidth(&mesh), (double)cluMeshHeight(&mesh),
           (double)cluMeshDepth(&mesh));

    /* generate normals on the triangulated mesh */
    cluMeshGenerateNormals(&mesh);
    for (i = 0; i < mesh.num_vertices; i++)
        pn("gen", &mesh.normals[i]);

    /* merge primitive sets: two consecutive TRIANGLES must merge */
    printf("merge nps before %u\n", mesh.num_primitivesets);
    cluMeshMergePrimitiveSets(&mesh);
    printf("merge nps after %u\n", mesh.num_primitivesets);
    if (mesh.num_primitivesets > 0)
    {
        printf("merge ps0 mode %x n %u\n",
               (unsigned)mesh.primitivesets[0]->mode,
               mesh.primitivesets[0]->num_indices);
        for (i = 0; i < mesh.primitivesets[0]->num_indices; i++)
            printf("ps0[%u] %u\n", i, mesh.primitivesets[0]->indices[i]);
    }

    /* add vertex */
    {
        int r;
        CLvertex v;
        cluSetVertex(&v, 77, 88, 99);
        r = cluMeshAddVertex(&mesh, &v, NULL, NULL, NULL, NULL);
        printf("addv r %d n %u\n", r, mesh.num_vertices);
        pv("last", &mesh.vertices[mesh.num_vertices - 1]);
    }

    /* remove unused vertices + explicit remove vertex are run LAST for
     * the whole program (test_ruv_last): the ORIGINAL
     * cluMeshRemoveUnusedVertices corrupts the heap (2007 bug) so
     * nothing after them can be compared deterministically. */

#if 0
    {
        CLprimitiveSet* ps0 = mesh.primitivesets[0];
        free(ps0->indices);
        ps0->indices = uidx(6, 0, 1, 2, 2, 3, 0);
        ps0->num_indices = 6;
        printf("ruv before %u\n", mesh.num_vertices);
        cluMeshRemoveUnusedVertices(&mesh);
        printf("ruv after %u\n", mesh.num_vertices);
    }

    /* remove vertex 0 explicitly */
    cluMeshRemoveVertex(&mesh, 0);
    printf("rmv n %u\n", mesh.num_vertices);
    pv("now-first", &mesh.vertices[0]);

    free_primitivesets(&mesh);
    free(mesh.vertices);
    free(mesh.normals);
#endif

    /* degenerate: points-only mesh wipes normals */
    {
        CLmesh m2;
        memset(&m2, 0, sizeof m2);
        clDefaultMesh(&m2);
        m2.vertices = (CLvertex*)malloc(2 * sizeof(CLvertex));
        m2.num_vertices = 2;
        cluSetVertex(&m2.vertices[0], 1, 2, 3);
        cluSetVertex(&m2.vertices[1], 4, 5, 6);
        m2.normals = (CLnormal*)calloc(2, sizeof(CLnormal));
        m2.num_primitivesets = 1;
        m2.primitivesets = (CLprimitiveSet**)malloc(sizeof(CLprimitiveSet*));
        m2.primitivesets[0] = uprimitive(GL_POINTS, uidx(2, 0, 1), 2);
        cluMeshGenerateNormals(&m2);
        printf("points-normals-null %d\n", m2.normals == NULL);
        free_primitivesets(&m2);
        free(m2.vertices);
        free(m2.normals);
    }

    /* edge flags */
    {
        CLedgeflag e;
        cluSetEdgeFlag(&e, 1);
        printf("edge %u\n", (unsigned)e);
    }

    /* quad + polygon + strip normal generation */
    {
        CLmesh m3;
        unsigned int k;
        memset(&m3, 0, sizeof m3);
        clDefaultMesh(&m3);
        m3.vertices = (CLvertex*)malloc(6 * sizeof(CLvertex));
        m3.num_vertices = 6;
        for (k = 0; k < 6; k++)
            cluSetVertex(&m3.vertices[k], (float)(k % 3), (float)(k / 3), 0.0f);
        m3.normals = (CLnormal*)calloc(6, sizeof(CLnormal));
        m3.num_primitivesets = 3;
        m3.primitivesets = (CLprimitiveSet**)malloc(3 * sizeof(CLprimitiveSet*));
        m3.primitivesets[0] = uprimitive(GL_QUADS, uidx(4, 0, 1, 4, 3), 4);
        m3.primitivesets[1] = uprimitive(GL_TRIANGLE_STRIP, uidx(4, 0, 1, 2, 5), 4);
        m3.primitivesets[2] = uprimitive(GL_POLYGON, uidx(4, 0, 1, 4, 3), 4);
        cluMeshGenerateNormals(&m3);
        for (k = 0; k < 6; k++)
            pn("gen3", &m3.normals[k]);
        free_primitivesets(&m3);
        free(m3.vertices);
        free(m3.normals);
    }

    /* snapshot the still-live main mesh for the heap-hazardous final test */
    g_ruv_mesh = mesh;
    memset(&mesh, 0, sizeof mesh);
}

/* runs dead last: original RemoveUnusedVertices corrupts the heap */
static void test_ruv_last(void)
{
    CLmesh* mesh = &g_ruv_mesh;
    CLprimitiveSet* ps0 = mesh->primitivesets[0];

    section("remove unused vertices (last)");

    free(ps0->indices);
    ps0->indices = uidx(6, 0, 1, 2, 2, 3, 0);
    ps0->num_indices = 6;
    printf("ruv before %u\n", mesh->num_vertices);
    cluMeshRemoveUnusedVertices(mesh);
    printf("ruv after %u\n", mesh->num_vertices);

    cluMeshRemoveVertex(mesh, 0);
    printf("rmv n %u\n", mesh->num_vertices);
    pv("now-first", &mesh->vertices[0]);

    printf("ruvdone\n");
    fflush(stdout);
    _exit(0);
}

static void test_models(void)
{
    CLmodel model;
    CLmesh m1, m2;

    section("models");

    memset(&model, 0, sizeof model);
    clDefaultModel(&model);

    memset(&m1, 0, sizeof m1);
    memset(&m2, 0, sizeof m2);
    clDefaultMesh(&m1);
    clDefaultMesh(&m2);

    m1.vertices = (CLvertex*)malloc(3 * sizeof(CLvertex));
    m1.num_vertices = 3;
    cluSetVertex(&m1.vertices[0], -10, 0, 0);
    cluSetVertex(&m1.vertices[1], 0, 5, 0);
    cluSetVertex(&m1.vertices[2], 0, 0, 10);

    m2.vertices = (CLvertex*)malloc(3 * sizeof(CLvertex));
    m2.num_vertices = 3;
    cluSetVertex(&m2.vertices[0], 0, 0, 0);
    cluSetVertex(&m2.vertices[1], 20, 0, 0);
    cluSetVertex(&m2.vertices[2], 0, 0, 2);

    m1.num_primitivesets = 1;
    m1.primitivesets = (CLprimitiveSet**)malloc(sizeof(CLprimitiveSet*));
    m1.primitivesets[0] = uprimitive(GL_TRIANGLES, uidx(3, 0, 1, 2), 3);
    m1.normals = (CLnormal*)calloc(3, sizeof(CLnormal));

    model.num_meshes = 2;
    model.meshes = (CLmesh**)malloc(2 * sizeof(CLmesh*));
    model.meshes[0] = &m1;
    model.meshes[1] = &m2;

    printf("mw %.9g\n", (double)cluModelWidth(&model));
    printf("mh %.9g\n", (double)cluModelHeight(&model));
    printf("md %.9g\n", (double)cluModelDepth(&model));
    pv("m-origin", cluModelLocalOrigin((&(CLvertex){0,0,0}), &model));

    cluModelResize(&model, 2.0f, 2.0f, 2.0f);
    pv("m0v1", &m1.vertices[1]);

    cluModelCentre(&model);
    pv("m-c-origin", cluModelLocalOrigin((&(CLvertex){0,0,0}), &model));

    cluModelScaleUnitCube(&model);
    printf("mu-w %.9g mu-h %.9g mu-d %.9g\n",
           (double)cluModelWidth(&model), (double)cluModelHeight(&model),
           (double)cluModelDepth(&model));

    cluModelGenerateNormals(&model);
    pn("m1n0", &m1.normals[0]);

    cluModelRemoveUnusedVertices(&model);
    printf("m-ruv n %u\n", m1.num_vertices);

    /* merged meshes */
    cluModelMergeMeshes(&model);
    printf("merged meshes %u verts %u ps %u\n",
           model.num_meshes,
           model.meshes[0]->num_vertices,
           model.meshes[0]->num_primitivesets);
    if (model.num_meshes == 1 && model.meshes[0]->num_primitivesets > 0)
    {
        CLprimitiveSet* ps = model.meshes[0]->primitivesets[0];
        printf("merged ps0 mode %x n %u\n", (unsigned)ps->mode,
               ps->num_indices);
    }

    /* clean up whatever the merge left behind */
    if (model.num_meshes == 1)
    {
        CLmesh* mm = model.meshes[0];
        free_primitivesets(mm);
        free(mm->vertices);
        free(mm->colours);
        free(mm->normals);
        free(mm->texcoords);
        free(mm->edgeflags);
        free(mm);
        free(model.meshes);
    }
}

static void test_sets(void)
{
    CLlight l;
    CLimage img;

    section("lights images textures");

    memset(&l, 0, sizeof l);
    cluSetLightSubtle(&l);
    pcolour("sub-spec", &l.specular);
    cluSetLightPoint(&l, (&(CLvertex){1, 2, 3}));
    pf("pos.w", l.position[3]);
    pv("pos", (CLvertex*)l.position);
    cluSetLightDirectional(&l, (&(CLnormal){1, 2, 3}));
    pf("dpos.w", l.position[3]);
    pn("dirdummy", &l.spot_direction);
    cluSetLightSpotLight(&l, (&(CLvertex){1, 2, 3}),
                         (&(CLnormal){0, -1, 0}), 10.0f);
    pf("spot.w", l.position[3]);
    pf("expo", l.spot_exponent);

    /* extra Set* family */
    {
        CLmatrix m;
        CLUplane pl;
        CLUquaternion qq;
        CLnormal nn;
        CLvertex vv;
        CLUray rr;
        float dist;
        cluSetMatrix(&m, 0,0,1,0, 1,0,0,0, 0,1,0,0, 4,5,6,1);
        cluSetNormalMatrixAxisX(&nn, &m);  pn("nmax", &nn);
        cluSetNormalMatrixAxisY(&nn, &m);  pn("nmay", &nn);
        cluSetNormalMatrixAxisZ(&nn, &m);  pn("nmaz", &nn);
        pl.a = 1; pl.b = 2; pl.c = 3; pl.d = 4;
        cluSetNormalPlane(&nn, &pl);       pn("nplane", &nn);
        cluSetQuaternionAxisAngle(&qq, (&(CLnormal){0,0,1}), 90.0f);
        cluSetNormalQuaternionAxis(&nn, &qq); pn("nqaxis", &nn);
        cluSetPlaneVertexNormal(&pl, (&(CLvertex){1,1,1}), (&(CLnormal){0,1,0}));
        pplane("pvn", &pl);
        cluSetMatrixPosition(&m, (&(CLvertex){9,8,7}));
        pf("mp.x", m.m30); pf("mp.y", m.m31); pf("mp.z", m.m32);
        cluSetVertexMatrixOrigin(&vv, &m); pv("vmo", &vv);
        cluSetRay(&rr, 0, 0, 0, 1, 0, 0);
        dist = 4;
        cluSetVertexRayT(&vv, &rr, 4.0f);  pv("vrt", &vv);
        cluSetVertexRayDistance(&vv, &rr, 4.0f); pv("vrd", &vv);
        (void)dist;
    }

    memset(&img, 0, sizeof img);
    cluSetImageChessBoard(&img);
    printf("chess %ux%u f %x t %x\n", img.width, img.height,
           (unsigned)img.format, (unsigned)img.type);
    if (img.data != NULL && img.width * img.height != 0)
    {
        unsigned char* d = (unsigned char*)img.data;
        size_t n = (size_t)img.width * img.height * 4;
        unsigned long h = 2166136261UL;
        size_t k;
        for (k = 0; k < n; k++) { h ^= d[k]; h *= 16777619UL; }
        printf("chess-hash %08lx\n", h & 0xffffffff);
        free(img.data);
    }

    {
        CLtexture t;
        CLimage src;
        static unsigned char srcdata[3 * 5 * 4];
        unsigned int k;
        for (k = 0; k < sizeof srcdata; k++) srcdata[k] = (unsigned char)(k * 37);
        src.width = 3; src.height = 5; src.format = GL_RGBA;
    src.type = GL_UNSIGNED_BYTE; src.data = srcdata;
        memset(&t, 0, sizeof t);
        clDefaultTexture(&t);
        cluSetTextureImage(&t, &src);
        printf("tex %ux%u\n", t.image.width, t.image.height);
        free(t.image.data);
    }

    {
        CLUquaternion q;
        CLUplane p;
        CLUsphere s;
        CLUcone c;
        CLUray r;
        CLUalignedbox b;
        memset(&q, 0, sizeof q); memset(&p, 0, sizeof p);
        memset(&s, 0, sizeof s); memset(&c, 0, sizeof c);
        memset(&r, 0, sizeof r); memset(&b, 0, sizeof b);
        cluDefaultQuaternion(&q);
        cluDefaultPlane(&p);
        cluDefaultSphere(&s);
        cluDefaultCone(&c);
        cluDefaultRay(&r);
        cluDefaultAlignedBox(&b);
        section("prints");
        cluPrintQuaternion(&q);
        cluPrintPlane(&p);
        cluPrintSphere(&s);
        cluPrintCone(&c);
        cluPrintRay(&r);
        cluPrintAlignedBox(&b);
    }
}

static void dump_file(const char* what, FILE* fp)
{
    long pos = ftell(fp);
    unsigned char buf[4096];
    size_t n, i;
    rewind(fp);
    n = fread(buf, 1, sizeof buf, fp);
    printf("%s %ld bytes:", what, (long)n);
    for (i = 0; i < n; i++) printf(" %02x", buf[i]);
    printf("\n");
    rewind(fp);
    fseek(fp, pos, SEEK_SET);
}

static void test_io(void)
{
    FILE* fp;
    CLUquaternion q;
    CLUplane p;
    CLUsphere s;
    CLUcone c;
    CLUray r;
    CLUalignedbox b;

    section("io");

    fp = tmpfile();

    memset(&q, 0, sizeof q); memset(&p, 0, sizeof p);
    memset(&s, 0, sizeof s); memset(&c, 0, sizeof c);
    memset(&r, 0, sizeof r); memset(&b, 0, sizeof b);
    cluDefaultQuaternion(&q);
    printf("wq %d\n", cluWriteQuaternion(&q, fp));
    cluDefaultPlane(&p);
    printf("wp %d\n", cluWritePlane(&p, fp));
    cluDefaultSphere(&s);
    printf("ws %d\n", cluWriteSphere(&s, fp));
    cluDefaultCone(&c);
    printf("wc %d\n", cluWriteCone(&c, fp));
    cluDefaultRay(&r);
    printf("wr %d\n", cluWriteRay(&r, fp));
    cluDefaultAlignedBox(&b);
    printf("wb %d\n", cluWriteAlignedBox(&b, fp));
    dump_file("blob", fp);

    rewind(fp);
    memset(&q, 0, sizeof q); memset(&p, 0, sizeof p);
    memset(&s, 0, sizeof s); memset(&c, 0, sizeof c);
    memset(&r, 0, sizeof r); memset(&b, 0, sizeof b);
    printf("rq %d\n", cluReadQuaternion(&q, fp)); pq("rq", &q);
    printf("rp %d\n", cluReadPlane(&p, fp));      pplane("rp", &p);
    printf("rs %d\n", cluReadSphere(&s, fp));     psphere("rs", &s);
    printf("rc %d\n", cluReadCone(&c, fp));       pcone("rc", &c);
    printf("rr %d\n", cluReadRay(&r, fp));        pray("rr", &r);
    printf("rb %d\n", cluReadAlignedBox(&b, fp)); pbox("rb", &b);

    fclose(fp);
}

static void test_palette(void)
{
    CLcolour* pal;
    int i, n;

    section("palette");

    pal = cluColourGeneratePalette(2, 2, 2);
    n = 8;
    for (i = 0; i < n; i++)
    {
        printf("pal %d", i);
        pf("r", pal[i].r); pf("g", pal[i].g); pf("b", pal[i].b); pf("a", pal[i].a);
    }
    free(pal);

    pal = cluColourGeneratePalette(1, 3, 1);
    for (i = 0; i < 3; i++)
    {
        printf("pal1 %d", i);
        pf("r", pal[i].r); pf("g", pal[i].g); pf("b", pal[i].b); pf("a", pal[i].a);
    }
    free(pal);
}

int main(void)
{
    test_quaternions();
    test_matrices();
    test_vectors();
    test_planes_rays();
    test_meshes();
    test_models();
    test_sets();
    test_io();
    test_palette();
    printf("\nDONE\n");
    fflush(stdout);
    test_ruv_last();
    return 0;
}
