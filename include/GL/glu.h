/*
 * glu.h - minimal GLU declarations (reconstructed project stand-in;
 * see GL/glut.h in this directory for the rationale).
 */
#ifndef __GLU_H_
#define __GLU_H_

#include <GL/gl.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct GLUquadric GLUquadric;

#define GLU_LINE  0x5001
#define GLU_FILL  0x5002
#define GLU_POINT 0x5000
#define GLU_SILHOUETTE 0x5003

#define GLU_SMOOTH 0x1900
#define GLU_FLAT   0x1901
#define GLU_NONE   0x0000

#define GLU_OUTSIDE 0x0001
#define GLU_INSIDE  0x0002

/* camera helpers */
void gluPerspective(GLdouble fovy, GLdouble aspect,
                    GLdouble zNear, GLdouble zFar);
void gluOrtho2D(GLdouble left, GLdouble right,
                GLdouble bottom, GLdouble top);
void gluLookAt(GLdouble eyex, GLdouble eyey, GLdouble eyez,
               GLdouble centerx, GLdouble centery, GLdouble centerz,
               GLdouble upx, GLdouble upy, GLdouble upz);

/* projection helpers */
GLint gluProject(GLdouble objx, GLdouble objy, GLdouble objz,
                 const GLdouble modelMatrix[16],
                 const GLdouble projMatrix[16],
                 const GLint viewport[4],
                 GLdouble *winx, GLdouble *winy, GLdouble *winz);
GLint gluUnProject(GLdouble winx, GLdouble winy, GLdouble winz,
                   const GLdouble modelMatrix[16],
                   const GLdouble projMatrix[16],
                   const GLint viewport[4],
                   GLdouble *objx, GLdouble *objy, GLdouble *objz);

void gluScaleImage(GLenum format, GLsizei width, GLsizei height,
                   GLenum typein, const void *bufIn,
                   GLsizei dstwidth, GLsizei dstheight,
                   GLenum typeout, void *bufOut);
void gluBuild2DMipmaps(GLenum target, GLint components, GLsizei width,
                       GLsizei height, GLenum format, GLenum type,
                       const void *data);

/* quadrics */
GLUquadric *gluNewQuadric(void);
void gluDeleteQuadric(GLUquadric *state);
void gluQuadricDrawStyle(GLUquadric *quad, GLenum drawStyle);
void gluQuadricNormals(GLUquadric *quad, GLenum normals);
void gluQuadricOrientation(GLUquadric *quad, GLenum orientation);
void gluSphere(GLUquadric *q, GLdouble radius, GLint slices, GLint stacks);
void gluCylinder(GLUquadric *q, GLdouble base, GLdouble top,
                 GLdouble height, GLint slices, GLint stacks);
void gluDisk(GLUquadric *q, GLdouble inner, GLdouble outer,
             GLint slices, GLint loops);

#ifdef __cplusplus
}
#endif

#endif /* __GLU_H_ */
