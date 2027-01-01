/*
 * probe_clioload.c - libCLIO image-loading equivalence probe.
 * Usage: probe <file>   (one asset per process: some 2007 loaders
 * heap-corrupt and abort identically on both sides.)
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include <cl.h>
#include <clu.h>
#include <clio.h>

static unsigned long fingerprint(const void* p, unsigned long n)
{
    const unsigned char* d = (const unsigned char*)p;
    unsigned long s = 0, k;
    for (k = 0; k < n; k++) s = s * 33 + d[k];
    return s;
}

int main(int argc, char** argv)
{
    CLimage* img;
    CLtexture* tex;

    if (argc < 2) { fprintf(stderr, "usage: probe <file>\n"); return 2; }

    img = clioLoadImage(argv[1]);
    /* NB: the loader allocates width*height*(bpp/8) bytes and we do not
     * know bpp here, so fingerprint only width*height bytes: always
     * inside the buffer. */
    printf("== %s: w=%u h=%u fmt=0x%x type=0x%x data=%08lx\n",
           argv[1], img->width, img->height, img->format, img->type,
           img->data ? fingerprint(img->data,
               (unsigned long)img->width * img->height) : 0UL);
    fflush(stdout);

    tex = clioLoadTexture(argv[1]);
    if (tex)
        printf("   tex: min=0x%x mag=0x%x f1c=0x%x f20=0x%x obj=%u "
               "img: w=%u h=%u fmt=0x%x type=0x%x data=%08lx\n",
               tex->min_filter, tex->mag_filter, tex->wrap_s,
               tex->wrap_t, tex->texture_object,
               tex->image.width, tex->image.height, tex->image.format,
               tex->image.type,
               tex->image.data ? fingerprint(tex->image.data,
                   (unsigned long)tex->image.width * tex->image.height)
                               : 0UL);
    return 0;
}
