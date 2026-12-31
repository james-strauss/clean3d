/* Proof-of-concept: validate recovered CLvertex layout and CLU math ABI
 * against the original libCL/libCLU binaries. 32-bit cdecl, cdecl floats
 * passed on the stack; no libc headers required.
 */
typedef struct { float x, y, z; } CLvertex;

extern CLvertex* clNewVertex(void);
extern void  cluSetVertex(CLvertex* v, float x, float y, float z);
extern float cluVertexDistance(const CLvertex* a, const CLvertex* b);
extern CLvertex* cluVertexAdd(CLvertex* dst, const CLvertex* src);
extern void  clPrintVertex(const CLvertex* v);

extern int printf(const char*, ...);

int main(void)
{
    CLvertex* a = clNewVertex();
    CLvertex* b = clNewVertex();

    cluSetVertex(a, 1.0f, 2.0f, 3.0f);
    cluSetVertex(b, 4.0f, 6.0f, 3.0f);

    float d = cluVertexDistance(a, b);
    printf("a   = "); clPrintVertex(a);
    printf("b   = "); clPrintVertex(b);
    printf("distance(a,b) = %f (expect 5.0)\n", d);

    CLvertex sum;
    cluSetVertex(&sum, 1.0f, 0.0f, 0.0f);
    cluVertexAdd(&sum, b);
    printf("sum   = "); clPrintVertex(&sum);
    printf("(expect {5,6,3})\n");

    return (d > 4.999f && d < 5.001f) ? 0 : 1;
}
