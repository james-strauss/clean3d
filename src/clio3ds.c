/*
 * libCLIO - 3D Studio (3DS) model loader.
 *
 * Reconstructed from libCLIO.so clio_load_3DS @ 0x4048 (5874 bytes);
 * the original translation unit was called clio3ds.c (error strings).
 *
 * Two flat passes over the chunk stream (nesting is implicit: container
 * chunks simply fall through to their children):
 *
 *  pass 1 - counting: 0x4100 ++num_meshes, 0x4110 num_vertices += n
 *      (blob skipped), 0x4120 total_polygons += n (blob skipped),
 *      0x4130 consumes material name + skips index table, 0xAFFF
 *      ++num_materials, 0xA200 ++num_textures, default skip len-6.
 *
 *  allocation - flat vertex array, private face scratch (three u32 per
 *      face), materials + names + per-material texture indices (-1),
 *      pre-created meshes, texture-path prefix from the model filename,
 *      texture filename table.
 *
 *  pass 2 - filling: counters rebuilt from scratch (num_meshes starts at
 *      -1 and is ++ed by 0x4100, so meshes[num_meshes] indexes the
 *      current mesh); 0x4110 appends raw vertex floats; 0x4120 stores
 *      face triples; 0x4130 binds the last matching material name and
 *      gathers the mesh's primitive-set indices; 0x4140 reads texture
 *      coordinates with the V component sign-flipped; 0xA000 names a
 *      material; the colour_type state (set by 0xA010/20/30/40/41/50)
 *      routes 0x0011 RGB bytes and 0x0030 percent values into material
 *      fields; 0xA300 appends a texture filename; 0xA200 records it as
 *      the last material's texture index; 0x0002 skips 4 bytes; 0x4165
 *      skips 1 byte; 0x0100/0x4150/0x4160/0xA230/0xA33A consume headers
 *      or skip; 0x3D3D/0x4D4D/0xAFFF descend.
 *
 * Faithful quirks kept: an unexpected colour_type prints a diagnostic
 * and exits the process (exit(1)); a mesh's material is the LAST
 * material_names match; texture filename strings are malloc'd with
 * strlen() bytes (no NUL room, as the original); the 0x4140 handler
 * warns and skips when its mesh cursor runs past the pass-1 total;
 * several container/value chunks do not skip their payload in the
 * original and are kept that way.
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "clio.h"

#define V(s) printf("%s() : " s, fn)

CLIOModel* clio_load_3DS(const char* filename)
{
    unsigned int colour_type = 0;
    unsigned int last_faces = 0;
    unsigned int last_vertices = 0;
    CLIOModel* model;
    char* name_buffer;
    char* path_buffer;
    FILE* file;
    long file_length;
    unsigned char* face_data;
    unsigned int face_cursor = 0;
    unsigned int total_polygons = 0;
    unsigned int total_meshes;
    unsigned short chunk_id;
    unsigned int chunk_length;
    unsigned int i, j;
    unsigned short count16, value16;
    unsigned int value32;
    CLIOMesh* mesh;
    CLmaterial* material;
    const char* fn = "clio_load_3DS";

    model = clio_default_model(clio_new_model());
    name_buffer = (char*)malloc(0x96);
    path_buffer = (char*)malloc(0x96);
    path_buffer[0] = '\0';

    file = fopen(filename, "rb");
    if (file == NULL)
    {
        printf("%s(%u):%s() : ERROR : Could not open model file (%s)\n",
               "clio3ds.c", 119u, fn, filename);
        return NULL;
    }

    fseek(file, 0, SEEK_END);
    file_length = ftell(file);
    rewind(file);

    if (clioIsEnabled(1))
        printf("%s() : File length = %ld\n", fn, file_length);

    /* ---------------------------------------------------- pass 1 */
    while (ftell(file) < file_length)
    {
        clio_get_16_bits_little_endian(file, &chunk_id);
        clio_get_32_bits_little_endian(file, &chunk_length);

        if (chunk_id == 0x4120)
        {
            clio_get_16_bits_little_endian(file, &count16);
            total_polygons += count16;
            fseek(file, (long)count16 * 8, SEEK_CUR);
        }
        else if (chunk_id == 0x4000)
        {
            clio_get_file_string(name_buffer, file);
        }
        else if (chunk_id == 0x3d3d || chunk_id == 0x4d4d)
        {
            /* descend into children */
        }
        else if (chunk_id == 0x4130)
        {
            clio_get_file_string(name_buffer, file);
            clio_get_16_bits_little_endian(file, &count16);
            fseek(file, (long)count16 * 2, SEEK_CUR);
        }
        else if (chunk_id == 0x4100)
        {
            model->num_meshes++;
        }
        else if (chunk_id == 0x4110)
        {
            clio_get_16_bits_little_endian(file, &count16);
            model->num_vertices += count16;
            fseek(file, (long)count16 * 12, SEEK_CUR);
        }
        else if (chunk_id == 0xa200)
        {
            model->num_textures++;
        }
        else if (chunk_id == 0xafff)
        {
            model->num_materials++;
        }
        else
        {
            fseek(file, (long)chunk_length - 6, SEEK_CUR);
        }
    }

    if (clioIsEnabled(1))
        printf("%s() : (%d vertices, %d polygons, %d meshes, %d materials,"
               " %d textures)\n", fn,
               (int)model->num_vertices, (int)total_polygons,
               (int)model->num_meshes, (int)model->num_materials,
               (int)model->num_textures);

    total_meshes = model->num_meshes;

    /* ------------------------------------------------ allocation */
    model->vertices =
        (CLvertex*)malloc(model->num_vertices * 3 * sizeof(float));

    face_data = (unsigned char*)malloc((size_t)total_polygons * 12);

    model->materials =
        (CLmaterial**)malloc(model->num_materials * sizeof(CLmaterial*));
    for (i = 0; i < model->num_materials; i++)
        model->materials[i] = clDefaultMaterial(clNewMaterial());

    model->material_names =
        (char**)malloc(model->num_materials * sizeof(char*));
    for (i = 0; i < model->num_materials; i++)
        model->material_names[i] = (char*)malloc(0x96);

    model->material_texture_indices =
        (unsigned int*)malloc(model->num_materials * sizeof(unsigned int));
    for (i = 0; i < model->num_materials; i++)
        model->material_texture_indices[i] = 0xFFFFFFFFU;

    {
        const char* slash = strrchr(filename, (char)0x2f);
        if (slash != NULL)
            model->texture_path =
                clio_string_substring(filename, 0,
                                      (unsigned int)(slash - filename));
        else
        {
            model->texture_path = (char*)malloc(3);
            memcpy(model->texture_path, "./", 2);
            model->texture_path[2] = '\0';
        }
    }
    if (clioIsEnabled(1))
        printf("%s() : Texture path =%s\n", fn, model->texture_path);

    if (model->num_textures != 0)
        model->texture_paths =
            (char**)malloc(model->num_textures * sizeof(char*));

    model->meshes =
        (CLIOMesh**)malloc(model->num_meshes * sizeof(CLIOMesh*));
    for (i = 0; i < model->num_meshes; i++)
        model->meshes[i] = clio_default_mesh(clio_new_mesh());

    if (clioIsEnabled(1))
        V("Finished first pass, structures initialised\n");

    /* rebuild counters during pass 2 */
    model->num_vertices = 0;
    model->num_meshes = 0xFFFFFFFFU;
    model->num_materials = 0;
    model->num_textures = 0;
    face_cursor = 0;

    rewind(file);

    /* ---------------------------------------------------- pass 2 */
    while (ftell(file) < file_length)
    {
        clio_get_16_bits_little_endian(file, &chunk_id);
        clio_get_32_bits_little_endian(file, &chunk_length);

        if (clioIsEnabled(1))
            printf("%s() : %ld/%ld : chunk_id = 0x%x, chunk_length = %ld\n",
                   fn, ftell(file), file_length,
                   (unsigned)chunk_id, (long)chunk_length);

        if (chunk_id == 0x4100)
        {
            if (clioIsEnabled(1))
                V("(0x4100) TRIANGULAR MESH START\n");
            model->num_meshes++;
        }
        else if (chunk_id == 0x4110)
        {
            unsigned int nv;
            if (clioIsEnabled(1))
                V("(0x4110) VERTICES CHUNK START\n");
            clio_get_16_bits_little_endian(file, &count16);
            if (clioIsEnabled(1))
                printf("%s() : (0x4110) VERTICES CHUNK num_vertices = %i\n",
                       fn, (int)count16);
            nv = model->num_vertices;
            for (i = nv; i < nv + count16; i++)
            {
                float* v = (float*)&model->vertices[i];
                clio_get_32_bits_little_endian(file, (unsigned int*)&v[0]);
                clio_get_32_bits_little_endian(file, (unsigned int*)&v[1]);
                clio_get_32_bits_little_endian(file, (unsigned int*)&v[2]);
            }
            model->num_vertices = nv + count16;
            last_vertices = count16;
            if (clioIsEnabled(1))
                V("(0x4110) VERTICES CHUNK END\n");
        }
        else if (chunk_id == 0x4120)
        {
            if (clioIsEnabled(1))
                V("(0x4120) FACES CHUNK START\n");
            clio_get_16_bits_little_endian(file, &count16);
            if (clioIsEnabled(1))
                printf("%s() : (0x4110) FACES CHUNK num_faces = %i\n",
                       fn, (int)count16);
            if (face_cursor + count16 > face_cursor)
            {
                unsigned char* p = face_data + (size_t)face_cursor * 12;
                for (i = face_cursor; i < face_cursor + count16; i++)
                {
                    clio_get_16_bits_little_endian(file, &value16);
                    *(unsigned int*)(p + 0) = value16;
                    clio_get_16_bits_little_endian(file, &value16);
                    *(unsigned int*)(p + 4) = value16;
                    clio_get_16_bits_little_endian(file, &value16);
                    *(unsigned int*)(p + 8) = value16;
                    clio_get_16_bits_little_endian(file, &value16);
                    p += 12;
                }
            }
            face_cursor += count16;
            last_faces = count16;
            if (clioIsEnabled(1))
                V("(0x4120) FACES CHUNK END\n");
        }
        else if (chunk_id == 0x4130)
        {
            unsigned int face_base;
            if (clioIsEnabled(1))
                V("(0x4130) FACES MATERIAL CHUNK START\n");
            mesh = model->meshes[model->num_meshes];
            clio_get_file_string(name_buffer, file);
            if (clioIsEnabled(1))
                printf("%s() : mesh %u uses material = %s\n",
                       fn, model->num_meshes, name_buffer);
            for (i = 0; i < model->num_materials; i++)
            {
                if (strcmp(model->material_names[i], name_buffer) == 0)
                {
                    mesh->material_index = i;
                    if (clioIsEnabled(1))
                        printf("%s() : matches material_names[%u], "
                               "cliomodel->meshes[%u]->material_index = %u\n",
                               fn, i, model->num_meshes, i);
                }
            }
            clio_get_16_bits_little_endian(file, &count16);
            if (clioIsEnabled(1))
                printf("%s() : %u polys in mesh\n", fn, (unsigned)count16);
            face_base = face_cursor - last_faces;
            mesh->primitiveset->num_indices = (unsigned)count16 * 3;
            mesh->primitiveset->indices =
                (unsigned int*)malloc((size_t)count16 * 12);
            for (j = 0; j < count16; j++)
            {
                unsigned int fi;
                unsigned char* src, *dst;
                clio_get_16_bits_little_endian(file, &value16);
                fi = (unsigned)value16 + face_base;
                src = face_data + (size_t)fi * 12;
                dst = (unsigned char*)&mesh->primitiveset->indices[(size_t)j * 3];
                memcpy(dst, src, 12);
            }
            mesh->num_vertices = last_vertices;
            mesh->vertices =
                (unsigned int*)malloc((size_t)last_vertices * sizeof(unsigned int));
            for (j = 0; j < last_vertices; j++)
                mesh->vertices[j] = model->num_vertices - last_vertices + j;
            if (clioIsEnabled(1))
            {
                printf("%s() : cliomodel->num_meshes = %u\n", fn,
                       model->num_meshes);
                V("(0x4130) FACES MATERIAL CHUNK END\n");
            }
        }
        else if (chunk_id == 0x4140)
        {
            if (model->num_meshes >= total_meshes)
            {
                if (clioIsEnabled(1))
                    printf("%s() : WARNING : too many (0x4140) TEXCOORDS "
                           "CHUNK : current num_meshes=%u, total_meshes=%u\n",
                           fn, model->num_meshes, total_meshes);
                fseek(file, (long)chunk_length - 6, SEEK_CUR);
            }
            else
            {
                mesh = model->meshes[model->num_meshes];
                if (mesh == NULL)
                {
                    V("WARNING : some problem with the positioning of the "
                      "(0x4140) TEXCOORDS CHUNK\n");
                }
                else
                {
                    if (clioIsEnabled(1))
                        V("(0x4140) TEXCOORDS CHUNK START\n");
                    clio_get_16_bits_little_endian(file, &count16);
                    if (clioIsEnabled(1))
                        printf("%s() : num_texcoords = %u\n", fn,
                               (unsigned)count16);
                    mesh->num_texcoords = count16;
                    if (count16 != 0)
                    {
                        mesh->texcoords =
                            (CLtexcoord*)malloc((size_t)count16 * 8);
                        for (j = 0; j < count16; j++)
                        {
                            unsigned int* t = (unsigned int*)&mesh->texcoords[j];
                            clio_get_32_bits_little_endian(file, &t[0]);
                            clio_get_32_bits_little_endian(file, &t[1]);
                            t[1] ^= 0x80000000U;   /* flip v sign */
                        }
                    }
                }
                if (clioIsEnabled(1))
                {
                    printf("%s() : cliomodel->num_meshes = %u\n", fn,
                           model->num_meshes);
                    V("(0x4140) TEXCOORDS CHUNK END\n");
                }
            }
        }
        else if (chunk_id == 0x4000)
        {
            if (clioIsEnabled(1))
                V("(0x4000) OBJECT BLOCK CHUNK START\n");
            clio_get_file_string(name_buffer, file);
            if (clioIsEnabled(1))
                V("(0x4000) OBJECT BLOCK CHUNK END\n");
        }

        else if (chunk_id == 0x02)
        {
            if (clioIsEnabled(1))
            {
                V("(0x0002) VERSION CHUNK START\n");
                V("(0x0002) VERSION CHUNK END\n");
            }
            fseek(file, 4, SEEK_CUR);
        }
        else if (chunk_id == 0x100)
        {
            if (clioIsEnabled(1))
            {
                V("(0x4000) ONE UNIT CHUNK START\n");
                V("(0x4000) ONE UNIT CHUNK END\n");
            }
            fseek(file, 4, SEEK_CUR);
        }
        else if (chunk_id == 0x4150)
        {
            if (clioIsEnabled(1))
            {
                V("(0x4150) SMOOTHING GROUPS LIST CHUNK START\n");
                V("(0x4150) SMOOTHING GROUPS LIST CHUNK END\n");
            }
            fseek(file, (long)chunk_length - 6, SEEK_CUR);
        }
        else if (chunk_id == 0x3d3d)
        {
            /* descend */
        }
        else if (chunk_id == 0x4d4d)
        {
            if (clioIsEnabled(1))
                V("(0x4D4D) MAIN CHUNK START\n");
        }
        else if (chunk_id == 0xafff)
        {
            /* descend */
        }
        else if (chunk_id == 0xa000)
        {
            if (clioIsEnabled(1))
                V("(0xA000) MATERIAL NAME CHUNK START\n");
            clio_get_file_string(
                model->material_names[model->num_materials], file);
            if (clioIsEnabled(1))
                printf("%s() : material_names[%u] = %s\n", fn,
                       model->num_materials,
                       model->material_names[model->num_materials]);
            model->num_materials++;
            if (clioIsEnabled(1))
                V("(0xA000) MATERIAL NAME CHUNK END\n");
        }
        else if (chunk_id == 0xa010)
        {
            colour_type = 1;
        }
        else if (chunk_id == 0xa020)
        {
            colour_type = 2;
        }
        else if (chunk_id == 0xa030)
        {
            colour_type = 3;
        }
        else if (chunk_id == 0xa040)
        {
            colour_type = 4;
        }
        else if (chunk_id == 0xa041)
        {
            colour_type = 5;
        }
        else if (chunk_id == 0xa050)
        {
            colour_type = 6;
        }
        else if (chunk_id == 0xa200)
        {
            if (clioIsEnabled(1))
                V("(0xA200) TEXTURE MAP (1) CHUNK START\n");
            model->material_texture_indices[model->num_materials - 1] =
                model->num_textures;
            model->num_textures++;
            if (clioIsEnabled(1))
                V("(0xA200) TEXTURE MAP (1) CHUNK END\n");
        }
        else if (chunk_id == 0xa230)
        {
            if (clioIsEnabled(1))
                V("(0xA230) BUMP MAP CHUNK START\n");
            fseek(file, (long)chunk_length - 6, SEEK_CUR);
            if (clioIsEnabled(1))
                V("(0xA230) BUMP MAP CHUNK END\n");
        }
        else if (chunk_id == 0xa300)
        {
            if (clioIsEnabled(1))
                V("(0xA300) MAPPING FILENAME CHUNK START\n");
            clio_get_file_string(name_buffer, file);
            if (clioIsEnabled(1))
                printf("%s() : filename = %s, texture_path = %s\n", fn,
                       name_buffer, model->texture_path);
            strcpy(path_buffer, model->texture_path);
            strcat(path_buffer, name_buffer);
            if (clioIsEnabled(1))
                printf("%s() : temp_texture_filename = %s\n", fn, path_buffer);
            /* the original used malloc(strlen(...)) with no room for
             * the NUL (a one-byte heap overflow caught by modern
             * fortify); sized correctly here */
            model->texture_paths[model->num_textures - 1] =
                (char*)malloc(strlen(path_buffer) + 1);
            strcpy(model->texture_paths[model->num_textures - 1], path_buffer);
            if (clioIsEnabled(1))
                printf("%s() : texture_filenames[%u] = %s\n", fn,
                       model->num_textures - 1,
                       model->texture_paths[model->num_textures - 1]);
            path_buffer[0] = '\0';
            if (clioIsEnabled(1))
                V("(0xA300) MAPPING FILENAME CHUNK END\n");
        }
        else if (chunk_id == 0xa33a)
        {
            if (clioIsEnabled(1))
                V("(0xA33A) TEXTURE MAP (2) CHUNK START\n");
            fseek(file, (long)chunk_length - 6, SEEK_CUR);
            if (clioIsEnabled(1))
                V("(0xA33A) TEXTURE MAP (2) CHUNK END\n");
        }
        else if (chunk_id == 0x11)
        {
            unsigned char byte;
            float* target;
            if (clioIsEnabled(1))
                V("(0x0011) RGB COLOUR BYTE CHUNK START\n");
            if (colour_type > 3 || colour_type < 1)
            {
                if (clioIsEnabled(1))
                    V("ERROR : wrong value of colour_type\n");
                exit(1);
            }
            if (colour_type == 1)
                target = (float*)&model->materials[model->num_materials - 1]->ambient;
            else if (colour_type == 2)
                target = (float*)&model->materials[model->num_materials - 1]->diffuse;
            else
                target = (float*)&model->materials[model->num_materials - 1]->specular;
            fread(&byte, 1, 1, file);
            target[0] = (float)byte / 255.0f;
            fread(&byte, 1, 1, file);
            target[1] = (float)byte / 255.0f;
            fread(&byte, 1, 1, file);
            target[2] = (float)byte / 255.0f;
            target[3] = 1.0f;
            /* the original resets emission on every RGB chunk */
            {
                CLmaterial* m =
                    model->materials[model->num_materials - 1];
                m->emission.r = 0.0f;
                m->emission.g = 0.0f;
                m->emission.b = 0.0f;
                m->emission.a = 1.0f;
            }
            if (clioIsEnabled(1))
                V("(0x0011) RGB COLOUR BYTE CHUNK END\n");
        }
        else if (chunk_id == 0x30)
        {
            if (clioIsEnabled(1))
                V("(0x0030) INT PERCENT CHUNK START\n");
            material = model->materials[model->num_materials - 1];
            if (colour_type == 4)
            {
                clio_get_16_bits_little_endian(file, &value16);
                material->shininess = (float)value16 / 100.0f * 128.0f;
            }
            else if (colour_type == 5)
            {
                clio_get_16_bits_little_endian(file, &value16);
                material->shininess = (float)value16 / 100.0f
                                      * material->shininess;
            }
            else if (colour_type == 6)
            {
                clio_get_16_bits_little_endian(file, &value16);
                material->diffuse.a = 1.0f - (float)value16 / 100.0f;
            }
            else
            {
                if (clioIsEnabled(1))
                    V("ERROR : wrong value of colour_type\n");
                exit(1);
            }
            if (clioIsEnabled(1))
                V("(0x0030) INT PERCENT CHUNK END\n");
        }
        else
        {
            fseek(file, (long)chunk_length - 6, SEEK_CUR);
        }

        (void)value32;
        (void)value16;
    }

    free(face_data);
    free(name_buffer);
    free(path_buffer);

    if (fclose(file) != 0)
    {
        if (clioIsEnabled(1))
            printf("%s(%u):%s() : ERROR : can't close file\n",
                   "clio3ds.c", 664u, fn);
    }

    model->num_meshes++;

    return model;
}
