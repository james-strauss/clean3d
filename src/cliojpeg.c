/*
 * cliojpeg.c - libCLIO reconstruction: JPEG loader (cliojpeg.c, @0x9738).
 *
 * Imports libjpeg-6 functions with no DT_NEEDED (resolved from whatever
 * the client loaded, as in the original).  The original hard-codes
 * jpeg_CreateDecompress(c, 62, 0x1d0); the field reads used here are at
 * +0x70 output_width, +0x74 output_height, +0x7c output_components and
 * the row buffer comes from c->mem->alloc_pool(c, row, 1) - all taken
 * verbatim from the disassembly of the 2007 binary.
 *
 * The verbose debug printfs are UNCONDITIONAL in the original.
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "clio.h"

extern void*          jpeg_std_error(void*);
extern void           jpeg_CreateDecompress(void*, int, size_t);
extern void           jpeg_stdio_src(void*, FILE*);
extern int            jpeg_read_header(void*, int);
extern int            jpeg_start_decompress(void*);
extern unsigned int   jpeg_read_scanlines(void*, void**, unsigned int);
extern int            jpeg_finish_decompress(void*);
extern void           jpeg_destroy_decompress(void*);

typedef struct
{
    void*         err;                     /* +0x00                  */
    void*         mem;                     /* +0x04                  */
    unsigned char gap1[0x70 - 8];
    unsigned int  output_width;            /* +0x70                  */
    unsigned int  output_height;           /* +0x74                  */
    unsigned char gap2[4];
    unsigned int  output_components;       /* +0x7c                  */
    unsigned char gap3[0x1d0 - 0x80];
} jpeg_decompress_rec;

void clio_load_JPEG(CLimage* image, const char* filename)
{
    jpeg_decompress_rec c;
    unsigned char err_mgr[0x90];
    FILE* file;
    unsigned int row_size, i;
    void* row_buf;

    printf("%s(%s) : START\n", "clio_load_JPEG", filename);

    file = fopen(filename, "rb");
    if (file == NULL)
    {
        printf("%s() : ERROR : Couldn't load file %s\n",
               "clio_load_JPEG", filename);
        return;
    }

    c.err = jpeg_std_error(err_mgr);
    printf("%s() : create decompressor\n", "clio_load_JPEG");
    jpeg_CreateDecompress(&c, 62, sizeof(c));

    printf("%s() : specify data source\n", "clio_load_JPEG");
    jpeg_stdio_src(&c, file);

    printf("%s() : read header\n", "clio_load_JPEG");
    jpeg_read_header(&c, 1);

    printf("%s() : start decompressor\n", "clio_load_JPEG");
    jpeg_start_decompress(&c);

    row_size = c.output_width * c.output_components;

    printf("%s() : width = %u pixels\n", "clio_load_JPEG", c.output_width);
    image->width = c.output_width;
    printf("%s() : height = %u pixels\n", "clio_load_JPEG", c.output_height);
    image->height = c.output_height;
    printf("%s() : number of components = %u\n", "clio_load_JPEG",
           c.output_components);
    image->format = 0x1907;                 /* GL_RGB */
    image->type = 0x1401;                   /* GL_UNSIGNED_BYTE */
    image->data = malloc(row_size * c.output_height);

    /* c->mem->alloc_pool(&c, row_size, 1) - alloc_pool at slot +8 */
    row_buf = ((void* (**)(void*, size_t, int))c.mem)[2](&c, row_size, 1);

    for (i = 0; i < c.output_height; i++)
    {
        jpeg_read_scanlines(&c, &row_buf, 1);
        memcpy((unsigned char*)image->data + (size_t)i * row_size,
               *(void**)row_buf, row_size);
    }

    jpeg_finish_decompress(&c);
    jpeg_destroy_decompress(&c);
    fclose(file);

    printf("%s(%s) : END\n", "clio_load_JPEG", filename);
}
