/*
 * glut.h - minimal GLUT-compatible declarations (reconstructed project
 * stand-in).
 *
 * The original machine built the xg demos against a 2005-era GLUT
 * (freeglut or legacy glut) whose 32-bit binary is long gone from this
 * system and whose headers are not reproducible byte-for-byte.  This
 * header declares the subset used by Clean3D / libCLUT / the xg and
 * zyberflux sources, with the standard ABI-compatible names and values.
 * Link against a real freeglut (or tests/mockglut.c) for actual runs.
 */
#ifndef __GLUT_H_
#define __GLUT_H_

#ifdef __cplusplus
extern "C" {
#endif

/* colour buffers / mode bits (standard GLUT values) */
#define GLUT_DOUBLE        0x0002
#define GLUT_RGBA          0x0000
#define GLUT_RGB           GLUT_RGBA
#define GLUT_DEPTH         0x0010
#define GLUT_STENCIL       0x0020
#define GLUT_SINGLE        0x0000
#define GLUT_ACCUM         0x0004
#define GLUT_ALPHA         0x0008
#define GLUT_MULTISAMPLE   0x0080

/* mouse */
#define GLUT_LEFT_BUTTON   0x0000
#define GLUT_MIDDLE_BUTTON 0x0001
#define GLUT_RIGHT_BUTTON  0x0002
#define GLUT_DOWN          0x0000
#define GLUT_UP            0x0001

/* special keys (passed to the special callback) */
#define GLUT_KEY_F1        0x0001
#define GLUT_KEY_F2        0x0002
#define GLUT_KEY_F3        0x0003
#define GLUT_KEY_F4        0x0004
#define GLUT_KEY_LEFT      0x0064
#define GLUT_KEY_UP        0x0065
#define GLUT_KEY_RIGHT     0x0066
#define GLUT_KEY_DOWN      0x0067
#define GLUT_KEY_PAGE_UP   0x0068
#define GLUT_KEY_PAGE_DOWN 0x0069
#define GLUT_KEY_HOME      0x006a
#define GLUT_KEY_END       0x006b
#define GLUT_KEY_INSERT    0x006c

/* glutGet enums */
#define GLUT_WINDOW_WIDTH  0x0101
#define GLUT_WINDOW_HEIGHT 0x0102
#define GLUT_ELAPSED_TIME  0x0203

/* init / window */
void glutInit(int *argcp, char **argv);
void glutInitDisplayMode(unsigned int mode);
void glutInitWindowSize(int width, int height);
void glutInitWindowPosition(int x, int y);
int  glutCreateWindow(const char *title);
void glutFullScreen(void);
void glutMainLoop(void);
void glutPostRedisplay(void);
int  glutGet(int name);

/* callbacks */
void glutDisplayFunc(void (*func)(void));
void glutIdleFunc(void (*func)(void));
void glutReshapeFunc(void (*func)(int width, int height));
void glutKeyboardFunc(void (*func)(unsigned char key, int x, int y));
void glutKeyboardUpFunc(void (*func)(unsigned char key, int x, int y));
void glutSpecialFunc(void (*func)(int key, int x, int y));
void glutMouseFunc(void (*func)(int button, int state, int x, int y));
void glutMotionFunc(void (*func)(int x, int y));
void glutPassiveMotionFunc(void (*func)(int x, int y));
void glutTimerFunc(unsigned int millis, void (*func)(int value),
                   int value);

/* swap / layer state */
void glutSwapBuffers(void);
void glutSetWindow(int window);

/* menus */
int  glutCreateMenu(void (*func)(int value));
void glutAddMenuEntry(const char *label, int value);
void glutAddSubMenu(const char *label, int submenu);
void glutAttachMenu(int button);
void glutSetMenu(int menu);

/* stock shapes */
void glutSolidSphere(double radius, int slices, int stacks);
void glutWireSphere(double radius, int slices, int stacks);
void glutSolidCone(double base, double height, int slices, int stacks);
void glutWireCone(double base, double height, int slices, int stacks);
void glutSolidCube(double size);
void glutWireCube(double size);
void glutSolidTorus(double inner, double outer, int nsides, int rings);
void glutWireTorus(double inner, double outer, int nsides, int rings);

/* bitmap / stroke fonts (same shape as freeglut's own header: the
 * classic names are macros over the exported data objects) */
typedef void *GLUTbitmapFont;
typedef void *GLUTstrokeFont;
extern void *glutBitmap8By13;
extern void *glutBitmap9By15;
extern void *glutBitmapHelvetica10;
extern void *glutBitmapHelvetica12;
extern void *glutBitmapHelvetica18;
extern void *glutStrokeRoman;
extern void *glutStrokeMonoRoman;
#define GLUT_BITMAP_8_BY_13        (&glutBitmap8By13)
#define GLUT_BITMAP_9_BY_15        (&glutBitmap9By15)
#define GLUT_BITMAP_HELVETICA_10   (&glutBitmapHelvetica10)
#define GLUT_BITMAP_HELVETICA_12   (&glutBitmapHelvetica12)
#define GLUT_BITMAP_HELVETICA_18   (&glutBitmapHelvetica18)
#define GLUT_STROKE_ROMAN          (&glutStrokeRoman)
#define GLUT_STROKE_MONO_ROMAN     (&glutStrokeMonoRoman)
void glutBitmapCharacter(void *font, int character);
void glutStrokeCharacter(void *font, int character);

#ifdef __cplusplus
}
#endif

#endif /* __GLUT_H_ */
