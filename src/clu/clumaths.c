/*
 * clumaths.c - CLU math primitive arithmetic (reconstructed).
 *
 * Vertex / normal / quaternion / matrix operations.  Verified against
 * the original libCLU.so by disassembly and runtime probes.
 *
 * Conventions recovered from the binary:
 *   - binary (dst, src) style helpers take dst first (clCopyVertex etc.)
 *   - transforms are two-argument in-place: cluVertexTransform(v, m),
 *     cluNormalTransform(n, m), cluMatrixTransform(m, other)
 *   - vectors are treated as ROW vectors: v' = v * M
 */
#include <math.h>
#include <stdlib.h>
#include <string.h>
#include "cl.h"
#include "clu.h"

/* ------------------------------------------------------------------ */
/* vertex                                                              */
/* ------------------------------------------------------------------ */

CLvertex* cluVertexAdd(CLvertex* dst, const CLvertex* v)
{
    if (dst == NULL || v == NULL) return NULL;
    dst->x += v->x;
    dst->y += v->y;
    dst->z += v->z;
    return dst;
}

CLvertex* cluVertexSubtract(CLvertex* dst, const CLvertex* v)
{
    if (dst == NULL || v == NULL) return NULL;
    dst->x -= v->x;
    dst->y -= v->y;
    dst->z -= v->z;
    return dst;
}

/*
 * RECOVERED QUIRK: the original does NOT write dst and ignores b.
 * Disassembly (cluVertexDifference in libCLU.so):
 *     CLnormal tmp;                      // stack local
 *     cluNormalDifference(&tmp, dst, a); // tmp = *dst - *a
 *     return cluNormalMagnitude(&tmp);   // float in st(0)!
 * The float return value was mis-declared as CLvertex* in old callers,
 * which leaves the un-popped float on the x87 stack and poisons every
 * subsequent FP-heavy library call (stack overflow -> NaN cascades).
 */
float cluVertexDifference(CLvertex* dst, const CLvertex* a, const CLvertex* b)
{
    CLnormal tmp;
    (void)b;
    cluNormalDifference(&tmp, (const CLnormal*)dst, (const CLnormal*)a);
    return cluNormalMagnitude(&tmp);
}

float cluVertexDistance(const CLvertex* a, const CLvertex* b)
{
    CLnormal local;
    cluNormalDifference(&local, (const CLnormal*)a, (const CLnormal*)b);
    return cluNormalMagnitude(&local);
}

CLvertex* cluVertexTransform(CLvertex* v, const CLmatrix* m)
{
    float w;
    float x, y, z;

    if (v == NULL || m == NULL) return NULL;

    x = v->x * m->m00 + v->y * m->m10 + v->z * m->m20 + m->m30;
    y = v->x * m->m01 + v->y * m->m11 + v->z * m->m21 + m->m31;
    z = v->x * m->m02 + v->y * m->m12 + v->z * m->m22 + m->m32;

    (void)w;

    v->x = x;
    v->y = y;
    v->z = z;

    return v;
}

/* ------------------------------------------------------------------ */
/* normal                                                              */
/* ------------------------------------------------------------------ */

CLnormal* cluNormalAdd(CLnormal* dst, const CLnormal* n)
{
    if (dst == NULL || n == NULL) return NULL;
    dst->i += n->i;
    dst->j += n->j;
    dst->k += n->k;
    return dst;
}

CLnormal* cluNormalSubtract(CLnormal* dst, const CLnormal* n)
{
    if (dst == NULL || n == NULL) return NULL;
    dst->i -= n->i;
    dst->j -= n->j;
    dst->k -= n->k;
    return dst;
}

CLnormal* cluNormalDifference(CLnormal* dst, const CLnormal* a, const CLnormal* b)
{
    if (dst == NULL || a == NULL || b == NULL) return NULL;
    dst->i = a->i - b->i;
    dst->j = a->j - b->j;
    dst->k = a->k - b->k;
    return dst;
}

CLnormal* cluNormalScale(CLnormal* dst, float s)
{
    if (dst == NULL) return NULL;
    dst->i *= s;
    dst->j *= s;
    dst->k *= s;
    return dst;
}

float cluNormalMagnitude(const CLnormal* n)
{
    if (n == NULL) return 0.0f;
    return sqrtf(n->i * n->i + n->j * n->j + n->k * n->k);
}

