# Clean3D reconstruction — findings

Sources of evidence:

- `/home/james/working/zf_new/libCL.so` / `libCLU.so` / `libCLIO.so`
  (28 Mar 2007, ELF32 i386, **not stripped** — full `.symtab`, original
  object file names preserved).
- Call sites in `/home/james/working/zf_new` (Zyberflux game) and
  `/home/james/working/xg` (eXperimental Geometry library + demos).
- Runtime probes against the original libraries (see `tests/`).
- `zf_new/zyberflux.nfo` names the project **Clean3D**, `www.onetwenty.org`
  (same site as XG).

## Library file map (from .symtab FILE entries)

| lib | original source files |
|-----|----------------------|
| libCL   | clclear.c clcontext.c clcopy.c cldefault.c cldelete.c climage.c clinit.c clmesh.c clmodel.c clnew.c clprint.c clread.c clrender.c clstate.c clwrite.c |
| libCLU  | clucolour.c clucopy.c cludefault.c cludelete.c clumaths.c clumesh.c clumodel.c clucontext.c clunew.c cluprint.c cluset.c cluread.c cluwrite.c clurender.c |
| libCLIO | clio.c cliointernal.c clio3ds.c clioobj.c clioply.c cliozfx.c clioply2.c cliotest.c clioheightmap.c cliopng.c cliojpeg.c cliotga.c |

API inventory: `docs/api_CL.txt` (151 fns), `docs/api_CLU.txt` (165),
`docs/api_CLIO.txt` (48).

## Verified struct layouts (32-bit; sizes = malloc sizes in constructors)

Field order and names proven by fill-with-1..N probe (`tests/test_ref_layouts.c`)
read back through the reference `*Print*` functions:

```
CLvertex      { float x, y, z }                                  12
CLnormal      { float i, j, k }                                  12
CLtexcoord    { float s, t }                                      8
CLcolour      { float r, g, b, a }                               16
CLmatrix      { float m00,m01,m02,m03, m10,..., m33 }            64
              (memory order = row-index-major; print walks columns)
CLedgeflag    unsigned char                                       1
CLimage       { GLuint width, height; GLenum format, type; void* data }  20
CLlight       { GLuint id; CLcolour ambient, diffuse, specular;
                GLfloat position[4]; CLnormal spot_direction;
                GLfloat spot_exponent, spot_cutoff,
                        constant_attenuation, linear_attenuation,
                        quadratic_attenuation; GLuint display_list } 104
CLmaterial    { GLuint face; CLcolour ambient, diffuse, specular,
                emission; GLfloat shininess; GLuint display_list } 76
CLtexture     { CLimage image; GLenum min_filter, mag_filter,
                wrap_s, wrap_t; GLuint texture_object }           40
CLUsphere     { CLvertex origin; float radius }                  16
CLUcone       { CLvertex origin; CLnormal direction; float half_angle } 28
CLUplane      { float a, b, c, d }                               16
CLUray        { CLvertex origin; CLnormal direction }            24
CLUquaternion { float x, y, z, w }                               16
CLUalignedbox { CLvertex min, max }                              24
```

Containers (opaque to clients; layouts still recovered via probe):

```
CLprimitiveSet { GLenum mode; GLuint num_indices; GLuint* indices }  12
  default: mode = GL_TRIANGLES (4)
CLmesh  { CLcontext* context; CLcolour* colour;      /* TODO semantics */
          GLuint material_index, texture_index;   /* default 0xFFFFFFFF */
          GLenum texture_env_mode;                /* default GL_MODULATE 0x2100 */
          GLuint num_vertices;  CLvertex* vertices; CLcolour* colours;
          CLnormal* normals; CLtexcoord* texcoords; CLedgeflag* edgeflags;
          GLuint num_primitivesets; CLprimitiveSet* primitivesets;
          GLuint display_list }                                       56
CLmodel   { CLcontext* context; GLuint num_meshes; CLmesh** meshes }  12
CLcontext { GLuint num_materials; CLmaterial** materials;
            GLuint num_textures;  CLtexture**  textures;
            GLuint num_lights;    CLlight**    lights;
            GLuint num_models;    CLmodel**    models }               32
```

