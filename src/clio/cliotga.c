/*
 * cliotga.c - libCLIO reconstruction: TGA loader and its packet layer.
 *
 * MODERNIZED (post-v1.0.0): QUIRK IO-17 FIXED here (heap overflow
 * on uncompressed TGAs). The faithful byte-for-byte behaviour - including
 * the overflow, IO-18's stack-residue pixels, and the always-packet
 * framing - is preserved at tag v1.0.0. Diff-register: README.
 * Spec note (session 23): Truevision types 1/2/3 = UNcompressed
 * (colormapped/truecolor/greyscale); 9/10/11 = their RLE forms. The
 * shipped client assets are type 10 (RLE truecolor). The v1.0.0-era
 * register text calling those "type 2 (RLE)" was inverted; the
 * overflow-on-uncompressed finding itself was correct.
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

/*
 * MODERNIZED: the packet cursor/count/element were process-global in
 * the original (reset only at entry - non-reentrant, with cross-file
 * state leakage). They are now per-load state passed explicitly
 * (QUIRK: IO-17 fix item 3).
 */
typedef struct
{
    unsigned int packet_count;
    unsigned int row_cursor;
    unsigned int element_size;
    unsigned int total_pixels;
    int          error;            /* clamp/short-read flagged */
} TGALoad;

/* store one decoded pixel with the BGR(A)->RGB(A) the original used;
 * element_size bytes only (QUIRK: IO-17 fix item 2c - the original
 * wrote fixed +0/+1/+2 slots and left alpha/extra bytes as residue) */
static void store_pixel(unsigned char* dst, const unsigned char* pixel,
                        unsigned int element)
{
    unsigned int i;
    for (i = 0; i < element; i++)
        dst[i] = pixel[i];
    if (element >= 3)
    {
        unsigned char t = dst[0];
        dst[0] = dst[2];
        dst[2] = t;
    }
}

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
int get_packet_type(const unsigned char* byte)
{
    /* movsbl + shr $0x1f: sign-extend the byte, then LOGICAL shift */
    return (int)((((unsigned int)(int)(signed char)*byte)) >> 31);
}

static void decode_rle_packet(unsigned char* count_byte, FILE* file,
                              unsigned char* out, TGALoad* st)
{
    /* MODERNIZED: pixel scratch zeroed (the original's uninitialised
     * 4-byte stack slot - QUIRK: IO-18 - leaked a stale FILE* into
     * pixel bytes below 3bpp; faithful version at v1.0.0) */
    unsigned char pixel[4] = { 0, 0, 0, 0 };
    unsigned int n = (unsigned int)(unsigned char)(*count_byte) - 0x7fU;
    unsigned int room = st->total_pixels - st->row_cursor;
    unsigned int i, w;

    fread(pixel, 1, st->element_size, file);

    /* QUIRK: IO-17 fix item 2a - never write past the pixel budget;
     * over-asking packets are clamped and flagged */
    w = (n > room) ? room : n;
    if (n > room) st->error = 1;

    for (i = 0; i < w; i++)
        store_pixel(out + (size_t)(st->row_cursor + i) * st->element_size,
                    pixel, st->element_size);

    st->row_cursor += n;   /* original advanced by the FULL n; the loop
                            * bound below uses room so overflow stops */
}

/*
 * RAW packet: `count` literal pixels follow in the file, stored with the
 * BGR triple reversed (-> RGB).
 */
static void decode_raw_packet(unsigned char* count_byte, FILE* file,
                              unsigned char* out, TGALoad* st)
{
    unsigned char pixel[4] = { 0, 0, 0, 0 };
    unsigned int n = (unsigned int)(*count_byte) + 1U;
    unsigned int room = st->total_pixels - st->row_cursor;
    unsigned int i, w;

    w = (n > room) ? room : n;
    if (n > room) st->error = 1;

    for (i = 0; i < n; i++)
    {
        fread(pixel, 1, st->element_size, file);
        if (i < w)
            store_pixel(out + (size_t)(st->row_cursor + i) * st->element_size,
                        pixel, st->element_size);
    }

    st->row_cursor += n;
}

/* returns 0 = ok, 1 = unknown packet type (QUIRK: IO-19-adjacent; the
 * original exit(1) is gone - reported, load aborted) */
static int read_packet(FILE* file, unsigned char* out, TGALoad* st)
{
    unsigned char byte;
    int type;

    if (fread(&byte, 1, 1, file) != 1)
        return 0;                       /* EOF terminates the loop */
    st->packet_count++;

    type = get_packet_type(&byte);

    if (type == 0)
        decode_raw_packet(&byte, file, out, st);
    else if (type == 1)
        decode_rle_packet(&byte, file, out, st);
    else
    {
        printf("%s() : unknown packet type\n", "read_packet");
        return 1;
    }
    return 0;
}

