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

/* ------------------------------------------------------------------ */
/* Copy / default / delete / new for utility types                     */
/* ------------------------------------------------------------------ */
CLUquaternion* cluCopyQuaternion(CLUquaternion* dst, const CLUquaternion* src);
CLUplane*      cluCopyPlane     (CLUplane* dst, const CLUplane* src);
CLUsphere*     cluCopySphere    (CLUsphere* dst, const CLUsphere* src);
CLUcone*       cluCopyCone      (CLUcone* dst, const CLUcone* src);
CLUray*        cluCopyRay       (CLUray* dst, const CLUray* src);
CLUalignedbox* cluCopyAlignedBox(CLUalignedbox* dst, const CLUalignedbox* src);

void cluDefaultQuaternion (CLUquaternion* q);
void cluDefaultPlane      (CLUplane* p);
void cluDefaultSphere     (CLUsphere* s);
void cluDefaultCone       (CLUcone* c);
void cluDefaultRay        (CLUray* r);
void cluDefaultAlignedBox (CLUalignedbox* b);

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
CLUray* cluSetRay(CLUray* r, const CLvertex* origin, const CLnormal* direction);
CLUray* cluSetRayOriginDestination(CLUray* r, const CLvertex* origin, const CLvertex* destination);
CLUcone* cluConeAddCone(CLUcone* dst, const CLUcone* a, const CLUcone* b);
CLUcone* cluSetConeSphereVertex(CLUcone* c, const CLUsphere* s, const CLvertex* v);
CLUquaternion* cluSetQuaternion(CLUquaternion* q, float x, float y, float z, float w);
CLUquaternion* cluSetQuaternionAxisAngle(CLUquaternion* q, const CLnormal* axis, float angle);
CLUquaternion* cluSetQuaternionMatrix(CLUquaternion* q, const CLmatrix* m);
CLmatrix* cluSetMatrix(CLmatrix* m, const float* values);
CLmatrix* cluSetMatrixPosition(CLmatrix* m, const CLvertex* p);
CLmatrix* cluSetMatrixOrientation(CLmatrix* m, const CLUquaternion* q);
CLmatrix* cluSetMatrixAxesOrigin(CLmatrix* m, const CLnormal* x, const CLnormal* y, const CLnormal* z, const CLvertex* o);
CLlight*  cluSetLightPoint(CLlight* l, const CLvertex* position);
CLlight*  cluSetLightDirectional(CLlight* l, const CLnormal* direction);
CLlight*  cluSetLightSpotLight(CLlight* l, const CLvertex* position, const CLnormal* direction);
CLlight*  cluSetLightSubtle(CLlight* l);
CLimage*  cluSetTextureImage(CLtexture* t, const char* filename); /* TODO verify */

/* ------------------------------------------------------------------ */
/* Vertex / normal arithmetic (dst-first, returns dst)                 */
/* ------------------------------------------------------------------ */
CLvertex* cluVertexAdd     (CLvertex* dst, const CLvertex* v);        /* verified */
CLvertex* cluVertexSubtract(CLvertex* dst, const CLvertex* v);
CLvertex* cluVertexScale   (CLvertex* dst, float s);      /* local in xg, TODO */
CLnormal* cluNormalAdd     (CLnormal* dst, const CLnormal* n);
CLnormal* cluNormalSubtract(CLnormal* dst, const CLnormal* n);
CLnormal* cluNormalDifference(CLnormal* dst, const CLnormal* a, const CLnormal* b);
CLnormal* cluNormalScale   (CLnormal* dst, float s);
CLnormal* cluNormalNegate  (CLnormal* dst);
CLnormal* cluNormalNormalise(CLnormal* n);                            /* verified */
CLnormal* cluNormalTransform(CLnormal* dst, const CLmatrix* m, const CLnormal* n);
CLnormal* cluNormalCrossProduct(CLnormal* dst, const CLnormal* a, const CLnormal* b);
float     cluNormalDotProduct  (const CLnormal* a, const CLnormal* b);
float     cluNormalMagnitude   (const CLnormal* n);
float     cluVertexDistance    (const CLvertex* a, const CLvertex* b); /* verified */
CLvertex* cluVertexTransform(CLvertex* dst, const CLmatrix* m, const CLvertex* v);
CLvertex* cluVertexMatrixOrigin(CLvertex* dst, const CLmatrix* m);
CLvertex* cluSetVertexMatrixOrigin(CLvertex* dst, const CLmatrix* m);

/* ------------------------------------------------------------------ */
/* Quaternion arithmetic                                               */
/* ------------------------------------------------------------------ */
CLUquaternion* cluQuaternionAdd      (CLUquaternion* dst, const CLUquaternion* q);
CLUquaternion* cluQuaternionSubtract (CLUquaternion* dst, const CLUquaternion* q);
CLUquaternion* cluQuaternionScale    (CLUquaternion* dst, float s);
CLUquaternion* cluQuaternionMultiply (CLUquaternion* dst, const CLUquaternion* a, const CLUquaternion* b);
CLUquaternion* cluQuaternionConjugate(CLUquaternion* dst);
CLUquaternion* cluQuaternionInvert   (CLUquaternion* dst);
CLUquaternion* cluQuaternionNormalise(CLUquaternion* q);
CLUquaternion* cluQuaternionPower    (CLUquaternion* dst, float e);
CLUquaternion* cluQuaternionSlerp    (CLUquaternion* dst, const CLUquaternion* a, const CLUquaternion* b, float t);
float          cluQuaternionDotProduct(const CLUquaternion* a, const CLUquaternion* b);
float          cluQuaternionMagnitude  (const CLUquaternion* q);
float          cluQuaternionAngle      (const CLUquaternion* q);
int            cluQuaternionEquals     (const CLUquaternion* a, const CLUquaternion* b);

