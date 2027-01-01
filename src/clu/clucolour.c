/*
 * clucolour.c - CLU palette generation (reconstructed).
 */
#include <stdlib.h>
#include "cl.h"
#include "clu.h"

CLcolour* cluColourGeneratePalette(int reds, int greens, int blues)
{
    CLcolour* palette;
    float rstep, gstep, bstep;
    int r, g, b;

    rstep = (reds   > 1) ? (float)(reds   - 1) : 1.0f;
    gstep = (greens > 1) ? (float)(greens - 1) : 1.0f;
    bstep = (blues  > 1) ? (float)(blues  - 1) : 1.0f;

    palette = (CLcolour*)malloc((size_t)reds * (size_t)greens *
                                (size_t)blues * sizeof(CLcolour));
    if (palette == NULL) return NULL;

    {
        CLcolour* c = palette;
        for (r = 0; r < reds; r++)
            for (g = 0; g < greens; g++)
                for (b = 0; b < blues; b++, c++)
                    cluSetColour(c,
                        (float)r * rstep,
                        (float)g * gstep,
                        (float)b * bstep,
                        1.0f);
    }

    return palette;
}
