/* clut.c - libCLUT reconstruction (see include/clut.h for provenance).
 *
 * NO ORIGINAL BINARY EXISTS for libCLUT: this implementation is a
 * period-plausible design that satisfies every observed call-site
 * contract from the xg demos.  It is therefore NOT oracle-verified like
 * the rest of this repository - the batteries in tests/ do not cover
 * behaviour, only compilation (see tests target check-clut-sources).
 */

#include <stdio.h>
#include <math.h>

#include <GL/glut.h>
#include <GL/glu.h>

#include "cl.h"
#include "clu.h"
#include "clut.h"

/* ---- camera state (library-wide singletons) ---- */
static float clut_zoom;
static float clut_angle_x;
static float clut_angle_y;
static float clut_angle_z;
static int   clut_projection = CLUT_PROJECTION_PERSPECTIVE;

/* ---- mouse bookkeeping ---- */
static int clut_mouse_button = -1;
static int clut_mouse_x;
static int clut_mouse_y;

#define CLUT_RAD2DEG(r) ((float)((r) * (180.0 / CL_PI)))

float clut_get_zoom(void)
{
    return clut_zoom;
}

void clut_set_zoom(float zoom)
{
    clut_zoom = zoom;
    glutPostRedisplay();
}

void clut_set_projection(int projection)
{
    int width, height;

    clut_projection = projection;

    width = glutGet(GLUT_WINDOW_WIDTH);
    height = glutGet(GLUT_WINDOW_HEIGHT);
    if (height <= 0)
        height = width;

    glMatrixMode(GL_PROJECTION);
    glLoadIdentity();
    if (clut_projection == CLUT_PROJECTION_ORTHOGRAPHIC)
        glOrtho(-(float)width / (float)height * 10.0,
                (float)width / (float)height * 10.0, -10.0, 10.0,
                -1000.0, 1000.0);
    else
        gluPerspective(60.0, (double)width / (double)height, 0.01, 1000.0);
    glMatrixMode(GL_MODELVIEW);
    glLoadIdentity();
}

void clut_motion_set(float angle_x, float angle_y, float angle_z)
{
    clut_angle_x = angle_x;
    clut_angle_y = angle_y;
    clut_angle_z = angle_z;
    glutPostRedisplay();
}

void clut_reset_motion_angles(void)
{
    clut_angle_x = 0.0f;
    clut_angle_y = 0.0f;
    clut_angle_z = 0.0f;
    glutPostRedisplay();
}

void clut_motion_translate(void)
{
    glTranslatef(0.0f, 0.0f, -clut_zoom);
}

void clut_motion_rotate(void)
{
    glRotatef(CLUT_RAD2DEG(clut_angle_x), 1.0f, 0.0f, 0.0f);
    glRotatef(CLUT_RAD2DEG(clut_angle_y), 0.0f, 1.0f, 0.0f);
    glRotatef(CLUT_RAD2DEG(clut_angle_z), 0.0f, 0.0f, 1.0f);
}

void clut_motion_print(void)
{
    printf("clut_motion() : angles = (%f, %f, %f), zoom = %f\n",
           clut_angle_x, clut_angle_y, clut_angle_z, clut_zoom);
}

/* ---- GLUT glue ---- */

static void clut_mouse(int button, int state, int x, int y)
{
    if (button == 3 || button == 4) /* mouse wheel = zoom */
    {
        if (state == GLUT_DOWN)
            clut_zoom += (button == 3) ? 0.1f : -0.1f;
        glutPostRedisplay();
        return;
    }
    clut_mouse_button = (state == GLUT_DOWN) ? button : -1;
    clut_mouse_x = x;
    clut_mouse_y = y;
}

static void clut_motion(int x, int y)
{
    int dx = x - clut_mouse_x;
    int dy = y - clut_mouse_y;

    if (clut_mouse_button == GLUT_LEFT_BUTTON)
    {
        int width = glutGet(GLUT_WINDOW_WIDTH);
        int height = glutGet(GLUT_WINDOW_HEIGHT);
        if (width <= 0)
            width = 1;
        if (height <= 0)
            height = 1;
        clut_angle_y += ((float)dx / (float)width) * 2.0f * (float)CL_PI;
        clut_angle_x += ((float)dy / (float)height) * 2.0f * (float)CL_PI;
    }
    else if (clut_mouse_button == GLUT_MIDDLE_BUTTON)
    {
        clut_zoom -= (float)dy * 0.05f;
    }

    clut_mouse_x = x;
    clut_mouse_y = y;
    glutPostRedisplay();
}

void clut_register_callbacks(void)
{
    glEnable(GL_DEPTH_TEST);
    glEnable(GL_NORMALIZE);
    glShadeModel(GL_SMOOTH);
    glClearColor(0.0, 0.0, 0.0, 0.0);

    clut_set_projection(CLUT_PROJECTION_PERSPECTIVE);

    glutMouseFunc(clut_mouse);
    glutMotionFunc(clut_motion);
}

