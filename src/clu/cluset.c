/*
 * cluset.c - CLU setters (reconstructed).
 */
#include <math.h>
#include <stdlib.h>
#include <string.h>
#include <GL/gl.h>
#include "cl.h"
#include "clu.h"

/* ------------------------------------------------------------------ */
/* vertex / ray placement                                              */
/* ------------------------------------------------------------------ */

CLvertex* cluSetVertexMatrixOrigin(CLvertex* dst, const CLmatrix* m)
{
    if (dst == NULL || m == NULL) return NULL;
    dst->x = m->m30;
    dst->y = m->m31;
    dst->z = m->m32;
    return dst;
}

static CLvertex* set_vertex_ray(CLvertex* v, const CLUray* r, float t)
{
    CLnormal local;

    if (v == NULL || r == NULL) return NULL;

    local = r->direction;
    cluNormalScale(&local, t);

    clCopyVertex(v, (const CLvertex*)&r->origin);
    cluVertexAdd(v, (const CLvertex*)&local);

    return v;
}

CLvertex* cluSetVertexRayT(CLvertex* v, const CLUray* r, float t)
{
    return set_vertex_ray(v, r, t);
}

CLvertex* cluSetVertexRayDistance(CLvertex* v, const CLUray* r, float d)
{
    return set_vertex_ray(v, r, d);
}

CLUray* cluSetRayOriginDestination(CLUray* r, const CLvertex* origin,
                                   const CLvertex* destination)
{
    if (r == NULL || origin == NULL || destination == NULL) return NULL;

    r->origin = *origin;
    r->direction.i = destination->x - origin->x;
    r->direction.j = destination->y - origin->y;
    r->direction.k = destination->z - origin->z;
    cluNormalNormalise(&r->direction);

    return r;
}

/* ------------------------------------------------------------------ */
/* quaternion / matrix                                                 */
/* ------------------------------------------------------------------ */

CLUquaternion* cluSetQuaternionAxisAngle(CLUquaternion* q, const CLnormal* axis,
                                         float angle)
{
    CLnormal a;
    double half, s;

    if (q == NULL || axis == NULL) return NULL;

    a = *axis;
    cluNormalNormalise(&a);

    half = (double)angle * 3.14159265358979323846 / 180.0 * 0.5;
    s = sin(half);

    q->x = (float)((double)a.i * s);
    q->y = (float)((double)a.j * s);
    q->z = (float)((double)a.k * s);
    q->w = (float)cos(half);

    return q;
}

/* four-way branch extraction, faithful to the original including the
 * s^2 sign quirks in the diagonal branches */
CLUquaternion* cluSetQuaternionMatrix(CLUquaternion* q, const CLmatrix* m)
{
    long double trace = (long double)m->m00 + m->m11 + m->m22;
    long double s, s2;
    float s2f;

    if (q == NULL || m == NULL) return NULL;

    if (trace + 1.0L > 1e-8L)
    {
        s   = sqrtl(trace + 1.0L);
        s2  = 2.0L * s;
        s2f = (float)s2;
        q->x = (float)((m->m12 - m->m21) / s2f);
        q->y = (float)((m->m20 - m->m02) / s2f);
        q->z = (float)((m->m01 - m->m10) / s2f);
        q->w = (float)(s2 * 0.25L);
    }
    else if (m->m00 > m->m11 && m->m00 > m->m22)
    {
        s   = sqrtl(1.0L + m->m00 - m->m11 - m->m22);
        s2  = 2.0L * s;
        s2f = (float)s2;
        q->x = (float)(s2 * 0.25L);
        q->y = (float)((m->m01 + m->m10) / s2f);
        q->z = (float)((m->m02 + m->m20) / s2f);
        q->w = (float)((m->m21 - m->m12) / s2f);
    }
    else if (m->m11 > m->m22)
    {
        s   = sqrtl(1.0L + m->m11 - m->m00 - m->m22);
        s2  = 2.0L * s;
        s2f = (float)s2;
        q->x = (float)((m->m01 + m->m10) / s2f);
        q->y = (float)(s2 * 0.25L);
        q->z = (float)((m->m12 + m->m21) / s2f);
        q->w = (float)((m->m20 - m->m02) / s2f);
    }
    else
    {
        s   = sqrtl(1.0L + m->m22 - m->m00 - m->m11);
        s2  = 2.0L * s;
        s2f = (float)s2;
        q->x = (float)((m->m02 + m->m20) / s2f);
        q->y = (float)((m->m12 + m->m21) / s2f);
        q->z = (float)(s2 * 0.25L);
        q->w = (float)((m->m10 - m->m01) / s2f);
    }

    return q;
}

