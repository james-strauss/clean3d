/*
 * cl.h - Clean3D core library (reconstructed)
 *
 * Recovered from: libCL.so (2007-03-28, 32-bit x86), call sites in
 * zf_new/ and xg/, and runtime layout probes against the original
 * binaries.  See docs/FINDINGS.md.
 *
 * NOTE: this is a reconstruction, not the original Clean3D header.
 */
#ifndef __CL_H
#define __CL_H

#ifdef __cplusplus
extern "C" {
#endif

/* GL types are used directly by the library interface. */
#ifdef USE_SDL_OPENGL
#include <SDL/SDL_opengl.h>
#else
#ifdef __APPLE__
#include <OpenGL/gl.h>
#else
#include <GL/gl.h>
#endif
#endif

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdbool.h>
#include <assert.h>
#include <float.h>
#include <limits.h>

/* ------------------------------------------------------------------ */
/* Scalar-ish value types                                              */
/* ------------------------------------------------------------------ */

typedef struct CLvertex      CLvertex;
typedef struct CLnormal      CLnormal;
typedef struct CLtexcoord    CLtexcoord;
typedef GLenum                 CLenum;    /* Clean3D feature/enum type */
typedef struct CLcolour      CLcolour;
typedef struct CLmatrix      CLmatrix;
typedef unsigned char        CLedgeflag;

struct CLvertex        { float x, y, z; };
struct CLnormal        { float i, j, k; };
struct CLtexcoord      { float s, t; };
struct CLcolour        { float r, g, b, a; };

/* Memory order verified by probe: m00,m01,m02,m03, m10,m11,m12,m13, ...
 * (clPrintMatrix walks columns, so this is row-m<row><col> storage.) */
struct CLmatrix
{
    float m00, m01, m02, m03;
    float m10, m11, m12, m13;
    float m20, m21, m22, m23;
    float m30, m31, m32, m33;
};

/* ------------------------------------------------------------------ */
/* Resource types (layout verified by runtime probe, 28-mar-2007 ABI)  */
/* ------------------------------------------------------------------ */

typedef struct CLimage      CLimage;
typedef struct CLlight      CLlight;
typedef struct CLmaterial   CLmaterial;
typedef struct CLtexture    CLtexture;
typedef struct CLprimitiveSet CLprimitiveSet;
typedef struct CLprimitiveSet    CLprimitiveset; /* client-used lowercase alias */
typedef struct CLmesh       CLmesh;
typedef struct CLmodel      CLmodel;
typedef struct CLcontext    CLcontext;

/* 20 bytes */
struct CLimage
{
    GLuint width;
    GLuint height;
    GLenum format;
    GLenum type;
    void*  data;
};

/* 104 bytes - embedded by value in zf_new code, layout must match */
struct CLlight
{
    GLuint    id;
    CLcolour  ambient;
    CLcolour  diffuse;
    CLcolour  specular;
    GLfloat   position[4];
    CLnormal  spot_direction;
    GLfloat   spot_exponent;
    GLfloat   spot_cutoff;
    GLfloat   constant_attenuation;
    GLfloat   linear_attenuation;
    GLfloat   quadratic_attenuation;
    GLuint    display_list;
};

/* 76 bytes */
struct CLmaterial
{
    GLuint   face;
    CLcolour ambient;
    CLcolour diffuse;
    CLcolour specular;
    CLcolour emission;
    GLfloat  shininess;
    GLuint   display_list;
};

/* 40 bytes */
struct CLtexture
{
    CLimage image;
    GLenum  min_filter;
    GLenum  mag_filter;
    GLenum  wrap_s;
    GLenum  wrap_t;
    GLuint  texture_object;
};

/* ------------------------------------------------------------------ */
/* Container types: clients only use pointers, but layouts are also    */
/* fully recovered (probe of clDefault*+clPrint*) and given below.     */
/* ------------------------------------------------------------------ */

struct CLprimitiveSet
{
    GLenum  mode;            /* default GL_TRIANGLES */
    GLuint  num_indices;
    GLuint* indices;
};

struct CLmesh
{
    CLcontext*      context;
    CLcolour*       colour;              /* print name "colour"; TODO semantics */
    GLuint          material_index;      /* default 0xffffffff (none) */
    GLuint          texture_index;       /* default 0xffffffff (none) */
    GLenum          texture_env_mode;    /* default GL_MODULATE */
    GLuint          num_vertices;
    CLvertex*       vertices;
    CLcolour*       colours;
    CLnormal*       normals;
    CLtexcoord*     texcoords;
    CLedgeflag*     edgeflags;
    GLuint          num_primitivesets;
    CLprimitiveSet** primitivesets;
    GLuint          display_list;
};

struct CLmodel
{
    CLcontext* context;
    GLuint     num_meshes;
    CLmesh**   meshes;
};

struct CLcontext
{
    GLuint       num_materials;  CLmaterial** materials;
    GLuint       num_textures;   CLtexture**  textures;
    GLuint       num_lights;     CLlight**    lights;
    GLuint       num_models;     CLmodel**    models;
};

/* ------------------------------------------------------------------ */
/* Clear (resource types only; frees owned memory, does NOT re-default)
 * NOTE: no clClear* exists for the scalar value types.                */
/* ------------------------------------------------------------------ */
CLimage* clClearImage      (CLimage* i);
CLtexture* clClearTexture    (CLtexture* t);
CLlight* clClearLight      (CLlight* l);
CLmaterial* clClearMaterial   (CLmaterial* m);
CLprimitiveSet* clClearPrimitiveSet(CLprimitiveSet* ps);
CLmesh* clClearMesh       (CLmesh* mesh);
CLmodel* clClearModel      (CLmodel* model);
CLcontext* clClearContext    (CLcontext* context);

/* ------------------------------------------------------------------ */
/* Copy (dst first, returns dst)                                       */
/* ------------------------------------------------------------------ */
CLcolour*       clCopyColour      (CLcolour* dst, const CLcolour* src);
CLvertex*       clCopyVertex      (CLvertex* dst, const CLvertex* src);
CLnormal*       clCopyNormal      (CLnormal* dst, const CLnormal* src);
CLtexcoord*     clCopyTexCoord    (CLtexcoord* dst, const CLtexcoord* src);
CLedgeflag*     clCopyEdgeFlag    (CLedgeflag* dst, const CLedgeflag* src);
CLmatrix*       clCopyMatrix      (CLmatrix* dst, const CLmatrix* src);
CLimage*        clCopyImage       (CLimage* dst, const CLimage* src);
CLtexture*      clCopyTexture     (CLtexture* dst, const CLtexture* src);
CLlight*        clCopyLight       (CLlight* dst, const CLlight* src);
CLmaterial*     clCopyMaterial    (CLmaterial* dst, const CLmaterial* src);
CLprimitiveSet* clCopyPrimitiveSet(CLprimitiveSet* dst, const CLprimitiveSet* src);
CLmesh*         clCopyMesh        (CLmesh* dst, const CLmesh* src);
CLmodel*        clCopyModel       (CLmodel* dst, const CLmodel* src);
CLcontext*      clCopyContext     (CLcontext* dst, const CLcontext* src);

/* ------------------------------------------------------------------ */
/* Defaults (constructors writing into caller memory)                  */
/* ------------------------------------------------------------------ */
CLcolour* clDefaultColour     (CLcolour* c);
CLvertex* clDefaultVertex     (CLvertex* v);
CLnormal* clDefaultNormal     (CLnormal* n);
CLtexcoord* clDefaultTexCoord   (CLtexcoord* t);
CLedgeflag* clDefaultEdgeFlag   (CLedgeflag* e);
CLmatrix* clDefaultMatrix     (CLmatrix* m);
CLimage* clDefaultImage      (CLimage* i);
CLtexture* clDefaultTexture    (CLtexture* t);
CLlight* clDefaultLight      (CLlight* l);
CLmaterial* clDefaultMaterial   (CLmaterial* m);
CLprimitiveSet* clDefaultPrimitiveSet(CLprimitiveSet* ps);
CLmesh* clDefaultMesh       (CLmesh* mesh);
CLmodel* clDefaultModel      (CLmodel* model);
CLcontext* clDefaultContext    (CLcontext* context);

/* ------------------------------------------------------------------ */
/* Delete (scalars: free(); resources: clClearX() then free())         */
/* ------------------------------------------------------------------ */
void clDeleteColour     (CLcolour* c);
void clDeleteVertex     (CLvertex* v);
void clDeleteNormal     (CLnormal* n);
void clDeleteTexCoord   (CLtexcoord* t);
void clDeleteEdgeFlag   (CLedgeflag* e);
void clDeleteMatrix     (CLmatrix* m);
void clDeleteImage      (CLimage* i);
void clDeleteTexture    (CLtexture* t);
void clDeleteLight      (CLlight* l);
void clDeleteMaterial   (CLmaterial* m);
void clDeletePrimitiveSet(CLprimitiveSet* ps);
void clDeleteMesh       (CLmesh* mesh);
void clDeleteModel      (CLmodel* model);
void clDeleteContext    (CLcontext* context);

/* ------------------------------------------------------------------ */
/* New (allocate + default; the only malloc of the object)             */
/* ------------------------------------------------------------------ */
CLcolour*       clNewColour     (void);
CLvertex*       clNewVertex     (void);
CLnormal*       clNewNormal     (void);
CLtexcoord*     clNewTexCoord   (void);
CLedgeflag*     clNewEdgeFlag   (void);
CLmatrix*       clNewMatrix     (void);
CLimage*        clNewImage      (void);
CLtexture*      clNewTexture    (void);
CLlight*        clNewLight      (void);
CLmaterial*     clNewMaterial   (void);
CLprimitiveSet* clNewPrimitiveSet(void);
CLmesh*         clNewMesh       (void);
CLmodel*        clNewModel      (void);
CLcontext*      clNewContext    (void);

/* ------------------------------------------------------------------ */
/* Init (safe constructor for zeroed plain structs; NOT for garbage    */
/* memory: init neither frees nor allocates)                           */
/* ------------------------------------------------------------------ */
CLimage* clInitImage      (CLimage* i);
CLtexture* clInitTexture    (CLtexture* t);
CLlight* clInitLight      (CLlight* l);
CLmaterial* clInitMaterial   (CLmaterial* m);
CLprimitiveSet* clInitPrimitiveSet(CLprimitiveSet* ps);
CLmesh* clInitMesh       (CLmesh* mesh);
CLmodel* clInitModel      (CLmodel* model);
CLcontext* clInitContext    (CLcontext* context);

/* ------------------------------------------------------------------ */
/* Mesh / model / context manipulation                                 */
/* ------------------------------------------------------------------ */

/* Feature bits used with clEnable/clDisable/clIsEnabled.  VALUES are
 * proven from the original disassembly; NAMES are best-effort until
 * xg/zf compile against them (xg names CL_MESH_DISPLAY_LIST CL_COLOURS;
 * zf names CL_MATERIAL CL_VERBOSE).  See docs/FINDINGS.md. */
#define CL_LIGHT_UPDATE      0x0001  /* clUpdateLight display lists   */
#define CL_MATERIAL          0x0002  /* clUpdateMaterial display list */
#define CL_TEXTURE           0x0004  /* clUpdateTexture display list  */
#define CL_COLOURS           0x0008  /* mesh->colour glColor4fv       */
#define CL_MATERIAL_INDEX    0x0010  /* mesh->material_index load     */
#define CL_TEXTURE_INDEX     0x0020  /* mesh->texture_index load      */
#define CL_TEXTURE_ENV       0x0040  /* glTexEnvf env mode per mesh   */
#define CL_VERTEX_ARRAY      0x0080  /* vertex array render path      */
#define CL_NORMAL_ARRAY      0x0100
#define CL_COLOUR_ARRAY      0x0200
#define CL_TEXCOORD_ARRAY    0x0400
#define CL_EDGEFLAG_ARRAY    0x0800
#define CL_MESH_DISPLAY_LIST 0x1000  /* clUpdateMesh display lists    */
#define CL_VERBOSE           0x10000 /* loader diagnostics            */

/* Predicates (const/bool pass, post-v1.0.0): int -> bool, argument
 * const; the 2007 originals returned exactly 0/1 here (proven from
 * our disassembly-derived bodies: only 1, 0 and alpha == 1.0f-style
 * comparisons are returned).  QUARK CL-09 - both may be true - is
 * unchanged: bool describes the range, not the logic. */
bool clMeshOpaque     (const CLmesh* mesh);
bool clMeshTranslucent(const CLmesh* mesh);

/* Phase 2: mutators (signatures proven from disassembly).
 * The Add-family returns the INDEX of the added (or already-present,
 * deduped) entry and -1 on allocation failure - genuine int results,
 * NOT success flags: left int by the const/bool value-range audit. */
int  clMeshAddVertex(CLmesh* mesh, const CLvertex* vertex,
                     const CLcolour* colour, const CLnormal* normal,
                     const CLtexcoord* texcoord, const CLedgeflag* edgeflag);
bool clMeshRemoveVertex(CLmesh* mesh, unsigned int index);
int  clMeshAddPrimitiveSet(CLmesh* mesh, CLprimitiveSet* ps);
bool clMeshRemovePrimitiveSet(CLmesh* mesh, unsigned int index);
int  clModelAddMesh(CLmodel* model, CLmesh* mesh);
/* NOTE: clModelRemoveMesh is NOT in the 2007 libCL - xg client code
 * postdates these binaries; added here for source compatibility.
 * Removes the mesh at INDEX, shifting later entries down. */
void clModelRemoveMesh(CLmodel* model, unsigned int index);
int  clContextAddMaterial(CLcontext* context, CLmaterial* material);
int  clContextAddTexture (CLcontext* context, CLtexture* texture);
int  clContextAddLight   (CLcontext* context, CLlight* light);
int  clContextAddModel   (CLcontext* context, CLmodel* model);

/* ------------------------------------------------------------------ */
/* Image queries                                                       */
/* ------------------------------------------------------------------ */
unsigned int clImageNumPixels   (const CLimage* image);
unsigned int clImagePixelSize   (const CLimage* image);
unsigned int clImageNumElements (const CLimage* image);
unsigned int clImageElementSize (const CLimage* image);
unsigned int clImageDataSize    (const CLimage* image);

/* ------------------------------------------------------------------ */
/* Print / read / write                                                */
/*                                                                     */
/* NOTE: print functions return int in the original (1 on success, 0   */
/* if a printf failed); proven from epilogue code in the disassembly.  */
/* ------------------------------------------------------------------ */
int clPrintColour     (const CLcolour* c);
int clPrintVertex     (const CLvertex* v);
int clPrintNormal     (const CLnormal* n);
int clPrintTexCoord   (const CLtexcoord* t);
int clPrintEdgeFlag   (const CLedgeflag* e);
int clPrintMatrix     (const CLmatrix* m);
int clPrintImage      (const CLimage* i);
int clPrintTexture    (const CLtexture* t);
int clPrintLight      (const CLlight* l);
int clPrintMaterial   (const CLmaterial* m);
int clPrintPrimitiveSet(const CLprimitiveSet* ps);
int clPrintMesh       (const CLmesh* mesh);
int clPrintModel      (const CLmodel* model);
int clPrintModelSummary(const CLmodel* model);
int clPrintContext    (const CLcontext* context);
int clPrintContextSummary(const CLcontext* context);

int  clReadVertex      (CLvertex* v, FILE* fp);
int  clReadNormal      (CLnormal* n, FILE* fp);
int  clReadColour      (CLcolour* c, FILE* fp);
int  clReadTexCoord    (CLtexcoord* t, FILE* fp);
int  clReadEdgeFlag    (CLedgeflag* e, FILE* fp);
int  clReadMatrix      (CLmatrix* m, FILE* fp);
int  clReadImage       (CLimage* i, FILE* fp);
int  clReadTexture     (CLtexture* t, FILE* fp);
int  clReadLight       (CLlight* l, FILE* fp);
int  clReadMaterial    (CLmaterial* m, FILE* fp);
int  clReadPrimitiveSet(CLprimitiveSet* ps, FILE* fp);
int  clReadMesh        (CLmesh* mesh, FILE* fp);
int  clReadModel       (CLmodel* model, FILE* fp);
int  clReadContext     (CLcontext* context, FILE* fp);
/* print helpers used by read code paths (see xg call sites) */
int  clPrintEnum       (const void* value);

int  clWriteVertex     (const CLvertex* v, FILE* fp);
int  clWriteNormal     (const CLnormal* n, FILE* fp);
int  clWriteColour     (const CLcolour* c, FILE* fp);
int  clWriteTexCoord   (const CLtexcoord* t, FILE* fp);
int  clWriteEdgeFlag   (const CLedgeflag* e, FILE* fp);
int  clWriteMatrix     (const CLmatrix* m, FILE* fp);
int  clWriteImage      (const CLimage* i, FILE* fp);
int  clWriteTexture    (const CLtexture* t, FILE* fp);
int  clWriteLight      (const CLlight* l, FILE* fp);
int  clWriteMaterial   (const CLmaterial* m, FILE* fp);
int  clWritePrimitiveSet(const CLprimitiveSet* ps, FILE* fp);
int  clWriteMesh       (const CLmesh* mesh, FILE* fp);
int  clWriteModel      (const CLmodel* model, FILE* fp);
int  clWriteContext    (const CLcontext* context, FILE* fp);

/* ------------------------------------------------------------------ */
/* OpenGL loading / rendering / state                                  */
/* ------------------------------------------------------------------ */
void clLoadTexture (CLtexture* texture);
void clLoadMaterial(CLmaterial* material);
void clLoadLight   (CLlight* light);

void clDrawImage   (const CLimage* image);
void clRenderMesh  (const CLmesh* mesh);
void clRenderMeshVisible(const CLmesh* mesh, const GLboolean* const* visible);
void clRenderModel (const CLmodel* model);
void clUpdateContext(CLcontext* context);
void clUpdateTexture(CLtexture* texture);
void clUpdateLight  (CLlight* light);
void clUpdateMaterial(CLmaterial* material);
void clUpdateMesh   (CLmesh* mesh);
void clUpdateModel  (CLmodel* model);

void clEnable  (int feature);
void clDisable (int feature);
/* const/bool pass: feature is a CL_* bitmask (stays int);
 * return is a pure predicate -> bool. */
bool clIsEnabled(int feature);

/* ------------------------------------------------------------------------
 * Convenience/tracing macros.
 *
 * The original Clean3D headers shipped this family to client code; both
 * surviving clients (Zyberflux, eXperimental Geometry) lean on it heavily
 * (CL_PRINTF ~280x, CL_ERROR ~220x, ...).  The macro SHAPES are pinned by
 * client call sites (arity and argument types are directly observable);
 * the 2007 libraries were themselves built with these macros, which is
 * why their stderr carries the exact "%s:%u:%s() : ERROR : " prefix and
 * their stdout traces read "funcname() : ENTRY/EXIT".  Exact expansion
 * beyond that (gating, values of CL_PI/CL_EPSILON) is unrecoverable and
 * chosen here for behavioural sanity.
 * ------------------------------------------------------------------------ */

#define CL_PI      3.14159265358979323846
#define CL_EPSILON 1e-6f

#define CL_MAX(a, b)  (((a) > (b)) ? (a) : (b))
#define CL_MIN(a, b)  (((a) < (b)) ? (a) : (b))
#define CL_CROP(x, lo, hi)                                                 \
    (((x) < (lo)) ? (lo) : (((x) > (hi)) ? (hi) : (x)))
#define CL_BOOLEAN(x) ((x) ? GL_TRUE : GL_FALSE)

#define CL_MALLOC(size) malloc(size)
#define CL_MEMCPY(dst, src, size) memcpy((dst), (src), (size))

/* REPAIR: BSD-era <float.h> provided MAXFLOAT; modern glibc dropped it */
#ifndef MAXFLOAT
#define MAXFLOAT 3.4028234663e+38F
#endif

#define CL_DEG2RAD(degrees) ((float)((degrees) * (CL_PI / 180.0)))
#define CL_RAD2DEG(radians) ((float)((radians) * (180.0 / CL_PI)))

#define CL_PRINTF(...)                                                     \
    do                                                                     \
    {                                                                      \
        if (clIsEnabled(CL_VERBOSE))                                       \
            printf(__VA_ARGS__);                                           \
    }                                                                      \
    while (0)

#define CL_ERROR(...)                                                      \
    do                                                                     \
    {                                                                      \
        fprintf(stderr, "%s:%u:%s() : ERROR : ", __FILE__,                  \
                (unsigned int)__LINE__, __FUNCTION__);                     \
        fprintf(stderr, __VA_ARGS__);                                              \
    }                                                                      \
    while (0)

#define CL_FUNCENTRY()                                                     \
    do                                                                     \
    {                                                                      \
        if (clIsEnabled(CL_VERBOSE))                                       \
            printf("%s() : ENTRY\n", __FUNCTION__);                        \
    }                                                                      \
    while (0)

#define CL_FUNCEXIT()                                                      \
    do                                                                     \
    {                                                                      \
        if (clIsEnabled(CL_VERBOSE))                                       \
            printf("%s() : EXIT\n", __FUNCTION__);                         \
    }                                                                      \
    while (0)

#ifdef __cplusplus
}
#endif

#endif /* __CL_H */
