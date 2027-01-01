/*
 * cluwrite.c - CLU binary write (raw struct dumps).
 */
#include <stdio.h>
#include "cl.h"
#include "clu.h"

int cluWriteQuaternion(const CLUquaternion* q, FILE* fp)
{
    return fwrite(q, 1, sizeof(CLUquaternion), fp) * 1 > sizeof(CLUquaternion) - 1;
}

int cluWritePlane(const CLUplane* p, FILE* fp)
{
    return fwrite(p, 1, sizeof(CLUplane), fp) * 1 > sizeof(CLUplane) - 1;
}

int cluWriteSphere(const CLUsphere* s, FILE* fp)
{
    return fwrite(s, 1, sizeof(CLUsphere), fp) * 1 > sizeof(CLUsphere) - 1;
}

int cluWriteCone(const CLUcone* c, FILE* fp)
{
    return fwrite(c, 1, sizeof(CLUcone), fp) * 1 > sizeof(CLUcone) - 1;
}

int cluWriteRay(const CLUray* r, FILE* fp)
{
    return fwrite(r, 1, sizeof(CLUray), fp) * 1 > sizeof(CLUray) - 1;
}

int cluWriteAlignedBox(const CLUalignedbox* b, FILE* fp)
{
    return fwrite(b, 1, sizeof(CLUalignedbox), fp) * 1 > sizeof(CLUalignedbox) - 1;
}
