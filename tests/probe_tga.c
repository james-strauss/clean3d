/*
 * probe_tga.c - QUIRK: IO-17 verification probe (session 23).
 *
 * Loads one corpus TGA via clio_load_TGA and writes the decoded pixel
 * buffer (width*height*element bytes) to the output file named by
 * argv[3].  element comes from argv[4] because the 2007 CLimage carries
 * no element field (format is only set for 24/32bpp).
 *
 * usage: probe_tga <in.tga> <out.bin> <element>
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "cl.h"
#include "clio.h"

int main(int argc, char** argv)
{
    CLimage image;
    FILE* in;
    size_t bytes;

    if (argc != 4)
    {
        fprintf(stderr, "usage: %s <in.tga> <out.bin> <element>\n",
                argv[0]);
        return 2;
    }

    /* clDefaultImage -> clClearImage frees any pre-existing pointers:
     * the faithful contract expects a zeroed/owned struct, not uninit
     * stack garbage (which aborts free() on 32-bit) */
    memset(&image, 0, sizeof image);
    clDefaultImage(&image);
    clio_load_TGA(&image, argv[1]);

    if (image.data == NULL)
    {
        printf("PROBE data=NULL\n");
        return 1;
    }

    bytes = (size_t)image.width * (size_t)image.height *
            (size_t)atoi(argv[3]);

    in = fopen(argv[2], "wb");
    if (!in) { perror(argv[2]); return 2; }
    fwrite(image.data, 1, bytes, in);
    fclose(in);

    printf("PROBE w=%u h=%u fmt=0x%x data=ok\n",
           (unsigned)image.width, (unsigned)image.height,
           (unsigned)image.format);
    free(image.data);
    return 0;
}
