/* probe_clu.c - probes ambiguous libCLU semantics against the ORIGINAL .so */
#include <stdio.h>
#include <string.h>
#include <math.h>
#include <stdlib.h>
#include <cl.h>
#include <clu.h>



static CLUsphere* sp(CLUsphere* s, float x, float y, float z, float r)
{   s->origin.x = x; s->origin.y = y; s->origin.z = z; s->radius = r; return s; }
static CLUsphere* sp2(CLUsphere* s, float x, float y, float z, float r) { return sp(s,x,y,z,r); }
static CLUcone* cn(CLUcone* c, float ox, float oy, float oz, float dx, float dy, float dz, float h)
{   c->origin.x = ox; c->origin.y = oy; c->origin.z = oz;
    c->direction.i = dx; c->direction.j = dy; c->direction.k = dz;
    c->half_angle = h; return c; }
static CLUplane* pl(CLUplane* p, float a, float b, float c, float d)
{   p->a=a; p->b=b; p->c=c; p->d=d; return p; }
static void pm(const char* tag, CLmatrix* m)
{
    printf("%s: [%.6g %.6g %.6g %.6g] [%.6g %.6g %.6g %.6g] "
           "[%.6g %.6g %.6g %.6g] [%.6g %.6g %.6g %.6g]\n", tag,
           m->m00,m->m01,m->m02,m->m03, m->m10,m->m11,m->m12,m->m13,
           m->m20,m->m21,m->m22,m->m23, m->m30,m->m31,m->m32,m->m33);
}
static void pq(const char* tag, CLUquaternion* q)
{
    printf("%s: [%.6g %.6g %.6g %.6g]\n", tag, q->x,q->y,q->z,q->w);
}
static void pv(const char* tag, float x, float y, float z)
{
    printf("%s: [%.6g %.6g %.6g]\n", tag, x, y, z);
}

