/*
 * clu.h - Clean3D utility library (reconstructed, PARTIAL)
 *
 * Recovered from libCLU.so, call sites in zf_new/ and xg/, and runtime
 * probes.  Math-type layouts and the vertex/normal/quaternion/matrix/
 * plane/sphere/cone/ray families are verified; the full function set
 * (see docs/api_CLU.txt) is being migrated as each family is verified.
 */
#ifndef __CLU_H
#define __CLU_H

#include <cl.h>

#ifdef __cplusplus
extern "C" {
#endif

/* ------------------------------------------------------------------ */
/* Utility geometry types (layouts verified by runtime probe)          */
/* ------------------------------------------------------------------ */

typedef struct CLUsphere     CLUsphere;
typedef struct CLUcone       CLUcone;
typedef struct CLUplane      CLUplane;
typedef struct CLUray        CLUray;
typedef struct CLUquaternion CLUquaternion;
typedef struct CLUalignedbox CLUalignedbox;
typedef struct CLUfrustum    CLUfrustum;
typedef struct CLUbox        CLUbox;  /* zf_heightmap.c local alias    */

/* 16 bytes */
struct CLUsphere
{
    CLvertex origin;
    float    radius;
};

/* 28 bytes */
struct CLUcone
{
    CLvertex origin;
    CLnormal direction;
    float    half_angle;
};

/* 16 bytes */
struct CLUplane
{
    float a, b, c, d;
};

/* 24 bytes */
struct CLUray
{
    CLvertex origin;
    CLnormal direction;
};

/* 16 bytes */
struct CLUquaternion
{
    float x, y, z, w;
};

/* 24 bytes */
struct CLUalignedbox
{
    CLvertex min;
    CLvertex max;
};

/* 96 bytes: six clip planes (offsets 0x00..0x50 seen in
 * cluFrustumIntercept; order left right bottom top near far as
 * extracted by cluSetFrustumModelviewProjection) */
struct CLUfrustum
{
    CLUplane plane[6];
};

/* ------------------------------------------------------------------ */
/* Copy / default / delete / new for utility types                     */
/* ------------------------------------------------------------------ */
CLUquaternion* cluCopyQuaternion(CLUquaternion* dst, const CLUquaternion* src);
CLUplane*      cluCopyPlane     (CLUplane* dst, const CLUplane* src);
CLUsphere*     cluCopySphere    (CLUsphere* dst, const CLUsphere* src);
CLUcone*       cluCopyCone      (CLUcone* dst, const CLUcone* src);
CLUray*        cluCopyRay       (CLUray* dst, const CLUray* src);
CLUalignedbox* cluCopyAlignedBox(CLUalignedbox* dst, const CLUalignedbox* src);

CLUquaternion*          cluDefaultQuaternion     (CLUquaternion* q);
CLUplane*          cluDefaultPlane     (CLUplane* p);
CLUsphere*          cluDefaultSphere     (CLUsphere* s);
CLUcone*          cluDefaultCone     (CLUcone* c);
CLUray*          cluDefaultRay     (CLUray* r);
CLUalignedbox*          cluDefaultAlignedBox     (CLUalignedbox* b);

void cluDeleteQuaternion (CLUquaternion* q);
void cluDeletePlane      (CLUplane* p);
void cluDeleteSphere     (CLUsphere* s);
void cluDeleteCone       (CLUcone* c);
void cluDeleteRay        (CLUray* r);
void cluDeleteAlignedBox (CLUalignedbox* b);

CLUquaternion* cluNewQuaternion (void);
CLUplane*      cluNewPlane      (void);
CLUsphere*     cluNewSphere     (void);
CLUcone*       cluNewCone       (void);
CLUray*        cluNewRay        (void);
CLUalignedbox* cluNewAlignedBox (void);

/* ------------------------------------------------------------------ */
/* Print                                                               */
/* ------------------------------------------------------------------ */
void cluPrintQuaternion (const CLUquaternion* q);
void cluPrintPlane      (const CLUplane* p);
void cluPrintSphere     (const CLUsphere* s);
void cluPrintCone       (const CLUcone* c);
void cluPrintRay        (const CLUray* r);
void cluPrintAlignedBox (const CLUalignedbox* b);

/* ------------------------------------------------------------------ */
/* Setters                                                             */
/* ------------------------------------------------------------------ */
CLvertex* cluSetVertex(CLvertex* v, float x, float y, float z);   /* verified ABI */
CLnormal* cluSetNormal(CLnormal* n, float i, float j, float k);
CLcolour* cluSetColour(CLcolour* c, float r, float g, float b, float a);
CLtexcoord* cluSetTexCoord(CLtexcoord* t, float s, float t_);
CLUplane* cluSetPlaneTriangle(CLUplane* p, const CLvertex* v0, const CLvertex* v1, const CLvertex* v2);
CLUplane* cluSetPlaneVertexNormal(CLUplane* p, const CLvertex* v, const CLnormal* n);
CLUray* cluSetRay(CLUray* r, float ox, float oy, float oz, float dx, float dy, float dz);
CLUray* cluSetRayOriginDestination(CLUray* r, const CLvertex* origin, const CLvertex* destination);
CLUcone* cluConeAddCone(CLUcone* dst, const CLUcone* a, const CLUcone* b);
/* Tangent (enclosing) cone with apex at v wrapping sphere s.
 * DOMAIN: requires dist(v, s->origin) >= s->radius.  Like the 2007
 * original (QUIRK CU-09, deliberately preserved on main) the setter
 * has no error channel: when the vertex lies INSIDE the sphere the
 * half_angle comes out NaN - treat that as the domain-error signal,
 * it fail-closes every cone containment test downstream.  Use
 * cluTestConeSphereVertex() to check the domain BEFORE computing.
 * When dist == 0 the direction is left as the raw (0,0,0) vector
 * (cluNormalNormalise refuses the zero magnitude, QUIRK CU-02). */
CLUcone* cluSetConeSphereVertex(CLUcone* c, const CLUsphere* s, const CLvertex* v);

/* Domain predicate for cluSetConeSphereVertex (post-v1.0.0 addition;
 * pure query, touches nothing).  Returns true exactly when the
 * tangent cone is geometrically defined: s, v non-NULL,
 * dist(v, s->origin) >= s->radius (apex outside or on the sphere, so
 * half_angle is finite), and dist > 0 (a usable direction exists).
 * false means cluSetConeSphereVertex would produce a NaN half_angle
 * (dist < radius) or a zero-length direction (dist == 0). */
bool cluTestConeSphereVertex(const CLUsphere* s, const CLvertex* v);
CLUquaternion* cluSetQuaternion(CLUquaternion* q, float x, float y, float z, float w);
CLUquaternion* cluSetQuaternionAxisAngle(CLUquaternion* q, const CLnormal* axis, float angle_degrees);
CLUquaternion* cluSetQuaternionMatrix(CLUquaternion* q, const CLmatrix* m);
CLmatrix* cluSetMatrix(CLmatrix* m, float m00, float m01, float m02, float m03,
                       float m10, float m11, float m12, float m13,
                       float m20, float m21, float m22, float m23,
                       float m30, float m31, float m32, float m33);
CLmatrix* cluSetMatrixPosition(CLmatrix* m, const CLvertex* p);
CLmatrix* cluSetMatrixOrientation(CLmatrix* m, const CLUquaternion* q);
CLmatrix* cluSetMatrixAxesOrigin(CLmatrix* m, const CLnormal* x, const CLnormal* y, const CLnormal* z, const CLvertex* o);
CLnormal* cluSetNormalMatrixAxisX(CLnormal* n, const CLmatrix* m);
CLnormal* cluSetNormalMatrixAxisY(CLnormal* n, const CLmatrix* m);
CLnormal* cluSetNormalMatrixAxisZ(CLnormal* n, const CLmatrix* m);
CLnormal* cluSetNormalPlane(CLnormal* n, const CLUplane* p);
CLnormal* cluSetNormalTriangle(CLnormal* n, const CLvertex* a, const CLvertex* b, const CLvertex* c);
CLnormal* cluSetNormalQuaternionAxis(CLnormal* n, const CLUquaternion* q);
CLUfrustum* cluSetFrustumModelviewProjection(CLUfrustum* f, const CLmatrix* modelview, const CLmatrix* projection);
CLUsphere* cluSetSphereMesh(CLUsphere* s, const CLmesh* mesh);
CLUsphere* cluSetSphereModel(CLUsphere* s, const CLmodel* model);
CLUalignedbox* cluSetAlignedBox(CLUalignedbox* b, const CLvertex* min, const CLvertex* max);
CLvertex* cluSetVertexRayT(CLvertex* v, const CLUray* r, float t);
CLvertex* cluSetVertexRayDistance(CLvertex* v, const CLUray* r, float d);
void cluSetEdgeFlag(CLedgeflag* e, unsigned char value);
CLlight*  cluSetLightPoint(CLlight* l, const CLvertex* position);
CLlight*  cluSetLightDirectional(CLlight* l, const CLnormal* direction);
CLlight*  cluSetLightSpotLight(CLlight* l, const CLvertex* position, const CLnormal* direction, float exponent);
CLlight*  cluSetLightSubtle(CLlight* l);
CLtexture* cluSetTextureImage(CLtexture* t, const CLimage* image);
CLimage*  cluSetImageChessBoard(CLimage* image);
CLimage*  cluSetImageColorBuffer(CLimage* image);
CLcolour* cluColourGeneratePalette(int reds, int greens, int blues);

/* ------------------------------------------------------------------ */
/* Vertex / normal arithmetic (dst-first, returns dst)                 */
/* ------------------------------------------------------------------ */
CLvertex* cluVertexAdd     (CLvertex* dst, const CLvertex* v);        /* verified */
CLvertex* cluVertexSubtract(CLvertex* dst, const CLvertex* v);
/* RECOVERED: returns float (magnitude of *dst - *a); does NOT write dst, ignores b */
float cluVertexDifference(CLvertex* dst, const CLvertex* a, const CLvertex* b);
CLnormal* cluNormalAdd     (CLnormal* dst, const CLnormal* n);
CLnormal* cluNormalSubtract(CLnormal* dst, const CLnormal* n);
CLnormal* cluNormalDifference(CLnormal* dst, const CLnormal* a, const CLnormal* b);
CLnormal* cluNormalScale   (CLnormal* dst, float s);
CLnormal* cluNormalNormalise(CLnormal* n);                            /* verified */
CLnormal* cluNormalTransform(CLnormal* n, const CLmatrix* m);   /* 2-arg in-place */
CLnormal* cluNormalCrossProduct(CLnormal* dst, const CLnormal* a, const CLnormal* b);
float     cluNormalDotProduct  (const CLnormal* a, const CLnormal* b);
float     cluNormalMagnitude   (const CLnormal* n);
float     cluVertexDistance    (const CLvertex* a, const CLvertex* b); /* verified */
CLvertex* cluVertexTransform(CLvertex* v, const CLmatrix* m);   /* 2-arg in-place (proven by xg/zf call sites); NULL if w==0 */
CLvertex* cluSetVertexMatrixOrigin(CLvertex* dst, const CLmatrix* m);

/* ------------------------------------------------------------------ */
/* Quaternion arithmetic                                               */
/* ------------------------------------------------------------------ */
CLUquaternion* cluQuaternionAdd      (CLUquaternion* dst, const CLUquaternion* q);
CLUquaternion* cluQuaternionSubtract (CLUquaternion* dst, const CLUquaternion* q);
CLUquaternion* cluQuaternionScale    (CLUquaternion* dst, float s);
CLUquaternion* cluQuaternionMultiply (CLUquaternion* q, const CLUquaternion* other); /* in-place q = q*other */
CLUquaternion* cluQuaternionConjugate(CLUquaternion* dst);
CLUquaternion* cluQuaternionInvert   (CLUquaternion* dst);
CLUquaternion* cluQuaternionNormalise(CLUquaternion* q);
CLUquaternion* cluQuaternionPower    (CLUquaternion* q, float e);
float          cluQuaternionDotProduct(const CLUquaternion* a, const CLUquaternion* b);
float          cluQuaternionMagnitude  (const CLUquaternion* q);
float          cluQuaternionAngle      (const CLUquaternion* q);
bool            cluQuaternionEquals     (const CLUquaternion* a, const CLUquaternion* b, float eps);

/* ------------------------------------------------------------------ */
/* Matrix arithmetic                                                   */
/* ------------------------------------------------------------------ */
CLmatrix* cluMatrixInvert   (CLmatrix* m);
CLmatrix* cluMatrixTranslate(CLmatrix* m, const CLvertex* t);  /* m30..32 += t */
CLmatrix* cluMatrixTransform(CLmatrix* m, const CLmatrix* other); /* in-place m = m*other */

/* ------------------------------------------------------------------ */
/* Intersection / distance queries
 * (const/bool pass, post-v1.0.0: these predicates returned exactly
 * 0/1 in the 2007 originals - proven from the disassembly-derived
 * bodies - and are now bool; NULL arguments report 0/false.
 * cluRayIntersectSphere additionally stores t; cluRayIntersectTriangle
 * stores the hit point in out[3].  cluMeshRemoveVertex returning
 * always-false is the FAITHFUL contract (its 2007 body returns 0 on
 * every path).)                                                  */
/* ------------------------------------------------------------------ */
float cluPlaneDistance        (const CLUplane* p, const CLvertex* v);
bool   cluPlaneIntersect       (const CLUplane* p, const CLUray* r);
bool   cluPlaneIntersectSphere (const CLUplane* p, const CLUsphere* s);
CLUplane* cluPlaneNormalise   (CLUplane* p);
CLUplane* cluPlaneTransform   (CLUplane* p, const CLmatrix* m);   /* d' = d * m33 quirk */
CLUray* cluRayTransform       (CLUray* r, const CLmatrix* m);
bool   cluSphereIntersect      (const CLUsphere* s, const CLvertex* v);
bool   cluSphereIntersectSphere(const CLUsphere* a, const CLUsphere* b);
float cluSphereDistance       (const CLUsphere* s, const CLvertex* v);
float cluSphereDistanceSphere (const CLUsphere* a, const CLUsphere* b);
CLUsphere* cluSphereAddSphere (CLUsphere* dst, const CLUsphere* a, const CLUsphere* b);
float cluSphereVolume         (const CLUsphere* s);
float cluRayDistanceSphere    (const CLUray* r, const CLUsphere* s);
bool   cluRayIntersectSphere   (float* t, const CLUray* r, const CLUsphere* s);
bool   cluRayIntersectTriangle (float out[3], const CLUray* r, const CLvertex* v0, const CLvertex* v1, const CLvertex* v2);
bool   cluConeIntersect        (const CLUcone* c, const CLUsphere* s);
bool   cluConeIntersectSphere  (const CLUcone* c, const CLUsphere* s);
float cluConeVolume           (const CLUcone* c);
bool   cluFrustumIntercept     (const CLUfrustum* f, const CLUray* r);
bool   cluFrustumInterceptSphere(const CLUfrustum* f, const CLUsphere* s);

/* ------------------------------------------------------------------ */
/* Mesh / model / context utilities                                    */
/* ------------------------------------------------------------------ */
int   cluMeshAddVertex(CLmesh* mesh, const CLvertex* v, const CLcolour* c,
                      const CLnormal* n, const CLtexcoord* t,
                      const CLedgeflag* e);
bool   cluMeshRemoveVertex(CLmesh* mesh, int index);
CLmesh* cluMeshRemoveUnusedVertices(CLmesh* mesh);
CLmesh* cluMeshGenerateNormals  (CLmesh* mesh);
CLmesh* cluMeshMergePrimitiveSets(CLmesh* mesh);
float cluMeshWidth  (const CLmesh* mesh);
float cluMeshHeight (const CLmesh* mesh);
float cluMeshDepth  (const CLmesh* mesh);
CLvertex* cluMeshLocalOrigin(CLvertex* origin, const CLmesh* mesh);
CLmesh* cluMeshSetOrigin(CLmesh* mesh, const CLvertex* origin);
CLmesh* cluMeshCentre(CLmesh* mesh);
CLmesh* cluMeshResize(CLmesh* mesh, float sx, float sy, float sz);
CLmesh* cluMeshScale(CLmesh* mesh, float s);
CLmesh* cluMeshScaleUnitCube(CLmesh* mesh);
CLmodel* cluModelGenerateNormals (CLmodel* model);
CLmodel* cluModelRemoveUnusedVertices(CLmodel* model);
float cluModelWidth   (const CLmodel* model);
float cluModelHeight  (const CLmodel* model);
float cluModelDepth   (const CLmodel* model);
CLvertex* cluModelLocalOrigin(CLvertex* origin, const CLmodel* model);
CLmodel* cluModelSetOrigin(CLmodel* model, const CLvertex* origin);
CLmodel* cluModelCentre(CLmodel* model);
CLmodel* cluModelScale(CLmodel* model, float s);
CLmodel* cluModelScaleUnitCube(CLmodel* model);
CLmodel* cluModelResize(CLmodel* model, float sx, float sy, float sz);
CLmodel* cluModelMergeMeshes(CLmodel* model);
CLcontext* cluContextGenerateNormals(CLcontext* context);
float cluAlignedBoxWidth (const CLUalignedbox* b);
float cluAlignedBoxHeight(const CLUalignedbox* b);
float cluAlignedBoxDepth (const CLUalignedbox* b);
CLvertex* cluAlignedBoxOrigin(CLvertex* v, const CLUalignedbox* b);

/* ------------------------------------------------------------------ */
/* Binary read / write (raw struct dumps, same convention as libCL)    */
/* ------------------------------------------------------------------ */
int cluReadQuaternion (CLUquaternion* q, FILE* fp);
int cluReadPlane      (CLUplane* p, FILE* fp);
int cluReadSphere     (CLUsphere* s, FILE* fp);
int cluReadCone       (CLUcone* c, FILE* fp);
int cluReadRay        (CLUray* r, FILE* fp);
int cluReadAlignedBox (CLUalignedbox* b, FILE* fp);
int cluWriteQuaternion(const CLUquaternion* q, FILE* fp);
int cluWritePlane     (const CLUplane* p, FILE* fp);
int cluWriteSphere    (const CLUsphere* s, FILE* fp);
int cluWriteCone      (const CLUcone* c, FILE* fp);
int cluWriteRay       (const CLUray* r, FILE* fp);
int cluWriteAlignedBox(const CLUalignedbox* b, FILE* fp);

/* ------------------------------------------------------------------ */
/* Rendering                                                           */
/* ------------------------------------------------------------------ */
void cluRenderModel(CLmodel* model);
void cluRenderMesh (CLmesh* mesh);

#ifdef __cplusplus
}
#endif

#endif /* __CLU_H */
