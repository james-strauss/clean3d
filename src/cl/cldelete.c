/*
 * cldelete.c - destruction (reconstructed)
 *
 * Verified semantics (from disassembly):
 *   scalar value types : clDeleteX(p) == free(p)
 *   resource types     : clClearX(p); free(p)
 */
#include <stdlib.h>
#include <cl.h>

void clDeleteColour   (CLcolour* c)   { free(c); }
void clDeleteVertex   (CLvertex* v)   { free(v); }
void clDeleteNormal   (CLnormal* n)   { free(n); }
void clDeleteTexCoord (CLtexcoord* t) { free(t); }
void clDeleteEdgeFlag (CLedgeflag* e) { free(e); }
void clDeleteMatrix   (CLmatrix* m)   { free(m); }

void clDeleteImage      (CLimage* i)        { clClearImage(i); free(i); }
void clDeleteTexture    (CLtexture* t)      { clClearTexture(t); free(t); }
void clDeleteLight      (CLlight* l)        { clClearLight(l); free(l); }
void clDeleteMaterial   (CLmaterial* m)     { clClearMaterial(m); free(m); }
void clDeletePrimitiveSet(CLprimitiveSet* p){ clClearPrimitiveSet(p); free(p); }
void clDeleteMesh       (CLmesh* mesh)      { clClearMesh(mesh); free(mesh); }
void clDeleteModel      (CLmodel* model)    { clClearModel(model); free(model); }
void clDeleteContext    (CLcontext* context){ clClearContext(context); free(context); }
