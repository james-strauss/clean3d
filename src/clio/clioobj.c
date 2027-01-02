/* clioobj.c - RECONSTRUCTED from disassembly of libCLIO.so clio_load_OBJ (0x5964)
 * + read_face (0x573c). Three-pass OBJ loader.
 *
 * Original static state (.bss, zero-init):
 *   0x228 face_seen, 0x229 mtl_seen, 0x22c mesh_vertex_base,
 *   0x230 num_vertices, 0x234 num_normals, 0x238 num_texcoords,
 *   0x23c num_meshes, 0x240 num_tris, 0x244 num_quads, 0x248 line_count
 *
 * read_face(FILE* eax, CLIOModel* edx): fgets, strip \n, tokenize on
 * spaces/slashes/tabs; one strtol per token; stores in stack arr[4];
 * n==3 -> ++tris, n==4 -> ++quads (quads stored pre-triangulated as
 * (v0,v1,v2, v0,v2,v3)); any other n prints one or two WARNINGs and is
 * silently skipped (no exit).  exit(1) happens only on a negative face
 * index (UNDERFLOW) and on an unknown 'vX' directive line.
 * if (model): indices are appended to meshes[obj_num_meshes]->ps
 * at (num_tris + 2*num_quads)*3.
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "clio.h"
#include "clu.h"

extern int clio_peek_char(FILE *f);
extern char *clio_fgets(char *str, FILE *file);
extern CLIOModel *clio_default_model(CLIOModel *model);
extern CLIOMesh *clio_default_mesh(CLIOMesh *mesh);
extern CLIOModel *clio_new_model(void);
extern CLIOMesh *clio_new_mesh(void);
extern void cliomodel_add_material(CLIOModel *model, CLmaterial *material,
                                   char *name, unsigned int texture_index);
extern char *clio_string_substring(const char *str, unsigned int from,
                                   unsigned int to);

static unsigned char obj_face_seen;
static unsigned char obj_mtl_seen;
static unsigned int obj_mesh_vertex_base;
static unsigned int obj_num_vertices;
static unsigned int obj_num_normals;
static unsigned int obj_num_texcoords;
static unsigned int obj_num_meshes;
static unsigned int obj_num_tris;
static unsigned int obj_num_quads;
static unsigned int obj_line_count;

static void obj_reset_counters(void)
{
    obj_face_seen = 0;
    obj_mesh_vertex_base = 0;
    obj_num_vertices = 0;
    obj_num_normals = 0;
    obj_num_texcoords = 0;
    obj_num_meshes = 0;
    obj_num_tris = 0;
    obj_num_quads = 0;
    obj_line_count = 0;
}

static void read_face(FILE *file, CLIOModel *model)
{
    /* original: arr[-0xc8..-0xbc], line buffer immediately after at -0xb8;
       tokens beyond the 4th clobber the start of the line buffer */
    unsigned int arr[4];
    char line[160];
    unsigned int *av = arr; /* ARR(i) for i>=4 aliases line[i-4] */
#define ARR(i) ((i) < 4 ? av[i] : ((unsigned int *)line)[(i) - 4])
#define ARRW(i, v) do { if ((i) < 4) av[i] = (v); \
                        else ((unsigned int *)line)[(i) - 4] = (v); } while (0)
    unsigned int n = 0;
    char *p;
    unsigned int j;

    clio_fgets(line, file);
    p = strrchr(line, '\n');
    if (p)
        *p = '\0';
    p = line + 1;
    while (*p != '\0')
    {
        if (*p == ' ' || *p == '/')
        {
            p++;
            continue;
        }
        if (p[-1] == ' ')
        {
            ARRW(n, (unsigned int)strtol(p, NULL, 10));
            n++;
            p++;
            continue;
        }
        p++;
    }

    if (model != NULL)
    {
        CLprimitiveSet *ps;
        unsigned int count;
        unsigned int *dst;
        for (j = 0; j < n; j++)
            ARRW(j, ARR(j) - 1);
        for (j = 0; j < n; j++)
            ARRW(j, ARR(j) - obj_mesh_vertex_base);
        for (j = 0; j < n; j++)
            if (ARR(j) > 0x989680)
            {
                printf("read_face() : ERROR : UNDERFLOW : "
                       "vertex_indices[%u] is %u\n", j, ARR(j));
                exit(1);
            }
        ps = model->meshes[obj_num_meshes]->primitiveset;
        count = obj_num_tris + obj_num_quads * 2;
        dst = ps->indices + count * 3;
        if (n == 3)
        {
            dst[0] = ARR(0);
            dst[1] = ARR(1);
            dst[2] = ARR(2);
        }
        else if (n == 4)
        {
            dst[0] = ARR(0);
            dst[1] = ARR(1);
            dst[2] = ARR(2);
            dst[3] = ARR(0);
            dst[4] = ARR(2);
            dst[5] = ARR(3);
        }
        else
        {
            printf("read_face() : WARNING : num_vertices = %u\n", n);
        }
    }

