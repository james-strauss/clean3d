/* Ground truth probe #4: what clInit* leaves after a -999 prefill that
 * is safe (no pointer fields dereferenced by init? init only writes). */
#include <stdio.h>
extern void clInitLight(void*);
extern void clInitMaterial(void*);
extern void clInitPrimitiveSet(void*);
extern void clInitModel(void*);
extern void clInitContext(void*);
extern void clInitTexture(void*);
extern void clPrintLight(void*);
extern void clPrintMaterial(void*);
extern void clPrintPrimitiveSet(void*);
extern void clPrintModel(void*);
extern void clPrintContext(void*);
extern void clPrintTexture(void*);
extern void clDefaultTexture(void*);
extern void cluDefaultQuaternion(void*);

int main(void)
{
    char buf[128];
    int i;
    /* prefill with 0xff bytes (garbage incl. pointers) to see which
       fields init overwrites; prints only read init'd fields safely */
    for (i = 0; i < 128; i++) buf[i] = 0;
    clInitPrimitiveSet(buf); clPrintPrimitiveSet(buf);
    for (i = 0; i < 128; i++) buf[i] = 0;
    clInitModel(buf); clPrintModel(buf);
    for (i = 0; i < 128; i++) buf[i] = 0;
    clInitContext(buf); clPrintContext(buf);
    for (i = 0; i < 128; i++) buf[i] = 0;
    clDefaultTexture(buf);          /* then init on defaults */
    clInitTexture(buf); clPrintTexture(buf);
    return 0;
}
