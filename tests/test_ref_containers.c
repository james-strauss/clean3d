/* Probe the default values written by the clDefault and cluDefault
 * constructors.  We allocate buffers, prefill with -999, call the
 * constructor and let the library print the result. */
extern int printf(const char*, ...);
extern void* stdout;
extern int setvbuf(void*, char*, int, unsigned long);

/* No-op GL stubs: some default constructors touch display lists. */
unsigned int glGenLists(int range) { return 7; }
void glDeleteLists(unsigned int list, int range) { }
void glGenTextures(int n, unsigned int* t) { *t = 3; }
void glDeleteTextures(int n, const unsigned int* t) { }
extern void clDefaultColour(void*);
extern void clDefaultVertex(void*);
extern void clDefaultNormal(void*);
extern void clDefaultTexCoord(void*);
extern void clDefaultMatrix(void*);
extern void clDefaultImage(void*);
extern void clDefaultLight(void*);
extern void clDefaultMaterial(void*);
extern void clDefaultTexture(void*);
extern void cluDefaultQuaternion(void*);
extern void cluDefaultPlane(void*);
extern void cluDefaultSphere(void*);
extern void cluDefaultCone(void*);
extern void cluDefaultRay(void*);
extern void cluDefaultAlignedBox(void*);
extern void clDefaultPrimitiveSet(void*);
extern void clDefaultMesh(void*);
extern void clDefaultModel(void*);
extern void clDefaultContext(void*);
extern void clPrintPrimitiveSet(void*);
extern void clPrintMesh(void*);
extern void clPrintModel(void*);
extern void clPrintContext(void*);
extern void clPrintColour(void*);
extern void clPrintMatrix(void*);
extern void clPrintImage(void*);
extern void clPrintLight(void*);
extern void clPrintMaterial(void*);
extern void clPrintTexture(void*);
extern void cluPrintQuaternion(void*);
extern void cluPrintPlane(void*);
extern void cluPrintSphere(void*);
extern void cluPrintCone(void*);
extern void cluPrintRay(void*);
extern void cluPrintAlignedBox(void*);

static void prefill(float* p, int n)
{
    int i;
    /* Zero, not -999: clDefault* deletes old contents first, so any
     * pointer fields must be NULL to avoid a free() of garbage. */
    for (i = 0; i < n; i++) p[i] = 0.0f;
}

#define DEFAULT(fn, prn, bytes) do { \
    float buf[(bytes) / 4]; \
    printf("--- %s ---\n", #fn); \
    prefill(buf, (bytes) / 4); \
    fn(buf); \
    prn(buf); \
} while (0)

int main(void)
{
    setvbuf(stdout, (void*)0, 1, 1024); /* line-buffer so a crash doesn't lose output */
    DEFAULT(clDefaultColour, clPrintColour, 16);
    DEFAULT(clDefaultMatrix, clPrintMatrix, 64);
    DEFAULT(clDefaultImage, clPrintImage, 20);
    DEFAULT(clDefaultLight, clPrintLight, 104);
    DEFAULT(clDefaultMaterial, clPrintMaterial, 76);
    DEFAULT(clDefaultTexture, clPrintTexture, 40);
    DEFAULT(cluDefaultQuaternion, cluPrintQuaternion, 16);
    DEFAULT(cluDefaultPlane, cluPrintPlane, 16);
    DEFAULT(cluDefaultSphere, cluPrintSphere, 16);
    DEFAULT(cluDefaultCone, cluPrintCone, 28);
    DEFAULT(cluDefaultRay, cluPrintRay, 24);
    DEFAULT(cluDefaultAlignedBox, cluPrintAlignedBox, 24);
    DEFAULT(clDefaultPrimitiveSet, clPrintPrimitiveSet, 12);
    DEFAULT(clDefaultMesh, clPrintMesh, 56);
    DEFAULT(clDefaultModel, clPrintModel, 12);
    DEFAULT(clDefaultContext, clPrintContext, 32);
    return 0;
}