#undef ARR
#undef ARRW
    if (n == 3)
    {
        obj_num_tris++;
    }
    else if (n == 4)
    {
        obj_num_quads++;
    }
    else
    {
        printf("read_face() : WARNING : degenerate primitive, "
               "num_vertices = %u (%s) (%u) \n", n, line, obj_line_count);
    }
}

CLIOModel *clio_load_OBJ(const char *filename)
{
    CLIOModel *model;
    FILE *file;
    char line_small[64];
    char line_med[512];
    char line_big[664];
    unsigned int i;

    obj_face_seen = 0;
    obj_mesh_vertex_base = 0;
    obj_num_vertices = 0;
    obj_num_normals = 0;
    obj_num_texcoords = 0;
    obj_num_meshes = 0;
    obj_num_tris = 0;
    obj_num_quads = 0;
    obj_line_count = 0;

    model = clio_default_model(clio_new_model());
    model->texture_path = malloc(150);
    model->texture_path = clio_string_substring(
        filename, 0,
        (unsigned int)(strrchr(filename, '/') - filename));

    file = fopen(filename, "r");
    if (file == NULL) {
        printf("clio_load_OBJ() : ERROR : Could not open obj file\n");
        return NULL;
    }

    /* ---- pass 1 ---- */
    if (clioIsEnabled(1))
        printf("clio_load_OBJ() : START 1st pass\n");
    while (!feof(file)) {
        obj_line_count++;
        switch (clio_peek_char(file)) {
        case 'g':
        case 'o':
        case '#':
            clio_fgets(line_small, file);
            break;
        case 'v':
            if (obj_face_seen) {
                obj_num_meshes++;
                obj_face_seen = 0;
            }
            clio_fgets(line_med, file);
            switch (line_med[1]) {
            case 'n':
                obj_num_normals++;
                break;
            case 't':
                obj_num_texcoords++;
                break;
            case ' ':
                obj_num_vertices++;
                break;
            default:
                printf("clio_load_OBJ() : ERROR : v then unknown character "
                       "on line(%s)(%u)\n", line_med, obj_line_count);
                exit(1);
            }
            break;
        case 'f':
            obj_face_seen = 1;
            read_face(file, NULL);
            break;
        default:
            clio_fgets(line_big, file);
            break;
        }
    }
    obj_num_meshes++;
    if (clioIsEnabled(1))
        printf("clio_load_OBJ() : END 1st pass : num_meshes++(%u)\n",
               obj_num_meshes);
    if (clioIsEnabled(1))
        printf("clio_load_OBJ() : (%u vertices, %u texcoords, %u normals, "
               "%u triangles, %u quads, %u meshes)\n",
               obj_num_vertices, obj_num_texcoords, obj_num_normals,
               obj_num_tris, obj_num_quads, obj_num_meshes);

    model->num_vertices = obj_num_vertices;
    model->vertices = (CLvertex *)malloc(obj_num_vertices * 12);
    model->num_meshes = obj_num_meshes;
    model->meshes = (CLIOMesh **)malloc(obj_num_meshes * 4);
    for (i = 0; i < obj_num_meshes; i++) {
        CLIOMesh *mesh;
        CLprimitiveSet *ps;
        if (clioIsEnabled(1))
            printf("clio_load_OBJ() : creating mesh %u\n", i);
        mesh = clio_default_mesh(clio_new_mesh());
        mesh->textured = 0;
        mesh->material_index = 0;
        mesh->texture_index = -1;
        mesh->num_colours = 0;
        mesh->colours = NULL;
        mesh->num_texcoords = 0;
        mesh->texcoords = NULL;
        ps = clDefaultPrimitiveSet(clNewPrimitiveSet());
        ps->mode = 0x00000004;
        mesh->primitiveset = ps;
        model->meshes[i] = mesh;
    }

    /* ---- pass 2 ---- */
    fseek(file, 0, SEEK_SET);
    obj_reset_counters();
    if (clioIsEnabled(1))
        printf("clio_load_OBJ() : START 2nd pass\n");
    while (!feof(file)) {
        obj_line_count++;
        switch (clio_peek_char(file)) {
        case 'm': {
            char *pathbuf;
            char *linep;
            FILE *mtl;

            obj_mtl_seen = 1;
            pathbuf = malloc(150);
            clio_fgets(line_small, file);
            if (clioIsEnabled(1))
                printf("process_material_library() : !%s!", line_small);
            linep = strchr(line_small, ' ');
            if (clioIsEnabled(1))
                printf("process_material_library() : line_pointer=!%s!\n",
                       linep);
            linep++;
            if (clioIsEnabled(1))
                printf("process_material_library() : line_pointer=!%s!\n",
                       linep);
            {
                char *q = strrchr(linep, '\n');
                if (q)
                    *q = '\0';
            }
            if (clioIsEnabled(1))
                printf("process_material_library() : line_pointer=!%s!\n",
                       linep);
            {
                char *q = strrchr(linep, ' ');
                if (q)
                    *q = '\0';
            }
            if (clioIsEnabled(1))
                printf("process_material_library() : line_pointer=!%s!\n",
                       linep);
            strcpy(pathbuf, model->texture_path);
            if (clioIsEnabled(1))
                printf("process_material_library() : "
                       "material_filename=!%s!\n", pathbuf);
            strcat(pathbuf, linep);
            if (clioIsEnabled(1))
                printf("process_material_library() : "
                       "material_filename=!%s!\n", pathbuf);
            mtl = fopen(pathbuf, "r");
            if (mtl == NULL) {
                printf("process_material_library() : WARNING : Could not "
                       "open mtl file (!%s!), not using materials for this "
                       "file.\n", pathbuf);
                obj_mtl_seen = 0;
                free(pathbuf);
                break;
            }
            if (clioIsEnabled(1))
                printf("process_material_library() : opening material file "
                       "(%s)\n", pathbuf);
            free(pathbuf);

            /* material library parse loop: a fresh material + name per
               blank-line-delimited block; blocks added on blank/EOF line */
            for (;;) {
                char *matname;
                CLmaterial *mat;
                char mline[768];
                char dl;

                if (feof(mtl))
                    break;
                matname = malloc(150);
                matname[0] = '\0';
                mat = clDefaultMaterial(clNewMaterial());

                for (;;) {
                    clio_fgets(mline, mtl);
                    dl = mline[0];
                    if (dl == ' ') {
                        char *mp = mline;
                        do {
                            mp++;
                        } while (*mp == ' ');
                        /* original: skip result is unused; line ignored */
                    }
                    switch (dl) {
                    case 'N':
                        mat->shininess = strtod(mline + 3, NULL);
                        continue;
                    case 'K':
                        switch (mline[1]) {
                        case 'a': {
                            char *s1 = strchr(mline, ' ') + 1;
                            float v1 = strtod(s1, NULL);
                            char *s2 = strchr(s1, ' ') + 1;
                            float v2 = strtod(s2, NULL);
                            char *s3 = strchr(s2, ' ') + 1;
                            float v3 = strtod(s3, NULL);
                            mat->ambient.r = v1;
                            mat->ambient.g = v2;
                            mat->ambient.b = v3;
                            break;
                        }
                        case 'd': {
                            char *s1 = strchr(mline, ' ') + 1;
                            float v1 = strtod(s1, NULL);
                            char *s2 = strchr(s1, ' ') + 1;
                            float v2 = strtod(s2, NULL);
                            char *s3 = strchr(s2, ' ') + 1;
                            float v3 = strtod(s3, NULL);
                            mat->diffuse.r = v1;
                            mat->diffuse.g = v2;
                            mat->diffuse.b = v3;
                            break;
                        }
                        case 's': {
                            char *s1 = strchr(mline, ' ') + 1;
                            float v1 = strtod(s1, NULL);
                            char *s2 = strchr(s1, ' ') + 1;
                            float v2 = strtod(s2, NULL);
                            char *s3 = strchr(s2, ' ') + 1;
                            float v3 = strtod(s3, NULL);
                            mat->specular.r = v1;
                            mat->specular.g = v2;
                            mat->specular.b = v3;
                            break;
                        }
                        default:
                            break;
                        }
                        continue;
                    case 'd':
                        mat->diffuse.a = strtod(mline + 2, NULL);
                        continue;
                    case '\0':
                    case '\n':
                        if (matname[0] != '\0') {
                            cliomodel_add_material(model, mat, matname, -1);
                            if (clioIsEnabled(1))
                                clPrintMaterial(mat);
                        }
                        break;
                    case 'n':
                        strcpy(matname, mline + 7);
                        {
                            char *q = strrchr(matname, '\n');
                            if (q)
                                *q = '\0';
                        }
                        continue;
                    default:
                        continue;
                    }
                    break; /* blank/EOF line handled: next block */
                }
            }
            break;
        }
        case 'u': {
            char uline[512];
            char *namep;
            unsigned int j;

            clio_fgets(uline, file);
            if (obj_mtl_seen == 0)
                break;
            namep = strrchr(uline, ' ') + 1;
            {
                char *q = strrchr(namep, '\n');
                if (q)
                    *q = '\0';
            }
            if (clioIsEnabled(1))
                printf("process_material() : mesh %u use material !%s!\n",
                       obj_num_meshes, namep);
            for (j = 0; j < model->num_materials; j++) {
                if (strcmp(model->material_names[j], namep) == 0)
                    model->meshes[obj_num_meshes]->material_index = j;
            }
            break;
        }
        case 'v':
            if (obj_face_seen) {
                CLprimitiveSet *ps =
                    model->meshes[obj_num_meshes]->primitiveset;
                ps->num_indices =
                    (obj_num_tris + obj_num_quads * 2) * 3;
                obj_num_meshes++;
                obj_num_tris = 0;
                obj_num_quads = 0;
                obj_face_seen = 0;
            }
            clio_fgets(line_med, file);
            break;
        case 'f':
            obj_face_seen = 1;
            read_face(file, NULL);
            break;
        default:
            clio_fgets(line_big, file);
            break;
        }
    }
    {
        CLIOMesh *mesh = model->meshes[obj_num_meshes];
        CLprimitiveSet *ps = mesh->primitiveset;
        ps->num_indices = (obj_num_tris + obj_num_quads * 2) * 3;
        obj_num_meshes++;
    }
    if (clioIsEnabled(1))
        printf("clio_load_OBJ() : END 2nd pass : num_meshes++(%u)\n",
               obj_num_meshes);
    if (clioIsEnabled(1))
        for (i = 0; i < model->num_meshes; i++)
            printf("clio_load_OBJ() : mesh %u has %u faces\n", i,
                   model->meshes[i]->primitiveset->num_indices / 3);
    for (i = 0; i < model->num_meshes; i++) {
        CLprimitiveSet *ps = model->meshes[i]->primitiveset;
        if (ps->num_indices != 0) {
            if (clioIsEnabled(1))
                printf("clio_load_OBJ() : malloc'ed mesh[%u] primitiveset "
                       "indices length %u \n", i, ps->num_indices);
            ps->indices = (unsigned int *)malloc(ps->num_indices * 4);
        }
    }

    /* ---- pass 3 ---- */
    fseek(file, 0, SEEK_SET);
    obj_reset_counters();
    if (clioIsEnabled(1))
        printf("clio_load_OBJ() : START 3rd pass\n");
    while (!feof(file)) {
        obj_line_count++;
        switch (clio_peek_char(file)) {
        case 'f':
            obj_face_seen = 1;
            read_face(file, model);
            break;
        case 'v':
            if (obj_face_seen) {
                CLIOMesh *m = model->meshes[obj_num_meshes];
                unsigned int nv;
                unsigned int j;
                m->num_vertices = obj_num_vertices - obj_mesh_vertex_base;
                m->vertices = (unsigned int *)malloc(m->num_vertices * 4);
                nv = m->num_vertices;
                for (j = 0; j < nv; j++)
                    m->vertices[j] = obj_mesh_vertex_base + j;
                obj_mesh_vertex_base = obj_num_vertices;
                obj_num_meshes++;
                obj_num_tris = 0;
                obj_num_quads = 0;
                obj_face_seen = 0;
            }
            clio_fgets(line_big, file);
            switch (line_big[1]) {
            case 'n':
                obj_num_normals++;
                break;
            case 't':
                obj_num_texcoords++;
                break;
            case ' ': {
                CLvertex *v = &model->vertices[obj_num_vertices];
                sscanf(line_big, "v %f %f %f", &v->x, &v->y, &v->z);
                obj_num_vertices++;
                break;
            }
            default:
                break;
            }
            break;
        default:
            clio_fgets(line_med, file);
            break;
        }
    }
    if (clioIsEnabled(1))
        printf("clio_load_OBJ() : END 3rd pass\n");
    {
        CLIOMesh *mesh = model->meshes[obj_num_meshes];
        CLprimitiveSet *ps = mesh->primitiveset;
        unsigned int nv;
        unsigned int j;
        ps->num_indices = (obj_num_tris + obj_num_quads * 2) * 3;
        mesh->num_vertices = obj_num_vertices - obj_mesh_vertex_base;
        nv = mesh->num_vertices;
        mesh->vertices = (unsigned int *)malloc(nv * 4);
        for (j = 0; j < nv; j++)
            mesh->vertices[j] = obj_mesh_vertex_base + j;
        obj_num_meshes++;
    }

    /* fix up meshes which had vertices but no faces */
    for (i = 0; i < model->num_meshes; i++) {
        CLprimitiveSet *ps = model->meshes[i]->primitiveset;
        if (ps->num_indices == 0) {
            CLIOMesh *mesh = model->meshes[i];
            if (mesh->num_vertices != 0) {
                unsigned int j;
                ps->mode = 0;
                ps->num_indices = mesh->num_vertices;
                ps->indices =
                    (unsigned int *)malloc(mesh->num_vertices * 4);
                for (j = 0; j < mesh->num_vertices; j++)
                    ps->indices[j] = mesh->vertices[j];
            }
        }
    }

    if (model->num_materials == 0) {
        CLmaterial *mat;
        unsigned int j;
        model->num_materials = 1;
        model->materials = (CLmaterial **)malloc(sizeof *model->materials);
        mat = clDefaultMaterial(clNewMaterial());
        model->materials[0] = mat;
        cluSetColour(&mat->ambient, 1.0f, 0.0f, 0.0f, 1.0f);
        cluSetColour(&mat->diffuse, 0.0f, 1.0f, 0.0f, 1.0f);
        cluSetColour(&mat->specular, 0.0f, 0.0f, 1.0f, 1.0f);
        model->material_texture_indices = (unsigned int *)malloc(sizeof *model->material_texture_indices);
        model->material_texture_indices[0] = 0xFFFFFFFF;
        model->material_names = (char **)malloc(sizeof *model->material_names);
        model->material_names[0] = malloc(150);
        strcpy(model->material_names[0], "default");
        for (j = 0; j < model->num_meshes; j++)
            model->meshes[j]->material_index = 0;
    }

    fclose(file);
    return model;
}
