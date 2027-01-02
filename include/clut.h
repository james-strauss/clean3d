/*
 * clut.h - Clean3D utility toolkit (reconstructed).
 *
 * libCLUT sat beside libCL/libCLU/libCLIO and gave the demo programs a
 * shared orbit-camera, window/callback bootstrap and debug-rendering
 * kit.  No clut binary or header survives; this API is reconstructed
 * entirely from the 18 xg demo programs that link -lCLUT: every
 * function, parameter count and rough type below is pinned by observed
 * call sites (see docs/).  Behaviour inside each function is a
 * best-effort period-appropriate design; only the SOURCE-level API can
 * ever be exact.
 *
 * Usage contract observed in the demos:
 *   glutInit/glutCreateWindow
 *   clut_register_callbacks()          <- before the demo's own glut*Func
 *   glutDisplayFunc(display) ...
 *   and inside display():
 *     glPushMatrix();
 *     clut_motion_translate();         <- orbit translation (glTranslate)
 *     clut_motion_rotate();            <- orbit rotation   (glRotate)
 *     ...draw world...
 *     glPopMatrix();
 */
#ifndef __CLUT_H
#define __CLUT_H

#include "cl.h"
#include "clu.h"

#ifdef __cplusplus
extern "C" {
#endif

#define CLUT_PROJECTION_PERSPECTIVE   0
#define CLUT_PROJECTION_ORTHOGRAPHIC  1

/* camera state ------------------------------------------------------- */
float clut_get_zoom(void);
void  clut_set_zoom(float zoom);
void  clut_set_projection(int projection);

/* orbit motion: angles are RADIANS (demos pass CL_PI multiples)        */
void  clut_motion_set(float angle_x, float angle_y, float angle_z);
void  clut_motion_translate(void);
void  clut_motion_rotate(void);
void  clut_motion_print(void);
void  clut_reset_motion_angles(void);

/* GLUT bootstrap: installs the mouse/motion handlers and the default
 * projection + depth state                                        */
void  clut_register_callbacks(void);

/* debug rendering ----------------------------------------------------- */
void clut_render_axis(float size);
void clut_render_string(const char *string);
void clut_render_sphere(const CLUsphere *sphere,
                        int slices, int stacks);
void clut_render_cone(const CLUcone *cone,
                      float size, int slices, int stacks);
void clut_render_ray(const CLUray *ray);
/* clut_render_ray_destination() was NOT in the original clut.h (the
 * xgraytrace demo has a file-static version); our libCLUT still
 * exports the symbol for completeness. */

#ifdef __cplusplus
}
#endif

#endif /* __CLUT_H */
