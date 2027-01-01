/*
 * climage.c - image metric helpers (reconstructed, faithful)
 *
 * Tables and error paths transcribed from the original binary's switch
 * statements.  The original reports unknown formats/types with
 *   fprintf(stderr, "%s:%u:%s() : ERROR : ", file, line, func);
 *   fwrite(message, 1, len, stderr);
 * and returns -1 (as unsigned).  Two quirks are reproduced verbatim:
 *  - clImagePixelSize: GL enum 0x1901 falls into the error path, and
 *    0x1a00 returns -1 WITHOUT the error message;
 *  - clImageElementSize: 0x1403 maps to 1 (the original's table; the
 *    modern GL_UNSIGNED_SHORT would be 2).
 */
#include <stdio.h>
#include <GL/gl.h>
#include <cl.h>

unsigned int clImageNumPixels(const CLimage* image)
{
    return image->width * image->height;
}

unsigned int clImagePixelSize(const CLimage* image)
{
    switch (image->format)
    {
        case 0x1900: case 0x1902: case 0x1903: case 0x1904:
        case 0x1905: case 0x1906: case 0x1909:
            return 1;
        case 0x1907:
            return 3;
        case 0x1908:
            return 4;
        case 0x190a:
            return 2;
        case 0x1a00:
            /* silent -1 in the original */
            return (unsigned int)-1;
        default:
            break;
    }
    fprintf(stderr, "%s:%u:%s() : ERROR : ", "climage.c", 68,
            "clImagePixelSize");
    fwrite("unknown image format\n", 1, 0x15, stderr);
    return (unsigned int)-1;
}

unsigned int clImageNumElements(const CLimage* image)
{
    return clImageNumPixels(image) * clImagePixelSize(image);
}

unsigned int clImageElementSize(const CLimage* image)
{
    switch (image->type)
    {
        case 0x1400: case 0x1401: case 0x1403:
            return 1;
        case 0x1402:
            return 2;
        case 0x1404: case 0x1405: case 0x1406:
            return 4;
        case 0x1a00:
            return 1;
        default:
            break;
    }
    fprintf(stderr, "%s:%u:%s() : ERROR : ", "climage.c", 138,
            "clImageElementSize");
    fwrite("unknown image type\n", 1, 0x13, stderr);
    return (unsigned int)-1;
}

unsigned int clImageDataSize(const CLimage* image)
{
    return clImageNumElements(image) * clImageElementSize(image);
}
