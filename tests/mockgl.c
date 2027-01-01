/*
 * mockgl.c - recording mock of libGL/libGLU for oracle equivalence
 * testing of the GL-bound parts of libCL.
 *
 * Every GL call is logged to stdout with deterministic value formats;
 * buffer contents are logged as FNV-1a hashes so that the traces of two
 * runs (original libCL vs reconstructed libCL) are directly diffable.
 */
#include <stdio.h>
#include <stddef.h>

typedef unsigned int  GLenum;
typedef unsigned char GLboolean;
typedef unsigned int  GLuint;
typedef int           GLsizei;
typedef int           GLint;
typedef float         GLfloat;
typedef double        GLdouble;
typedef void          GLvoid;
typedef unsigned int  GLbitmask;
typedef unsigned char GLubyte;

static GLuint list_counter  = 0x3000;
static GLuint tex_counter   = 0x5000;

static unsigned long fnv(const void* p, size_t n)
{
    const unsigned char* b = (const unsigned char*)p;
    unsigned long h = 2166136261UL;
    size_t i;
    for (i = 0; i < n; i++) { h ^= b[i]; h *= 16777619UL; }
    return h;
}

static void ph(const char* tag, const void* p, size_t n)
{
    if (p == NULL) printf(" %s=NULL", tag);
    else printf(" %s=h%08lx", tag, fnv(p, n));
}

static unsigned int fmt_size(GLenum f)
{
    switch (f)
    {
        case 0x1903: case 0x1904: case 0x1905: case 0x1906:
        case 0x1909:
            return 1;
        case 0x190a:
            return 2;
        case 0x1907:
            return 3;
        case 0x1908:
            return 4;
        default:
            return 1;
    }
}

static unsigned int type_size(GLenum t)
{
    switch (t)
    {
        case 0x1400: case 0x1401:
            return 1;
        case 0x1402: case 0x1403:
            return 2;
        case 0x1404: case 0x1405: case 0x1406:
            return 4;
        default:
            return 1;
    }
}

void glBindTexture(GLenum target, GLuint obj)
{ printf("GL glBindTexture t=%x o=%u\n", target, obj); }

void glCallList(GLuint list)
{ printf("GL glCallList l=%u\n", list); }

void glColor4fv(const GLfloat* v)
{ printf("GL glColor4fv %.6f %.6f %.6f %.6f\n", v[0], v[1], v[2], v[3]); }

void glColorPointer(GLint size, GLenum type, GLsizei stride, const GLvoid* ptr)
{ printf("GL glColorPointer s=%d t=%x st=%d", size, type, stride);
  ph("p", ptr, (size_t)(stride ? stride : size * (int)type_size(type)));
  printf("\n"); }

void glDeleteLists(GLuint list, GLsizei range)
{ printf("GL glDeleteLists l=%u r=%d\n", list, range); }

void glDeleteTextures(GLsizei n, const GLuint* objs)
{ GLuint i; printf("GL glDeleteTextures n=%d", n);
  for (i = 0; i < (GLuint)n; i++) printf(" o=%u", objs[i]); printf("\n"); }

void glDisableClientState(GLenum c) { printf("GL glDisableClientState c=%x\n", c); }
void glEnableClientState(GLenum c)  { printf("GL glEnableClientState c=%x\n", c); }

void glDrawElements(GLenum mode, GLsizei count, GLenum type, const GLvoid* idx)
{ printf("GL glDrawElements m=%u c=%d t=%x", mode, count, type);
  ph("p", idx, (size_t)count * type_size(type)); printf("\n"); }

void glDrawPixels(GLsizei w, GLsizei h, GLenum format, GLenum type, const GLvoid* buf)
{ printf("GL glDrawPixels w=%d h=%d f=%x t=%x", w, h, format, type);
  ph("p", buf, (size_t)w * h * fmt_size(format) * type_size(type)); printf("\n"); }

void glEdgeFlagPointer(GLsizei stride, const GLvoid* ptr)
{ printf("GL glEdgeFlagPointer st=%d", stride); ph("p", ptr, 1); printf("\n"); }

void glEndList(void) { printf("GL glEndList\n"); }

GLuint glGenLists(GLsizei range)
{ printf("GL glGenLists r=%d -> %u\n", range, list_counter); return list_counter++; }

void glGenTextures(GLsizei n, GLuint* objs)
{ GLuint i; printf("GL glGenTextures n=%d", n);
  for (i = 0; i < (GLuint)n; i++) { objs[i] = tex_counter; printf(" -> %u", tex_counter); tex_counter++; }
  printf("\n"); }

static unsigned int lightfv_count(GLenum p)
{
    if (p >= 0x1200 && p <= 0x1203) return 4;   /* amb dif spec pos */
    if (p == 0x1204) return 3;                  /* spot direction   */
    return 1;
}