/* ------------------------------------------------------------------ */
/* Matrix arithmetic                                                   */
/* ------------------------------------------------------------------ */
CLmatrix* cluMatrixInvert   (CLmatrix* m);
CLmatrix* cluMatrixTranslate(CLmatrix* m, float x, float y, float z);
CLmatrix* cluMatrixTransform(CLmatrix* dst, const CLmatrix* a, const CLmatrix* b);
CLmatrix* cluMatrixRotate   (CLmatrix* m, float angle, float x, float y, float z);
CLmatrix* cluMatrixScale    (CLmatrix* m, float x, float y, float z);

/* ------------------------------------------------------------------ */
/* Intersection / distance queries                                     */
/* ------------------------------------------------------------------ */
float cluPlaneDistance        (const CLUplane* p, const CLvertex* v);
int   cluPlaneIntersect       (const CLUplane* p, const CLUray* r, CLvertex* hit);
int   cluPlaneIntersectSphere (const CLUplane* p, const CLUsphere* s);
CLUplane* cluPlaneNormalise   (CLUplane* p);
CLUplane* cluPlaneTransform   (CLUplane* dst, const CLmatrix* m, const CLUplane* p);
int   cluSphereIntersectSphere(const CLUsphere* a, const CLUsphere* b);
float cluSphereDistance       (const CLUsphere* a, const CLUsphere* b);
CLUsphere* cluSphereAddSphere (CLUsphere* dst, const CLUsphere* a, const CLUsphere* b);
CLUsphere* cluSphereAddVertex (CLUsphere* dst, const CLvertex* v);
float cluSphereVolume         (const CLUsphere* s);
CLUsphere* cluSetSphereMesh   (CLUsphere* s, const CLmesh* mesh);
CLUsphere* cluSetSphereModel  (CLUsphere* s, const CLmodel* model);
int   cluRayIntersectSphere   (const CLUray* r, const CLUsphere* s, CLvertex* hit);
float cluRayDistanceSphere    (const CLUray* r, const CLUsphere* s);
int   cluRayIntersectTriangle (const CLUray* r, const CLvertex* v0, const CLvertex* v1, const CLvertex* v2, float* t);
CLvertex* cluSetVertexRayT    (CLvertex* v, const CLUray* r, float t);
int   cluConeIntersect        (const CLUcone* c, const CLUcone* d);
int   cluConeIntersectSphere  (const CLUcone* c, const CLUsphere* s);
float cluConeVolume           (const CLUcone* c);
int   cluFrustumIntercept     (const CLUplane* frustum, const CLUcone* c);
int   cluFrustumInterceptSphere(const CLUplane* frustum, const CLUsphere* s);

/* ------------------------------------------------------------------ */
/* Mesh / model utilities                                              */
/* ------------------------------------------------------------------ */
void  cluMeshGenerateNormals  (CLmesh* mesh);
void  cluModelGenerateNormals (CLmodel* model);
void  cluContextGenerateNormals(CLcontext* context);
float cluMeshWidth  (const CLmesh* mesh);
float cluMeshHeight (const CLmesh* mesh);
float cluMeshDepth  (const CLmesh* mesh);
void  cluMeshCentre (const CLmesh* mesh, CLvertex* centre);
void  cluMeshLocalOrigin(const CLmesh* mesh, CLvertex* origin);
void  cluMeshSetOrigin(CLmesh* mesh, const CLvertex* origin);
void  cluMeshResize   (CLmesh* mesh, float scale);
void  cluMeshScale    (CLmesh* mesh, float scale);
void  cluMeshScaleUnitCube(CLmesh* mesh);
void  cluModelCentre  (const CLmodel* model, CLvertex* centre);
void  cluModelLocalOrigin(const CLmodel* model, CLvertex* origin);
void  cluModelSetOrigin(CLmodel* model, const CLvertex* origin);
float cluModelWidth   (const CLmodel* model);
float cluModelHeight  (const CLmodel* model);
float cluModelDepth   (const CLmodel* model);
void  cluModelResize  (CLmodel* model, float scale);
void  cluModelScale   (CLmodel* model, float scale);
void  cluModelScaleUnitCube(CLmodel* model);
void  cluModelMergeMeshes(CLmodel* dst, CLmodel* src);
void  cluAlignedBoxCentre(const CLUalignedbox* b, CLvertex* c);
float cluAlignedBoxWidth (const CLUalignedbox* b);
float cluAlignedBoxHeight(const CLUalignedbox* b);
float cluAlignedBoxDepth (const CLUalignedbox* b);
CLvertex* cluAlignedBoxOrigin(CLvertex* v, const CLUalignedbox* b);

/* ------------------------------------------------------------------ */
/* Rendering                                                           */
/* ------------------------------------------------------------------ */
void cluRenderModel(CLmodel* model);
void cluRenderMesh (CLmesh* mesh);

#ifdef __cplusplus
}
#endif

#endif /* __CLU_H */
