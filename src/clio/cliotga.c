/*
 * cliotga.c - libCLIO reconstruction: TGA loader and its packet layer.
 *   get_packet_type     @0x99c0
 *   decode_rle_packet   @0x99d0
 *   decode_raw_packet   @0x9a70
 *   read_packet         @0x9b10
 *   clio_print_byte     @0x3ff0   (lives in cliocore upstream; kept here)
 *   clio_load_TGA       @0x9b9c
 *
 * Module-level state (statics in the original, adjacent in .data at
 * +0x294/+0x298/+0x29c from the PIC base):
 */

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include "clio.h"

static unsigned int clio_packet_count  = 0;   /* +0x294 */
static unsigned int clio_row_cursor    = 0;   /* +0x298 */
static unsigned int clio_element_size  = 0;   /* +0x29c */

/* prints the 8 bits of a byte, LEAST significant bit first */
void clio_print_byte(unsigned char byte)
{
    int i;
    for (i = 0; i < 8; )
    {
        if (((int)byte >> i) & 1)
            putchar('1');
        else
            putchar('0');
        i++;
    }
}

/* sign bit of the byte, as the ORIGINAL does: (signed char)c >> 31 */
int get_packet_type(unsigned char* byte)
{
    /* movsbl + shr $0x1f: sign-extend the byte, then LOGICAL shift */
    return (int)((((unsigned int)(int)(signed char)*byte)) >> 31);
}

void decode_rle_packet(unsigned char* count_byte, FILE* file,
                       unsigned char* out)
{
    /*
     * The original local is an uninitialised 4-byte stack slot; when
     * element size < 3 the untouched high bytes leak into the image.
     * The residue left at that slot is the FILE* pointer that
     * read_packet()'s own fread() call pushed there, so model it as
     * such.  Byte 0 is always overwritten by fread.
     */
    unsigned char pixel[4];
    unsigned long residue = (unsigned long)(uintptr_t)file;
    memcpy(pixel, &residue, 4);
    unsigned int n = (unsigned int)(unsigned char)(*count_byte) - 0x7fU;
    unsigned int i;

    fread(pixel, 1, clio_element_size, file);

    for (i = 0; i < n; i++)
    {
        unsigned int idx = (clio_row_cursor + i) * clio_element_size;
        out[idx + 2] = pixel[0];
        out[idx + 1] = pixel[1];
        out[idx + 0] = pixel[2];
    }

    clio_row_cursor += n;
}

/*
 * RAW packet: `count` literal pixels follow in the file, stored with the
 * BGR triple reversed (-> RGB).  (Note: my first reconstruction read this
 * as a dead loop because the function's `xor %esi,%esi` was hidden by a
 * disassembly grep filter; the data-diff battery caught it.)
 */
void decode_raw_packet(unsigned char* count_byte, FILE* file,
                       unsigned char* out, int type)
{
    unsigned char pixel[4];
    unsigned long residue = (unsigned long)(uintptr_t)file;
    unsigned int n = (unsigned int)(*count_byte) + 1U;
    unsigned int i;

    (void)type;

    /* uninitialised-stack residue: see decode_rle_packet() */
    memcpy(pixel, &residue, 4);

    for (i = 0; i < n; i++)
    {
        fread(pixel, 1, clio_element_size, file);
        out[(clio_row_cursor + i) * clio_element_size + 2] = pixel[0];
        out[(clio_row_cursor + i) * clio_element_size + 1] = pixel[1];
        out[(clio_row_cursor + i) * clio_element_size + 0] = pixel[2];
    }

    clio_row_cursor += n;
}

void read_packet(FILE* file, unsigned char* out)
{
    unsigned char byte;
    int type;

    fread(&byte, 1, 1, file);
    clio_packet_count++;

    type = get_packet_type(&byte);

    if (type == 0)
        decode_raw_packet(&byte, file, out, type);
    else if (type == 1)
        decode_rle_packet(&byte, file, out);
    else
    {
        printf("%s() : unknown packet type\n", "read_packet");
        exit(1);
    }
}

/*
 * clio_load_TGA @0x9b9c - fills the given image in place.
 */
void clio_load_TGA(CLimage* image, const char* filename)
{
    FILE* file;
    unsigned char junk[3];
    unsigned short width, height;
    unsigned char bpp, descriptor;

    if (clIsEnabled(0x10000))
        printf("%s() : ENTRY\n", "clio_load_TGA");

    clio_packet_count = 0;
    clio_row_cursor = 0;

    clClearImage(image);

    file = fopen(filename, "rb");
    if (file == NULL)
    {
        printf("%s() : ERROR : Couldn't load file %s\n",
               "clio_load_TGA", filename);
        return;                                   /* eax = 0 in the original */
    }

    fread(junk, 1, 3, file);                      /* header id etc. - unused */
    fseek(file, 12, SEEK_SET);

    clio_get_16_bits_little_endian(file, &width);
    printf("%s() : width = %d\n", "clio_load_TGA", (int)width);
    clio_get_16_bits_little_endian(file, &height);
    printf("%s() : height = %d\n", "clio_load_TGA", (int)height);

    fread(&bpp, 1, 1, file);
    printf("%s() : bpp = ", "clio_load_TGA");
    clio_print_byte(bpp);
    putchar('\n');
    clio_element_size = (unsigned int)bpp >> 3;
    printf("%s() : bytes per pixel = %u\n", "clio_load_TGA",
           clio_element_size);

    fread(&descriptor, 1, 1, file);
    printf("%s() : descriptor = ", "clio_load_TGA");
    clio_print_byte(descriptor);
    putchar('\n');

    image->width = width;
    image->height = height;

    if (clio_element_size == 3)
        image->format = 0x1907;                   /* GL_RGB */
    else if (clio_element_size == 4)
        image->format = 0x1908;                   /* GL_RGBA */
    else
        printf("%s() : ERROR : Image has %u bytes per pixel, unsure.\n",
               "clio_load_TGA", clio_element_size);

    image->type = 0x1401;                         /* GL_UNSIGNED_BYTE */
    image->data = calloc((size_t)width * (size_t)height *
                             (size_t)clio_element_size, 1);

    while ((unsigned int)width * (unsigned int)height > clio_row_cursor)
        read_packet(file, (unsigned char*)image->data);

    fclose(file);

    if (clIsEnabled(0x10000))
        printf("%s() : EXIT\n", "clio_load_TGA");
}