int main(void)
{
    /* 1 quaternion multiply order */
    {   CLUquaternion a = {1,2,3,4}, b = {5,6,7,8}, r;
        cluCopyQuaternion(&r, &a);
        cluQuaternionMultiply(&r, &b); pq("qmul a*b?", &r);
        printf("  numpy a*b = [44 64 68 124]? cl[b*a]=[76 68 50 124]\n"); }
    /* 2 quaternion angle */
    {   CLUquaternion q = {0,0,0.5f,0.8660254f};
        printf("qangle(60deg) = %.9g\n", cluQuaternionAngle(&q));
        CLUquaternion w0 = {0,0,0,1};
        printf("qangle(identity) = %.9g\n", cluQuaternionAngle(&w0)); }
    /* 3 quaternion equals */
    {   CLUquaternion a = {0,0,0,1}, b = {0.001f,0,0,1};
        printf("qeq same eps0.01 = %d\n", cluQuaternionEquals(&a,&b,0.01f));
        printf("qeq diff eps0.0001 = %d\n", cluQuaternionEquals(&a,&b,0.0001f));
        printf("qeq same eps0 = %d\n", cluQuaternionEquals(&a,&a,0.0f));
        printf("qeq same eps-1 = %d\n", cluQuaternionEquals(&a,&a,-1.0f)); }
    /* 4 quaternion power */
    {   CLUquaternion q = {0,0,0.5f,0.8660254f};
        cluQuaternionPower(&q, 2.0f); pq("qpow(60deg,2)", &q);
        CLUquaternion z = {0,0,0,1};
        cluQuaternionPower(&z, 3.0f); pq("qpow(identity,3)", &z); }
    /* 5 matrix transform 2-arg */
    {   CLmatrix a, b;
        clDefaultMatrix(&a); clDefaultMatrix(&b);
        a.m01 = 1.0f;              /* a: shear */
        b.m10 = 2.0f;              /* b: shear */
        cluMatrixTransform(&a, &b); pm("mtxform a*b?", &a); }
    /* 6 matrix translate */
    {   CLmatrix m; clDefaultMatrix(&m);
        m.m00 = 2.0f; m.m11 = 3.0f;
        cluMatrixTranslate(&m, &(CLvertex){10,20,30}); pm("mtxtrans", &m); }
    /* 7 matrix invert: translation, rotation, general affine, fully general */
    {   CLmatrix m;
        clDefaultMatrix(&m); m.m30=3; m.m31=4; m.m32=5;
        cluMatrixInvert(&m); pm("inv(trans345)", &m);
        clDefaultMatrix(&m); m.m00=0; m.m01=1; m.m10=-1; m.m11=0; m.m30=1;
        cluMatrixInvert(&m); pm("inv(rotZ90+t)", &m);
        clDefaultMatrix(&m); m.m00=2; m.m11=3; m.m22=4; m.m30=1; m.m31=2; m.m32=3;
        cluMatrixInvert(&m); pm("inv(scale234+t)", &m);
        clDefaultMatrix(&m); m.m00=1;m.m01=2;m.m02=3;m.m03=4;
        m.m10=5;m.m11=6;m.m12=7;m.m13=8;
        m.m20=1;m.m21=4;m.m22=2;m.m23=3;
        m.m30=1;m.m31=0;m.m32=0;m.m33=1;
        cluMatrixInvert(&m); pm("inv(general)", &m); }
    /* 8 set matrix orientation + back */
    {   CLmatrix m; CLUquaternion q = {0,0.70710678f,0,0.70710678f};
        clDefaultMatrix(&m);
        cluSetMatrixOrientation(&m, &q); pm("setmatort(y90)", &m);
        CLUquaternion r = {0,0,0,0};
        cluSetQuaternionMatrix(&r, &m); pq("setquatmat(m)", &r);
        CLmatrix m2; clDefaultMatrix(&m2); m2.m00=2;m2.m11=2;m2.m22=2;
        CLUquaternion r2 = {0,0,0,0};
        cluSetQuaternionMatrix(&r2, &m2); pq("setquatmat(scale2)", &r2); }
    /* 9 set normal quaternion axis */
    {   CLnormal n = {9,9,9};
        CLUquaternion q = {0,0.70710678f,0,0.70710678f};
        cluSetNormalQuaternionAxis(&n, &q); pv("setnormquat(q90)", n.i,n.j,n.k);
        CLUquaternion id = {0,0,0,1};
        CLnormal n2 = {9,9,9};
        cluSetNormalQuaternionAxis(&n2, &id); pv("setnormquat(id)", n2.i,n2.j,n2.k); }
    /* 10 ray distance sphere */
    {   CLUray r; CLUsphere s;
        cluSetRay(&r, 0,0,0, 1,0,0);
        sp(&s, 5,0,0, 3);
        printf("raydist hit = %.9g\n", cluRayDistanceSphere(&r,&s));
        sp(&s, 5,5,0, 1);
        printf("raydist miss = %.9g\n", cluRayDistanceSphere(&r,&s));
        sp(&s, -5,0,0, 1);
        printf("raydist behind = %.9g\n", cluRayDistanceSphere(&r,&s));
        sp(&s, 5,0,0, 5.0f);
        printf("raydist origin-inside = %.9g\n", cluRayDistanceSphere(&r,&s)); }
    /* 11 sphere add sphere */
    {   CLUsphere o, a, b;
        sp(&a, 0,0,0, 1);
        sp(&b, 4,0,0, 2);
        cluSphereAddSphere(&o, &a, &b);
        printf("sadd ab: o=[%.6g %.6g %.6g] r=%.6g\n", o.origin.x,o.origin.y,o.origin.z,o.radius);
        cluSphereAddSphere(&o, &b, &a);
        printf("sadd ba: o=[%.6g %.6g %.6g] r=%.6g\n", o.origin.x,o.origin.y,o.origin.z,o.radius);
        sp(&a, 0,0,0, 10);
        sp(&b, 1,0,0, 1);
        cluSphereAddSphere(&o, &a, &b);
        printf("sadd contains: o=[%.6g %.6g %.6g] r=%.6g\n", o.origin.x,o.origin.y,o.origin.z,o.radius);
        sp(&a, 0,0,0, 2); sp(&b, 0,0,0, 2);
        cluSphereAddSphere(&o, &a, &b);
        printf("sadd concentric: o=[%.6g %.6g %.6g] r=%.6g\n", o.origin.x,o.origin.y,o.origin.z,o.radius); }
    /* 12 cone intersect */
    {   CLUcone c; CLUsphere s;
        cn(&c, 0,0,0, 1,0,0, 30.0f);
        sp(&s, 5,0,0, 1);
        printf("coneint on-axis = %d\n", cluConeIntersect(&c,&s));
        sp(&s, 5, 5.0f*tanf(31.0f*(float)M_PI/180.0f), 0, 1);
        printf("coneint 31deg = %d\n", cluConeIntersect(&c,&s));
        sp(&s, 5, 5.0f*tanf(29.0f*(float)M_PI/180.0f), 0, 1);
        printf("coneint 29deg = %d\n", cluConeIntersect(&c,&s));
        sp(&s, -5,0,0, 1);
        printf("coneint behind = %d\n", cluConeIntersect(&c,&s));
        printf("conesph on = %d\n", cluConeIntersectSphere(&c,&s));
        sp(&s, 5,0,0, 1);
        printf("conesph near = %d\n", cluConeIntersectSphere(&c,&s));
        sp(&s, 5, 5.0f*tanf(40.0f*(float)M_PI/180.0f), 0, 1.5f);
        printf("conesph wide40 = %d\n", cluConeIntersectSphere(&c,&s)); }
    /* 13 plane intersects */
    {   CLUplane p; CLUray r; CLUsphere s; CLvertex vv1 = {0,0,1}, vv2 = {0,0,9};
        pl(&p, 0,0,1, 0);
        cluSetRay(&r, 0,0,5, 0,0,-1);
        printf("planeint front = %d\n", cluPlaneIntersect(&p,&r,(CLvertex*)0));
        cluSetRay(&r, 0,0,-2, 0,0,-1);
        printf("planeint behind = %d\n", cluPlaneIntersect(&p,&r,(CLvertex*)0));
        sp(&s, 0,0,3, 2);
        printf("planesph front3r2 = %d\n", cluPlaneIntersectSphere(&p,&s));
        sp(&s, 0,0,-3, 2);
        printf("planesph back3r2 = %d\n", cluPlaneIntersectSphere(&p,&s));
        sp(&s, 0,0,3, 5);
        printf("planesph front3r5 = %d\n", cluPlaneIntersectSphere(&p,&s));
        printf("sphint v-in = %d\n", cluSphereIntersect(&s, &vv1));
        printf("sphint v-out = %d\n", cluSphereIntersect(&s, &vv2)); }
    {   CLUsphere a, b; sp(&a, 0,0,0, 1); sp(&b, 1.5f,0,0, 1);
        printf("sphsph overlap = %d\n", cluSphereIntersectSphere(&a,&b)); }
    /* 14 sphere distances */
    {   CLUsphere a, b; sp(&a, 0,0,0, 1); sp(&b, 10,0,0, 2);
        printf("sphdist = %.9g\n", cluSphereDistance(&a,&b));
        printf("sphdistsph = %.9g\n", cluSphereDistanceSphere(&a,&b)); }
    /* 15 set cone sphere vertex */
    {   CLUcone c; CLUsphere s; CLvertex v;
        cluSetVertex(&v, 0,0,0); sp(&s, 0,0,4, 2);
        cluSetConeSphereVertex(&c, &s, &v);
        printf("setcone: o=[%.6g %.6g %.6g] d=[%.6g %.6g %.6g] half=%.9g\n",
               c.origin.x,c.origin.y,c.origin.z,
               c.direction.i,c.direction.j,c.direction.k, c.half_angle); }
    /* 16 plane triangle clobber check */
    {   CLUplane p; CLvertex a={0,0,0}, b={1,0,0}, c={0,1,0};
        cluSetPlaneTriangle(&p, &a, &b, &c);
        printf("planetri: a=[%.6g %.6g %.6g] p=[%.6g %.6g %.6g %.6g]\n",
               a.x,a.y,a.z, p.a,p.b,p.c,p.d); }
    /* 17 sphere mesh */
    {   CLmesh m; CLUsphere s;
        memset(&m, 0, sizeof(m));
        CLvertex vs[3] = {{1,0,0},{0,2,0},{0,0,3}};
        m.vertices = vs; m.num_vertices = 3;
        sp(&s, 0,0,0, 0);
        cluSetSphereMesh(&s, &m);
        printf("sphmesh: o=[%.6g %.6g %.6g] r=%.6g\n",
               s.origin.x,s.origin.y,s.origin.z, s.radius); }
    /* 18 mesh scale unit cube */
    {   CLmesh m;
        memset(&m, 0, sizeof(m));
        CLvertex vs[4] = {{0,0,0},{2,0,0},{0,4,0},{0,0,8}};
        m.vertices = vs; m.num_vertices = 4;
        cluMeshScaleUnitCube(&m);
        printf("scaleunit: v3=[%.6g %.6g %.6g]\n", vs[3].x,vs[3].y,vs[3].z); }
    /* 19 empty mesh extents */
    {   CLmesh m; memset(&m, 0, sizeof(m));
        printf("meshwidth empty = %.9g\n", cluMeshWidth(&m));
        printf("meshdepth empty = %.9g\n", cluMeshDepth(&m));
        CLvertex o = {9,9,9};
        o = o; cluMeshLocalOrigin(&o, &m);
        printf("meshlocalorigin empty = [%.9g %.9g %.9g]\n", o.x,o.y,o.z); }
    /* 20 mesh add vertex return values */
    {   CLmesh m; memset(&m, 0, sizeof(m));
        int r0, r1;
        CLvertex v = {1,2,3};
        r0 = cluMeshAddVertex(&m, &v, 0,0,0,0);
        printf("addv ret0 = %d num = %d\n", r0, m.num_vertices);
        r1 = cluMeshAddVertex(&m, &v, 0,0,0,0);
        printf("addv ret1 = %d num = %d col=%p norm=%p\n", r1, m.num_vertices,
               (void*)m.colours, (void*)m.normals);
        free(m.vertices); }
    /* 21 quaternion scale/dot */
    {   CLUquaternion q = {1,2,3,4};
        cluQuaternionScale(&q, 2.0f); pq("qscale", &q);
        CLUquaternion b = {5,6,7,8};
        printf("qdot = %.9g\n", cluQuaternionDotProduct(&b,&q)); }
    /* 22 vertex transform homogenize? w==0 */
    {   CLvertex v = {1,2,3}; CLmatrix m;
        clDefaultMatrix(&m); m.m30 = 5; m.m33 = 0.0f;
        CLvertex* rp = cluVertexTransform(&v, &m);
        printf("vtrans w0: ret=%p v=[%.6g %.6g %.6g]\n", (void*)rp, v.x,v.y,v.z); }
    /* 23 alignedbox origin */
    {   CLUalignedbox b; CLvertex o; CLvertex bmin = {1,2,3}, bmax = {5,7,9};
        cluSetAlignedBox(&b, &bmin, &bmax);
        cluAlignedBoxOrigin(&o, &b);
        printf("boxorigin = [%.6g %.6g %.6g]\n", o.x,o.y,o.z); }
    return 0;
}
