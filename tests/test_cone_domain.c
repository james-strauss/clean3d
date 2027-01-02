/*
 * test_cone_domain.c - cluTestConeSphereVertex contract + CU-09 NaN
 * domain pin (main only: the predicate does not exist at v1.0.0 or in
 * the 2007 libraries, so this test links OURS, not the oracle).
 *
 * Contract under test (include/clu.h):
 *   predicate true  <=> cluSetConeSphereVertex yields a finite
 *                       half_angle AND a normalised direction
 *   predicate false => NaN half_angle (dist < radius) or zero-length
 *                       direction (dist == 0)
 * plus: boundary D == r gives exactly 90 degrees (degrees convention,
 * XG C10 audit), and NULL arguments report false.
 *
 * Run via `make -C tests cone-domain` (32-bit) or link natively.
 */
#include <stdio.h>
#include <math.h>
#include <string.h>

#include "cl.h"
#include "clu.h"

static int failures = 0;

static int cone_finite(const CLUcone* c)
{
    return isfinite((double)c->origin.x) && isfinite((double)c->origin.y) &&
           isfinite((double)c->origin.z) && isfinite((double)c->direction.i) &&
           isfinite((double)c->direction.j) && isfinite((double)c->direction.k) &&
           isfinite((double)c->half_angle);
}

static int direction_zero(const CLUcone* c)
{
    return c->direction.i == 0.0f && c->direction.j == 0.0f &&
           c->direction.k == 0.0f;
}

static void check(double D, double r)
{
    CLUsphere s;
    CLvertex v;
    CLUcone c;
    bool pred;
    float hd;

    s.origin.x = 0; s.origin.y = 0; s.origin.z = 0;
    s.radius = (float)r;
    cluSetVertex(&v, (float)D, 0, 0);

    pred = cluTestConeSphereVertex(&s, &v);

    cluDefaultCone(&c);
    cluSetConeSphereVertex(&c, &s, &v);
    hd = c.half_angle;

    if (pred)
    {
        if (!cone_finite(&c))
        {
            printf("FAIL D=%g r=%g: predicate true but cone not finite "
                   "(half=%g)\n", D, r, (double)hd);
            failures++;
        }
        /* normalised direction */
        if (fabs(sqrt((double)c.direction.i * c.direction.i +
                      (double)c.direction.j * c.direction.j +
                      (double)c.direction.k * c.direction.k) - 1.0) > 1e-5)
        {
            printf("FAIL D=%g r=%g: predicate true but direction not "
                   "unit\n", D, r);
            failures++;
        }
        if (D == r && fabs((double)hd - 90.0) > 1e-4)
        {
            printf("FAIL D=%g r=%g: tangent boundary should be 90 deg, "
                   "got %g\n", D, r, (double)hd);
            failures++;
        }
    }
    else
    {
        int nan_half = isnan((double)hd);
        if (!(nan_half || direction_zero(&c)))
        {
            printf("FAIL D=%g r=%g: predicate false but no NaN half "
                   "(%g) and no zero direction\n", D, r, (double)hd);
            failures++;
        }
        if (D != 0.0 && !nan_half)
        {
            printf("FAIL D=%g r=%g: outside-domain false must be NaN "
                   "half_angle\n", D, r);
            failures++;
        }
    }
}

int main(void)
{
    static const double Ds[] = { 0.0, 0.5, 1.0, 1.99999, 2.0, 2.00001, 5.0, 1000.0 };
    static const double rs[] = { 0.0, 0.5, 2.0, 3.0 };
    size_t i, j;

    /* NULL arguments report false (no crash) */
    if (cluTestConeSphereVertex(NULL, NULL)) { printf("FAIL NULL-args\n"); failures++; }

    for (j = 0; j < sizeof rs / sizeof *rs; j++)
        for (i = 0; i < sizeof Ds / sizeof *Ds; i++)
            check(Ds[i], rs[j]);

    /* the load-bearing property (XG C9): inside-occluder cones
     * fail-CLOSED - a NaN half_angle makes every containment test
     * against this cone false */
    {
        CLUsphere s; CLvertex v; CLUcone c;
        double d2;
        s.origin.x = 0; s.origin.y = 0; s.origin.z = 0; s.radius = 5;
        cluSetVertex(&v, 1, 0, 0);           /* inside: D=1 < 5 */
        cluDefaultCone(&c);
        cluSetConeSphereVertex(&c, &s, &v);
        d2 = (double)c.direction.i * c.direction.i +
             (double)c.direction.j * c.direction.j +
             (double)c.direction.k * c.direction.k;
        if (!isnan((double)c.half_angle))
        {
            printf("FAIL fail-closed: inside cone half_angle is %g, not "
                   "NaN\n", (double)c.half_angle);
            failures++;
        }
        if (cluTestConeSphereVertex(&s, &v))
        {
            printf("FAIL fail-closed: predicate true for inside apex\n");
            failures++;
        }
        /* direction itself stays finite (the vector exists; only its
         * half-angle is undefined) */
        if (!isfinite(sqrt(d2)))
        {
            printf("FAIL fail-closed: direction NaN (should be finite)\n");
            failures++;
        }
    }

    if (failures == 0)
    {
        printf("CONE DOMAIN OK (%u predicate/setter pairs + fail-closed pin)\n",
               (unsigned)(sizeof Ds / sizeof *Ds) *
               (unsigned)(sizeof rs / sizeof *rs));
        return 0;
    }
    printf("CONE DOMAIN FAILURES: %d\n", failures);
    return 1;
}