void glLightfv(GLenum light, GLenum pname, const GLfloat* params)
{ unsigned int i, n = lightfv_count(pname);
  printf("GL glLightfv l=%x p=%x", light, pname);
  for (i = 0; i < n; i++) printf(" %.6f", params[i]); printf("\n"); }

void glMaterialf(GLenum face, GLenum pname, GLfloat param)
{ printf("GL glMaterialf f=%x p=%x %.6f\n", face, pname, param); }

void glMaterialfv(GLenum face, GLenum pname, const GLfloat* params)
{ unsigned int i, n = (pname == 0x1200 || pname == 0x1201 ||
                       pname == 0x1202 || pname == 0x1600) ? 4u : 1u;
  printf("GL glMaterialfv f=%x p=%x", face, pname);
  for (i = 0; i < n; i++) printf(" %.6f", params[i]); printf("\n"); }

void glNewList(GLuint list, GLenum mode)
{ printf("GL glNewList l=%u m=%x\n", list, mode); }

void glNormalPointer(GLenum type, GLsizei stride, const GLvoid* ptr)
{ printf("GL glNormalPointer t=%x st=%d", type, stride);
  ph("p", ptr, (size_t)(stride ? stride : 12)); printf("\n"); }

void glPixelStorei(GLenum pname, GLint param)
{ printf("GL glPixelStorei p=%x v=%d\n", pname, param); }

void glPopAttrib(void)  { printf("GL glPopAttrib\n"); }
void glPopClientAttrib(void) { printf("GL glPopClientAttrib\n"); }
void glPushAttrib(GLbitmask mask) { printf("GL glPushAttrib m=%x\n", mask); }
void glPushClientAttrib(GLbitmask mask) { printf("GL glPushClientAttrib m=%x\n", mask); }

void glTexCoordPointer(GLint size, GLenum type, GLsizei stride, const GLvoid* ptr)
{ printf("GL glTexCoordPointer s=%d t=%x st=%d", size, type, stride);
  ph("p", ptr, (size_t)(stride ? stride : size * 4)); printf("\n"); }

void glTexEnvf(GLenum target, GLenum pname, GLfloat param)
{ printf("GL glTexEnvf t=%x p=%x %.6f\n", target, pname, param); }

void glTexParameteri(GLenum target, GLenum pname, GLint param)
{ printf("GL glTexParameteri t=%x p=%x v=%d\n", target, pname, param); }

void glTexImage2D(GLenum target, GLint level, GLint internalformat,
                  GLsizei width, GLsizei height, GLint border,
                  GLenum format, GLenum type, const GLvoid* pixels)
{ printf("GL glTexImage2D t=%x l=%d if=%x w=%d h=%d b=%d f=%x ty=%x",
         target, level, internalformat, width, height, border, format, type);
  ph("p", pixels, (size_t)width * height * fmt_size(format) * type_size(type));
  printf("\n"); }

void glVertexPointer(GLint size, GLenum type, GLsizei stride, const GLvoid* ptr)
{ printf("GL glVertexPointer s=%d t=%x st=%d", size, type, stride);
  ph("p", ptr, (size_t)(stride ? stride : size * (int)type_size(type)));
  printf("\n"); }


/* --- additions for libCLU coverage --------------------------------- */

void glGetFloatv(GLenum pname, GLfloat* params)
{
    int i, n = 16;
    printf("GL glGetFloatv p=%x", pname);
    if (params == NULL) { printf(" v=NULL\n"); return; }
    for (i = 0; i < 4; i++)
        params[i] = (GLfloat)(pname % 97u + 4 * i + 1);
    (void)n;
    printf(" v=[%.6g %.6g %.6g %.6g]\n",
           params[0], params[1], params[2], params[3]);
}

void glGetIntegerv(GLenum pname, GLint* params)
{
    printf("GL glGetIntegerv p=%x", pname);
    if (params == NULL) { printf(" v=NULL\n"); return; }
    *params = (pname == 0xd33u) ? 512 : 37;
    printf(" v=%d\n", *params);
}

void glReadPixels(GLint x, GLint y, GLsizei width, GLsizei height,
                  GLenum format, GLenum type, GLvoid* pixels)
{
    unsigned char* d = (unsigned char*)pixels;
    size_t n, i;
    unsigned long seed;
    printf("GL glReadPixels x=%d y=%d w=%d h=%d f=%x t=%x",
           x, y, width, height, format, type);
    n = (size_t)(width > 0 ? width : 0) * (size_t)(height > 0 ? height : 0)
        * fmt_size(format) * type_size(type);
    if (n > (16u << 20)) n = 16u << 20;   /* clamp to bound mock cost */
    seed = fnv(&x, 4); seed = seed * 31 + (unsigned long)y;
    seed = seed * 31 + (unsigned long)width; seed = seed * 31 + (unsigned long)height;
    for (i = 0; i < n; i++) d[i] = (unsigned char)((seed >> ((i & 3) * 8)) ^ (i * 7u));
    printf(" p=h%08lx\n", fnv(d, n));
}