`CLUbox` (zf_heightmap.c local `struct CLUbox`) has width/height/depth/
origin accessors identical in name to `cluAlignedBox*` — likely the same
type with a different tag; verify when implementing.

## Default values (probe: `tests/test_ref_defaults.c`)

- CLcolour: (1,1,1,1). CLmatrix: identity.
- CLimage: 2x2, GL_RGBA (0x1908), GL_UNSIGNED_BYTE (0x1401), data alloc'd
  by clInitImage; **clDefault* deletes old contents first** (verified:
  freeing a garbage data pointer crashed).
- CLlight: id = GL_LIGHT0 (0x4000); ambient (0,0,0,1); diffuse/specular
  (1,1,1,1); position (0,0,1,**0**) [sic]; spot_direction (0,0,-1);
  exponent 0; cutoff 180; atten (1,0,0); display_list 0.
- CLmaterial: face = **GL_FRONT (0x404)** — NOT GL_FRONT_AND_BACK (0x408)
  as one might assume; ambient (0.2,0.2,0.2,1);
  diffuse (0.8,0.8,0.8,1); specular/emission (0,0,0,1); shininess 0.
- CLtexture: default image as above; min/mag = GL_NEAREST (0x2600);
  wrap = GL_REPEAT (0x2901); texture_object 0.
- CLUquaternion (0,0,0,1); CLUplane (0,0,1,0); CLUcone direction (0,0,1)
  half_angle 0; CLUray direction (0,0,1); alignedbox min=max=0.
- Containers: CLprimitiveSet mode GL_TRIANGLES; CLmesh material/texture
  index 0xFFFFFFFF, texture_env_mode GL_MODULATE, colour via
  clDefaultColour; CLmodel/CLcontext zero counts + NULL arrays.

## ABI / semantics notes (from disassembly)

- cdecl; returns in eax; floats passed on stack; float return via x87 st0
  promoted to double (e.g. cluVertexDistance returns double-adjusted float).
- Math ops are in-place with destination first and return dst, e.g.
  `cluVertexAdd(dst, src)`, `cluSetVertex(v,x,y,z)` (verified by oracle).
- `clNew*` for SCALAR types (colour, vertex, normal, texcoord, edgeflag,
  matrix) = malloc(size) only, NO initialisation.
  For COMPOUND types (image, texture, light, material, mesh, model,
  primitiveset, context) = malloc(size) + the matching `clInit*` when
  malloc succeeded (proven from every clNew* prologue in the 2007 lib
  — an early "bare malloc for all" assumption was corrected during
  phase 2 when the oracle diff exposed uninitialised-field luck).
- Reference libraries DT_NEEDED only libc — GL/GLU/image symbols are
  expected from the linking program (zf links SDL/GL/jpeg/png itself).

## Compatibility surface (what must match)

Clients embed by value ONLY the math/value structs and `CLlight`
(zf ships `CLlight light0, light1` in its own structs). All containers
are pointer-only. So header-level compatibility needs exact layouts for
the types listed above and free rein inside containers, provided the API
behaves the same.

## Gaps / open issues

0. **Central register of original bugs/quirks reproduced faithfully:
   see `docs/QUIRKS.md`** (IDs referenced throughout this file and the
   source comments; fix-up strategy in QUIRKS.md section 6).

1. Full signature recovery for all 364 exports (names known, types
   inferred). Next: per-family probes like the ones in `tests/`.
2. `libCLUT` (4th lib, `clut.h`) needed by xg demos only — no binary
   survives at all; must be reconstructed purely from call sites
   (motion/zoom globals, render_axis/cone/sphere/string, callbacks).
