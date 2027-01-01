/* cliozfx.c - RECONSTRUCTED from disassembly of libCLIO.so clio_load_ZFX
 * (0x794c, 3445 bytes, source file 'cliozfx.c').
 *
 * Zyberflux model format: PLAIN TEXT, space-separated.  Layout:
 *
 *   <junk> <num_objects>
 *   --- geometry section, one block per object ---
 *     <junk> <num_vertices>       then num_vertices lines "x y z"
 *     <junk> <num_normals>        then num_normals lines "i j k"
 *     <junk> <num_texcoords>      then num_texcoords lines "s t"
 *     <junk> <num_faces>          then num_faces lines "v0 v1 v2" (0-BASED,
 *                                 stored raw, no bounds checks)
 *   --- material section, 5 lines per object ---
 *     <junk> <r> <g> <b>   ambient   (alpha forced 1.0, clPrintColour'd)
 *     <junk> <r> <g> <b>   diffuse
 *     <junk> <r> <g> <b>   specular
 *     <junk> <r> <g> <b>   emission
 *     <shininess>                    (parsed from line START; printed "%f\n")
 *   --- texture section, 1 line per object ---
 *     <windows\path\texture.bmp>     (echoed after the last '\\'; NEVER
 *                                     loaded - a DEFAULT texture is added)
 *
 * Faithfully reproduced quirks:
 *  - counts live in process-wide static slots (reset only at entry); the
 *    final summary print shows the LAST object's counts.
 *  - normals array is malloc'd num_vertices*12 and texcoords
 *    num_vertices*8, but filled with their own (possibly larger) counts.
 *  - the 'read_object'/'read_material' ENTRY/EXIT prints are gated on
 *    libCL's clIsEnabled(0x10000), the texture/summary ones on
 *    clioIsEnabled(1); num_*, START, '%f', colour, texture-filename and
 *    END prints are UNCONDITIONAL.
 *  - token walking is strchr(p,' ') then advance-past-spaces: a TAB in a
 *    data line desynchronises values (strtod stops at the tab).
 *  - texture line without a '\\' -> strrchr()==NULL + 1 ->
 *    printf("%s", (char*)1) segfault.
 *  - count lines and the header line need a space (strtol(NULL) else).
 *  - model is registered in the context BEFORE materials/textures are
 *    added to it, in object order.
 *  - the file's texture name goes nowhere: default CLtextures are added.
 *  - mesh->material_index forced to the object index; texture_index
 *    stays -1; ps->mode stays clDefaultPrimitiveSet's GL_TRIANGLES.
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "cl.h"
#include "clio.h"

extern char *clio_fgets(char *str, FILE *file);
extern char *clio_string_substring(const char *str, unsigned int from,
                                   unsigned int to);

/* original .bss slots gp+0x24c..0x26c */
static unsigned int zfx_num_objects;
static unsigned int zfx_num_vertices;
static unsigned int zfx_num_normals;
static unsigned int zfx_num_texcoords;
static unsigned int zfx_num_faces;
static CLmesh *zfx_mesh;
static CLmaterial *zfx_material;
static CLtexture *zfx_texture;
static char *zfx_texture_path;

/* the original's space skipper (spaces ONLY - tabs are not whitespace here) */
static char *skip_spaces(char *p)
{
    while (*p == ' ')
        p++;
    return p;
}

