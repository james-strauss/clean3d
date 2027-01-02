/*
 * clmesh.c - mesh mutators and predicates (reconstructed)
 *
 * Proven from disassembly of the 2007 libCL:
 *  - clMeshAddVertex takes (mesh, vertex, colour, normal, texcoord,
 *    edgeflag) and grows EVERY already-existing attribute array to
 *    num_vertices elements with realloc, one element at a time (no
 *    capacity field).  The FIRST vertex only allocates arrays whose
 *    argument is non-NULL; for LATER vertices an existing array whose
 *    argument is NULL is filled via clDefault* (which for the
 *    freshly-reallocated slot means clDefault over (uninitialised)
 *    memory - reproduced faithfully by calling the same helper).
 *  - returns the new vertex's (old-count) index.
 *  - clMeshRemoveVertex shifts X[i] = X[i+1] for i in [index,
 *    num_vertices) (one over-read, faithful), then decrements
 *    num_vertices and shrink-reallocs every non-NULL array - even
 *    when the index was out of range (faithful original quirk).
 *    Returns 1.
 *  - clMeshAddPrimitiveSet dedups by pointer identity (returns the
 *    existing index if present), else appends the pointer.  Returns
 *    the index, or 0xffffffff on NULL arguments.  It does not copy.
 *  - clMeshRemovePrimitiveSet shifts the pointer array left and
 *    shrink-reallocs; the removed set is not deleted (original leaks
 *    it if nobody else owns it - faithful).  Returns 1.
 *  - clMeshOpaque/clMeshTranslucent are predicates over the mesh's
 *    alpha source selected by the enabled feature bits; original
 *    quirk: with CL_TEXTURE_INDEX enabled and a texture_index set,
 *    BOTH return 1.
 */
#include <stdlib.h>
#include <GL/gl.h>
#include <cl.h>

bool clMeshOpaque(const CLmesh* mesh)
{
    float alpha;

    if (clIsEnabled(CL_TEXTURE_INDEX))
    {
        if (mesh->texture_index == 0xffffffff)
        {
            if (clIsEnabled(CL_MATERIAL_INDEX))
            {
                if (mesh->material_index != 0xffffffff)
                {
                    alpha = mesh->context->materials[mesh->material_index]
                                ->diffuse.a;
                    return alpha == 1.0f;
                }
            }
            if (clIsEnabled(CL_COLOURS))
            {
                if (mesh->colour != NULL)
                {
                    return mesh->colour->a == 1.0f;
                }
            }
            return true;
        }
        return true;   /* textured mesh: opaque in the original */
    }

    if (clIsEnabled(CL_MATERIAL_INDEX))
    {
        if (mesh->material_index != 0xffffffff)
        {
            alpha = mesh->context->materials[mesh->material_index]->diffuse.a;
            return alpha == 1.0f;
        }
    }

    if (clIsEnabled(CL_COLOURS))
    {
        if (mesh->colour != NULL)
        {
            return mesh->colour->a == 1.0f;
        }
    }
    return true;
}

bool clMeshTranslucent(const CLmesh* mesh)
{
    float alpha;

    if (clIsEnabled(CL_TEXTURE_INDEX))
    {
        if (mesh->texture_index == 0xffffffff)
        {
            if (clIsEnabled(CL_MATERIAL_INDEX))
            {
                if (mesh->material_index != 0xffffffff)
                {
                    alpha = mesh->context->materials[mesh->material_index]
                                ->diffuse.a;
                    return alpha != 1.0f;
                }
            }
            if (clIsEnabled(CL_COLOURS))
            {
                if (mesh->colour != NULL)
                {
                    return mesh->colour->a != 1.0f;
                }
            }
            return false;
        }
        return true;   /* textured mesh: translucent in the original too */
    }

    if (clIsEnabled(CL_MATERIAL_INDEX))
    {
        if (mesh->material_index != 0xffffffff)
        {
            alpha = mesh->context->materials[mesh->material_index]->diffuse.a;
            return alpha != 1.0f;
        }
    }

    if (clIsEnabled(CL_COLOURS))
    {
        if (mesh->colour != NULL)
        {
            return mesh->colour->a != 1.0f;
        }
    }
    return false;
}

