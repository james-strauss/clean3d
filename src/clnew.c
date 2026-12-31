/*
 * clnew.c - allocation (reconstructed)
 *
 * Verified semantics: clNew* performs a bare malloc of the object size
 * with NO initialisation.  Callers combine clNew with clDefault (heap)
 * or use a plain struct plus clInit / clDefault.
 */
#include <stdlib.h>
#include <cl.h>

CLcolour* clNewColour(void)       { return (CLcolour*) malloc(sizeof(CLcolour)); }
CLvertex* clNewVertex(void)       { return (CLvertex*) malloc(sizeof(CLvertex)); }
CLnormal* clNewNormal(void)       { return (CLnormal*) malloc(sizeof(CLnormal)); }
CLtexcoord* clNewTexCoord(void)   { return (CLtexcoord*) malloc(sizeof(CLtexcoord)); }
CLedgeflag* clNewEdgeFlag(void)   { return (CLedgeflag*) malloc(sizeof(CLedgeflag)); }
CLmatrix* clNewMatrix(void)       { return (CLmatrix*) malloc(sizeof(CLmatrix)); }
CLimage* clNewImage(void)         { return (CLimage*) malloc(sizeof(CLimage)); }
CLtexture* clNewTexture(void)     { return (CLtexture*) malloc(sizeof(CLtexture)); }
CLlight* clNewLight(void)         { return (CLlight*) malloc(sizeof(CLlight)); }
CLmaterial* clNewMaterial(void)   { return (CLmaterial*) malloc(sizeof(CLmaterial)); }
CLprimitiveSet* clNewPrimitiveSet(void)
{
    return (CLprimitiveSet*) malloc(sizeof(CLprimitiveSet));
}
CLmesh* clNewMesh(void)           { return (CLmesh*) malloc(sizeof(CLmesh)); }
CLmodel* clNewModel(void)         { return (CLmodel*) malloc(sizeof(CLmodel)); }
CLcontext* clNewContext(void)     { return (CLcontext*) malloc(sizeof(CLcontext)); }
