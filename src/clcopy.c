/*
 * clcopy.c - value type copy (reconstructed, phase 1: scalars)
 *
 * Verified semantics: NULL-safe (if dst or src NULL, no write),
 * field-wise word copy, always returns dst.
 * Resource copies (deep copy semantics) are phase 2.
 */
#include <cl.h>

CLcolour* clCopyColour(CLcolour* dst, const CLcolour* src)
{
    if (dst != NULL && src != NULL) *dst = *src;
    return dst;
}

CLvertex* clCopyVertex(CLvertex* dst, const CLvertex* src)
{
    if (dst != NULL && src != NULL) *dst = *src;
    return dst;
}

CLnormal* clCopyNormal(CLnormal* dst, const CLnormal* src)
{
    if (dst != NULL && src != NULL) *dst = *src;
    return dst;
}

CLtexcoord* clCopyTexCoord(CLtexcoord* dst, const CLtexcoord* src)
{
    if (dst != NULL && src != NULL) *dst = *src;
    return dst;
}

CLedgeflag* clCopyEdgeFlag(CLedgeflag* dst, const CLedgeflag* src)
{
    if (dst != NULL && src != NULL) *dst = *src;
    return dst;
}

CLmatrix* clCopyMatrix(CLmatrix* dst, const CLmatrix* src)
{
    if (dst != NULL && src != NULL) *dst = *src;
    return dst;
}
