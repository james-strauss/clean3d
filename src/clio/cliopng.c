/*
 * cliopng.c - libCLIO reconstruction: PNG loader (cliopng.c, @0x9420).
 *
 * The original imports libpng-1.2 symbols (png_create_read_struct, ...)
 * without a DT_NEEDED; they are resolved at runtime from whatever the
 * client loaded.  Hard-coded version string: "1.2.8".  With modern
 * libpng (>= 1.4) png_create_read_struct rejects the string, so on this
 * machine the ONLY reachable path is:
 *     printf("%s() : ERROR : Could not create libpng read struct\n", ...)
 * and return with the image untouched (well, after fopen+sig_cmp+free,
 * and the leaked FILE*).  Reproduced faithfully.
 *
 * Manual libpng declarations avoid a build-time dependency.
 *
 * PORTABILITY EXTENSION (2026): setting CLIO_LIBPNG_VERSION=<version>
 * makes the loader pass that ABI string to png_create_read_struct.
 *
 * MODERNIZED (post-v1.0.0): the DEFAULT is now the version of the
 * libpng actually loaded at runtime (png_get_libpng_ver(NULL)), so PNG
 * textures load on modern systems without any env var.  The faithful
 * 2007 behaviour (hard-coded "1.2.8", which modern libpng rejects ->
 * the reproduced error path) is what the v1.0.0 freeze tag carries;
 * CLIO_LIBPNG_VERSION=1.2.8 reproduces it against this tree too.
 * No build-time libpng dependency is introduced (queries the same
 * library the symbols resolve from).
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <setjmp.h>
#include "clio.h"

typedef void* png_structp;
typedef void* png_infop;
typedef void* png_voidp;
typedef unsigned char* png_bytep;
typedef char* png_charpp;

extern png_structp png_create_read_struct(const char*, void*, void*, void*);
extern png_infop   png_create_info_struct(png_structp);
extern void        png_destroy_read_struct(png_structp*, png_infop*, png_infop*);
extern int         png_sig_cmp(png_bytep, unsigned long, size_t);
extern void        png_init_io(png_structp, FILE*);
extern void        png_set_sig_bytes(png_structp, int);
extern void        png_read_png(png_structp, png_infop, int, void*);
extern void        png_get_IHDR(png_structp, png_infop, unsigned*, unsigned*,
                                int*, int*, int*, int*, int*);
extern unsigned long png_get_rowbytes(png_structp, png_infop);
extern const char*   png_get_libpng_ver(png_structp);   /* NULL -> version string */
extern png_bytep*  png_get_rows(png_structp, png_infop);

void clio_load_PNG(CLimage* image, const char* filename)
{
    FILE* file;
    unsigned char* sig;
    png_structp read_struct;
    png_infop info1, info2;
    unsigned int width = 0, height = 0;
    int bit_depth = 0, color_type = 0;
    unsigned long rowbytes;
    png_bytep* rows;
    unsigned int i, total;
    unsigned char* out;

    file = fopen(filename, "rb");
    if (file == NULL)
    {
        printf("%s() : ERROR : Couldn't load file %s\n",
               "clio_load_PNG", filename);
        return;
    }

    sig = (unsigned char*)malloc(8);
    fread(sig, 8, 1, file);
    if (png_sig_cmp(sig, 0, 8) != 0)
    {
        printf("%s() : ERROR : File %s is not a PNG\n",
               "clio_load_PNG", filename);
        free(sig);
        return;                    /* the FILE* leaks, as in the original */
    }
    free(sig);

    {
        /* MODERNIZED (post-v1.0.0): default = the running libpng's own
         * version string (ABI check passes by construction); env var
         * overrides, CLIO_LIBPNG_VERSION=1.2.8 restores the 2007 ask. */
        const char* abi = getenv("CLIO_LIBPNG_VERSION");
        read_struct = png_create_read_struct(abi ? abi : png_get_libpng_ver(NULL),
                                             NULL, NULL, NULL);
    }
    if (read_struct == NULL)
    {
        printf("%s() : ERROR : Could not create libpng read struct\n",
               "clio_load_PNG");
        return;
    }

    info1 = png_create_info_struct(read_struct);
    if (info1 == NULL)
    {
        png_destroy_read_struct(&read_struct, NULL, NULL);
        printf("%s() : ERROR : A thing that I dont understand happened "
               "with libpng\n", "clio_load_PNG");
        return;
    }

    info2 = png_create_info_struct(read_struct);
    if (info2 == NULL)
    {
        png_destroy_read_struct(&read_struct, NULL, NULL);
        printf("%s() : ERROR : A thing that I dont understand happened "
               "with libpng\n", "clio_load_PNG");
        return;
    }

    {
        jmp_buf* jb = (jmp_buf*)read_struct;
        if (setjmp(*jb) != 0)
        {
            png_destroy_read_struct(&read_struct, NULL, NULL);
            fclose(file);
            printf("%s() : ERROR : Problem setting up libpng error "
                   "handling\n", "clio_load_PNG");
            return;
        }
    }
    if (0)
    {
        png_destroy_read_struct(&read_struct, NULL, NULL);
        fclose(file);
        printf("%s() : ERROR : Problem setting up libpng error "
               "handling\n", "clio_load_PNG");
        return;
    }

    png_init_io(read_struct, file);
    png_set_sig_bytes(read_struct, 8);
    png_read_png(read_struct, info1, 0, NULL);
    png_get_IHDR(read_struct, info1, &width, &height, &bit_depth,
                 &color_type, NULL, NULL, NULL);
    rowbytes = png_get_rowbytes(read_struct, info1);
    rows = png_get_rows(read_struct, info1);

    clClearImage(image);
    image->width = width;
    image->height = height;

    switch (color_type)
    {
        case 0: image->format = 0x1903; break;  /* GL_LUMINANCE  */
        case 2: image->format = 0x1907; break;  /* GL_RGB        */
        case 3: image->format = 0x1907; break;  /* GL_RGB        */
        case 4: image->format = 0x1906; break;  /* GL_LUMINANCE_ALPHA */
        case 6: image->format = 0x1908; break;  /* GL_RGBA       */
        default:
            printf("%s() : ERROR : Unhandled PNG color type %d\n",
                   "clio_load_PNG", color_type);
            image->format = 0x1907;
            break;
    }

    image->type = 0x1401;                       /* GL_UNSIGNED_BYTE */
    total = width * height * (rowbytes / (height ? height : height))
            /* the original computes rowbytes * height */;
    total = (unsigned int)rowbytes * height;
    out = (unsigned char*)calloc(total, 1);
    image->data = out;

    for (i = 0; i < height; i++)
    {
        unsigned int j;
        for (j = 0; j < rowbytes; j++)
            out[i * rowbytes + j] = rows[i][j];
    }

    fclose(file);
}