CLnormal* cluNormalNormalise(CLnormal* n)
{
    float mag;
    if (n == NULL) return NULL;
    mag = cluNormalMagnitude(n);
    if (mag > 0.0f)
    {
        /* original: extended division by the float-rounded magnitude */
        n->i = (float)((long double)n->i / (long double)mag);
        n->j = (float)((long double)n->j / (long double)mag);
        n->k = (float)((long double)n->k / (long double)mag);
        return n;
    }
    return NULL;
}

float cluNormalDotProduct(const CLnormal* a, const CLnormal* b)
{
    if (a == NULL || b == NULL) return 0.0f;
    return a->i * b->i + a->j * b->j + a->k * b->k;
}

CLnormal* cluNormalCrossProduct(CLnormal* dst, const CLnormal* a, const CLnormal* b)
{
    float i, j, k;

    if (dst == NULL || a == NULL || b == NULL) return NULL;

    i = a->j * b->k - a->k * b->j;
    j = a->k * b->i - a->i * b->k;
    k = a->i * b->j - a->j * b->i;

    dst->i = i;
    dst->j = j;
    dst->k = k;

    return dst;
}

CLnormal* cluNormalTransform(CLnormal* n, const CLmatrix* m)
{
    float i, j, k;

    if (n == NULL || m == NULL) return NULL;

    i = n->i * m->m00 + n->j * m->m10 + n->k * m->m20;
    j = n->i * m->m01 + n->j * m->m11 + n->k * m->m21;
    k = n->i * m->m02 + n->j * m->m12 + n->k * m->m22;

    n->i = i;
    n->j = j;
    n->k = k;

    return n;
}

/* ------------------------------------------------------------------ */
/* quaternion                                                          */
/* ------------------------------------------------------------------ */

CLUquaternion* cluQuaternionAdd(CLUquaternion* dst, const CLUquaternion* q)
{
    if (dst == NULL || q == NULL) return NULL;
    dst->x += q->x;
    dst->y += q->y;
    dst->z += q->z;
    dst->w += q->w;
    return dst;
}

CLUquaternion* cluQuaternionSubtract(CLUquaternion* dst, const CLUquaternion* q)
{
    if (dst == NULL || q == NULL) return NULL;
    dst->x -= q->x;
    dst->y -= q->y;
    dst->z -= q->z;
    dst->w -= q->w;
    return dst;
}

CLUquaternion* cluQuaternionScale(CLUquaternion* dst, float s)
{
    if (dst == NULL) return NULL;
    dst->x *= s;
    dst->y *= s;
    dst->z *= s;
    dst->w *= s;
    return dst;
}

float cluQuaternionDotProduct(const CLUquaternion* a, const CLUquaternion* b)
{
    if (a == NULL || b == NULL) return 0.0f;
    return a->x * b->x + a->y * b->y + a->z * b->z + a->w * b->w;
}

float cluQuaternionMagnitude(const CLUquaternion* q)
{
    if (q == NULL) return 0.0f;
    return sqrtf(q->x * q->x + q->y * q->y + q->z * q->z + q->w * q->w);
}

CLUquaternion* cluQuaternionNormalise(CLUquaternion* q)
{
    float mag;
    if (q == NULL) return NULL;
    mag = cluQuaternionMagnitude(q);
    if (mag > 0.0f)
    {
        q->x = (float)((long double)q->x / (long double)mag);
        q->y = (float)((long double)q->y / (long double)mag);
        q->z = (float)((long double)q->z / (long double)mag);
        q->w = (float)((long double)q->w / (long double)mag);
        return q;
    }
    return NULL;
}

/* standard Hamilton product, in place: q = q * other */
CLUquaternion* cluQuaternionMultiply(CLUquaternion* q, const CLUquaternion* other)
{
    CLUquaternion t;
    float x, y, z, w;

    if (q == NULL || other == NULL) return NULL;

    t = *q;

    x = t.w * other->x + t.x * other->w + t.y * other->z - t.z * other->y;
    y = t.w * other->y + t.y * other->w + t.z * other->x - t.x * other->z;
    z = t.w * other->z + t.z * other->w + t.x * other->y - t.y * other->x;
    w = t.w * other->w - (t.x * other->x + t.y * other->y + t.z * other->z);

    q->x = x;
    q->y = y;
    q->z = z;
    q->w = w;

    return q;
}

CLUquaternion* cluQuaternionConjugate(CLUquaternion* dst)
{
    if (dst == NULL) return NULL;
    dst->x = -dst->x;
    dst->y = -dst->y;
    dst->z = -dst->z;
    return dst;
}

