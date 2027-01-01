#include <stdio.h>
#include <stddef.h>
typedef unsigned int GLenum;
typedef int GLsizei;
typedef int GLint;
static unsigned long fnv(const void* p, size_t n){const unsigned char*b=p;unsigned long h=2166136261UL;size_t i;for(i=0;i<n;i++){h^=b[i];h*=16777619UL;}return h;}
static unsigned int fmt_size(GLenum f){switch(f){case 0x1903:case 0x1904:case 0x1905:case 0x1906:case 0x1909:return 1;case 0x190a:return 2;case 0x1907:return 3;case 0x1908:return 4;default:return 1;}}
static unsigned int type_size(GLenum t){switch(t){case 0x1400:case 0x1401:return 1;case 0x1402:case 0x1403:return 2;case 0x1404:case 0x1405:case 0x1406:return 4;default:return 1;}}
GLenum gluBuild2DMipmaps(GLenum target, GLint internalformat, GLsizei width, GLsizei height, GLenum format, GLenum type, const void* data)
{ printf("GL gluBuild2DMipmaps t=%x if=%x w=%d h=%d f=%x ty=%x", target, internalformat, width, height, format, type);
  if (data == NULL) printf(" p=NULL"); else printf(" p=h%08lx", fnv(data,(size_t)width*height*fmt_size(format)*type_size(type)));
  printf("\n"); return 0; }

/* --- addition for libCLU coverage ---------------------------------- */
void gluScaleImage(GLenum format, GLsizei width, GLsizei height, GLenum type,
                   const void* data, GLsizei width2, GLsizei height2,
                   GLenum type2, void* data2)
{
    (void)data;
    printf("GLU gluScaleImage f=%x %dx%d t=%x -> %dx%d t=%x\n",
           format, width, height, type, width2, height2, type2);
    if (data2 != NULL)
    {
        /* fill destination deterministically from the destination size */
        unsigned char* d = (unsigned char*)data2;
        size_t n = (size_t)(width2 > 0 ? width2 : 0)
                 * (size_t)(height2 > 0 ? height2 : 0) * 4;
        size_t i; unsigned long h = 2166136261UL;
        if (n > (8u << 20)) n = 8u << 20;
        for (i = 0; i < n; i++) { h ^= (unsigned long)(i * 131u + (unsigned)format); h *= 16777619UL; d[i] = (unsigned char)(h >> ((i & 3) * 8)); }
    }
}
