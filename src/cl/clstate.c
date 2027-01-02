/*
 * clstate.c - library enable/disable state (reconstructed)
 *
 * Proven from disassembly and an oracle probe of clIsEnabled over all
 * 32 bits: the initial mask has ALL bits set (0xFFFFFFFF).
 * clIsEnabled returns 0/1 (int).
 */
#include <cl.h>

static unsigned int cl_state = 0xFFFFFFFF;   /* original default */

void clEnable(int feature)
{
    cl_state |= (unsigned int) feature;
}

void clDisable(int feature)
{
    cl_state &= ~(unsigned int) feature;
}

bool clIsEnabled(int feature)
{
    return (cl_state & (unsigned int) feature) != 0;
}