/* ---- debug rendering ---- */

void clut_render_axis(float size)
{
    glDisable(GL_LIGHTING);
    glBegin(GL_LINES);
    glColor4f(1.0f, 0.0f, 0.0f, 1.0f);
    glVertex3f(0.0f, 0.0f, 0.0f);
    glVertex3f(size, 0.0f, 0.0f);
    glColor4f(0.0f, 1.0f, 0.0f, 1.0f);
    glVertex3f(0.0f, 0.0f, 0.0f);
    glVertex3f(0.0f, size, 0.0f);
    glColor4f(0.0f, 0.0f, 1.0f, 1.0f);
    glVertex3f(0.0f, 0.0f, 0.0f);
    glVertex3f(0.0f, 0.0f, size);
    glEnd();
    glEnable(GL_LIGHTING);
}

void clut_render_string(const char *string)
{
    const char *p;

    glDisable(GL_LIGHTING);
    glColor4f(1.0f, 1.0f, 1.0f, 1.0f);
    glRasterPos2i(10, 10);
    for (p = string; *p != '\0'; p++)
        glutBitmapCharacter(GLUT_BITMAP_9_BY_15, (int)*p);
    glEnable(GL_LIGHTING);
}

void clut_render_sphere(const CLUsphere *sphere, int slices, int stacks)
{
    glDisable(GL_LIGHTING);
    glColor4f(1.0f, 1.0f, 0.0f, 1.0f);
    glPushMatrix();
    glTranslatef(sphere->origin.x, sphere->origin.y, sphere->origin.z);
    glutWireSphere(sphere->radius, slices, stacks);
    glPopMatrix();
    glEnable(GL_LIGHTING);
}

void clut_render_cone(const CLUcone *cone, float size, int slices,
                      int stacks)
{
    CLnormal d = cone->direction;
    float magnitude = (float)sqrt(d.i * d.i + d.j * d.j + d.k * d.k);
    float angle_degrees, base_radius;

    if (magnitude == 0.0f)
        return;
    d.i /= magnitude;
    d.j /= magnitude;
    d.k /= magnitude;

    /* rotate the +z axis onto the cone direction */
    angle_degrees = CLUT_RAD2DEG((double)acos(
        CL_CROP(d.k, -1.0f, 1.0f)));

    glDisable(GL_LIGHTING);
    glColor4f(1.0f, 1.0f, 0.0f, 1.0f);
    glPushMatrix();
    glTranslatef(cone->origin.x, cone->origin.y, cone->origin.z);
    glRotatef(angle_degrees, -d.j, d.i, 0.0f);
    base_radius = size * (float)tan(cone->half_angle);
    glutWireCone(base_radius, size, slices, stacks);
    glPopMatrix();
    glEnable(GL_LIGHTING);
}

void clut_render_ray(const CLUray *ray)
{
    CLnormal d = ray->direction;
    float magnitude = (float)sqrt(d.i * d.i + d.j * d.j + d.k * d.k);

    if (magnitude == 0.0f)
        return;
    d.i /= magnitude;
    d.j /= magnitude;
    d.k /= magnitude;

    glDisable(GL_LIGHTING);
    glColor4f(1.0f, 0.0f, 0.0f, 1.0f);
    glBegin(GL_LINES);
    glVertex3f(ray->origin.x, ray->origin.y, ray->origin.z);
    glVertex3f(ray->origin.x + d.i * clut_zoom,
               ray->origin.y + d.j * clut_zoom,
               ray->origin.z + d.k * clut_zoom);
    glEnd();
    glEnable(GL_LIGHTING);
}

void clut_render_ray_destination(CLUray *ray)
{
    CLnormal d = ray->direction;
    float magnitude = (float)sqrt(d.i * d.i + d.j * d.j + d.k * d.k);
    float x, y, z;

    if (magnitude == 0.0f)
        return;
    d.i /= magnitude;
    d.j /= magnitude;
    d.k /= magnitude;
    x = ray->origin.x + d.i * clut_zoom;
    y = ray->origin.y + d.j * clut_zoom;
    z = ray->origin.z + d.k * clut_zoom;

    glDisable(GL_LIGHTING);
    glColor4f(0.0f, 1.0f, 1.0f, 1.0f);
    glBegin(GL_LINES);
    glVertex3f(x - 0.1f, y, z); glVertex3f(x + 0.1f, y, z);
    glVertex3f(x, y - 0.1f, z); glVertex3f(x, y + 0.1f, z);
    glVertex3f(x, y, z - 0.1f); glVertex3f(x, y, z + 0.1f);
    glEnd();
    glEnable(GL_LIGHTING);
}