3. Render functions (`clRenderMesh` etc.) need a real GL context for
   oracle work; later phase (OSMesa / softpipe 32-bit).
4. `clModelRemoveMesh` used by xg demo is absent from the 2007 lib —
   client code postdates these binaries; newer API generation unknown.
5. File formats: 3DS/OBJ/PLY/PLY2/ZFX/TGA/JPEG/PNG parsers all live in
   libCLIO disassembly; heavy reverse-engineering ahead, mitigated by
   the 43 MB of assets in zf_new/data for round-trip testing.
6. Original build: `gcc -m32` on 2007-era Fedora gcc 3.4.3. Modern gcc
   -m32 works here (`apt install gcc-multilib libc6-dev-i386` done);
   our libCL/libCLU have DT_NEEDED libc only, matching the originals
   (GL/GLU/image symbols resolve from the client program).
7. `cluSetRay` internals (3 internal calls) still unreproduced.
8. xg's `CLUbox` local alias vs `CLUalignedbox` unverified.

## Reference-oracle harness (works today, no dev packages needed)

Phase 1 (value/resource/utility families) is now implemented in `src/`
and verified output-equivalent: `make && make -C tests equiv-check`.

```
cd tests && make            # builds 32-bit tests against the original .so
make test                   # runs oracle tests
make equiv-check            # our libCL/libCLU vs originals, diff stdout
```

## Phase 2 findings (mutators, state, containers)

Verified in `tests/equiv_mutators.c` (oracle vs reconstruction, stdout
diff with `%p` pointers masked; both batteries green as of this commit):

- Feature state: single int mask, **initial value 0xFFFFFFFF** (all
  bits enabled; an earlier 0x000A0012 guess was wrong — measured via
  clIsEnabled over all 32 bits). clEnable=OR, clDisable=AND-NOT,
  clIsEnabled returns 0/1.
- Feature flags: 0x1 LIGHT? 0x2 MATERIAL 0x4 TEXTURE 0x8 COLOURS
  0x10 MATERIAL_INDEX 0x20 TEXTURE_INDEX 0x40 TEXTURE_ENV
  0x80/0x100/0x200/0x400/0x800 vertex/normal/colour/texcoord/edgeflag
  arrays 0x1000 MESH_DISPLAY_LIST 0x2000 (CLU render) 0x10000 VERBOSE.
- `clMeshAddVertex(mesh, vertex, colour, normal, texcoord, edgeflag)`
  (6 args!): grows every existing attribute array by exactly one
  element via realloc; the first vertex only allocates arrays whose
  argument is non-NULL; later vertices default-fill slots when the
  argument is NULL for an existing array. Returns the new index.
- `clMeshRemoveVertex`: shift-with-one-overread (faithful), then
  unconditional decrement + shrink-realloc of non-NULL arrays even
  when index >= num_vertices. Returns 1.
- `clMeshOpaque/clMeshTranslucent` are PREDICATES over the mesh alpha
  source chosen by enabled feature bits (TEXTURE_INDEX gates first;
  a mesh with texture_index != -1 reports both opaque AND translucent
  - original quirk). Material alpha read via
  context->materials[material_index]->diffuse.a.
- `clMeshAddPrimitiveSet` / `clModelAddMesh` / `clContextAdd*`:
  NULL args -> -1; dedup by pointer identity -> existing index;
  otherwise append via realloc(+1) -> new index. No copies made.
- `clContextAddModel` uniquely (append path only) sets
  model->context = container AND every mesh currently in the model.
- Print functions return int (1 ok / 0 on printf error). Formats now
  fully recovered including non-empty arrays: header + "[\n ", items
  joined " , " style (separator printf(", ") before each later item),
  "]\n" close. clPrintModel prints the closing "}" ONLY on the
  non-empty path; clPrintContext likewise ends "}\n" separately.
- clPrintContextSummary prints ONLY materials:
  "context has %u materials\n" + " - material %u : %p\n" per item.
