/*
 * cluread.c - CLU binary read (raw struct dumps; same convention as
 * the libCL read family, verified by disassembly of the originals).
 */
#include <stdio.h>
#include "cl.h"
#include "clu.h"

int cluReadQuaternion(CLUquaternion* q, FILE* fp)
{
    return fread(q, 1, sizeof(CLUquaternion), fp) * 1 > sizeof(CLUquaternion) - 1;
}

int cluReadPlane(CLUplane* p, FILE* fp)
{
    return fread(p, 1, sizeof(CLUplane), fp) * 1 > sizeof(CLUplane) - 1;
}

int cluReadSphere(CLUsphere* s, FILE* fp)
{
    return fread(s, 1, sizeof(CLUsphere), fp) * 1 > sizeof(CLUsphere) - 1;
}

int cluReadCone(CLUcone* c, FILE* fp)
{
    return fread(c, 1, sizeof(CLUcone), fp) * 1 > sizeof(CLUcone) - 1;
}

int cluReadRay(CLUray* r, FILE* fp)
{
    return fread(r, 1, sizeof(CLUray), fp) * 1 > sizeof(CLUray) - 1;
}

int cluReadAlignedBox(CLUalignedbox* b, FILE* fp)
{
    return fread(b, 1, sizeof(CLUalignedbox), fp) * 1 > sizeof(CLUalignedbox) - 1;
}
