/*
 * clio.h - Clean3D I/O library (reconstructed)
 *
 * Recovered from libCLIO.so (unstripped; original source file names:
 * clio.c cliointernal.c clio3ds.c clioobj.c clioply.c cliozfx.c
 * clioply2.c cliotest.c clioheightmap.c cliopng.c cliojpeg.c cliotga.c)
 * and from call sites in the surviving client projects.
 *
 * The client projects only use: clioLoadModel, clioLoadTexture,
 * clioLoadImage, clioEnable, clioDisable.  Everything else is
 * library-internal (exported only because it was never hidden).
 */
#ifndef __CLIO_H
#define __CLIO_H

#include <stdio.h>
#include <cl.h>

#ifdef __cplusplus
extern "C" {
#endif

/* Feature flags for clioEnable/clioDisable/clioIsEnabled.
 * The library's internal feature mask initialises to 0x4728203a. */
#define CLIO_VERBOSE 1

/* ------------------------------------------------------------------ */
/* High-level loading (the API actually used by zf_new / xg)           */
/* ------------------------------------------------------------------ */
CLmodel*   clioLoadModel  (CLcontext* context, const char* filename);
CLtexture* clioLoadTexture(const char* filename);
CLimage*   clioLoadImage  (const char* filename);
CLimage*   clioLoadHeightmap(CLcontext* context, const char* filename);
int        clioSaveImage  (const CLimage* image, const char* filename); /* stub: returns 1 */

/* ------------------------------------------------------------------ */
/* Enable/disable state                                                */
/* ------------------------------------------------------------------ */
void clioEnable  (unsigned int features);
void clioDisable (unsigned int features);
int  clioIsEnabled(unsigned int features);

/* ------------------------------------------------------------------ */
/* Intermediate ("dirty") loader structures                            */
/* The loaders build a model out of CLIOMesh pieces, then                */
/* clio_translate_model() converts it into a clean CLmodel.            */
/* ------------------------------------------------------------------ */
typedef struct cliomesh
{
    int             material;         /* +0x00, default -1            */
    unsigned char   textured;         /* +0x04, default 0             */
    int             texture;          /* +0x08, default -1            */
    int             flags;            /* +0x0c (TestMesh: fails if -1)*/
    void*           data10;           /* +0x10 (freed)                */
    int             count14;          /* +0x14                        */
    void*           data18;           /* +0x18 (freed)                */
    int             count1c;          /* +0x1c                        */
    void*           data20;           /* +0x20 (freed)                */
    CLprimitiveSet* primitiveset;     /* +0x24 owned                  */
} CLIOMesh;                           /* size 0x28                    */

typedef struct cliomodel
{
    int        type;                  /* +0x00 consistency key        */
    char*      name;                  /* +0x04 (freed)                */
    int        num_materials;         /* +0x08                        */
    void**     materials;             /* +0x0c realloc-grown          */
    void**     material_names;        /* +0x10                        */
    void**     material_textures;     /* +0x14                        */
    void*      group18;               /* +0x18 (freed)                */
    int        count1c;               /* +0x1c                        */
    void*      group20;               /* +0x20                        */
    int        num_meshes;            /* +0x24                        */
    CLIOMesh** meshes;                /* +0x28                        */
} CLIOModel;                          /* size 0x2c                    */

/* ------------------------------------------------------------------ */
/* Format-specific loaders                                             */
/* ------------------------------------------------------------------ */
CLmodel* clio_load_3DS(CLcontext* context, const char* filename);
CLmodel* clio_load_OBJ(CLcontext* context, const char* filename);
CLmodel* clio_load_PLY(CLcontext* context, const char* filename);
CLmodel* clio_load_PLY2(CLcontext* context, const char* filename);
CLmodel* clio_load_ZFX(CLcontext* context, const char* filename);
CLimage* clio_load_JPEG(const char* filename);
CLimage* clio_load_PNG (const char* filename);
CLimage* clio_load_TGA (const char* filename);

/* ------------------------------------------------------------------ */
/* Intermediate model building                                         */
/* ------------------------------------------------------------------ */
CLIOMesh*  clio_new_mesh   (void);             /* malloc(0x28) only     */
CLIOMesh*  clio_default_mesh(void);            /* new + defaults        */
void       clio_delete_mesh(CLIOMesh* mesh);
CLIOModel* clio_new_model  (void);             /* malloc(0x2c) only     */
CLIOModel* clio_default_model(void);           /* all zero              */
void       clio_delete_model(CLIOModel* model);
void cliomodel_add_cliomesh (CLIOModel* model, CLIOMesh* mesh);
void cliomodel_add_material (CLIOModel* model, void* a, void* b, void* c);
void clio_print_mesh (const CLIOMesh* mesh);
void clio_print_model(const CLIOModel* model);
void clio_translate_model(CLIOMesh* mesh);     /* TODO signature        */

/* ------------------------------------------------------------------ */
/* Parsing / bit helpers (all take (FILE*, out*)).                      */
/* ------------------------------------------------------------------ */
int   clio_peek_char(FILE* file);
char* clio_get_file_string(char* str, FILE* file);
char* clio_fgets(char* str, FILE* file);
unsigned char* clio_get_8_bits_big_endian(FILE* file, unsigned char* c);
void  clio_get_16_bits_big_endian(FILE* file, unsigned short* s);
void  clio_get_32_bits_big_endian(FILE* file, unsigned int* i);
void  clio_get_16_bits_little_endian(FILE* file, unsigned short* s);
void  clio_get_32_bits_little_endian(FILE* file, unsigned int* i);
void  clio_print_byte(unsigned char byte);
char* clio_string_substring(const char* string,
                            unsigned int start, unsigned int end);
char* clio_string_duplicate(const char* string);

/* ------------------------------------------------------------------ */
/* Validation helpers                                                  */
/* ------------------------------------------------------------------ */
int clioTestMesh   (CLIOMesh* mesh);
int clioTestModel  (CLIOModel* model);
int clioTestContext(CLcontext* context);

#ifdef __cplusplus
}
#endif

#endif /* __CLIO_H */
