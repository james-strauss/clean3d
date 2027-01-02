/* clioply.c - RECONSTRUCTED from disassembly of libCLIO.so clio_load_PLY
 * (0x6c84, source file 'clioply.c').
 *
 * Original stack slots:
 *   -0x20 FILE*        -0x24 line buffer (malloc 150)
 *   -0x28 -0x2c num_faces (from 'element face')
 *   -0x30 num_tris     -0x34 num_quads
 *   -0x38 tri index write counter      -0x3c quad index write counter
 *   -0x40 CLIOModel*   -0x44 tri mesh  -0x48 quad mesh
 *   -0x49 type is-ASCII flag           -0x50 header-end ftell
 *   -0x14 tmp word     -0x15 tmp count byte
 *
 * Quirks faithfully reproduced:
 *  - 'PLY version' is strtod() of the WHOLE format line => always 0.0
 *    (the type token follows 'format ').
 *  - the vertex pre-scan discards num_vertices raw lines with fgets,
 *    then the face pre-scan reads exactly num_faces lines to count
 *    3/4 faces; everything is rewound with fseek to the header end
 *    afterwards.  The MAIN read loops then run from the header end
 *    too: vertices consume the first num_vertices lines, faces the
 *    FOLLOWING num_faces lines - so a face-shaped vertex line
 *    (leading token 3/4) is miscounted as a face, and files not laid
 *    out 'all vertices then all faces' load shifted data.  Verified
 *    with weird.ply / v3start.ply.
 *  - binary files are read with the BIG-ENDIAN readers regardless of
 *    declared endianness (binary_little_endian data gets byteswapped).
 *  - binary mode closes the 'r' handle and reopens with "rb"; if that
 *    fclose fails it prints an unconditional ERROR and continues.
 *  - the 'close file and reopen as binary' / 'current binary file
 *    progress' prints are NOT guarded by clioIsEnabled.
 *  - 'comment' lines are echoed verbatim (minus the 'comment ' prefix);
 *    the echo printf has no trailing newline (the line supplies it).
 *  - main binary face loop does not consume index words of faces with
 *    counts other than 3/4 (the pre-pass does) => stream desync.
 *  - quad faces store the 4 raw indices (GL_QUADS mode 7, ni=4*quads);
 *    triangles store 3 (mode 4, ni=3*tris).  Triangles and quads go to
 *    SEPARATE meshes.
 *  - the line buffer is free()d at the end but the model leaks on the
 *    magic/open/reopen error returns.
 *  - fclose error at the very end prints clioply.c(399); magic error
 *    is line 98, open error line 90.
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "clio.h"

extern void clio_get_32_bits_big_endian(FILE *file, unsigned int *i);
extern unsigned char *clio_get_8_bits_big_endian(FILE *file, unsigned char *c);
extern CLIOModel *clio_default_model(CLIOModel *model);
extern CLIOModel *clio_new_model(void);
extern CLIOMesh *clio_new_mesh(void);
extern CLIOMesh *clio_default_mesh(CLIOMesh *mesh);
extern void cliomodel_add_cliomesh(CLIOModel *model, CLIOMesh *mesh);

CLIOModel *clio_load_PLY(const char *filename)
{
    CLIOModel *model;
    FILE *file;
    char *line;
    unsigned int num_faces = 0;
    unsigned int num_tris, num_quads;
    int type_ascii;
    unsigned int header_end;
    unsigned int i;
    CLIOMesh *trimesh = NULL, *quadmesh = NULL;
    unsigned int tri_write = 0, quad_write = 0;

    if (clioIsEnabled(1))
        printf("clio_load_PLY(%s) : START\n", filename);

    line = (char *)malloc(150);

    model = clio_default_model(clio_new_model());
    model->num_materials = 1;
    model->materials = (CLmaterial **)malloc(sizeof *model->materials);
    model->materials[0] = clDefaultMaterial(clNewMaterial());
    model->num_textures = 0;
    model->material_texture_indices = (unsigned int *)malloc(sizeof *model->material_texture_indices);
    model->material_texture_indices[0] = 0xFFFFFFFF;
    model->material_names = (char **)malloc(sizeof *model->material_names);
    model->material_names[0] = (char *)malloc(150);
    strcpy(model->material_names[0], "default");
    model->texture_path = (char *)malloc(150);
    model->texture_path[0] = '\0';

    file = fopen(filename, "r");
    if (file == NULL)
    {
        printf("clioply.c(90):clio_load_PLY() : ERROR : Could not open "
               "model file\n");
        return NULL;
    }

    fgets(line, 150, file);
    if (memcmp(line, "ply", 3) != 0)
    {
        printf("clioply.c(98):clio_load_PLY() : ERROR : No ply magic "
               "number in file\n");
        return NULL;
    }

    type_ascii = 1;
    fgets(line, 150, file);
    if (memcmp(line + 7, "ascii", 5) == 0)
    {
        if (clioIsEnabled(1))
            printf("clio_load_PLY() : PLY type is ASCII\n");
        type_ascii = 1;
    }
    else if (memcmp(line + 7, "binary_big_endian", 17) == 0)
    {
        if (clioIsEnabled(1))
            printf("clio_load_PLY() : PLY type is BINARY_BIG_ENDIAN\n");
        type_ascii = 0;
    }
    else if (memcmp(line + 7, "binary_little_endian", 20) == 0)
    {
        if (clioIsEnabled(1))
            printf("clio_load_PLY() : PLY type is BINARY_LITTLE_ENDIAN\n");
        type_ascii = 0;
    }
    {
        float version = (float)strtod(line, NULL);
        if (clioIsEnabled(1))
            printf("clio_load_PLY() : PLY version is:%f\n",
                   (double)version);
    }

    /* ---- header line loop ---- */
    for (;;)
    {
        if (!feof(file))
        {
            char *p;
            fgets(line, 150, file);

            if (memcmp(line, "format", 6) == 0)
            {
                if (memcmp(line + 7, "ascii", 5) == 0)
                {
                    if (clioIsEnabled(1))
                        printf("clio_load_PLY() : PLY type is ASCII\n");
                    type_ascii = 1;
                }
                else if (memcmp(line + 7, "binary_big_endian", 17) == 0)
                {
                    if (clioIsEnabled(1))
                        printf("clio_load_PLY() : PLY type is "
                               "BINARY_BIG_ENDIAN\n");
                    type_ascii = 0;
                }
                else if (memcmp(line + 7, "binary_little_endian", 20) == 0)
                {
                    if (clioIsEnabled(1))
                        printf("clio_load_PLY() : PLY type is "
                               "BINARY_LITTLE_ENDIAN\n");
                    type_ascii = 0;
                }
                else
                {
                    float version = (float)strtod(line, NULL);
                    if (clioIsEnabled(1))
                        printf("clio_load_PLY() : PLY version is:%f\n",
                               (double)version);
                }
                /* falls through to the comment/end_header checks */
            }

            if (memcmp(line, "element", 7) == 0)
            {
                p = line + 8;
                if (memcmp(p, "vertex", 6) == 0)
                {
                    model->num_vertices = (unsigned int)strtol(p + 7,
                                                               NULL, 10);
                    if (clioIsEnabled(1))
                        printf("clio_load_PLY() : num_vertices = %u\n",
                               model->num_vertices);
                    p = line + 8;
                }
                else if (memcmp(p, "face", 4) == 0)
                {
                    num_faces = (unsigned int)strtol(p + 5, NULL, 10);
                    if (clioIsEnabled(1))
                        printf("clio_load_PLY() : num_faces = %u\n",
                               num_faces);
                    p = line + 8;
                }
                if (memcmp(p, "end_header", 10) != 0)
                    continue;
            }
            else if (memcmp(line, "comment", 7) == 0)
            {
                p = line + 8;
                if (clioIsEnabled(1))
                    printf("clio_load_PLY() : %s", p);
                if (memcmp(p, "end_header", 10) != 0)
                    continue;
            }
            else if (memcmp(line, "end_header", 10) != 0)
                continue;
        }
        break;
    }

    header_end = (unsigned int)ftell(file);
    printf("clio_load_PLY() : end of header at %ld\n", (long)header_end);

    num_tris = 0;
    num_quads = 0;

    if (type_ascii == 0)
    {
        unsigned int tmp;
        unsigned char count;

        printf("clio_load_PLY() : close file and reopen as binary\n");
        if (fclose(file) != 0)
            printf("clio_load_PLY() : ERROR : can't close ASCII file.\n");
        file = fopen(filename, "rb");
        if (file == NULL)
        {
            printf("clio_load_PLY() : ERROR : Could not reopen file as "
                   "binary\n");
            return NULL;
        }
        fseek(file, header_end, SEEK_SET);
        printf("clio_load_PLY() : current binary file progress is %ld\n",
               ftell(file));

        /* discard vertex data */
        for (i = 0; i < model->num_vertices; i++)
        {
            clio_get_32_bits_big_endian(file, &tmp);
            clio_get_32_bits_big_endian(file, &tmp);
            clio_get_32_bits_big_endian(file, &tmp);
        }
        /* pre-count faces */
        for (i = num_faces; i != 0; i--)
        {
            unsigned int k;
            clio_get_8_bits_big_endian(file, &count);
            if (count == 3)
            {
                num_tris++;
            }
            else if (count == 4)
            {
                num_quads++;
            }
            else if (count == 0)
            {
                continue;
            }
            for (k = 1; k <= count; k++)
            {
                clio_get_32_bits_big_endian(file, &tmp);
                if (k >= count)
                    break;
            }
        }
    }
    else
    {
        /* discard vertex lines */
        for (i = 0; i < model->num_vertices; i++)
            fgets(line, 150, file);
        /* pre-count faces */
        for (i = num_faces; i != 0; i--)
        {
            unsigned char count;
            unsigned int k;
            fgets(line, 150, file);
            count = (unsigned char)strtol(strtok(line, " "), NULL, 10);
            if (count == 3)
            {
                num_tris++;
            }
            else if (count == 4)
            {
                num_quads++;
            }
            else if (count == 0)
            {
                continue;
            }
            for (k = 1; k <= count; k++)
            {
                strtok(NULL, " ");
                if (k >= count)
                    break;
            }
        }
    }

    fseek(file, header_end, SEEK_SET);

    printf("clio_load_PLY() : ply file contains %u vertices, %u tris and "
           "%u quads\n", model->num_vertices, num_tris, num_quads);

    model->vertices =
        (CLvertex *)malloc(model->num_vertices * 12);

    if (num_tris != 0)
    {
        CLprimitiveSet *ps;
        trimesh = clio_default_mesh(clio_new_mesh());
        ps = trimesh->primitiveset;
        trimesh->material_index = 0;
        trimesh->texture_index = -1;
        ps->mode = 4;
        ps->num_indices = num_tris * 3;
        ps->indices = (unsigned int *)malloc(num_tris * 3 * 4);
        cliomodel_add_cliomesh(model, trimesh);
    }    if (num_quads != 0)
    {
        CLprimitiveSet *ps;
        quadmesh = clio_default_mesh(clio_new_mesh());
        ps = quadmesh->primitiveset;
        quadmesh->material_index = 0;
        quadmesh->texture_index = -1;
        ps->mode = 7;
        ps->num_indices = num_quads * 4;
        ps->indices = (unsigned int *)malloc(num_quads * 16);
        cliomodel_add_cliomesh(model, quadmesh);
    }


    if (type_ascii == 0)
    {
        unsigned int *vv = (unsigned int *)model->vertices;
        unsigned int tmp;
        unsigned char count;

        for (i = 0; i < model->num_vertices; i++)
        {
            clio_get_32_bits_big_endian(file, &tmp);
            vv[i * 3 + 0] = tmp;
            clio_get_32_bits_big_endian(file, &tmp);
            vv[i * 3 + 1] = tmp;
            clio_get_32_bits_big_endian(file, &tmp);
            vv[i * 3 + 2] = tmp;
        }
        for (i = num_faces; i != 0; i--)
        {
            unsigned int k;
            unsigned int n;
            clio_get_8_bits_big_endian(file, &count);
            if (count == 3)
                n = 3;
            else if (count == 4)
                n = 4;
            else
                continue; /* NOT consumed: desyncs like the original */
            for (k = 0; k < n; k++)
            {
                unsigned int idx;
                clio_get_32_bits_big_endian(file, &idx);
                if (count == 3)
                    trimesh->primitiveset->indices[tri_write++] = idx;
                else
                    quadmesh->primitiveset->indices[quad_write++] = idx;
            }
        }
    }
    else
    {
        for (i = 0; i < model->num_vertices; i++)
        {
            float *v = (float *)&model->vertices[i];
            fgets(line, 150, file);
            v[0] = (float)strtod(strtok(line, " "), NULL);
            v[1] = (float)strtod(strtok(NULL, " "), NULL);
            v[2] = (float)strtod(strtok(NULL, " "), NULL);
        }
        for (i = num_faces; i != 0; i--)
        {
            unsigned char count;
            unsigned int k;
            fgets(line, 150, file);
            count = (unsigned char)strtol(strtok(line, " "), NULL, 10);
            if (count == 3)
            {
                for (k = 0; k < 3; k++)
                    trimesh->primitiveset->indices[tri_write++] =
                        (unsigned int)strtol(strtok(NULL, " "), NULL, 10);
            }
            else if (count == 4)
            {
                for (k = 0; k < 4; k++)
                    quadmesh->primitiveset->indices[quad_write++] =
                        (unsigned int)strtol(strtok(NULL, " "), NULL, 10);
            }
        }
    }

    if (fclose(file) != 0)
        printf("clioply.c(399):clio_load_PLY() : ERROR : can't close "
               "file.\n");

    if (num_tris != 0)
    {
        trimesh->num_vertices = model->num_vertices;
        trimesh->vertices = (unsigned int *)malloc(model->num_vertices * 4);
        for (i = 0; i < model->num_vertices; i++)
            trimesh->vertices[i] = i;
    }
    if (num_quads != 0)
    {
        quadmesh->num_vertices = model->num_vertices;
        quadmesh->vertices =
            (unsigned int *)malloc(model->num_vertices * 4);
        for (i = 0; i < model->num_vertices; i++)
            quadmesh->vertices[i] = i;
    }

    free(line);

    if (clioIsEnabled(1))
        printf("clio_load_PLY() : END\n");

    return model;
}