CLmatrix* cluSetMatrixPosition(CLmatrix* m, const CLvertex* p)
{
    if (m == NULL || p == NULL) return NULL;
    m->m30 = p->x;
    m->m31 = p->y;
    m->m32 = p->z;
    return m;
}

CLmatrix* cluSetMatrixOrientation(CLmatrix* m, const CLUquaternion* q)
{
    float x = q->x, y = q->y, z = q->z, w = q->w;
    /* products land in the original's float locals: round each to float */
    float xx = (float)(x * x), yy = (float)(y * y), zz = (float)(z * z);
    float xy = (float)(x * y), xz = (float)(x * z), yz = (float)(y * z);
    float wx = (float)(w * x), wy = (float)(w * y), wz = (float)(w * z);
    float r0[3] = { (float)(1.0f - 2.0f * (float)(yy + zz)),
                    (float)(2.0f * (float)(xy - wz)),
                    (float)(2.0f * (float)(xz + wy)) };
    float r1[3] = { (float)(2.0f * (float)(xy + wz)),
                    (float)(1.0f - 2.0f * (float)(xx + zz)),
                    (float)(2.0f * (float)(yz - wx)) };
    float r2[3] = { (float)(2.0f * (float)(xz - wy)),
                    (float)(2.0f * (float)(yz + wx)),
                    (float)(1.0f - 2.0f * (float)(xx + yy)) };

    cluNormalNormalise((CLnormal*)r0);
    cluNormalNormalise((CLnormal*)r1);
    cluNormalNormalise((CLnormal*)r2);

    m->m00 = r0[0]; m->m01 = r0[1]; m->m02 = r0[2];
    m->m10 = r1[0]; m->m11 = r1[1]; m->m12 = r1[2];
    m->m20 = r2[0]; m->m21 = r2[1]; m->m22 = r2[2];

    return m;
}

CLmatrix* cluSetMatrixAxesOrigin(CLmatrix* m, const CLnormal* x,
                                 const CLnormal* y, const CLnormal* z,
                                 const CLvertex* o)
{
    if (m == NULL || x == NULL || y == NULL || z == NULL || o == NULL)
        return NULL;

    m->m00 = x->i; m->m01 = x->j; m->m02 = x->k; m->m03 = 0.0f;
    m->m10 = y->i; m->m11 = y->j; m->m12 = y->k; m->m13 = 0.0f;
    m->m20 = z->i; m->m21 = z->j; m->m22 = z->k; m->m23 = 0.0f;
    m->m30 = o->x; m->m31 = o->y; m->m32 = o->z; m->m33 = 1.0f;

    return m;
}

/* ------------------------------------------------------------------ */
/* normals                                                             */
/* ------------------------------------------------------------------ */

CLnormal* cluSetNormalMatrixAxisX(CLnormal* n, const CLmatrix* m)
{
    if (n == NULL || m == NULL) return NULL;
    n->i = m->m00; n->j = m->m01; n->k = m->m02;
    return n;
}

CLnormal* cluSetNormalMatrixAxisY(CLnormal* n, const CLmatrix* m)
{
    if (n == NULL || m == NULL) return NULL;
    n->i = m->m10; n->j = m->m11; n->k = m->m12;
    return n;
}

CLnormal* cluSetNormalMatrixAxisZ(CLnormal* n, const CLmatrix* m)
{
    if (n == NULL || m == NULL) return NULL;
    n->i = m->m20; n->j = m->m21; n->k = m->m22;
    return n;
}

CLnormal* cluSetNormalPlane(CLnormal* n, const CLUplane* p)
{
    if (n == NULL || p == NULL) return NULL;
    n->i = p->a; n->j = p->b; n->k = p->c;
    return n;
}

CLnormal* cluSetNormalTriangle(CLnormal* n, const CLvertex* a,
                               const CLvertex* b, const CLvertex* c)
{
    CLnormal e1, e2;

    /* faithful: NO null checks; if either edge has exactly zero length the
     * original returns WITHOUT writing n (stale value preserved) */
    cluNormalDifference(&e1, (const CLnormal*)a, (const CLnormal*)b);   /* e1 = a - b */
    if (cluNormalMagnitude(&e1) == 0.0f) return n;
    cluNormalDifference(&e2, (const CLnormal*)a, (const CLnormal*)c);   /* e2 = a - c */
    if (cluNormalMagnitude(&e2) == 0.0f) return n;

    cluNormalCrossProduct(n, &e1, &e2);   /* (a-b) x (a-c) == (b-a) x (c-a) */

    return n;
}

