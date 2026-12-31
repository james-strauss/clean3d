/*
 * clglstate.c - GL light/material/texture upload + display-list caching
 *               (reconstructed, faithful)
 *
 * Transcribed from the original disassembly.  Display-list caching
 * pattern (light/material): when the corresponding feature bit is
 * enabled the GL commands are compiled into a per-object display list
 * (created lazily via glGenLists); when disabled the list is deleted
 * (unconditionally - even when the handle is 0, matching the original)
 * and the handle cleared.
 *
 * Faithful quirks:
 *  - clPixelStorei(GL_UNPACK_ROW_LENGTH, 1) before every texture upload
 *    (the original sets ROW_LENGTH - not SKIP/ALIGNMENT - to 1);
 *  - internal texture format is hard-coded GL_RGBA regardless of
 *    image.format (image.format is only passed as the *format* arg);
 *  - mipmap vs plain upload decided by (min_filter - GL_NEAREST) <= 1
 *    in unsigned arithmetic;
 *  - clLoadTexture with no texture object binds texture 0, uploads and
 *    leaves the object handle at 0;
 *  - clPrintEnum prints the byte at the given address FOUR times (the
 *    original never indexes past byte 0).
 */
#include <stdio.h>
#include <GL/gl.h>
#include <cl.h>

extern GLenum gluBuild2DMipmaps(GLenum target, GLint internal_format,
                                GLsizei width, GLsizei height,
                                GLenum format, GLenum type,
                                const void* data);

/* ------------------------------------------------------------------ */

static void clRawLoadLight(const CLlight* light)
{
    glLightfv(light->id, GL_AMBIENT, &light->ambient.r);
    glLightfv(light->id, GL_DIFFUSE, &light->diffuse.r);
    glLightfv(light->id, GL_SPECULAR, &light->specular.r);
    glLightfv(light->id, GL_POSITION, light->position);
    glLightfv(light->id, GL_SPOT_DIRECTION, &light->spot_direction.i);
    glLightfv(light->id, GL_SPOT_EXPONENT, &light->spot_exponent);
    glLightfv(light->id, GL_SPOT_CUTOFF, &light->spot_cutoff);
    glLightfv(light->id, GL_CONSTANT_ATTENUATION, &light->constant_attenuation);
    glLightfv(light->id, GL_LINEAR_ATTENUATION, &light->linear_attenuation);
    glLightfv(light->id, GL_QUADRATIC_ATTENUATION, &light->quadratic_attenuation);
}

void clLoadLight(CLlight* light)
{
    if (light->display_list != 0)
    {
        glCallList(light->display_list);
    }
    else
    {
        clRawLoadLight(light);
    }
}

void clUpdateLight(CLlight* light)
{
    if (clIsEnabled(CL_LIGHT_UPDATE))
    {
        if (light->display_list == 0)
        {
            light->display_list = glGenLists(1);
        }
        glNewList(light->display_list, GL_COMPILE);
        clRawLoadLight(light);
        glEndList();
    }
    else
    {
        glDeleteLists(light->display_list, 1);
        light->display_list = 0;
    }
}

/* ------------------------------------------------------------------ */

static void clRawLoadMaterial(const CLmaterial* material)
{
    glMaterialfv(material->face, GL_AMBIENT, &material->ambient.r);
    glMaterialfv(material->face, GL_DIFFUSE, &material->diffuse.r);
    glMaterialfv(material->face, GL_SPECULAR, &material->specular.r);
    glMaterialfv(material->face, GL_EMISSION, &material->emission.r);
    glMaterialf (material->face, GL_SHININESS, material->shininess);
}

void clLoadMaterial(CLmaterial* material)
{
    if (material->display_list != 0)
    {
        glCallList(material->display_list);
    }
    else
    {
        clRawLoadMaterial(material);
    }
}

void clUpdateMaterial(CLmaterial* material)
{
    if (clIsEnabled(CL_MATERIAL))
    {
        if (material->display_list == 0)
        {
            material->display_list = glGenLists(1);
        }
        glNewList(material->display_list, GL_COMPILE);
        clRawLoadMaterial(material);
        glEndList();
    }
    else
    {
        glDeleteLists(material->display_list, 1);
        material->display_list = 0;
    }
}

/* ------------------------------------------------------------------ */

/* shared upload body (the original duplicates it in both functions) */
static void clRawLoadTexture(CLtexture* texture)
{
    glPushClientAttrib(GL_CLIENT_PIXEL_STORE_BIT);
    glPixelStorei((GLenum)0xcf5, 1);   /* faithful: original uses 0xcf5 (NOT GL_UNPACK_ROW_LENGTH 0xcf2) */

    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, texture->min_filter);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, texture->mag_filter);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, texture->wrap_s);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, texture->wrap_t);

    if ((unsigned int)(texture->min_filter - GL_NEAREST) <= 1u)
    {
        glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA,
                     texture->image.width, texture->image.height, 0,
                     texture->image.format, texture->image.type,
                     texture->image.data);
    }
    else
    {
        gluBuild2DMipmaps(GL_TEXTURE_2D, GL_RGBA,
                          texture->image.width, texture->image.height,
                          texture->image.format, texture->image.type,
                          texture->image.data);
    }

    glPopClientAttrib();
}

void clLoadTexture(CLtexture* texture)
{
    if (texture->texture_object != 0)
    {
        glBindTexture(GL_TEXTURE_2D, texture->texture_object);
        return;
    }

    glBindTexture(GL_TEXTURE_2D, 0);
    clRawLoadTexture(texture);
}

void clUpdateTexture(CLtexture* texture)
{
    if (clIsEnabled(CL_TEXTURE))
    {
        if (texture->texture_object == 0)
        {
            glGenTextures(1, &texture->texture_object);
        }
        glBindTexture(GL_TEXTURE_2D, texture->texture_object);
        clRawLoadTexture(texture);
    }
    else
    {
        glDeleteTextures(1, &texture->texture_object);
        texture->texture_object = 0;
    }
}

/* ------------------------------------------------------------------ */

void clDrawImage(const CLimage* image)
{
    glDrawPixels(image->width, image->height,
                 image->format, image->type, image->data);
}

/* ------------------------------------------------------------------ */

/*
 * The original prints the byte at the address four times, labelled
 * 0..3, as 8 binary digits (LSB first) per label, tab separated.
 */
int clPrintEnum(const void* value)
{
    unsigned char byte = *(const unsigned char*)value;
    unsigned int i, j;

    for (i = 0; i < 4; i++)
    {
        printf("%u:", i);
        for (j = 0; j < 8; j++)
        {
            putchar(((byte >> j) & 1) ? '1' : '0');
        }
        putchar('\t');
    }
    putchar('\n');

    return 1;
}