- clPrintModelSummary per mesh:
  "mesh %u has %u verts (%u zero)\t%u colours(%u zero)\t%u normals (%u zero)\t%u texcoords (%u zero), tex_index %u\n"
  with zero-counts = components-all-0.0f counts; quirk: the normals
  "zero" count is never computed (present count printed twice).
- clPrintPrimitiveSet indices: "indices = [%u, " (item0), "%u, "
  (middle), "%u]\n" (last); empty: "indices = [(empty)]\n".
- `clDelete*` frees the struct itself: never call on stack objects
  (use clClear*). This bit us once ("free(): invalid pointer" in BOTH
  oracle and reconstruction - identical wrong-use, identical crash).

## Phase 2b findings (deep copies) — including a real 2007 bug

- Whole clCopy* family: NULL in either argument -> NO writes, return
  NULL (yes, NULL - also for the scalar copies; phase 1 had this
  wrong and was corrected).
- Compound copies call clClear*(dst) first, then deep-copy, return dst
  (except clCopyContext: it only CLEARS dst, allocates a NEW context,
  deep-copies src into it, and returns the new one).
- Array copies allocate by COUNT regardless of the source pointer;
  if the allocation succeeds but the source array is NULL, the fresh
  buffer is LEAKED and the destination field is set to NULL.
- display_list is reset to 0 by mesh/light/material copies;
  texture_object reset to 0 by texture copy; clCopyTexture additionally
  re-runs clCopyImage over the already word-copied embedded image -
  freeing the aliased source buffer via the inner clClearImage and
  then memcpy-ing from the freed pointer (2007 use-after-free, kept).
- **REAL ORIGINAL BUG (proven, reproduced faithfully):** clCopyMesh
  allocates edgeflags with malloc(num_vertices * sizeof(CLedgeflag))
  but fills it with memcpy(dst, src, num_vertices * sizeof(CLcolour))
  - a 16x heap overflow. The original aborts inside malloc
  ("assertion failed: old_top...") when this is exercised; the
  reconstruction reproduces the exact same overflow (see
  src/cl/clcopy.c). Client programs copying meshes with edgeflags on
  2007-era glibc lived with silent heap corruption.
- clInit* family is all-ZERO (probe-confirmed against originals,
  closing a phase-1 TODO). Apparent "default values" observed in
  oracle heap chunks were Mesa's own malloc'd gl_light default
  structs being recycled by clNew* - cross-library heap roulette;
  batteries must fully initialise copy sources via clDefault*.
- clCopyModel deep-copies meshes (clNewMesh + clCopyMesh per item);
  clCopyContext deep-copies materials/textures/lights/models the same
  way.

## Phase 2c: binary IO (clRead*/clWrite*) + init/default corrections  ✅

### Wire format (confirmed byte-identical by battery, pointers masked)
Raw struct blobs + owned arrays (see src/cl/clwrite.c header comment).
All 48 io functions verified against oracle: file bytes match exactly
modulo embedded raw pointer words; rc + round-trip prints identical.

Quirks reproduced faithfully:
* clWriteContext: header-write failure SKIPS all stages and returns 1;
  materials stage is a DO-WHILE (materials[0] written even when
  num_materials==0; NULL materials then faults - same in original).
* clWriteMesh/clWritePrimitiveSet/etc: unchecked or unconditional fwrites.
* clReadMesh forces context=NULL, display_list=0; clReadModel forces
  context=NULL; clReadTexture forces texture_object=0.
* clReadLight/clReadMaterial reset display_list=0 after the blob read.
* clReadColour result ignored by clReadMesh.
* Read functions store NULL for zero-count arrays; Mesh/Model/Context
  attribute/item arrays allocated from the read counts (pointer words
  in the file are discarded).
* Return convention everywhere: bytes_read*nmemb > size-1 (unsigned).