CLmodel *clio_load_ZFX(CLcontext *context, const char *filename)
{
    FILE *file;
    CLmodel *model;
    char countline[344];
    char line[504];
    unsigned int i;

    printf("clio_load_ZFX(%s) : START\n", filename);

    zfx_num_objects = 0;
    zfx_num_vertices = 0;
    zfx_num_normals = 0;
    zfx_num_texcoords = 0;
    zfx_num_faces = 0;

    model = clDefaultModel(clNewModel());

    zfx_texture_path = clio_string_substring(filename, 0,
        (unsigned int)(strrchr(filename, '/') - filename));

    file = fopen(filename, "r");
    if (file == NULL)
    {
        printf("clio_load_ZFX() : ERROR : Could not open zfx file\n");
        return NULL;
    }

    clio_fgets(countline, file);
    zfx_num_objects = (unsigned int)strtol(strchr(countline, ' '), NULL, 10);
    printf("clio_load_ZFX() : num_objects = %u\n", zfx_num_objects);

    /* ---- geometry ---- */
    for (i = 0; i < zfx_num_objects; i++)
    {
        CLprimitiveSet *ps;
        unsigned int j;

        zfx_mesh = clDefaultMesh(clNewMesh());

        if (clIsEnabled(0x10000))
            printf("read_object() : ENTRY\n");

        /* vertices */
        clio_fgets(countline, file);
        zfx_num_vertices =
            (unsigned int)strtol(strchr(countline, ' '), NULL, 10);
        printf("read_object() : num_vertices = %u\n", zfx_num_vertices);
        zfx_mesh->num_vertices = zfx_num_vertices;
        zfx_mesh->vertices = (CLvertex *)malloc(zfx_num_vertices * 12);
        for (j = 0; j < zfx_num_vertices; j++)
        {
            char *p, *q;
            CLvertex *v = &zfx_mesh->vertices[j];
            clio_fgets(line, file);
            p = strrchr(line, '\n');
            if (p != NULL)
                *p = '\0';
            p = skip_spaces(line);
            q = strchr(p, ' ');
            v->x = (float)strtod(p, NULL);
            q = skip_spaces(q);
            v->y = (float)strtod(q, NULL);
            q = skip_spaces(strchr(q, ' '));
            v->z = (float)strtod(q, NULL);
        }

        /* normals - allocation sized by the VERTEX count (quirk) */
        clio_fgets(countline, file);
        zfx_num_normals =
            (unsigned int)strtol(strchr(countline, ' '), NULL, 10);
        printf("read_object() : num_normals = %u\n", zfx_num_normals);
        zfx_mesh->normals =
            (CLnormal *)malloc(zfx_mesh->num_vertices * 12);
        for (j = 0; j < zfx_num_normals; j++)
        {
            char *p, *q;
            CLnormal *n = &zfx_mesh->normals[j];
            clio_fgets(line, file);
            p = strrchr(line, '\n');
            if (p != NULL)
                *p = '\0';
            p = skip_spaces(line);
            q = strchr(p, ' ');
            n->i = (float)strtod(p, NULL);
            q = skip_spaces(q);
            n->j = (float)strtod(q, NULL);
            q = skip_spaces(strchr(q, ' '));
            n->k = (float)strtod(q, NULL);
        }

        /* texcoords - allocation sized by the VERTEX count (quirk) */
        clio_fgets(countline, file);
        zfx_num_texcoords =
            (unsigned int)strtol(strchr(countline, ' '), NULL, 10);
        printf("read_object() : num_texcoords = %u\n", zfx_num_texcoords);
        zfx_mesh->texcoords =
            (CLtexcoord *)malloc(zfx_mesh->num_vertices * 8);
        for (j = 0; j < zfx_num_texcoords; j++)
        {
            char *p, *q;
            CLtexcoord *t = &zfx_mesh->texcoords[j];
            clio_fgets(line, file);
            p = strrchr(line, '\n');
            if (p != NULL)
                *p = '\0';
            p = skip_spaces(line);
            q = strchr(p, ' ');
            t->s = (float)strtod(p, NULL);
            q = skip_spaces(q);
            t->t = (float)strtod(q, NULL);
        }

        /* faces */
        clio_fgets(countline, file);
        zfx_num_faces =
            (unsigned int)strtol(strchr(countline, ' '), NULL, 10);
        printf("read_object() : num_faces = %u\n", zfx_num_faces);
        zfx_mesh->num_primitivesets = 1;
        zfx_mesh->primitivesets = (CLprimitiveSet **)malloc(12);
        zfx_mesh->primitivesets[0] =
            clDefaultPrimitiveSet(clNewPrimitiveSet());
        ps = zfx_mesh->primitivesets[0];
        ps->num_indices = zfx_num_faces; /* sic: face COUNT as indices */
        ps->indices = (GLuint *)malloc(zfx_num_faces * 12); /* 3*4 bytes */
        for (j = 0; j < zfx_num_faces; j++)
        {
            char *p, *q;
            clio_fgets(line, file);
            p = strrchr(line, '\n');
            if (p != NULL)
                *p = '\0';
            p = skip_spaces(line);
            q = strchr(p, ' ');
            ps->indices[j * 3 + 0] = (GLuint)strtol(p, NULL, 10);
            q = skip_spaces(q);
            ps->indices[j * 3 + 1] = (GLuint)strtol(q, NULL, 10);
            q = skip_spaces(strchr(q, ' '));
            ps->indices[j * 3 + 2] = (GLuint)strtol(q, NULL, 10);
        }

        zfx_mesh->material_index = i;

        if (clIsEnabled(0x10000))
            printf("read_object() : EXIT\n");

        clModelAddMesh(model, zfx_mesh);
    }

    clContextAddModel(context, model);

    /* ---- materials ---- */
    for (i = 0; i < zfx_num_objects; i++)
    {
        zfx_material = clDefaultMaterial(clNewMaterial());

        if (clIsEnabled(0x10000))
            printf("read_material() : ENTRY\n");

#define READ_COLOUR(cptr)                                                  \
        do                                                                 \
        {                                                                  \
            CLcolour *c_ = (CLcolour *)(cptr);                             \
            char *p_, *q_;                                                 \
            clio_fgets(line, file);                                        \
            p_ = strchr(line, ' ');                                        \
            q_ = strchr(p_, ' ');                                          \
            c_->r = (float)strtod(p_, NULL);                               \
            q_ = skip_spaces(q_);                                          \
            p_ = strchr(q_, ' ');                                          \
            c_->g = (float)strtod(q_, NULL);                               \
            p_ = skip_spaces(p_);                                          \
            c_->b = (float)strtod(p_, NULL);                               \
            c_->a = 1.0f;                                                  \
            clPrintColour(c_);                                             \
        }                                                                  \
        while (0)

        READ_COLOUR(&zfx_material->ambient);
        READ_COLOUR(&zfx_material->diffuse);
        READ_COLOUR(&zfx_material->specular);
        READ_COLOUR(&zfx_material->emission);
#undef READ_COLOUR

        clio_fgets(line, file);
        zfx_material->shininess = (float)strtod(line, NULL);
        printf("%f\n", (double)zfx_material->shininess);

        if (clIsEnabled(0x10000))
            printf("read_material() : EXIT\n");

        clContextAddMaterial(context, zfx_material);
    }

    /* ---- textures ---- */
    for (i = 0; i < zfx_num_objects; i++)
    {
        zfx_texture = clDefaultTexture(clNewTexture());

        if (clioIsEnabled(1))
            printf("read_texture() : START\n");

        clio_fgets(line, file);
        {
            char *p = strrchr(line, '\n');
            if (p != NULL)
                *p = '\0';
        }
        printf("texture filename=!%s!\n", strrchr(line, '\\') + 1);

        if (clioIsEnabled(1))
            printf("read_texture() : END\n");

        clContextAddTexture(context, zfx_texture);
    }

    if (clioIsEnabled(1))
        printf("clio_load_ZFX() : (%u vertices, %u normals, %u texcoords, "
               "%u faces)\n",
               zfx_num_vertices, zfx_num_normals, zfx_num_texcoords,
               zfx_num_faces);

    fclose(file);

    printf("clio_load_ZFX() : END\n");

    return model;
}
