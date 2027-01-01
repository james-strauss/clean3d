/*
 * clioheight.c - heightmap -> CLmodel construction (reconstructed).
 *
 * Recovered from libCLIO.so: clioLoadHeightmap() and its worker
 * clio_build_heightmap().  The original used static (not stack) scratch
 * storage at gp+0x270..0x290 for the image pointer, height count, height
 * array and a few float constants; the statics below mirror that.
 *
 * Note the original prints its progress unconditionally (no clioIsEnabled
 * guard), and the "heights" phase prints under the name "create_heights".
 */

#include <stdio.h>
#include <stdlib.h>

#include "cl.h"
#include "clio.h"
#include "clu.h"

/* --- static scratch (original .bss slots) --- */
static CLimage*      hm_image;         /* +0x270 */
static unsigned int  hm_num_heights;   /* +0x274 */
static float*        hm_heights;       /* +0x278 */
static CLnormal      hm_normal;        /* +0x27c: clDefaultNormal() */
static float         hm_ten_a;         /* +0x288 */
static float         hm_two;           /* +0x28c */
static float         hm_ten_b;         /* +0x290 */

CLmodel* clio_build_heightmap(CLcontext* context, CLimage* image)
{
    CLmodel*      model;
    CLmesh*       mesh;
    CLprimitiveSet* primitiveset;
    unsigned int  num_indices;
    unsigned int  primitive_count;
    unsigned int  j, k;
    unsigned char* data;
    unsigned int  element_size;
    unsigned int  cursor;
    unsigned int  i_row, i_col;

    printf("%s() : START\n", "clio_build_heightmap");

    clDefaultNormal(&hm_normal);
    hm_ten_a = 10.0f;
    hm_two   = 2.0f;
    hm_ten_b = 10.0f;

    clPrintImage(image);

    hm_image = image;

    printf("%s() : START\n", "create_heights");

    hm_num_heights = clImageNumPixels(hm_image);
    printf("%s() : clImageNumPixels() = %u\n", "create_heights",
           hm_num_heights);
    printf("%s() : clImagePixelSize() = %u\n", "create_heights",
           clImagePixelSize(hm_image));
    printf("%s() : clImageNumElements() = %u\n", "create_heights",
           clImageNumElements(hm_image));
    printf("%s() : clImageElementSize() = %u\n", "create_heights",
           clImageElementSize(hm_image));
    printf("%s() : clImageDataSize() = %u\n", "create_heights",
           clImageDataSize(hm_image));

    hm_heights = (float*)malloc(hm_num_heights * 4);

    data = (unsigned char*)hm_image->data;
    element_size = clImageElementSize(hm_image);

    for (j = 0; j < hm_num_heights; j++)
    {
        hm_heights[j] = (float)(int)(signed char)data[j * element_size];
        hm_heights[j] = hm_heights[j] * 0.00390625f * hm_two;
    }

    printf("%s() : END\n", "create_heights");

    model = clDefaultModel(clNewModel());
    mesh = clDefaultMesh(clNewMesh());

    mesh->num_vertices = hm_num_heights;
    printf("%s() : new_mesh->num_vertices = %u\n", "clio_build_heightmap",
           hm_num_heights);

    mesh->vertices = (CLvertex*)malloc(hm_num_heights * 3 * 4);

    /* vertex grid: outer loop bounded by image width, inner by height */
    if (hm_image->width != 0)
    {
        for (j = 0; j < hm_image->width; j++)
        {
            if (hm_image->height == 0)
                continue;
            for (k = 0; k < hm_image->height; k++)
            {
                unsigned int index = j * hm_image->width + k;
                float x, z;

                if (index >= hm_num_heights)
                {
                    printf("%s(%u, %u) : ERROR : about to return %u, but "
                           "num_heights is %u\n", "get_array_index", k, j,
                           index, hm_num_heights);
                    exit(1);
                }

                x = (float)k * hm_ten_a / (float)hm_image->width - 5.0f;
                z = (float)j * hm_ten_a / (float)hm_image->width
                    - 4.0f;

                cluSetVertex(&mesh->vertices[index], x,
                             hm_heights[index], z);
            }
        }
    }

    mesh->texcoords = (CLtexcoord*)malloc(hm_num_heights * 3 * 4);

    /* texcoord grid: s = col / (height - 1), t = row / (width - 1) */
    if (hm_image->width != 0)
    {
        for (j = 0; j < hm_image->width; j++)
        {
            if (hm_image->height == 0)
                continue;
            for (k = 0; k < hm_image->height; k++)
            {
                unsigned int index = j * hm_image->width + k;

                if (index >= hm_num_heights)
                {
                    printf("%s(%u, %u) : ERROR : about to return %u, but "
                           "num_heights is %u\n", "get_array_index", j, k,
                           index, hm_num_heights);
                    exit(1);
                }

                cluSetTexCoord(&mesh->texcoords[index],
                               (float)k / (float)(hm_image->height - 1),
                               (float)j / (float)(hm_image->width - 1));
            }
        }
    }

    primitiveset = clDefaultPrimitiveSet(clNewPrimitiveSet());
    primitiveset->mode = GL_TRIANGLES;

    num_indices = (hm_image->width - 1) * 2;
    num_indices = (num_indices + (hm_image->width - 1)) * 2;
    num_indices = num_indices * (hm_image->height - 1);
    primitiveset->num_indices = num_indices;
    printf("%s() : new_primitiveset->num_indices = %u\n",
           "clio_build_heightmap", num_indices);

    primitiveset->indices = (GLuint*)malloc(num_indices * 4);

    primitive_count = 0;
    cursor = 0;
    if (hm_image->width != 1)
    {
        for (i_row = 0; i_row < hm_image->width - 1; i_row++)
        {
            if (hm_image->height == 1)
                continue;
            for (i_col = 0; i_col < hm_image->height - 1; i_col++)
            {
                GLuint* slot = &primitiveset->indices[cursor / 4];
                unsigned int a = (unsigned int)i_row * hm_image->width + i_col;
                unsigned int b = a + 1;
                unsigned int c = ((unsigned int)i_row + 1) * hm_image->width + i_col;
                unsigned int d = c + 1;
                                slot[0] = a;
                slot[1] = d;
                slot[2] = b;
                slot[3] = a;
                slot[4] = c;
                slot[5] = d;

                primitive_count += 2;
                cursor += 0x18;
            }
        }
    }

    printf("%s() : primitive_count = %u\n", "clio_build_heightmap",
           primitive_count);

    clMeshAddPrimitiveSet(mesh, primitiveset);
    clModelAddMesh(model, mesh);
    clContextAddModel(context, model);
    cluMeshGenerateNormals(mesh);

    printf("%s() : END\n", "clio_build_heightmap");

    return model;
}

CLmodel* clioLoadHeightmap(CLcontext* context, const char* filename)
{
    CLimage* image;
    CLmodel* model;

    printf("%s() : START\n", "clioLoadHeightmap");

    image = clioLoadImage(filename);
    if (image == NULL)
        puts("could not load heights image for map");

    model = clio_build_heightmap(context, image);

    printf("%s() : END\n", "clioLoadHeightmap");

    return model;
}