CLnormal* cluSetNormalQuaternionAxis(CLnormal* n, const CLUquaternion* q)
{
    long double s, d;

    if (n == NULL || q == NULL) return NULL;

    /* axis part of the quaternion, rescaled by sqrt(1 - w^2).
     * When 1 - w*w is exactly zero the divisor falls back to 1.0f;
     * when it is negative the (NaN) square root propagates. */
    s = 1.0L - (long double)q->w * (long double)q->w;
    d = sqrtl(s);
    if (s == 0.0L) d = 1.0L;

    n->i = (float)((long double)q->x / d);
    n->j = (float)((long double)q->y / d);
    n->k = (float)((long double)q->z / d);
    return n;
}

/* ------------------------------------------------------------------ */
/* planes                                                              */
/* ------------------------------------------------------------------ */

CLUplane* cluSetPlaneVertexNormal(CLUplane* p, const CLvertex* v, const CLnormal* n)
{
    if (p == NULL || v == NULL || n == NULL) return NULL;
    p->a = n->i;
    p->b = n->j;
    p->c = n->k;
    p->d = -(n->i * v->x + n->j * v->y + n->k * v->z);
    return p;
}

/* ------------------------------------------------------------------ */
/* cone                                                                */
/* ------------------------------------------------------------------ */

CLUcone* cluSetConeSphereVertex(CLUcone* c, const CLUsphere* s, const CLvertex* v)
{
    CLnormal d;
    float dist;

    if (c == NULL || s == NULL || v == NULL) return NULL;

    c->origin = *v;

    d.i = s->origin.x - v->x;
    d.j = s->origin.y - v->y;
    d.k = s->origin.z - v->z;

    dist = cluNormalMagnitude(&d);

    c->direction = d;
    cluNormalNormalise(&c->direction);

    {
        float inner = dist * dist - s->radius * s->radius;
        double a;
        /* QUIRK CU-09 (PRESERVED ON MAIN, not just at v1.0.0 - the
         * fail-closed NaN is the only domain-error signal this API
         * shape can produce, and consumers rely on it): apex inside
         * the sphere (inner < 0) yields a NaN half_angle.  Check the
         * domain first with cluTestConeSphereVertex(). */
        if (inner >= 0.0f)
            a = atan2((double)s->radius, sqrt((double)inner));
        else
            a = atan2((double)s->radius, sqrtf(inner));   /* NaN like original */
        c->half_angle = (float)(a * 90.0 / M_PI_2);
    }

    return c;
}

/* Post-v1.0.0 pure addition (QUIRK CU-09 companion): domain predicate
 * for cluSetConeSphereVertex.  Mirrors the setter's own branch so
 * "predicate true" <=> "setter produces finite half_angle AND a
 * normalised direction". */
bool cluTestConeSphereVertex(const CLUsphere* s, const CLvertex* v)
{
    CLnormal d;
    float dist, inner;

    if (s == NULL || v == NULL) return false;

    d.i = s->origin.x - v->x;
    d.j = s->origin.y - v->y;
    d.k = s->origin.z - v->z;

    dist = cluNormalMagnitude(&d);
    inner = dist * dist - s->radius * s->radius;

    /* NaN half_angle <=> inner < 0; zero-length direction <=> dist 0
     * (cluNormalNormalise leaves the raw vector, QUIRK CU-02). */
    return (inner >= 0.0f) && (dist > 0.0f);
}

/* ------------------------------------------------------------------ */
/* frustum                                                             */
/* ------------------------------------------------------------------ */