### MAJOR correction: clInit* are MINIMAL stores (disassembly truth)
Earlier "init zeroes everything" was a fresh-heap artifact. Actual:
* clInitMaterial    : display_list=0 ONLY
* clInitLight       : display_list=0 ONLY
* clInitPrimitiveSet: num_indices=0, indices=NULL; mode UNTOUCHED
* clInitImage       : width,height,data; format/type UNTOUCHED
* clInitTexture     : InitImage + texture_object; filters UNTOUCHED
* clInitMesh        : skips texture_env_mode; mat/tex index = -1
* clInitModel/Context: all fields
(clNewX = malloc + clInitX confirmed by disassembly for all 8 types;
 garbage in untouched fields leaks into files/prints identically in the
 original - reproduced.)

### clImage* metric tables (disassembly)
clImagePixelSize: 0x1900/02/03/04/05/06/09->1, 0x1907->3, 0x1908->4,
0x190a->2, 0x1a00 -> -1 SILENT; else error+return (unsigned)-1.
clImageElementSize: 0x1400/01/03->1 (0x1403=1 is an original bug),
0x1402->2, 0x1404/05/06->4, 0x1a00->1, else error+(unsigned)-1.
Error reporter style (used library-wide):
  fprintf(stderr, "%s:%u:%s() : ERROR : ", file, line, func);
  fwrite(msg, 1, len, stderr);
DefaultImage = clear + 2x2 RGBA8 white/red/green/blue checker.

### CLmaterial/CLlight default field layout reconfirmed
material = {face=GL_FRONT(0x404), ambient 0.2x3+1, diffuse 0.8x3+1,
specular/emission 0+1, shininess 0, display_list 0};
light = {id=GL_LIGHT0, ambient{0,0,0,1}, diffuse/specular white,
position(0,0,1,0), spot_dir(0,0,-1), exponent 0, cutoff 180,
attenuation (1,0,0), display_list 0}.

Battery status: values OK; mutators OK (states verts ps cont pred copies io).

## Phase 3: GL-bound libCL complete (mock-GL trace equivalence) ✅

All 14 remaining libCL functions implemented; libCL now exports every
symbol of the original (only _init/_fini stubs excluded).

Verification: tests/mockgl.c + tests/mockglu.c build a recording mock
libGL.so.1/libGLU.so.1 (deterministic FNV hashes of buffer contents,
counter-based glGen* ids). The same battery (tests/equiv_gl.c) is linked
against original vs reconstructed libCL; GL call traces diff CLEAN
(incl. stderr), rc 0/0. make -C tests equiv-gl.

Semantics + quirks transcribed from disassembly:
* clUpdateLight/Material: display-list compile (GL_COMPILE) when feature
  on (lazy glGenLists); when off glDeleteLists(dl,1) UNCONDITIONALLY
  (even dl==0) then clear.
* clLoadLight: glCallList if dl else direct glLightfv x10.
* clLoadMaterial/glMaterialfv x4 + glMaterialf(SHININESS), face field as
  target; clUpdateMaterial compiles the same 5 calls.
* clUpdateTexture: genTextures lazily, bind, push CLIENT_PIXEL_STORE,
  glPixelStorei(0xcf5,1)  <-- original uses 0xcf5, NOT
  GL_UNPACK_ROW_LENGTH (0xcf2) - reproduced literally;
  4x texparam; upload: (min_filter - GL_NEAREST) <= 1 unsigned ->
  glTexImage2D(target,0,GL_RGBA hardwired,w,h,0,format,type,data),
  else gluBuild2DMipmaps(...); pop. Feature off:
  glDeleteTextures(1,&obj); obj=0.
* clLoadTexture: obj!=0 -> glBindTexture(obj); else bind 0 + upload
  (object stays 0).
* clDrawImage: glDrawPixels(w,h,format,type,data).
* clRawSetupMesh: per feature bit AND array non-NULL:
  0x80->GL_VERTEX_ARRAY glVertexPointer(3,FLOAT,0);
  0x200->COLOR(4); 0x100->NORMAL; 0x400->TEXCOORD(2);
  0x800->EDGE_FLAG; else glDisableClientState.
