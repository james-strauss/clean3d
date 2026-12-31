/* Layout probe: fill fixed-size buffers with recognisable floats and let
 * the reference libraries print their interpretation of every field.
 * Sizes taken from the clNew / cluNew constructor malloc sizes. */
extern int printf(const char*, ...);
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

static void fill(float* p, int n)
{
    int i;
    for (i = 0; i < n; i++) p[i] = (float)(i + 1);
}

#define PROBE(fn, bytes) do { \
    float buf[(bytes) / 4]; \
    printf("--- %s (%d bytes) ---\n", #fn, bytes); \
    fill(buf, (bytes) / 4); \
    fn(buf); \
} while (0)

int main(void)
{
    PROBE(clPrintColour, 16);
    PROBE(clPrintMatrix, 64);
    PROBE(clPrintImage, 20);
    PROBE(clPrintLight, 104);
    PROBE(clPrintMaterial, 76);
    PROBE(clPrintTexture, 40);
    PROBE(cluPrintQuaternion, 16);
    PROBE(cluPrintPlane, 16);
    PROBE(cluPrintSphere, 16);
    PROBE(cluPrintCone, 28);
    PROBE(cluPrintRay, 24);
    PROBE(cluPrintAlignedBox, 24);
    return 0;
}