CLUfrustum* cluSetFrustumModelviewProjection(CLUfrustum* f,
                                             const CLmatrix* modelview,
                                             const CLmatrix* projection)
{
    CLmatrix m;

    if (f == NULL || modelview == NULL || projection == NULL) return NULL;

    m = *modelview;
    cluMatrixTransform(&m, projection);

    /* left */
    f->plane[0].a = m.m00 + m.m03;
    f->plane[0].b = m.m10 + m.m13;
    f->plane[0].c = m.m20 + m.m23;
    f->plane[0].d = m.m30 + m.m33;
    cluPlaneNormalise(&f->plane[0]);
    /* right */
    f->plane[1].a = m.m03 - m.m00;
    f->plane[1].b = m.m13 - m.m10;
    f->plane[1].c = m.m23 - m.m20;
    f->plane[1].d = m.m33 - m.m30;
    cluPlaneNormalise(&f->plane[1]);
    /* bottom */
    f->plane[2].a = m.m01 + m.m03;
    f->plane[2].b = m.m11 + m.m13;
    f->plane[2].c = m.m21 + m.m23;
    f->plane[2].d = m.m31 + m.m33;
    cluPlaneNormalise(&f->plane[2]);
    /* top */
    f->plane[3].a = m.m03 - m.m01;
    f->plane[3].b = m.m13 - m.m11;
    f->plane[3].c = m.m23 - m.m21;
    f->plane[3].d = m.m33 - m.m31;
    cluPlaneNormalise(&f->plane[3]);
    /* near */
    f->plane[4].a = m.m03 - m.m02;
    f->plane[4].b = m.m13 - m.m12;
    f->plane[4].c = m.m23 - m.m22;
    f->plane[4].d = m.m33 - m.m32;
    cluPlaneNormalise(&f->plane[4]);
    /* far */
    f->plane[5].a = m.m02 + m.m03;
    f->plane[5].b = m.m12 + m.m13;
    f->plane[5].c = m.m22 + m.m23;
    f->plane[5].d = m.m32 + m.m33;
    cluPlaneNormalise(&f->plane[5]);

    return f;
}

/* ------------------------------------------------------------------ */
/* sphere from mesh / model                                            */
/* ------------------------------------------------------------------ */

static void sphere_from_vertices(CLUsphere* s, const CLvertex* v, unsigned int n)
{
    float cx, cy, cz, r;
    unsigned int i;

    if (n == 0)
    {
        s->origin.x = s->origin.y = s->origin.z = 0.0f;
        s->radius = 0.0f;
        return;
    }

    {
        float minx = v[0].x, maxx = v[0].x;
        float miny = v[0].y, maxy = v[0].y;
        float minz = v[0].z, maxz = v[0].z;
        for (i = 1; i < n; i++)
        {
            if (v[i].x < minx) minx = v[i].x;
            if (v[i].x > maxx) maxx = v[i].x;
            if (v[i].y < miny) miny = v[i].y;
            if (v[i].y > maxy) maxy = v[i].y;
            if (v[i].z < minz) minz = v[i].z;
            if (v[i].z > maxz) maxz = v[i].z;
        }
        cx = 0.5f * (minx + maxx);
        cy = 0.5f * (miny + maxy);
        cz = 0.5f * (minz + maxz);
    }

    r = 0.0f;
    for (i = 0; i < n; i++)
    {
        float dx = v[i].x - cx;
        float dy = v[i].y - cy;
        float dz = v[i].z - cz;
        float d  = sqrtf(dx * dx + dy * dy + dz * dz);
        if (d > r) r = d;
    }

    s->origin.x = cx;
    s->origin.y = cy;
    s->origin.z = cz;
    s->radius = r;
}

CLUsphere* cluSetSphereMesh(CLUsphere* s, const CLmesh* mesh)
{
    if (s == NULL || mesh == NULL) return NULL;
    sphere_from_vertices(s, mesh->vertices, mesh->num_vertices);
    return s;
}

