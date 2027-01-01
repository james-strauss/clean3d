/* mkxgm: generate a small valid .xgm for the xg demo viewers using the
 * xg library's own writer.  Builds a tetrahedron CLmodel by hand in the
 * same shape clio loaders produce, then xg_model_build + xg_model_write.
 * Purpose: end-to-end testing of xgmread -> topology -> render. */
#include <xg.h>

int main(int argc, char **argv)
{
    CLcontext *context;
    CLmodel *model;
    CLmesh *mesh;
    CLprimitiveSet *ps;
    XGModel *xgmodel;
    FILE *file;

    CLvertex vertices[4] = {
        {  0.0f,  1.0f,  0.0f },
        { -1.0f, -1.0f, -1.0f },
        {  1.0f, -1.0f, -1.0f },
        {  0.0f, -1.0f,  1.0f }
    };
    unsigned int indices[12] = {
        0, 1, 2,
        0, 2, 3,
        0, 3, 1,
        1, 3, 2
    };

    if (argc < 2)
    {
        printf("usage: mkxgm <output_xgm_filename>\n");
        return 1;
    }

    context = clDefaultContext(clNewContext());
    model = clDefaultModel(clNewModel());

    mesh = clDefaultMesh(clNewMesh());

    mesh->num_vertices = 4;
    mesh->vertices = (CLvertex *) malloc(4 * sizeof(CLvertex));
    memcpy(mesh->vertices, vertices, 4 * sizeof(CLvertex));

    
    mesh->normals = (CLnormal *) malloc(4 * sizeof(CLnormal));
    {
        int i;
        for (i = 0; i < 4; i++)
        {
            mesh->normals[i].i = vertices[i].x / 1.7320508f;
            mesh->normals[i].j = vertices[i].y / 1.7320508f;
            mesh->normals[i].k = vertices[i].z / 1.7320508f;
        }
    }

    
    mesh->colours = (CLcolour *) malloc(4 * sizeof(CLcolour));
    {
        int i;
        for (i = 0; i < 4; i++)
        {
            mesh->colours[i].r = 1.0f; mesh->colours[i].g = 0.5f;
            mesh->colours[i].b = 0.2f; mesh->colours[i].a = 1.0f;
        }
    }

    ps = clDefaultPrimitiveSet(clNewPrimitiveSet());
    ps->mode = GL_TRIANGLES;
    ps->num_indices = 12;
    ps->indices = (unsigned int *) malloc(12 * sizeof(unsigned int));
    memcpy(ps->indices, indices, 12 * sizeof(unsigned int));
    mesh->primitivesets = (CLprimitiveSet **) malloc(sizeof(CLprimitiveSet *));
    mesh->primitivesets[0] = ps;
    mesh->num_primitivesets = 1;

    clModelAddMesh(model, mesh);

    

    xgmodel = xg_model_default(xg_model_new());
    xg_model_build(xgmodel, model, XG_COST_METRIC_TRIANGLE_QUALITY);

    file = fopen(argv[1], "wb");
    if (file == NULL)
    {
        printf("cant open %s\n", argv[1]);
        return 1;
    }
    xg_model_write(xgmodel, file);
    fclose(file);

    printf("wrote %s\n", argv[1]);
    return 0;
}
