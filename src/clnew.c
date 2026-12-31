/*
 * clnew.c - object construction (reconstructed)
 *
 * Proven from disassembly of the 2007 libCL:
 *  - scalar types (CLcolour, CLvertex, CLnormal, CLtexcoord,
 *    CLedgeflag, CLmatrix) : bare malloc(sizeof), NO initialisation.
 *  - compound types (CLimage, CLtexture, CLlight, CLmaterial, CLmesh,
 *    CLmodel, CLprimitiveSet, CLcontext) : malloc(sizeof) followed by
 *    the matching clInit* when malloc succeeded; NULL on failure.
 */
#include <stdlib.h>
#include <cl.h>

CLcolour* clNewColour(void)      { return (CLcolour*) malloc(sizeof(CLcolour)); }
CLvertex* clNewVertex(void)      { return (CLvertex*) malloc(sizeof(CLvertex)); }
CLnormal* clNewNormal(void)      { return (CLnormal*) malloc(sizeof(CLnormal)); }
CLtexcoord* clNewTexCoord(void)  { return (CLtexcoord*) malloc(sizeof(CLtexcoord)); }
CLedgeflag* clNewEdgeFlag(void)  { return (CLedgeflag*) malloc(sizeof(CLedgeflag)); }
CLmatrix* clNewMatrix(void)      { return (CLmatrix*) malloc(sizeof(CLmatrix)); }

#define CL_NEW_COMPOUND(type, initfn)                                   \
    type* result = (type*) malloc(sizeof(type));                        \
    if (result != NULL)                                                 \
    {                                                                   \
        initfn(result);                                                 \
    }                                                                   \
    return result

CLimage* clNewImage(void)
{
    CL_NEW_COMPOUND(CLimage, clInitImage);
}

CLtexture* clNewTexture(void)
{
    CL_NEW_COMPOUND(CLtexture, clInitTexture);
}

CLlight* clNewLight(void)
{
    CL_NEW_COMPOUND(CLlight, clInitLight);
}

CLmaterial* clNewMaterial(void)
{
    CL_NEW_COMPOUND(CLmaterial, clInitMaterial);
}

CLmesh* clNewMesh(void)
{
    CL_NEW_COMPOUND(CLmesh, clInitMesh);
}

CLmodel* clNewModel(void)
{
    CL_NEW_COMPOUND(CLmodel, clInitModel);
}

CLprimitiveSet* clNewPrimitiveSet(void)
{
    CL_NEW_COMPOUND(CLprimitiveSet, clInitPrimitiveSet);
}

CLcontext* clNewContext(void)
{
    CL_NEW_COMPOUND(CLcontext, clInitContext);
}