CLUquaternion* cluQuaternionInvert(CLUquaternion* dst)
{
    cluQuaternionNormalise(dst);
    return cluQuaternionConjugate(dst);
}

CLUquaternion* cluQuaternionPower(CLUquaternion* q, float e)
{
    CLnormal axis;
    float s;

    if (q == NULL) return NULL;

    axis.i = q->x;
    axis.j = q->y;
    axis.k = q->z;

    s = sqrtf(1.0f - q->w * q->w);
    if (s != 0.0f)
    {
        axis.i /= s;
        axis.j /= s;
        axis.k /= s;
    }

    cluSetQuaternionAxisAngle(q, &axis, cluQuaternionAngle(q) * e);

    return q;
}

float cluQuaternionAngle(const CLUquaternion* q)
{
    if (q == NULL) return 0.0f;
    return (float)acos((double)q->w) * 180.0f / (float)M_PI_2;
}

bool cluQuaternionEquals(const CLUquaternion* a, const CLUquaternion* b, float eps)
{
    float sum;

    if (a == NULL || b == NULL) return 0;

    sum = fabsf(a->x - b->x) + fabsf(a->y - b->y) +
          fabsf(a->z - b->z) + fabsf(a->w - b->w);

    return (eps > sum) ? 1 : 0;
}

/* ------------------------------------------------------------------ */
/* matrix                                                              */
/* ------------------------------------------------------------------ */

/* m = m * other (row-major, reads from a copy) */
CLmatrix* cluMatrixTransform(CLmatrix* m, const CLmatrix* other)
{
    CLmatrix t;
    float* mm;
    const float* o;
    int i, j;

    if (m == NULL || other == NULL) return NULL;

    t = *m;
    mm = &t.m00;
    o  = &other->m00;

    for (i = 0; i < 4; i++)
    {
        for (j = 0; j < 4; j++)
        {
            (&m->m00)[i * 4 + j] =
                mm[i * 4 + 0] * o[0 * 4 + j] +
                mm[i * 4 + 1] * o[1 * 4 + j] +
                mm[i * 4 + 2] * o[2 * 4 + j] +
                mm[i * 4 + 3] * o[3 * 4 + j];
        }
    }

    return m;
}

CLmatrix* cluMatrixTranslate(CLmatrix* m, const CLvertex* t)
{
    if (m == NULL || t == NULL) return NULL;
    m->m30 += t->x;
    m->m31 += t->y;
    m->m32 += t->z;
    return m;
}

/*
 * The original "invert" is the rigid-transform shortcut:
 *   t'_j = -(tx*m_j0 + ty*m_j1 + tz*m_j2)   (original rows)
 *   then transpose the upper-left 3x3; m03..m23 and m33 untouched.
 */
CLmatrix* cluMatrixInvert(CLmatrix* m)
{
    CLmatrix t;
    float tx, ty, tz;
    float tmp;

    if (m == NULL) return NULL;

    t  = *m;
    tx = t.m30;
    ty = t.m31;
    tz = t.m32;

    m->m30 = 0.0f - (tx * t.m00 + ty * t.m01 + tz * t.m02);
    m->m31 = -(tx * t.m10 + ty * t.m11 + tz * t.m12);
    m->m32 = 0.0f - (tx * t.m20 + ty * t.m21 + tz * t.m22);

    tmp = t.m01; m->m01 = t.m10; m->m10 = tmp;
    tmp = t.m02; m->m02 = t.m20; m->m20 = tmp;
    tmp = t.m12; m->m12 = t.m21; m->m21 = tmp;

    return m;
}

/* ------------------------------------------------------------------ */
/* plane                                                               */
/* ------------------------------------------------------------------ */

float cluPlaneDistance(const CLUplane* p, const CLvertex* v)
{
    if (p == NULL || v == NULL) return 0.0f;
    return p->a * v->x + p->b * v->y + p->c * v->z + p->d;
}

CLUplane* cluPlaneNormalise(CLUplane* p)
{
    float mag;
    if (p == NULL) return NULL;
    mag = sqrtf(p->a * p->a + p->b * p->b + p->c * p->c);
    if (mag != 0.0f)
    {
        p->a /= mag;
        p->b /= mag;
        p->c /= mag;
        p->d /= mag;
    }
    return p;
}

