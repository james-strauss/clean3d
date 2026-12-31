/*
 * clio.h - Clean3D I/O library (reconstructed)
 *
 * Recovered from libCLIO.so (unstripped; original source file names:
 * clio.c cliointernal.c clio3ds.c clioobj.c clioply.c cliozfx.c
 * clioply2.c cliotest.c clioheightmap.c cliopng.c cliojpeg.c cliotga.c)
 * and from call sites.
 *
 * NOTE: signature reconstruction is best-effort where call-site
 * evidence is thin; marked TODO items need verification probes.
 */
#ifndef __CLIO_H
#define __CLIO_H

#include <stdio.h>
#include <cl.h>

#ifdef __cplusplus
extern "C" {
#endif

/* ------------------------------------------------------------------ */
/* High-level loading (the API actually used by zf_new / xg)           */
/* ------------------------------------------------------------------ */
CLmodel*   clioLoadModel  (CLcontext* context, const char* filename);
CLtexture* clioLoadTexture(const char* filename);
CLimage*   clioLoadImage  (const char* filename);
CLimage*   clioLoadHeightmap(CLcontext* context, const char* filename); /* TODO verify */
int        clioSaveImage  (const CLimage* image, const char* filename); /* TODO */

/* ------------------------------------------------------------------ */
/* Format-specific loaders (dispatched by clioLoadModel on extension)  */
/* ------------------------------------------------------------------ */
CLmodel* clio_load_3DS(CLcontext* context, const char* filename);
CLmodel* clio_load_OBJ(CLcontext* context, const char* filename);
CLmodel* clio_load_PLY(CLcontext* context, const char* filename);
CLmodel* clio_load_PLY2(CLcontext* context, const char* filename);
CLmodel* clio_load_ZFX(CLcontext* context, const char* filename);
CLimage* clio_load_JPEG(const char* filename);  /* TODO verify */
CLimage* clio_load_PNG (const char* filename);  /* TODO verify */
CLimage* clio_load_TGA (const char* filename);  /* TODO verify */

/* ------------------------------------------------------------------ */
/* Internal mesh/model builders (libCLIO-internal, exposed anyway)     */
/* ------------------------------------------------------------------ */
CLmesh*  clio_new_mesh   (void);
void     clio_delete_mesh(CLmesh* mesh);
CLmodel* clio_new_model  (void);
void     clio_delete_model(CLmodel* model);
CLmesh*  clio_default_mesh(void);   /* TODO verify return */
CLmodel* clio_default_model(void);  /* TODO verify return */
void cliomodel_add_cliomesh(CLmodel* model, CLmesh* mesh);
void cliomodel_add_material(CLmodel* model, CLmaterial* material);
void clio_print_mesh (const CLmesh* mesh);
void clio_print_model(const CLmodel* model);
void clio_translate_model(CLmodel* model, float x, float y, float z);
CLmesh* clio_build_heightmap(const CLimage* heights, const CLimage* colours); /* TODO */

/* ------------------------------------------------------------------ */
/* Parsing / string helpers                                            */
/* ------------------------------------------------------------------ */
char* clio_fgets(char* s, int max, FILE* fp);
char* clio_get_file_string(FILE* fp);      /* TODO verify */
char* clio_string_duplicate(const char* s);
char* clio_string_substring(const char* s, int start, int end);
int   clio_peek_char(FILE* fp);
void  clio_print_byte(unsigned char c);
unsigned int clio_get_8_bits_big_endian(FILE* fp);
unsigned int clio_get_16_bits_big_endian(FILE* fp);
unsigned int clio_get_16_bits_little_endian(FILE* fp);
unsigned int clio_get_32_bits_big_endian(FILE* fp);
unsigned int clio_get_32_bits_little_endian(FILE* fp);

/* ------------------------------------------------------------------ */
/* Validation helpers                                                  */
/* ------------------------------------------------------------------ */
int clioTestMesh  (CLmesh* mesh);   /* TODO verify names/return */
int clioTestModel (CLmodel* model);
int clioTestContext(CLcontext* context);

/* ------------------------------------------------------------------ */
/* Enable/disable state (clio mirrors cl enable/disable)               */
/* ------------------------------------------------------------------ */
void clioEnable(void);
void clioDisable(void);
int  clioIsEnabled(void);

#ifdef __cplusplus
}
#endif

#endif /* __CLIO_H */
