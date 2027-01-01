/*
 * cluutility.c - CLU utility geometry types (reconstructed phase 1)
 *
 * Covers quaternion/plane/sphere/cone/ray/alignedbox:
 *   new = bare malloc; delete = free; copy = NULL-safe struct copy
 *   returning dst; defaults per runtime probe; prints use format strings
 *   recovered byte-exactly from the original .rodata.
 *
 * Faithful originals reproduced:
 *   - cluPrintRay and cluPrintAlignedBox have NO closing brace.
 *   - cluDefaultNormal direction conventions as probed.
 *
 * Splitting into clunew.c/cludelete.c/... can follow once all
 * families are recovered; the original file names are known.
 */
#include <stdlib.h>
#include <stdio.h>
#include <cl.h>
#include <clu.h>

/* ---------------- new / delete ---------------- */

CLUquaternion* cluNewQuaternion(void)
{
    return (CLUquaternion*) malloc(sizeof(CLUquaternion));
}
CLUplane* cluNewPlane(void)      { return (CLUplane*) malloc(sizeof(CLUplane)); }
CLUsphere* cluNewSphere(void)    { return (CLUsphere*) malloc(sizeof(CLUsphere)); }
CLUcone* cluNewCone(void)        { return (CLUcone*) malloc(sizeof(CLUcone)); }
CLUray* cluNewRay(void)          { return (CLUray*) malloc(sizeof(CLUray)); }
CLUalignedbox* cluNewAlignedBox(void)
{
    return (CLUalignedbox*) malloc(sizeof(CLUalignedbox));
}

void cluDeleteQuaternion (CLUquaternion* q) { free(q); }
void cluDeletePlane      (CLUplane* p)      { free(p); }
void cluDeleteSphere     (CLUsphere* s)     { free(s); }
void cluDeleteCone       (CLUcone* c)       { free(c); }
void cluDeleteRay        (CLUray* r)        { free(r); }
void cluDeleteAlignedBox (CLUalignedbox* b) { free(b); }

/* ---------------- copy ---------------- */

CLUquaternion* cluCopyQuaternion(CLUquaternion* dst, const CLUquaternion* src)
{
    if (dst != NULL && src != NULL) *dst = *src;
    return dst;
}
CLUplane* cluCopyPlane(CLUplane* dst, const CLUplane* src)
{
    if (dst != NULL && src != NULL) *dst = *src;
    return dst;
}
CLUsphere* cluCopySphere(CLUsphere* dst, const CLUsphere* src)
{
    if (dst != NULL && src != NULL) *dst = *src;
    return dst;
}
CLUcone* cluCopyCone(CLUcone* dst, const CLUcone* src)
{
    if (dst != NULL && src != NULL) *dst = *src;
    return dst;
}
CLUray* cluCopyRay(CLUray* dst, const CLUray* src)
{
    if (dst != NULL && src != NULL) *dst = *src;
    return dst;
}
CLUalignedbox* cluCopyAlignedBox(CLUalignedbox* dst, const CLUalignedbox* src)
{
    if (dst != NULL && src != NULL) *dst = *src;
    return dst;
}

/* ---------------- default ---------------- */

CLUquaternion* cluDefaultQuaternion(CLUquaternion* q)
{
    q->x = 0.0f; q->y = 0.0f; q->z = 0.0f; q->w = 1.0f;
    return q;
}

CLUplane* cluDefaultPlane(CLUplane* p)
{
    if (p == NULL) return NULL;
    /* original stores 0.0f at a,b,d and 1.0f at c (offsets 0,4,c / 8) */
    p->a = 0.0f; p->b = 0.0f; p->c = 1.0f; p->d = 0.0f;
    return p;
}

CLUsphere* cluDefaultSphere(CLUsphere* s)
{
    clDefaultVertex(&s->origin);
    s->radius = 0.0f;
    return s;
}

CLUcone* cluDefaultCone(CLUcone* c)
{
    clDefaultVertex(&c->origin);
    clDefaultNormal(&c->direction);
    c->half_angle = 0.0f;
    return c;
}

CLUray* cluDefaultRay(CLUray* r)
{
    clDefaultVertex(&r->origin);
    clDefaultNormal(&r->direction);
    return r;
}

CLUalignedbox* cluDefaultAlignedBox(CLUalignedbox* b)
{
    clDefaultVertex(&b->min);
    clDefaultVertex(&b->max);
    return b;
}

/* ---------------- setters (trivial ones) ---------------- */

CLvertex* cluSetVertex(CLvertex* v, float x, float y, float z)
{
    v->x = x; v->y = y; v->z = z;
    return v;
}

CLnormal* cluSetNormal(CLnormal* n, float i, float j, float k)
{
    n->i = i; n->j = j; n->k = k;
    return n;
}

CLcolour* cluSetColour(CLcolour* c, float r, float g, float b, float a)
{
    c->r = r; c->g = g; c->b = b; c->a = a;
    return c;
}

CLtexcoord* cluSetTexCoord(CLtexcoord* t, float s, float t_)
{
    t->s = s; t->t = t_;
    return t;
}

CLUquaternion* cluSetQuaternion(CLUquaternion* q, float x, float y, float z, float w)
{
    q->x = x; q->y = y; q->z = z; q->w = w;
    return q;
}

/* NOTE: the original has NO plain cluSetPlane/cluSetSphere/cluSetCone
 * (only composite setters like cluSetPlaneTriangle, cluSetSphereMesh,
 * cluSetConeSphereVertex).  cluSetRay exists but makes 3 internal calls
 * (TODO investigate) and is not implemented yet. */

/* ---------------- print ---------------- */

void cluPrintQuaternion(const CLUquaternion* q)
{
    printf("CLUquaternion{x = %f, y = %f, z = %f, w = %f}\n",
           q->x, q->y, q->z, q->w);
}

void cluPrintPlane(const CLUplane* p)
{
    printf("CLUplane{a = %f, b = %f, c = %f, d = %f}\n",
           p->a, p->b, p->c, p->d);
}

void cluPrintSphere(const CLUsphere* s)
{
    printf("CLUsphere\n{\norigin = ");
    clPrintVertex(&s->origin);
    printf("radius = %f\n}\n", s->radius);
}

void cluPrintCone(const CLUcone* c)
{
    printf("CLUcone\n{\norigin = ");
    clPrintVertex(&c->origin);
    printf("direction = ");
    clPrintNormal(&c->direction);
    printf("half_angle = %f\n}\n", c->half_angle);
}

void cluPrintRay(const CLUray* r)
{
    printf("CLUray\n{\norigin = ");
    clPrintVertex(&r->origin);
    printf("direction = ");
    clPrintNormal(&r->direction);
    /* no closing brace: faithful to original */
}

void cluPrintAlignedBox(const CLUalignedbox* b)
{
    printf("CLUalignedbox\n{\nmin = ");
    clPrintVertex(&b->min);
    printf("max = ");
    clPrintVertex(&b->max);
    /* no closing brace: faithful to original */
}