/* row-vector plane transform: (a,b,c,d) = (a,b,c,d) * m */
CLUplane* cluPlaneTransform(CLUplane* p, const CLmatrix* m)
{
    float a, b, c, d;

    if (p == NULL || m == NULL) return NULL;

    a = p->a; b = p->b; c = p->c; d = p->d;

    p->a = a * m->m00 + b * m->m10 + c * m->m20 + d * m->m30;
    p->b = a * m->m01 + b * m->m11 + c * m->m21 + d * m->m31;
    p->c = a * m->m02 + b * m->m12 + c * m->m22 + d * m->m32;
    p->d = a * m->m03 + b * m->m13 + c * m->m23 + d * m->m33;

    return p;
}

/*
 * "intersect" is true when the (signed) plane distance of the ray
 * origin is <= 0 (i.e. the origin is behind or on the plane).
 * NaN distances count as false (x87 ordered compare semantics).
 */
bool cluPlaneIntersect(const CLUplane* p, const CLUray* r)
{
    float dist;

    if (p == NULL || r == NULL) return 0;

    dist = cluPlaneDistance(p, (const CLvertex*)&r->origin);

    return (dist <= 0.0f) ? 1 : 0;
}

/* faithful quirk: true only when the sphere lies entirely behind */
bool cluPlaneIntersectSphere(const CLUplane* p, const CLUsphere* s)
{
    float dist;

    if (p == NULL || s == NULL) return 0;

    dist = cluPlaneDistance(p, (const CLvertex*)&s->origin);

    return (-s->radius >= dist) ? 1 : 0;
}

/* ------------------------------------------------------------------ */
/* ray                                                                 */
/* ------------------------------------------------------------------ */

CLUray* cluRayTransform(CLUray* r, const CLmatrix* m)
{
    if (r == NULL || m == NULL) return NULL;
    cluVertexTransform(&r->origin, m);
    cluNormalTransform(&r->direction, m);
    return r;
}

/*
 * Faithfully reproduced test (returns 1.0f / 0.0f):
 *   dd = |w|^2 - r^2 ;  dd <= 0 or NaN      -> 1
 *   e  = dot(w, dir) ;  e  <= 0 or NaN      -> 0
 *   e*e > dd                                 -> 1 else 0
 */
float cluRayDistanceSphere(const CLUray* r, const CLUsphere* s)
{
    float wx, wy, wz;
    float dd, e;

    if (r == NULL || s == NULL) return 0.0f;

    wx = s->origin.x - r->origin.x;
    wy = s->origin.y - r->origin.y;
    wz = s->origin.z - r->origin.z;

    dd = wx * wx + wy * wy + wz * wz - s->radius * s->radius;

    if (!(0.0f < dd)) return 1.0f;

    e = wx * r->direction.i + wy * r->direction.j + wz * r->direction.k;

    if (!(0.0f < e)) return 0.0f;

    return (e * e > dd) ? 1.0f : 0.0f;
}

/*
 * Faithful quadratic: a = d.d, b2 = 2 d.m, c = m.m - r*r with
 * m = ray.origin - sphere.origin.
 * disc = b2*b2 - 4ac > 0  ->  t = (-b2 - sqrt(disc)) / (2a), return 1.
 * disc <= 0 / NaN         ->  return 0 (t untouched).
 */
bool cluRayIntersectSphere(float* t, const CLUray* r, const CLUsphere* s)
{
    CLnormal m;
    long double a, b2, c, disc;

    if (r == NULL || s == NULL) return 0;

    cluNormalDifference(&m, (const CLnormal*)&r->origin,
                        (const CLnormal*)&s->origin);

    a  = (long double)cluNormalDotProduct(&r->direction, &r->direction);
    b2 = (long double)(2.0f * cluNormalDotProduct(&r->direction, &m));
    c  = (long double)cluNormalDotProduct(&m, &m)
         - (long double)s->radius * (long double)s->radius;

    disc = b2 * b2 - 4.0L * a * c;

    if (disc > 0.0L)
    {
        if (t != NULL) *t = (float)((-b2 - sqrtl(disc)) / (2.0L * a));
        return 1;
    }

    return 0;
}

