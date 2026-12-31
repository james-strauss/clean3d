/* Ground truth probe #3: defaults, clear/delete semantics for value types. */
#include <stdio.h>

extern void clDefaultVertex(void*);
extern void clDefaultNormal(void*);
extern void clDefaultTexCoord(void*);
extern void clDefaultEdgeFlag(void*);
extern void clDeleteVertex(void*);
extern void clDeleteNormal(void*);
extern void clDeleteTexCoord(void*);
extern void clDeleteEdgeFlag(void*);
extern void clDeleteColour(void*);
extern void clPrintVertex(void*);
extern void clPrintNormal(void*);
extern void clPrintTexCoord(void*);
extern void clPrintEdgeFlag(void*);
extern void clPrintColour(void*);
extern void clDefaultColour(void*);

static void fill(float* p, int n){ int i; for (i=0;i<n;i++) p[i]=-999.0f; }
static void zfill(float* p, int n){ int i; for (i=0;i<n;i++) p[i]=0.0f; }

#define SEC(t) printf("=== %s ===\n", t)

int main(void)
{
    char buf[64];

    SEC("defaults: vertex/normal/texcoord/edgeflag");
    zfill((float*)buf, 12);
    clDefaultVertex(buf);  clPrintVertex(buf);
    clDefaultNormal(buf);  clPrintNormal(buf);
    clDefaultTexCoord(buf);clPrintTexCoord(buf);
    /* edgeflag: single byte; prefill 0, default, print */
    buf[0]=0; clDefaultEdgeFlag(buf); clPrintEdgeFlag(buf);

    SEC("clear after -999 fill (value keeps memory, reset to?)");
    fill((float*)buf, 3); /*n/a*/ clPrintVertex(buf);
    fill((float*)buf, 3); /*n/a*/ clPrintNormal(buf);
    fill((float*)buf, 2); /*n/a*/ clPrintTexCoord(buf);
    fill((float*)buf, 4); /*n/a*/ clPrintColour(buf);
    buf[0]=(char)17; /*n/a*/ clPrintEdgeFlag(buf);

    SEC("delete after -999 fill (what does delete leave?)");
    { void* v; void* c;
      extern void* clNewVertex(void); extern void* clNewColour(void);
      v = clNewVertex(); clDefaultVertex(v); fill((float*)v,3);
      clPrintVertex(v); clDeleteVertex(v);
      c = clNewColour(); fill((float*)c,4);
      clPrintColour(c); clDeleteColour(c); }

    SEC("defaults: matrix/plane for comparison");
    return 0;
}