int clMeshAddVertex(CLmesh* mesh, const CLvertex* vertex,
                    const CLcolour* colour, const CLnormal* normal,
                    const CLtexcoord* texcoord, const CLedgeflag* edgeflag)
{
    unsigned int old = mesh->num_vertices;
    unsigned int new_count = old + 1;

    mesh->num_vertices = new_count;
    mesh->vertices = (CLvertex*) realloc(mesh->vertices,
                                         new_count * sizeof(CLvertex));
    clCopyVertex(&mesh->vertices[old], vertex);

    if (new_count == 1)
    {
        /* first vertex: allocate an attribute array only when the
         * caller supplied a value for it */
        if (colour != NULL)
        {
            mesh->colours = (CLcolour*) realloc(mesh->colours,
                                                new_count * sizeof(CLcolour));
            clCopyColour(&mesh->colours[old], colour);
        }
        if (normal != NULL)
        {
            mesh->normals = (CLnormal*) realloc(mesh->normals,
                                                new_count * sizeof(CLnormal));
            clCopyNormal(&mesh->normals[old], normal);
        }
        if (texcoord != NULL)
        {
            mesh->texcoords = (CLtexcoord*) realloc(mesh->texcoords,
                                              new_count * sizeof(CLtexcoord));
            clCopyTexCoord(&mesh->texcoords[old], texcoord);
        }
        if (edgeflag != NULL)
        {
            mesh->edgeflags = (CLedgeflag*) realloc(mesh->edgeflags,
                                                new_count * sizeof(CLedgeflag));
            clCopyEdgeFlag(&mesh->edgeflags[old], edgeflag);
        }
        return (int) old;
    }

    /* later vertices: extend existing arrays, default-filling slots
     * for which no value is supplied (faithful: clDefault* runs over
     * the freshly grown slot) */
    if (mesh->colours != NULL)
    {
        mesh->colours = (CLcolour*) realloc(mesh->colours,
                                            new_count * sizeof(CLcolour));
        if (colour != NULL)
            clCopyColour(&mesh->colours[old], colour);
        else
            clDefaultColour(&mesh->colours[old]);
    }
    if (mesh->normals != NULL)
    {
        mesh->normals = (CLnormal*) realloc(mesh->normals,
                                            new_count * sizeof(CLnormal));
        if (normal != NULL)
            clCopyNormal(&mesh->normals[old], normal);
        else
            clDefaultNormal(&mesh->normals[old]);
    }
    if (mesh->texcoords != NULL)
    {
        mesh->texcoords = (CLtexcoord*) realloc(mesh->texcoords,
                                          new_count * sizeof(CLtexcoord));
        if (texcoord != NULL)
            clCopyTexCoord(&mesh->texcoords[old], texcoord);
        else
            clDefaultTexCoord(&mesh->texcoords[old]);
    }
    if (mesh->edgeflags != NULL)
    {
        mesh->edgeflags = (CLedgeflag*) realloc(mesh->edgeflags,
                                          new_count * sizeof(CLedgeflag));
        if (edgeflag != NULL)
            clCopyEdgeFlag(&mesh->edgeflags[old], edgeflag);
        else
            clDefaultEdgeFlag(&mesh->edgeflags[old]);
    }

    return (int) old;
}

/* const/bool pass: the 2007 original unconditionally returns 1
 * even for out-of-range index (QUARK CL-07 over-read/shrink quirks
 * unchanged); bool makes the always-true contract honest. */
bool clMeshRemoveVertex(CLmesh* mesh, unsigned int index)
{
    unsigned int i;
    unsigned int num = mesh->num_vertices;

    if (index < num)
    {
        for (i = index; i < num; i++)
            clCopyVertex(&mesh->vertices[i], &mesh->vertices[i + 1]);
    }
    if (mesh->colours != NULL && index < num)
    {
        for (i = index; i < num; i++)
            clCopyColour(&mesh->colours[i], &mesh->colours[i + 1]);
    }
    if (mesh->normals != NULL && index < num)
    {
        for (i = index; i < num; i++)
            clCopyNormal(&mesh->normals[i], &mesh->normals[i + 1]);
    }
    if (mesh->texcoords != NULL && index < num)
    {
        for (i = index; i < num; i++)
            clCopyTexCoord(&mesh->texcoords[i], &mesh->texcoords[i + 1]);
    }
    if (mesh->edgeflags != NULL)
    {
        for (i = index; i < num; i++)
            mesh->edgeflags[i] = mesh->edgeflags[i + 1];
    }

    num = num - 1;
    mesh->num_vertices = num;
    mesh->vertices = (CLvertex*) realloc(mesh->vertices, num * sizeof(CLvertex));
    if (mesh->colours != NULL)
        mesh->colours = (CLcolour*) realloc(mesh->colours, num * sizeof(CLcolour));
    if (mesh->normals != NULL)
        mesh->normals = (CLnormal*) realloc(mesh->normals, num * sizeof(CLnormal));
    if (mesh->texcoords != NULL)
        mesh->texcoords = (CLtexcoord*) realloc(mesh->texcoords, num * sizeof(CLtexcoord));
    if (mesh->edgeflags != NULL)
        mesh->edgeflags = (CLedgeflag*) realloc(mesh->edgeflags, num * sizeof(CLedgeflag));

    return true;
}

int clMeshAddPrimitiveSet(CLmesh* mesh, CLprimitiveSet* ps)
{
    unsigned int i;

    if (mesh == NULL || ps == NULL)
    {
        return -1;   /* 0xffffffff, per original */
    }

    for (i = 0; i < mesh->num_primitivesets; i++)
    {
        if (mesh->primitivesets[i] == ps)
        {
            return (int) i;   /* already present: dedup by pointer */
        }
    }

    mesh->num_primitivesets++;
    mesh->primitivesets = (CLprimitiveSet**)
        realloc(mesh->primitivesets,
                mesh->num_primitivesets * sizeof(CLprimitiveSet*));
    mesh->primitivesets[mesh->num_primitivesets - 1] = ps;

    return (int) (mesh->num_primitivesets - 1);
}

bool clMeshRemovePrimitiveSet(CLmesh* mesh, unsigned int index)
{
    unsigned int i;
    unsigned int num = mesh->num_primitivesets;

    if (index < num)
    {
        for (i = index; i < num; i++)
        {
            mesh->primitivesets[i] = mesh->primitivesets[i + 1];
        }
    }

    num = num - 1;
    mesh->num_primitivesets = num;
    mesh->primitivesets = (CLprimitiveSet**)
        realloc(mesh->primitivesets, num * sizeof(CLprimitiveSet*));

    return true;
}
