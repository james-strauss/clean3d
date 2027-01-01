#include <stdio.h>
#include "cl.h"
#include "clu.h"
static void pq(const char* tag, const CLUquaternion* q) {
    CLnormal n;
    cluSetNormalQuaternionAxis(&n, q);
    printf("%s q=(%.9g,%.9g,%.9g,%.9g) -> n=(%.9g,%.9g,%.9g)\n", tag,
           q->x, q->y, q->z, q->w, n.i, n.j, n.k);
}
static void pcvs(const char* tag, const CLUsphere* s, const CLvertex* v) {
    CLUcone c;
    cluSetConeSphereVertex(&c, s, v);
    printf("%s -> cone o=(%.9g,%.9g,%.9g) d=(%.9g,%.9g,%.9g) half=%.9g\n",
           tag, c.origin.x, c.origin.y, c.origin.z, c.direction.i, c.direction.j, c.direction.k, c.half_angle);
}
int main(void) {
    { CLUquaternion a = {0,0,0,1}; pq("q-id", &a); }
    { CLUquaternion a = {0,0,0.707106781f,0.707106781f}; pq("q-z90", &a); }
    { CLUquaternion a = {0,0.707106781f,0,0.707106781f}; pq("q-y90", &a); }
    { CLUquaternion a = {0.5f,0.5f,0.5f,0.5f}; pq("q-half", &a); }
    { CLUquaternion a = {1,0,0,0}; pq("q-x1", &a); }
    { CLUquaternion a = {0,0,1,0}; pq("q-z1", &a); }
    { CLUquaternion a = {0,0,0,2}; pq("q-w2", &a); }
    { CLUquaternion a = {0,0,0.5f,0.8660254f}; pq("q-z60", &a); }
    { CLUquaternion a = {0,0,0.258819045f,0.965925826f}; pq("q-z30", &a); }
    /* SetNormalQuaternionAxis battery case reproduction */
    { CLUquaternion q; CLnormal ax = {0,0,1};
      cluSetQuaternionAxisAngle(&q, &ax, 90.0f);
      pq("q-aa90", &q); }
    /* cone from sphere */
    { CLUsphere s; CLvertex v;
      s.origin.x=0; s.origin.y=3; s.origin.z=0; s.radius=2; v.x=0; v.y=10; v.z=0; pcvs("cvs1", &s, &v);
      s.origin.x=1; s.origin.y=2; s.origin.z=3; s.radius=1.5f; v.x=-2; v.y=4; v.z=1; pcvs("cvs2", &s, &v);
      s.origin.x=0; s.origin.y=0; s.origin.z=0; s.radius=5; v.x=0; v.y=0; v.z=0; pcvs("cvs-at", &s, &v); }
    /* cone volumes */
    { CLUcone c; c.origin.x=0; c.origin.y=0; c.origin.z=0;
      c.direction.i=0; c.direction.j=0; c.direction.k=1;
      c.half_angle=30; printf("cv30 %.9g\n", cluConeVolume(&c));
      c.direction.k=3; printf("cv30d3 %.9g\n", cluConeVolume(&c));
      c.half_angle=100; printf("cv100 %.9g\n", cluConeVolume(&c)); }
    /* ray-sphere hits */
    { CLUray r; CLUsphere s; float t;
      r.origin.x=0; r.origin.y=0; r.origin.z=-10; r.direction.i=0; r.direction.j=0; r.direction.k=1;
      s.origin.x=0; s.origin.y=0; s.origin.z=0; s.radius=5;
      printf("rs1 %d t=%.9g\n", cluRayIntersectSphere(&t,&r,&s), t);
      r.origin.z=-100; r.direction.k=0.5f; printf("rs2 %d t=%.9g\n", cluRayIntersectSphere(&t,&r,&s), t);
      r.origin.z=10; printf("rs3 %d t=%.9g\n", cluRayIntersectSphere(&t,&r,&s), t);
      r.origin.z=6; r.direction.k=-2; printf("rs4 %d t=%.9g\n", cluRayIntersectSphere(&t,&r,&s), t); }
    /* frustum with perspective */
    { CLUfrustum f; CLmatrix mv, p;
      clDefaultMatrix(&mv);
      cluSetMatrix(&p, 2,0,0,0, 0,3,0,0, 0,0,-1.01f,-1, 0,0,-0.1f,0);
      cluSetFrustumModelviewProjection(&f, &mv, &p);
      for (int i = 0; i < 6; i++) printf("f2 p%d %.9g %.9g %.9g %.9g\n", i, (&f.plane[0].a)[i*4],(&f.plane[0].a)[i*4+1],(&f.plane[0].a)[i*4+2],(&f.plane[0].a)[i*4+3]);
      cluSetMatrix(&mv, 1,0,0,4, 0,1,0,5, 0,0,1,6, 0,0,0,1);
      cluSetFrustumModelviewProjection(&f, &mv, &p);
      for (int i = 0; i < 6; i++) printf("f3 p%d %.9g %.9g %.9g %.9g\n", i, (&f.plane[0].a)[i*4],(&f.plane[0].a)[i*4+1],(&f.plane[0].a)[i*4+2],(&f.plane[0].a)[i*4+3]); }
    return 0;
}
