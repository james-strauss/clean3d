/*
 * climage.c - image metric helpers (reconstructed, PARTIAL)
 *
 * The original supported a table of format/type combinations (with
 * "unknown image format/type" error paths).  Only the combinations seen
 * in practice are handled here; extend from disassembly of the
 * original's switch statements as needed.
 */
#include <stdio.h>
#include <GL/gl.h>
#include <cl.h>

static unsigned int pixel_size_of(GLenum format)
{
    switch (format)
    {
        case GL_COLOR_INDEX:  case GL_RED:    case GL_GREEN:
        case GL_BLUE:         case GL_ALPHA:  case GL_LUMINANCE:
        case GL_INTENSITY:
            return 1;
        case GL_LUMINANCE_ALPHA:
            return 2;
        case GL_RGB:
            return 3;
        case GL_RGBA:
            return 4;
        default:
            fprintf(stderr, "unknown image format\n");
            return 0;
    }
}

static unsigned int element_size_of(GLenum type)
{
    switch (type)
    {
        case GL_BYTE:  case GL_UNSIGNED_BYTE:
            return 1;
        case GL_SHORT: case GL_UNSIGNED_SHORT:
            return 2;
        case GL_INT:   case GL_UNSIGNED_INT:  case GL_FLOAT:
            return 4;
        default:
            fprintf(stderr, "unknown image type\n");
            return 0;
    }
}

unsigned int clImageNumPixels(const CLimage* image)
{
    return image->width * image->height;
}

unsigned int clImagePixelSize(const CLimage* image)
{
    return pixel_size_of(image->format);
}

unsigned int clImageNumElements(const CLimage* image)
{
    return clImageNumPixels(image) * clImagePixelSize(image);
}

unsigned int clImageElementSize(const CLimage* image)
{
    return element_size_of(image->type);
}

unsigned int clImageDataSize(const CLimage* image)
{
    return clImageNumElements(image) * clImageElementSize(image);
}
