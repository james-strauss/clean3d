/*
 * clmodel.c / clcontext.c content management (reconstructed; kept in
 * one file until the original file split is confirmed - originals were
 * clmodel.c and clcontext.c).
 *
 * Proven pattern for all five Add functions:
 *   - NULL arguments -> return -1 (0xffffffff)
 *   - dedup by pointer identity -> return existing index
 *   - otherwise append the pointer via realloc(+1 element) and return
 *     the new (old-count) index.  The container takes ownership: the
 *     stored object is deleted when the container is cleared.
 */
#include <stdlib.h>
#include <cl.h>

#define CL_ADD_BODY(field_count, field_array, ret_type)                 \
    unsigned int i;                                                     \
    if (container == NULL || object == NULL)                            \
    {                                                                   \
        return -1;                                                      \
    }                                                                   \
    for (i = 0; i < container->field_count; i++)                        \
    {                                                                   \
        if (container->field_array[i] == object)                        \
        {                                                               \
            return (int) i;                                             \
        }                                                               \
    }                                                                   \
    container->field_count++;                                           \
    container->field_array = ret_type realloc(container->field_array,   \
        container->field_count * sizeof(container->field_array[0]));    \
    container->field_array[container->field_count - 1] = object;        \
    return (int) (container->field_count - 1)

int clModelAddMesh(CLmodel* container, CLmesh* object)
{
    CL_ADD_BODY(num_meshes, meshes, (CLmesh**) );
}

int clContextAddMaterial(CLcontext* container, CLmaterial* object)
{
    CL_ADD_BODY(num_materials, materials, (CLmaterial**) );
}

int clContextAddTexture(CLcontext* container, CLtexture* object)
{
    CL_ADD_BODY(num_textures, textures, (CLtexture**) );
}

int clContextAddLight(CLcontext* container, CLlight* object)
{
    CL_ADD_BODY(num_lights, lights, (CLlight**) );
}

int clContextAddModel(CLcontext* container, CLmodel* object)
{
    unsigned int i;

    if (container == NULL || object == NULL)
    {
        return -1;
    }
    for (i = 0; i < container->num_models; i++)
    {
        if (container->models[i] == object)
        {
            return (int) i;
        }
    }
    container->num_models++;
    container->models = (CLmodel**) realloc(container->models,
        container->num_models * sizeof(container->models[0]));
    container->models[container->num_models - 1] = object;

    /* original behaviour unique to models: on the APPEND path (not the
     * dedup path) the context pointer cascades to the model and to every
     * mesh currently in the model */
    object->context = container;
    for (i = 0; i < object->num_meshes; i++)
    {
        object->meshes[i]->context = container;
    }

    return (int) (container->num_models - 1);
}

/* NOTE: not present in the 2007 libCL binaries (see cl.h note); API
 * generation used by later xg client code. */
void clModelRemoveMesh(CLmodel *model, unsigned int index)
{
    unsigned int i;

    if (model == NULL || index >= model->num_meshes)
        return;

    for (i = index; i + 1 < model->num_meshes; i++)
        model->meshes[i] = model->meshes[i + 1];
    model->num_meshes--;

    if (model->num_meshes == 0)
    {
        free(model->meshes);
        model->meshes = NULL;
    }
    else
        model->meshes = (CLmesh **)realloc(model->meshes,
                                           model->num_meshes *
                                           sizeof(CLmesh *));
}
