/*
 * Temporary link stubs for loaders that are not reconstructed yet.
 * Each will be replaced by a real implementation and removed.
 */
#include "clio.h"

CLIOModel* clio_load_3DS(const char* filename) { (void)filename; return 0; }
CLIOModel* clio_load_OBJ(const char* filename) { (void)filename; return 0; }
CLIOModel* clio_load_PLY(const char* filename) { (void)filename; return 0; }
CLmodel* clio_load_ZFX(CLcontext* context, const char* filename)
{ (void)context; (void)filename; return 0; }
