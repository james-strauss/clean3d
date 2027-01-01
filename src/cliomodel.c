/*
 * libCLIO - model loading front end.
 *
 * Reconstructed from libCLIO.so clioLoadModel @ 0x299c.
 *
 * Dispatches on the file extension (exact, case-sensitive pairs), then
 * either:
 *   .cl  - stream a whole CLcontext dump with clReadContext() and adopt
 *          context->models[0] as the result;
 *   .zfx - clio_load_ZFX() builds the clean model (and registers it)
 *          directly;
 *   otherwise - a format loader builds an intermediate CLIOModel which
 *          clio_translate_model() converts and registers.
 *
 * Post-processing common to all paths: a clioTestModel() sanity check
 * (warning only), cluModelGenerateNormals() unless some mesh already
 * has edge flags, and a final clioTestModel() check.
 *
 * Faithful quirks: no check for a missing '.' (crash by design on
 * extension-less names); a failed translation returns NULL leaking the
 * intermediate model; the intermediate model is deleted after a
 * successful translation; TestModel failure never fails the load.
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "clio.h"
#include "clu.h"

CLmodel* clioLoadModel(CLcontext* context, const char* filename)
{
    const char* ext;
    char handled = 0;
    char loaded = 0;
    CLIOModel* inter = NULL;
    CLmodel* clean = NULL;
    unsigned int i;

    ext = strrchr(filename, '.');
    ext = ext + 1;   /* the original does not check for NULL */

    if (clioIsEnabled(1))
        printf("%s() : got extension :%s\n", "clioLoadModel", ext);

    /* .cl : a whole serialised context */
    if (ext[0] == 'c' && ext[1] == 'l' && ext[2] == '\0')
    {
        FILE* file = fopen(filename, "r");
        clReadContext(context, file);
        fclose(file);
        clean = context->models[0];
        handled = 1;
    }
    else if (ext[0] == 'C' && ext[1] == 'L' && ext[2] == '\0')
    {
        FILE* file = fopen(filename, "r");
        clReadContext(context, file);
        fclose(file);
        clean = context->models[0];
        handled = 1;
    }
    else if ((ext[0] == '3' && ext[1] == 'd' && ext[2] == 's' && ext[3] == '\0') ||
             (ext[0] == '3' && ext[1] == 'D' && ext[2] == 'S' && ext[3] == '\0'))
    {
        inter = clio_load_3DS(filename);
        handled = loaded = 1;
    }
    else if ((ext[0] == 'o' && ext[1] == 'b' && ext[2] == 'j' && ext[3] == '\0') ||
             (ext[0] == 'O' && ext[1] == 'B' && ext[2] == 'J' && ext[3] == '\0'))
    {
        inter = clio_load_OBJ(filename);
        handled = loaded = 1;
    }
    else if ((ext[0] == 'p' && ext[1] == 'l' && ext[2] == 'y' && ext[3] == '\0') ||
             (ext[0] == 'P' && ext[1] == 'L' && ext[2] == 'Y' && ext[3] == '\0'))
    {
        inter = clio_load_PLY(filename);
        handled = loaded = 1;
    }
    else if ((ext[0] == 'z' && ext[1] == 'f' && ext[2] == 'x' && ext[3] == '\0') ||
             (ext[0] == 'Z' && ext[1] == 'F' && ext[2] == 'X' && ext[3] == '\0'))
    {
        clean = clio_load_ZFX(context, filename);
        handled = 1;
    }
    else if (memcmp(ext, "ply2", 5) == 0)
    {
        inter = clio_load_PLY2(filename);
        handled = loaded = 1;
    }
    else if (memcmp(ext, "PLY2", 5) == 0)
    {
        inter = clio_load_PLY2(filename);
        handled = loaded = 1;
    }

    if (!handled)
    {
        printf("%s() : ERROR : model format unknown.\n", "clioLoadModel");
        return NULL;
    }

    if (loaded)
    {
        if (inter == NULL)
        {
            printf("%s() : ERROR : no intermediate model for model type "
                   "requiring intermediate format\n", "clioLoadModel");
            return NULL;
        }

        if (clioIsEnabled(1))
            printf("%s() : translate intermediate structure into clean "
                   "format\n", "clioLoadModel");

        clean = clio_translate_model(context, inter);
        if (clean == NULL)
        {
            printf("%s() : ERROR : model translation failed\n",
                   "clioLoadModel");
            return NULL;
        }

        if (clioIsEnabled(1))
            printf("%s() : delete intermediate structure\n", "clioLoadModel");

        clio_delete_model(inter);
    }

    if (clioIsEnabled(1))
        printf("%s() : testing model\n", "clioLoadModel");

    if (!clioTestModel(clean))
    {
        if (clioIsEnabled(1))
            printf("%s() : WARNING : loaded model did not pass model "
                   "test\n", "clioLoadModel");
    }

    for (i = 0; i < clean->num_meshes; i++)
    {
        if (clean->meshes[i]->edgeflags != NULL)
            break;
    }

    if (i == clean->num_meshes)
    {
        if (clioIsEnabled(1))
            printf("%s() : generating normals\n", "clioLoadModel");
        cluModelGenerateNormals(clean);
    }

    if (clioIsEnabled(1))
        printf("%s() : testing model\n", "clioLoadModel");

    if (!clioTestModel(clean))
    {
        if (clioIsEnabled(1))
            printf("%s() : WARNING : loaded model did not pass model "
                   "test\n", "clioLoadModel");
    }

    return clean;
}