/*
 * clio_load_TGA @0x9b9c - fills the given image in place.
 *
 * MODERNIZED (QUIRK: IO-17 fixed): the pixel payload is decoded per the
 * Truevision spec's image_type byte instead of "always packets":
 *   type 0..3  (none / colormapped / truecolor / greyscale, UNcompressed)
 *              -> read exactly width*height*element raw bytes
 *   type 8..11 (the RLE forms, bit 3 set)
 *              -> packet loop, every packet clamped to the pixel budget
 *   other      -> report "unsure" then treat as uncompressed (never
 *                 packet-loop: garbage framing was the overflow vector)
 * On any decode error the pre-made defaulted image is restored
 * (IO-20's always-return-an-image contract is deliberately kept).
 */
void clio_load_TGA(CLimage* image, const char* filename)
{
    FILE* file;
    unsigned char junk[2];
    unsigned char image_type;
    unsigned short width, height;
    unsigned char bpp, descriptor;
    TGALoad st;
    size_t total_bytes;

    if (clIsEnabled(0x10000))
        printf("%s() : ENTRY\n", "clio_load_TGA");

    memset(&st, 0, sizeof st);

    clClearImage(image);

    file = fopen(filename, "rb");
    if (file == NULL)
    {
        printf("%s() : ERROR : Couldn\'t load file %s\n",
               "clio_load_TGA", filename);
        return;                                   /* eax = 0 in the original */
    }

    fread(junk, 1, 2, file);                      /* id length, cmap id     */
    fread(&image_type, 1, 1, file);               /* byte 2: the whole fix  */
    fseek(file, 12, SEEK_SET);

    clio_get_16_bits_little_endian(file, &width);
    printf("%s() : width = %d\n", "clio_load_TGA", (int)width);
    clio_get_16_bits_little_endian(file, &height);
    printf("%s() : height = %d\n", "clio_load_TGA", (int)height);

    fread(&bpp, 1, 1, file);
    printf("%s() : bpp = ", "clio_load_TGA");
    clio_print_byte(bpp);
    putchar('\n');
    st.element_size = (unsigned int)bpp >> 3;
    printf("%s() : bytes per pixel = %u\n", "clio_load_TGA",
           st.element_size);

    fread(&descriptor, 1, 1, file);
    printf("%s() : descriptor = ", "clio_load_TGA");
    clio_print_byte(descriptor);
    putchar('\n');

    image->width = width;
    image->height = height;

    if (st.element_size == 3)
        image->format = 0x1907;                   /* GL_RGB  */
    else if (st.element_size == 4)
        image->format = 0x1908;                   /* GL_RGBA */
    else
        printf("%s() : ERROR : Image has %u bytes per pixel, unsure.\n",
               "clio_load_TGA", st.element_size);

    image->type = 0x1401;                         /* GL_UNSIGNED_BYTE */

    st.total_pixels = (unsigned int)width * (unsigned int)height;
    total_bytes = (size_t)st.total_pixels * (size_t)st.element_size;
    image->data = calloc(total_bytes, 1);

    if (image_type == 10 || image_type == 11 ||
        image_type == 8  || image_type == 9)
    {
        /* RLE forms: clamped packet loop */
        while (st.total_pixels > st.row_cursor && !st.error)
        {
            if (read_packet(file, (unsigned char*)image->data, &st) != 0)
            {
                st.error = 1;
                break;
            }
        }
    }
    else
    {
        /* UNcompressed (and anything unknown): raw payload, no framing.
         * This is the IO-17 overflow made impossible BY CONSTRUCTION -
         * the read is exactly the allocation size. */
        if (image_type != 0 && image_type != 1 &&
            image_type != 2 && image_type != 3)
            printf("%s() : ERROR : Image type %u unsure, reading raw.\n",
                   "clio_load_TGA", (unsigned)image_type);

        if (total_bytes > 0 &&
            fread(image->data, 1, total_bytes, file) != total_bytes)
            st.error = 1;
        else
        {
            /* apply the same BGR(A)->RGB(A) the packet path applies */
            size_t p;
            unsigned char* d = (unsigned char*)image->data;
            for (p = 0; p < (size_t)st.total_pixels; p++)
            {
                unsigned char* px = d + p * (size_t)st.element_size;
                if (st.element_size >= 3)
                {
                    unsigned char t = px[0];
                    px[0] = px[2];
                    px[2] = t;
                }
            }
        }
    }

    fclose(file);

    if (st.error)
    {
        printf("%s() : ERROR : truncated or malformed TGA %s\n",
               "clio_load_TGA", filename);
        free(image->data);
        clClearImage(image);                      /* defaulted image back */
    }

    if (clIsEnabled(0x10000))
        printf("%s() : EXIT\n", "clio_load_TGA");
}
