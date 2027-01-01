/* Mock libpng / libjpeg for equivalence testing.  The originals ship
 * without DT_NEEDED entries for either library; clients provided the
 * symbols.  These mocks make both the original and the reconstruction
 * take identical early-return paths. */
#include <stddef.h>

typedef struct png_struct dummy_png_struct;
typedef struct png_info dummy_png_info;

int png_sig_cmp(void* sig, unsigned int start, unsigned int num_to_check)
{ (void)sig; (void)start; (void)num_to_check; return 0; }
void* png_create_read_struct(const char* a, void* b, void* c, void* d)
{ (void)a; (void)b; (void)c; (void)d; return NULL; }
void* png_create_info_struct(void* p) { (void)p; return NULL; }
void png_destroy_read_struct(void** a, void** b, void** c)
{ (void)a; (void)b; (void)c; }
void png_set_sig_bytes(void* p, int n) { (void)p; (void)n; }
void png_init_io(void* p, void* f) { (void)p; (void)f; }
void png_read_png(void* p, void* r, int u, void* p2)
{ (void)p; (void)r; (void)u; (void)p2; }
unsigned int png_get_IHDR(void* p, void* i, unsigned int* w, unsigned int* h,
    int* bd, int* ct, int* im, int* am, int* i16)
{ (void)p; (void)i; (void)bd; (void)ct; (void)im; (void)am; (void)i16;
  if (w) *w = 0; if (h) *h = 0; return 0; }
unsigned int png_get_rowbytes(void* p, void* i) { (void)p; (void)i; return 0; }
void** png_get_rows(void* p, void* i) { (void)p; (void)i; return NULL; }

typedef struct jpeg_error_mgr_j jpeg_error_mgr_j;
typedef struct jpeg_decompress_struct_j jpeg_decompress_struct_j;
void* jpeg_std_error(void* err) { return err; }
void jpeg_CreateDecompress(void* c, int version, size_t size)
{ (void)c; (void)version; (void)size; }
void jpeg_stdio_src(void* c, void* f) { (void)c; (void)f; }
int jpeg_read_header(void* c, int require_image)
{ (void)c; (void)require_image; return 0; }
int jpeg_start_decompress(void* c) { (void)c; return 0; }
unsigned int jpeg_read_scanlines(void* c, void** s, unsigned int n)
{ (void)c; (void)s; return 0; }
int jpeg_finish_decompress(void* c) { (void)c; return 0; }
void jpeg_destroy_decompress(void* c) { (void)c; }
