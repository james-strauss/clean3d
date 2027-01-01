/*
 * oracle_cl18_leak.c - A/B leak oracle for QUIRKS.md CL-18.
 *
 * Exercises clCopyMesh exactly the way clients do (defaulted dst;
 * src has non-NULL vertices only), then frees everything reachable.
 * Whatever LeakSanitizer still reports is what clCopyMesh itself
 * lost. Run against BOTH libraries; the byte totals must match.
 *
 * cd ~/working/clean
 * EXT=external/prefix/usr/lib/i386-linux-gnu
 * COMMON="-m32 -w -g -fsanitize=address -Iinclude tests/oracle_cl18_leak.c
 *         -lm -lGL -lGLU -L$EXT
 *         -Wl,--allow-shlib-undefined -Wl,--disable-new-dtags -Wl,-rpath,$EXT
 *         -Bexternal/prefix/usr/lib/gcc/i686-linux-gnu/14"
 * gcc $COMMON -Llib -lCL -Wl,-rpath,$PWD/lib -o /tmp/leak_rebuilt
 * gcc $COMMON -L$HOME/working/zf_new -lCL -Wl,-rpath,$HOME/working/zf_new \
 *     -o /tmp/leak_original
 * LD_LIBRARY_PATH=external/prefix/usr/lib32 \
 *   ASAN_OPTIONS=detect_leaks=1 /tmp/leak_original
 * LD_LIBRARY_PATH=external/prefix/usr/lib32 \
 *   ASAN_OPTIONS=detect_leaks=1 /tmp/leak_rebuilt
 *
 * Verified 2026-01-02 (session 21): both leak 75,776 bytes in 4
 * allocations, all inside clCopyMesh. Reconstruction is faithful.
 */
/* A/B leak oracle: exercise clCopyMesh exactly the way
 * xg_topology_copy does (defaulted dst, src with NULL texcoords /
 * edgeflags, 2048 vertices), then clean up everything we can reach.
 * Whatever LSAN still reports is what clCopyMesh itself lost. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <cl.h>

int main(void)
{
    CLmesh* src = clDefaultMesh(clNewMesh());
    CLmesh* dst = clDefaultMesh(clNewMesh());
    unsigned int i;

    src->num_vertices = 2048;
    src->vertices = (CLvertex*) malloc(2048 * sizeof(CLvertex));
    src->colours  = NULL;
    src->normals  = NULL;
    src->texcoords = NULL;   /* the two suspected leak branches */
    src->edgeflags = NULL;
    src->num_primitivesets = 0;
    src->primitivesets = NULL;
    for (i = 0 ; i < 2048 ; i++)
    {
	src->vertices[i].x = src->vertices[i].y = src->vertices[i].z = (float)i;
    }

    clCopyMesh(dst, src);

    /* reachable cleanup: if clCopyMesh kept the buffers, these free them;
     * anything it dropped on the floor is now unconditionally leaked */
    clDeleteMesh(src);
    clDeleteMesh(dst);

    printf("done\n");
    return 0;
}