CLUsphere* cluSetSphereModel(CLUsphere* s, const CLmodel* model)
{
    float minx = 0, maxx = 0, miny = 0, maxy = 0, minz = 0, maxz = 0;
    float cx, cy, cz, r;
    unsigned int m, i, ntot = 0;
    CLvertex* v;

    if (s == NULL || model == NULL) return NULL;

    /* gather all vertices into bbox */
    for (m = 0; m < model->num_meshes; m++)
    {
        CLmesh* mesh = model->meshes[m];
        if (mesh == NULL) continue;
        for (i = 0; i < mesh->num_vertices; i++)
        {
            CLvertex* p = &mesh->vertices[i];
            if (ntot == 0)
            {
                minx = maxx = p->x;
                miny = maxy = p->y;
                minz = maxz = p->z;
            }
            else
            {
                if (p->x < minx) minx = p->x;
                if (p->x > maxx) maxx = p->x;
                if (p->y < miny) miny = p->y;
                if (p->y > maxy) maxy = p->y;
                if (p->z < minz) minz = p->z;
                if (p->z > maxz) maxz = p->z;
            }
            ntot++;
        }
    }

    if (ntot == 0)
    {
        s->origin.x = s->origin.y = s->origin.z = 0.0f;
        s->radius = 0.0f;
        return s;
    }

    cx = 0.5f * (minx + maxx);
    cy = 0.5f * (miny + maxy);
    cz = 0.5f * (minz + maxz);

    r = 0.0f;
    for (m = 0; m < model->num_meshes; m++)
    {
        CLmesh* mesh = model->meshes[m];
        if (mesh == NULL) continue;
        for (v = mesh->vertices, i = 0; i < mesh->num_vertices; i++, v++)
        {
            float dx = v->x - cx;
            float dy = v->y - cy;
            float dz = v->z - cz;
            float d  = sqrtf(dx * dx + dy * dy + dz * dz);
            if (d > r) r = d;
        }
    }

    s->origin.x = cx;
    s->origin.y = cy;
    s->origin.z = cz;
    s->radius = r;

    return s;
}

/* ------------------------------------------------------------------ */
/* edge flags, lights, images, textures                                */
/* ------------------------------------------------------------------ */

void cluSetEdgeFlag(CLedgeflag* e, unsigned char value)
{
    if (e == NULL) return;
    *e = (value != 0) ? 1 : 0;
}

CLlight* cluSetLightSubtle(CLlight* l)
{
    if (l == NULL) return NULL;
    clDefaultLight(l);
    l->specular.r = 0.1f;
    l->specular.g = 0.1f;
    l->specular.b = 0.1f;
    return l;
}

CLlight* cluSetLightPoint(CLlight* l, const CLvertex* position)
{
    if (l == NULL || position == NULL) return NULL;
    clDefaultLight(l);
    l->position[0] = position->x;
    l->position[1] = position->y;
    l->position[2] = position->z;
    l->position[3] = 1.0f;
    return l;
}

CLlight* cluSetLightDirectional(CLlight* l, const CLnormal* direction)
{
    if (l == NULL || direction == NULL) return NULL;
    clDefaultLight(l);
    l->position[0] = direction->i;
    l->position[1] = direction->j;
    l->position[2] = direction->k;
    l->position[3] = 0.0f;
    return l;
}

CLlight* cluSetLightSpotLight(CLlight* l, const CLvertex* position,
                              const CLnormal* direction, float exponent)
{
    if (l == NULL || position == NULL || direction == NULL) return NULL;
    clDefaultLight(l);
    l->position[0] = position->x;
    l->position[1] = position->y;
    l->position[2] = position->z;
    l->position[3] = 1.0f;
    clCopyNormal(&l->spot_direction, direction);
    l->spot_exponent = exponent;
    return l;
}

extern void gluScaleImage(GLenum, GLsizei, GLsizei, GLenum, const void*, GLsizei, GLsizei, GLenum, void*);

CLimage* cluSetImageChessBoard(CLimage* image)
{
    unsigned char stackbuf[256];
    unsigned char* data;
    int parity = 0;
    int i;

    if (image == NULL) return NULL;

    clClearImage(image);

    image->width  = 8;
    image->height = 8;
    image->format = 0x1908;   /* GL_RGBA */
    image->type   = 0x1401;   /* GL_UNSIGNED_BYTE */

    for (i = 0; i < 64; i++)
    {
        if ((i & 7) == 0) parity ^= 1;
        if (parity)
        {
            stackbuf[i * 4 + 0] = 0x00;
            stackbuf[i * 4 + 1] = 0x00;
            stackbuf[i * 4 + 2] = 0x00;
            stackbuf[i * 4 + 3] = 0xff;
        }
        else
        {
            stackbuf[i * 4 + 0] = 0xff;
            stackbuf[i * 4 + 1] = 0xff;
            stackbuf[i * 4 + 2] = 0xff;
            stackbuf[i * 4 + 3] = 0xff;
        }
        parity ^= 1;
    }

    image->data = (unsigned char*)malloc(256);
    memcpy(image->data, stackbuf, 256);

    data = image->data;
    (void)data;

    return image;
}