/* Möller-Trumbore style intersection (as in original) */
bool cluRayIntersectTriangle(float out[3], const CLUray* r,
                            const CLvertex* v0, const CLvertex* v1, const CLvertex* v2)
{
    CLnormal e1, e2, p, q, tv;
    float det, inv, u, v, t;

    if (r == NULL || v0 == NULL || v1 == NULL || v2 == NULL) return 0;

    e1.i = v1->x - v0->x; e1.j = v1->y - v0->y; e1.k = v1->z - v0->z;
    e2.i = v2->x - v0->x; e2.j = v2->y - v0->y; e2.k = v2->z - v0->z;

    (void)inv;

    cluNormalCrossProduct(&p, &r->direction, &e2);
    det = cluNormalDotProduct(&e1, &p);

    if (!(0.0f < det)) return 0;

    tv.i = r->origin.x - v0->x;
    tv.j = r->origin.y - v0->y;
    tv.k = r->origin.z - v0->z;

    u = cluNormalDotProduct(&tv, &p);
    if (!(0.0f <= u)) return 0;
    if (det < u) return 0;

    cluNormalCrossProduct(&q, &tv, &e1);
    v = cluNormalDotProduct(&r->direction, &q);
    if (!(0.0f <= v)) return 0;
    if (det < u + v) return 0;

    t = cluNormalDotProduct(&e2, &q);
    if (!(0.0f <= t) || det <= t) return 0;

    /* the original never writes the out parameter */

    return 1;
}

/* ------------------------------------------------------------------ */
/* sphere                                                              */
/* ------------------------------------------------------------------ */

float cluSphereDistance(const CLUsphere* s, const CLvertex* v)
{
    if (s == NULL || v == NULL) return 0.0f;
    return cluVertexDistance((const CLvertex*)&s->origin, v) - s->radius;
}

float cluSphereDistanceSphere(const CLUsphere* a, const CLUsphere* b)
{
    if (a == NULL || b == NULL) return 0.0f;
    return cluSphereDistance(a, (const CLvertex*)&b->origin) - b->radius;
}

bool cluSphereIntersect(const CLUsphere* s, const CLvertex* v)
{
    float d;
    if (s == NULL || v == NULL) return 0;
    d = cluVertexDistance((const CLvertex*)&s->origin, v) - s->radius;
    return (0.0f >= d) ? 1 : 0;
}

bool cluSphereIntersectSphere(const CLUsphere* a, const CLUsphere* b)
{
    if (a == NULL || b == NULL) return 0;
    return (0.0f >= cluSphereDistanceSphere(a, b)) ? 1 : 0;
}

CLUsphere* cluSphereAddSphere(CLUsphere* dst, const CLUsphere* a, const CLUsphere* b)
{
    CLnormal dvec;
    float d;

    if (dst == NULL || a == NULL || b == NULL) return NULL;

    cluNormalDifference(&dvec, (const CLnormal*)&b->origin,
                        (const CLnormal*)&a->origin);
    d = cluNormalMagnitude(&dvec);

    if (d + a->radius <= b->radius)
    {
        *dst = *b;
        return dst;
    }
    if (d + b->radius <= a->radius)
    {
        *dst = *a;
        return dst;
    }

    if (d != 0.0f)
    {
        dvec.i /= d;
        dvec.j /= d;
        dvec.k /= d;
    }

    dst->radius = 0.5f * (d + a->radius + b->radius);
    dst->origin.x = a->origin.x + 0.5f * (d + b->radius - a->radius) * dvec.i;
    dst->origin.y = a->origin.y + 0.5f * (d + b->radius - a->radius) * dvec.j;
    dst->origin.z = a->origin.z + 0.5f * (d + b->radius - a->radius) * dvec.k;

    return dst;
}

float cluSphereVolume(const CLUsphere* s)
{
    if (s == NULL) return 0.0f;
    /* the original uses a pre-rounded float 4*pi/3 stored as double */
    return (float)(4.1887903296220665L * (long double)s->radius
                   * (long double)s->radius * (long double)s->radius);
}

/* ------------------------------------------------------------------ */
/* cone                                                                */
/* ------------------------------------------------------------------ */

/* true when tan(half_angle) >= cos(angle between axis and sphere) */
bool cluConeIntersect(const CLUcone* c, const CLUsphere* s)
{
    CLnormal w;
    double tanv, dot;

    if (c == NULL || s == NULL) return 0;

    cluNormalDifference(&w, (const CLnormal*)&s->origin,
                        (const CLnormal*)&c->origin);
    cluNormalNormalise(&w);

    dot  = (double)cluNormalDotProduct(&c->direction, &w);
    tanv = tan((double)((M_PI_2 * (long double)c->half_angle) / 90.0L));

    return (tanv < dot) ? 0 : 1;
}

