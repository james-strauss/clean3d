/*
 * clioload.c - libCLIO reconstruction: high-level image/texture loading.
 *   clioLoadImage  @0x2744   clioLoadTexture @0x2928
 */

#include <stdio.h>
#include <string.h>
#include <clu.h>
#include "clio.h"

/*
 * clioLoadImage: create a defaulted image, dispatch on the file
 * extension (lower and upper case), have the format loader fill it in
 * place, and return it - ALWAYS the defaulted image, even when the
 * format is unknown or the loader failed.
 */
CLimage* clioLoadImage(const char* filename)
{
    CLimage* image;
    const char* dot;
    unsigned char handled = 0;

    image = clDefaultImage(clNewImage());

    dot = strrchr(filename, '.');

    if (dot[1] == 'p' && dot[2] == 'n' && dot[3] == 'g' && dot[4] == '\0')
    {
        handled = 1;
        clio_load_PNG(image, filename);
    }
    else if (dot[1] == 'P' && dot[2] == 'N' && dot[3] == 'G' && dot[4] == '\0')
    {
        handled = 1;
        clio_load_PNG(image, filename);
    }
    else if (dot[1] == 'j' && dot[2] == 'p' && dot[3] == 'g' && dot[4] == '\0')
    {
        handled = 1;
        clio_load_JPEG(image, filename);
    }
    else if (dot[1] == 'J' && dot[2] == 'P' && dot[3] == 'G' && dot[4] == '\0')
    {
        handled = 1;
        clio_load_JPEG(image, filename);
    }
    else if (dot[1] == 't' && dot[2] == 'g' && dot[3] == 'a' && dot[4] == '\0')
    {
        handled = 1;
        clio_load_TGA(image, filename);
    }
    else if (dot[1] == 'T' && dot[2] == 'G' && dot[3] == 'A' && dot[4] == '\0')
    {
        handled = 1;
        clio_load_TGA(image, filename);
    }

    if (!handled)
        printf("%s() : ERROR : image format unknown.\n", "clioLoadImage");

    return image;
}

/*
 * clioLoadTexture @0x2928: load the image, wrap it in an initialised
 * texture, override four GL enum slots, then bake and release the image.
 *   +0x14 = 0x2703  (sic - GL_TEXTURE_ENV stored in min_filter!)
 *   +0x18 = 0x2601  GL_LINEAR
 *   +0x1c = 0x2901  GL_MODULATE
 *   +0x20 = 0x2901  GL_MODULATE
 */
CLtexture* clioLoadTexture(const char* filename)
{
    CLimage* image;
    CLtexture* texture;

    image = clioLoadImage(filename);
    if (image == NULL) return NULL;

    texture = clInitTexture(clNewTexture());

    texture->min_filter = 0x2703;
    texture->mag_filter = 0x2601;
    texture->wrap_s     = 0x2901;
    texture->wrap_t     = 0x2901;

    cluSetTextureImage(texture, image);
    clDeleteImage(image);

    return texture;
}