CLimage* cluSetImageColorBuffer(CLimage* image)
{
    GLfloat viewport[4];
    GLint x, y;

    if (image == NULL) return NULL;

    clClearImage(image);

    glGetFloatv(0xba2 /* GL_VIEWPORT */, viewport);

    image->width  = (int)viewport[2];
    image->height = (int)viewport[3];
    image->format = 0x1908;   /* GL_RGBA */
    image->type   = 0x1401;   /* GL_UNSIGNED_BYTE */

    image->data = (unsigned char*)malloc(
        (size_t)image->width * (size_t)image->height * 4);

    x = (int)viewport[0];
    y = (int)viewport[1];

    glReadPixels(x, y, image->width, image->height,
                 image->format, image->type, image->data);

    return image;
}

static int nearest_pow2(int v)
{
    double e = floor(log((double)v) / log(2.0) + 0.5);
    return 1 << (int)e;
}

CLtexture* cluSetTextureImage(CLtexture* t, const CLimage* image)
{
    /* XX-05 FIX (reconstruction-fidelity bug, was never the original):
     * the 2007 code zeroes this local BEFORE glGetIntegerv (movl $0x0
     * at cluSetTextureImage+0x23).  Without a current GL context
     * glGetIntegerv does not write at all, so an uninitialised max
     * made the whole dimension branch read stack garbage - our build
     * then took the "scale to garbage size" branch into a live
     * gluScaleImage (which the 32-bit libGLU in external/prefix
     * SIGSEGVs on), while the original deterministically scaled to
     * 0x0.  The initialisation IS the behavioural difference. */
    GLint max = 0;

    /* faithful: the original performs no NULL checks (clClearImage walks
     * the texture unconditionally) and compares the dimensions against
     * max with UNSIGNED semantics (i386 cmp/jbe); clu.h declares the
     * return type, matching observed usage. */
    clClearImage((CLimage*)t);

    glGetIntegerv(0xd33 /* GL_MAX_TEXTURE_SIZE */, &max);

    if (image->width > (GLuint)max)  t->image.width = (GLuint)max;
    else t->image.width = (GLuint)nearest_pow2((int)image->width);

    if (image->height > (GLuint)max) t->image.height = (GLuint)max;
    else t->image.height = (GLuint)nearest_pow2((int)image->height);

    t->image.format = image->format;
    t->image.type   = image->type;

    t->image.data = (unsigned char*)malloc(clImageDataSize(&t->image));

    gluScaleImage(image->format, (GLsizei)image->width, (GLsizei)image->height,
                  image->type, image->data,
                  (GLsizei)t->image.width, (GLsizei)t->image.height,
                  t->image.type, t->image.data);

    return t;
}

CLUray* cluSetRay(CLUray* ray, float ox, float oy, float oz,
                  float dx, float dy, float dz)
{
    if (ray == NULL) return NULL;
    ray->origin.x = ox;
    ray->origin.y = oy;
    ray->origin.z = oz;
    ray->direction.i = dx;
    ray->direction.j = dy;
    ray->direction.k = dz;
    return ray;
}

CLmatrix* cluSetMatrix(CLmatrix* m,
                       float m00, float m01, float m02, float m03,
                       float m10, float m11, float m12, float m13,
                       float m20, float m21, float m22, float m23,
                       float m30, float m31, float m32, float m33)
{
    if (m == NULL) return NULL;
    m->m00 = m00; m->m01 = m01; m->m02 = m02; m->m03 = m03;
    m->m10 = m10; m->m11 = m11; m->m12 = m12; m->m13 = m13;
    m->m20 = m20; m->m21 = m21; m->m22 = m22; m->m23 = m23;
    m->m30 = m30; m->m31 = m31; m->m32 = m32; m->m33 = m33;
    return m;
}

CLUplane* cluSetPlaneTriangle(CLUplane* plane, const CLvertex* v0,
                              const CLvertex* v1, const CLvertex* v2)
{
    CLnormal n;
    if (plane == NULL || v0 == NULL || v1 == NULL || v2 == NULL) return NULL;
    cluSetNormalTriangle(&n, v0, v1, v2);
    plane->a = n.i;
    plane->b = n.j;
    plane->c = n.k;
    plane->d = -(n.i * v0->x + n.j * v0->y + n.k * v0->z);
    return plane;
}

CLUalignedbox* cluSetAlignedBox(CLUalignedbox* box,
                                const CLvertex* min, const CLvertex* max)
{
    if (box == NULL || min == NULL || max == NULL) return NULL;
    clCopyVertex(&box->min, min);
    clCopyVertex(&box->max, max);
    return box;
}