bool cluConeIntersectSphere(const CLUcone* c, const CLUsphere* s)
{
    CLUcone local;
    CLnormal dir;
    float theta, lhs, dot;

    if (c == NULL || s == NULL) return 0;

    cluSetConeSphereVertex(&local, s, (const CLvertex*)&c->origin);

    dir = local.direction;
    cluNormalNormalise(&dir);

    dot = cluNormalDotProduct(&dir, &c->direction);

    theta = (float)acos((double)dot);
    lhs   = (local.half_angle + c->half_angle) * (float)M_PI_2 / 90.0f;

    return (lhs >= theta) ? 1 : 0;
}

/*
 * r = tan(half_angle deg) * |direction|   (float rounded),
 * volume = (pi/3 rounded-to-float) * r * r * |direction|.
 * half_angle >= 90 degrees -> +INFINITY.
 */
float cluConeVolume(const CLUcone* c)
{
    long double len, rad, r;

    if (c == NULL) return 0.0f;

    if (c->half_angle >= 90.0f) return (float)INFINITY;

    len = (long double)cluNormalMagnitude(&c->direction);
    rad = (M_PI_2 * (long double)c->half_angle) / 90.0L;
    r   = (long double)(float)(tan((double)rad) * (double)len);

    return (float)(1.0471975824055166L * r * r * len);
}

/* ------------------------------------------------------------------ */
/* aligned box                                                         */
/* ------------------------------------------------------------------ */

float cluAlignedBoxWidth(const CLUalignedbox* b)
{
    if (b == NULL) return 0.0f;
    return b->max.x - b->min.x;
}

float cluAlignedBoxHeight(const CLUalignedbox* b)
{
    if (b == NULL) return 0.0f;
    return b->max.y - b->min.y;
}

float cluAlignedBoxDepth(const CLUalignedbox* b)
{
    if (b == NULL) return 0.0f;
    return b->max.z - b->min.z;
}

CLvertex* cluAlignedBoxOrigin(CLvertex* v, const CLUalignedbox* b)
{
    if (v == NULL || b == NULL) return NULL;
    return cluSetVertex(v,
        0.5f * (b->max.x + b->min.x),
        0.5f * (b->max.y + b->min.y),
        0.5f * (b->max.z + b->min.z));
}

/* ------------------------------------------------------------------ */
/* frustum                                                             */
/* ------------------------------------------------------------------ */

/*
 * "intercept": the ray origin must lie strictly in front of every
 * frustum plane (distance > 0, ordered) for the result to be true.
 * True as soon as any plane test fails.
 */
bool cluFrustumIntercept(const CLUfrustum* f, const CLUray* r)
{
    int i;
    if (f == NULL || r == NULL) return 0;
    for (i = 0; i < 6; i++)
        if (cluPlaneIntersect(&f->plane[i], r)) return 0;
    return 1;
}

bool cluFrustumInterceptSphere(const CLUfrustum* f, const CLUsphere* s)
{
    int i;
    if (f == NULL || s == NULL) return 0;
    for (i = 0; i < 6; i++)
        if (cluPlaneIntersectSphere(&f->plane[i], s)) return 0;
    return 1;
}

/* ------------------------------------------------------------------ */
/* cone sum (enclosing cone)                                           */
/* ------------------------------------------------------------------ */

CLUcone* cluConeAddCone(CLUcone* dst, const CLUcone* a, const CLUcone* b)
{
    CLnormal axis;
    CLUcone local;
    CLmatrix mat;
    CLUquaternion quat;
    float dot, theta, half;

    if (dst == NULL || a == NULL || b == NULL) return NULL;

    dot = cluNormalDotProduct(&a->direction, &b->direction);

    theta = (float)acos((double)dot) * 90.0f / (float)M_PI_2;

    half = theta + a->half_angle;

    if (b->half_angle <= half)
    {
        /* b not containing a: bisect */
        half = 0.5f * (half + b->half_angle);
    }
    else
    {
        /* a inside b */
        half = 0.5f * (half + b->half_angle);
    }

    /* rotate a->direction toward b->direction by half the turn */
    clDefaultNormal(&axis);
    cluNormalCrossProduct(&axis, &a->direction, &b->direction);

    cluDefaultQuaternion(&quat);
    clDefaultMatrix(&mat);

    cluSetQuaternionAxisAngle(&quat, &axis,
        (theta + a->half_angle) * 0.5f - (half - b->half_angle));
    cluSetMatrixOrientation(&mat, &quat);

    clCopyVertex((CLvertex*)&dst->origin, (const CLvertex*)&a->origin);
    clCopyNormal(&dst->direction, &a->direction);

    cluNormalTransform(&dst->direction, &mat);
    cluNormalNormalise(&dst->direction);

    dst->half_angle = half;

    (void)local;

    return dst;
}
