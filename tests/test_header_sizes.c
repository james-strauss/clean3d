/* Compile-time check: recovered struct layouts must match the sizes
 * observed in the original 32-bit libraries (see docs/FINDINGS.md).
 * Build with -m32 (32-bit pointers matter for CLimage/CLtexture).
 * Post-v1.0.0 the native (64-bit) build is NOT layout-frozen - the
 * reference layout regime belongs to the v1.0.0 freeze - so the whole
 * battery is 32-bit only and self-skips otherwise. */
#include <stddef.h>
#include <stdio.h>
#include "cl.h"
#include "clu.h"

#if !defined(__SIZEOF_POINTER__) || (__SIZEOF_POINTER__ != 4)
int main(void)
{
    puts("header-sizes: SKIPPED (2007 reference layouts are 32-bit; "
         "frozen at tag v1.0.0 - run this test with -m32)");
    return 0;
}
#else

#define ASSERT_SIZE(t, n) typedef char __size_##t[(sizeof(t) == (n)) ? 1 : -1]
#define ASSERT_OFF(t, f, o) \
    typedef char __off_##t##_##f[(offsetof(t, f) == (o)) ? 1 : -1]

/* malloc sizes from original constructors */
ASSERT_SIZE(CLvertex, 12);
ASSERT_SIZE(CLnormal, 12);
ASSERT_SIZE(CLtexcoord, 8);
ASSERT_SIZE(CLcolour, 16);
ASSERT_SIZE(CLmatrix, 64);
ASSERT_SIZE(CLimage, 20);
ASSERT_SIZE(CLlight, 104);
ASSERT_SIZE(CLmaterial, 76);
ASSERT_SIZE(CLtexture, 40);
ASSERT_SIZE(CLUsphere, 16);
ASSERT_SIZE(CLUcone, 28);
ASSERT_SIZE(CLUplane, 16);
ASSERT_SIZE(CLUray, 24);
ASSERT_SIZE(CLUquaternion, 16);
ASSERT_SIZE(CLUalignedbox, 24);
ASSERT_SIZE(CLprimitiveSet, 12);
ASSERT_SIZE(CLmesh, 56);
ASSERT_SIZE(CLmodel, 12);
ASSERT_SIZE(CLcontext, 32);

/* field order verified by runtime fill-and-print probe */
ASSERT_OFF(CLvertex, z, 8);
ASSERT_OFF(CLnormal, k, 8);
ASSERT_OFF(CLmatrix, m03, 12);
ASSERT_OFF(CLmatrix, m10, 16);
ASSERT_OFF(CLimage, format, 8);
ASSERT_OFF(CLimage, data, 16);
ASSERT_OFF(CLlight, ambient, 4);
ASSERT_OFF(CLlight, position, 52);
ASSERT_OFF(CLlight, spot_direction, 68);
ASSERT_OFF(CLlight, display_list, 100);
ASSERT_OFF(CLmaterial, face, 0);
ASSERT_OFF(CLmaterial, shininess, 68);
ASSERT_OFF(CLmaterial, display_list, 72);
ASSERT_OFF(CLtexture, min_filter, 20);
ASSERT_OFF(CLtexture, texture_object, 36);
ASSERT_OFF(CLUsphere, radius, 12);
ASSERT_OFF(CLUcone, direction, 12);
ASSERT_OFF(CLUcone, half_angle, 24);
ASSERT_OFF(CLUray, direction, 12);
ASSERT_OFF(CLUquaternion, w, 12);
ASSERT_OFF(CLUalignedbox, max, 12);

int main(void) { return 0; }
#endif /* 32-bit layout battery */