* clRawRenderMesh: glPushAttrib(GL_CURRENT_BIT); colour->glColor4fv;
  material/texture via context arrays (index!=-1, no bounds check);
  glTexEnvf(2200,2300,(float)texture_env_mode); glDrawElements per ps;
  glPopAttrib.
* clRenderMesh: dl ? glCallList : pushClientAttrib(2)+setup+render+pop.
* clRenderMeshVisible(mesh, visible): same state upload, then per ps
  visibility grouping with jump-table groups: LINES=2, TRIANGLES=3,
  QUADS=4, POINTS/LINE_LOOP/LINE_STRIP/T_STRIP/T_FAN/QUAD_STRIP=1,
  mode>8 = whole draw if visible[i][J] where J is the LEFTOVER group
  counter from the previous ps's loop (faithful uninitialised-carry
  quirk - confirmed by trace diff!). Group j drawn iff visible[i][j].
* clUpdateMesh: feature 0x1000; pushClientAttrib(2)+setup OUTSIDE the
  list compile (pointers baked into the list), glEndList, pop.
  Off: glDeleteLists unconditional + clear.
* clUpdateModel/clRenderModel: per mesh; clUpdateContext: materials,
  textures, lights, models in that order (count-gated).
* clPrintEnum(value): prints the BYTE at the address four times
  (labelled 0..3, LSB-first binary, tab separated) - the original never
  indexes past byte 0; returns 1.
* clDefaultImage: 2x2 RGBA white/red/green/blue checker (was missing
  the pixel data entirely - fixed, hash-verified).

## Phase 4 addendum — the x87 poison mystery (RESOLVED)

The battery's NaN frustum planes in the ORACLE were NOT algorithmic:
the original `cluVertexDifference` **returns a float** (magnitude of
`*dst - *a`; it never writes dst and ignores b — it is implemented as
`CLnormal tmp; cluNormalDifference(&tmp, dst, a); return
cluNormalMagnitude(&tmp);`).  Our header declared it `CLvertex*`, so the
test caller never popped st(0); the leaked value shifted every later
x87-relative computation in `cluMatrixTransform` until the stack
overflowed and produced NaN planes.  A C-level canary bisect
(statement-by-statement frustum probe) pinpointed the leaking call.

Verified generator-handler facts (jump table: ebx=0x98E4, entries at
0x8680, sign-extended offsets):
- GL_TRIANGLES  -> 0x55A4: step 3, (i,i+1,i+2) natural
- GL_TRIANGLE_STRIP -> 0x54AD: step 1, flip byte: odd faces swap b/c
- GL_TRIANGLE_FAN -> 0x566A: step TWO (quirk), (0,i,i+1)
- GL_QUADS -> 0x53D2: step 4, ONE triangle (i,i+1,i+2) added to all four
- GL_QUAD_STRIP -> 0x5358: SKIPPED entirely (quirk)
- GL_POLYGON -> 0x5309: ONE triangle from indices[0],[1],[2] (the b-vertex
  is &vertices[indices[1]] — earlier misread as &vertices[num_indices]),
  added to all indexed vertices
- cluSetNormalTriangle: d1=a-b, d2=a-c; if |d1|==0 or |d2|==0 returns
  WITHOUT writing n (stale preserved); else n = d1 x d2 (unnormalised)
- cluModelWidth/Height/Depth = hi - lo (positive); earlier lo-hi reading
  was wrong (disproved by live oracle once the crash-free run reached it)

Battery status: stdout diff = 2 lines (1-ULP x87 intermediates in the
matrix-orientation m00/m22 entry), stderr identical, and BOTH binaries
abort with identical output prefix — the 2007 heap corruption
(cluMeshRemoveUnusedVertices) reproduces faithfully in the rebuild.
