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
CLmodel*    clioLoadHeightmap(CLcontext* context, const char* filename);
bool       clioSaveImage  (const CLimage* image, const char* filename); /* stub: always true (faithful no-op) */

/* ------------------------------------------------------------------ */
/* Enable/disable state                                                */
/* ------------------------------------------------------------------ */
void clioEnable  (unsigned int features);
void clioDisable (unsigned int features);
bool clioIsEnabled(unsigned int features);

/* ------------------------------------------------------------------ */
/* Intermediate ("dirty") loader structures                            */
/* The loaders build a model out of CLIOMesh pieces, then                */
/* clio_translate_model() converts it into a clean CLmodel.            */
/* ------------------------------------------------------------------ */
typedef struct cliomesh
{
    unsigned int    material_index;   /* +0x00, default -1            */
    unsigned char   textured;         /* +0x04, default 0             */
    char            pad_05[3];        /* +0x05 (padding)              */
    unsigned int    texture_index;    /* +0x08, default -1            */
    unsigned int    num_vertices;     /* +0x0c (TestMesh: fails if -1)*/
    unsigned int*   vertices;         /* +0x10 face vertex indices    */
    unsigned int    num_colours;      /* +0x14                        */
    CLcolour*       colours;          /* +0x18 inline CLcolour[]      */
    unsigned int    num_texcoords;    /* +0x1c                        */
    CLtexcoord*     texcoords;        /* +0x20                        */
    CLprimitiveSet* primitiveset;     /* +0x24 owned                  */
} CLIOMesh;                           /* size 0x28                    */

typedef struct cliomodel
{
    unsigned int  num_vertices;       /* +0x00                        */
    CLvertex*     vertices;           /* +0x04 flat CLvertex[]        */
    unsigned int  num_materials;      /* +0x08                        */
    CLmaterial**  materials;          /* +0x0c realloc-grown          */
    char**        material_names;     /* +0x10                        */
    unsigned int* material_texture_indices; /* +0x14 per-material     */
    char*         texture_path;       /* +0x18                        */
    unsigned int  num_textures;       /* +0x1c                        */
    char**        texture_paths;      /* +0x20                        */
    unsigned int  num_meshes;         /* +0x24                        */
    CLIOMesh**    meshes;             /* +0x28                        */
} CLIOModel;                          /* size 0x2c                    */

/* ------------------------------------------------------------------ */
/* Format-specific loaders                                             */
/* ------------------------------------------------------------------ */
CLIOModel* clio_load_3DS(const char* filename);
CLIOModel* clio_load_OBJ (const char* filename);
CLIOModel* clio_load_PLY (const char* filename);
CLIOModel* clio_load_PLY2(const char* filename);
CLmodel*  clio_load_ZFX (CLcontext* context, const char* filename);
void clio_load_JPEG(CLimage* image, const char* filename);
void clio_load_PNG (CLimage* image, const char* filename);
void clio_load_TGA (CLimage* image, const char* filename);

/* TGA packet layer (exported by the original) */
int  get_packet_type(const unsigned char* byte);  /* returns nibble 0-15 */
/* TGA packet helpers (decode_rle_packet/decode_raw_packet/read_packet)
   were internal libCLIO symbols in the original (not exported by
   libCLIO.so); they were declared here by reconstruction habit and are
   now file-static in cliotga.c (QUIRK: IO-17 modernization). */

/* ------------------------------------------------------------------ */
/* Intermediate model building                                         */
/* ------------------------------------------------------------------ */
CLIOMesh*  clio_new_mesh   (void);             /* malloc(0x28) only     */
CLIOMesh*  clio_default_mesh(CLIOMesh* mesh);  /* in-place, returns arg */
void       clio_delete_mesh(CLIOMesh* mesh);
CLIOModel* clio_new_model  (void);             /* malloc(0x2c) only     */
CLIOModel* clio_default_model(CLIOModel* model);
void       clio_delete_model(CLIOModel* model);
void cliomodel_add_cliomesh (CLIOModel* model, CLIOMesh* mesh);
void cliomodel_add_material (CLIOModel* model, CLmaterial* material,
                             char* name, unsigned int texture_index);
void clio_print_mesh (const CLIOMesh* mesh);
void clio_print_model(const CLIOModel* model);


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
/* const/bool pass (post-v1.0.0): the 2007 testers returned exactly
 * 0/1 (accumulated & of per-field tests) -> bool.  Step 1 typed the
 * previously type-agnostic raw-slot tests to the types actually
 * passed by clients (CLIOMesh/CLIOModel/CLmodel). */
bool clioTestMesh   (void* mesh);
bool clioTestModel  (void* model);   /* CLIOModel* or CLmodel* - see impl */
CLmodel* clio_translate_model(CLcontext* context, CLIOModel* model);
bool clioTestContext(CLcontext* context);

#ifdef __cplusplus
}
#endif

#endif /* __CLIO_H */
