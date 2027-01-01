# Phase 5 — libCLIO reconstruction (recon complete, implementation starting)

## Scope reality
Clients (zf_new, xg) use ONLY: clioLoadModel (32x, all .3DS), clioLoadTexture
(8x, .PNG), clioLoadImage (4x), clioEnable/Disable(CLIO_VERBOSE).
=> clio internal structs are FREE to design; observable behaviour = returned
CLmodel/CLtexture/CLimage + stdout/stderr. Battery = load every asset in
zf_new/data and diff clPrint dumps of the returned CLmodel.

## Library facts
- libCLIO.so links ONLY libc (hand-rolled PNG/TGA; NO libjpeg/libpng/zlib).
- Feature mask: single uint32 at vaddr 0xC304, **initial value 0x4728203a**
  (NOT 0xFFFFFFFF like CL/CLU).  clioEnable |= f, clioDisable &= ~f,
  clioIsEnabled(f) = (mask & f) != 0.  Flags used internally: 0x1 =
  CLIO_VERBOSE (assumed), also 0x4, 0x20, 0x70 (0x70 at error reporter
  helper @0x1ee2).  Default mask bit0 = 0 => verbose off by default.
- clioSaveImage = 10-byte STUB (disassemble exactly).
- clioTestContext/Mesh/Model = sanity checkers; TestModel(model) checks all
  mesh[i]+0 == model+0 and TestMesh passes; when a mesh fails: if verbose
  prints "%s : %s %u"-style note, result=0 either way.
  TestMesh(CLIOMesh): passes if +0x24 (primset) NULL; requires +0xc != -1;
  then reads offsets 0x2c/0x30 — BEYOND the 0x28 malloc of clio_new_mesh
  (faithful heap-overread quirk!).
- "loaded model did not pass model test" warning string at 0x9F60 (verbose).

## Function inventory (addr size name)
clio.c:        0x26e8  32 clioEnable | 0x2708 28 clioDisable | 0x2724 32 clioIsEnabled
               0x2744 472 clioLoadImage | 0x291c 10 clioSaveImage(stub) | 0x2928 113 clioLoadTexture
               0x299c 1382 clioLoadModel (ext dispatch: cl|3ds/3DS|obj/OBJ|ply/PLY|zfx/ZFX
                 + strcmp ply2-ish pair; IsEnabled(1) guards between)
               0x2f04 117 clioLoadHeightmap
cliointernal:  0x2f7c clio_new_mesh = malloc(0x28)
               0x2f9c clio_default_mesh: +0=-1, +4=byte0, +8=-1, +0xc..0x20=0,
                          +0x24 = clNewPrimitiveSet()+clDefaultPrimitiveSet
               0x31bc clio_delete_mesh: free +0x10, +0x18, +0x20;
                          clDeletePrimitiveSet(+0x24); free struct
               0x3208 clio_new_model = malloc(0x2c); default = all zero
               0x34c0 clio_delete_model: free +4(str); loop over +8 count:
                          arrays +c/+10/+14 realloc'd per add; +18/+20 loop
                          (+1c count); then free +28 array
               0x3650 cliomodel_add_cliomesh(model, m): ++ +0x24, realloc
                          +0x28 array (4/entry), store at [count-1]
               0x3690 cliomodel_add_material(model, a, b, c?): ++count@+8,
                          realloc +c (from +c ptr!), +10, +14 arrays
               0x3010 clio_print_mesh (425B): calls clPrintColour/TexCoord/
                          PrimitiveSet; ERROR strings about intermediate format
               0x3288 clio_print_model (567B): prints del->vertices/
                          materials/meshes/material_texture_indices/
                          material_names lines
               0x3794 clio_peek_char(f): ftell/fgetc/fseek-restore/return
               0x37dc clio_get_file_string(f, out): 1-byte freads until NUL,
                          cap 0x95 iterations; NUL included
               0x3834 clio_fgets(f, out): 1-byte freads; \n ends (stored as
                          \n); \r + peek \n consumes pair; cap 0x94 -> NUL;
                          EOF -> NUL
               0x38d0 get_8_bits_big_endian(FILE*) -> fread(&c,1,1) int
               0x38f8 get_16_bits_big_endian(FILE*, u16* out) byteswapped,
                          returns out
               0x3944 get_16_bits_little_endian(u16* out, FILE*) direct fread
               0x396c get_32_bits_little_endian(u32* out, FILE*) direct
               0x3994 get_32_bits_big_endian(FILE*, u32* out) swapped, ret out
               0x39ec clio_string_substring(s, start, end): len=end-start,
                          malloc(len+2) (quirk), strncpy(dst, s+start,
                          len+1), dst[len+1]=0, return dst; NULL->NULL;
                          printf warning if len+1==0
               0x3a70 clio_string_duplicate(s): NULL->NULL else malloc+copy
               0x3ac4 clio_translate_model (1321B!)  ** CORE **
               0x3ff0 clio_print_byte
formats:       0x4048 clio_load_3DS (5874B!!) + 0x573c read_face(549B)
               0x5964 clio_load_OBJ (4893B)
               0x6c84 clio_load_PLY (3272B)
               0x794c clio_load_ZFX (3445B)
               0x86c4 clio_load_PLY2 (983B)  <- smallest, good starter
               0x8dc0 clio_build_heightmap (1630B)
               0x9420 clio_load_PNG (789B)   <- NOT full PNG?! verify
               0x9738 clio_load_JPEG (645B)  <- probably unsupported stub
               0x99c0 get_packet_type / 0x99d0 decode_rle_packet /
                 0x9a70 decode_raw_packet / 0x9b10 read_packet (TGA RLE)
               0x9b9c clio_load_TGA (662B)
               0x8a9c/0x8c24/0x8d10 clioTestMesh/Model/Context

## Error/format strings recovered so far
0x9F60 '%s() : WARNING : loaded model did not pass model test\n' (exact fmt TBD)
0x9F88 '%s() : translate intermediate structure into clean format\n'
0x9FC4 '%s() : delete intermediate structure\n'
0x9FEC '%s() : ERROR : no intermediate model for model type requiring intermediate format\n'
0xA040 '%s() : ERROR : model translation failed\n'
0xA06C '%s() : ERROR : model format unknown.\n'
0xA094 'could not load heights image for map'
print_mesh strings: 'sh->primitiveset', 'sh->textured = GL_TRUE/GL_FALSE'
clio_load_TGA prints: '%s() : bpp = %d', '%s() : descriptor = %d'-style (TBD)

## cliomodel struct (0x2c bytes, inferred)
+0x00 int    ? (mesh-consistency key used by TestModel)
+0x04 char*  name (freed)
+0x08 int    num_materials
+0x0c void** materials      (realloc-grown)
+0x10 void** material_names (parallel)
+0x14 void** material_tex?  (parallel)
+0x18 void*  ? ; +0x1c count ; +0x20 ptr  (delete loops over these)
+0x24 int    num_meshes
+0x28 cliomesh** array (4-byte entries)

## cliomesh struct (0x28 bytes)
+0x00 int (-1)   +0x04 byte(0)   +0x08 int (-1)
+0x0c int (=-1? default 0)  +0x10 ptr(freed)  +0x14 ?
+0x18 ptr(freed) +0x1c ?  +0x20 ptr(freed)
+0x24 CLprimitiveSet* (owned; new'd in default)

## Implementation order
1. cliostate (Enable/Disable/IsEnabled + mask default 0x4728203a)
2. clioutils (peek/string/fgets/bits/print_byte) + battery (synthetic files)
3. clioobjects (new/default/print/delete/add)
4. cliotest (TestMesh/TestModel/TestContext incl. overread quirk)
5. clioload dispatch (LoadModel ext switch, LoadImage, LoadTexture,
   SaveImage stub, LoadHeightmap)
6. clioply2 (smallest loader) + clio_translate_model + 3DS test harness
7. clioobj, clioply, cliozfx
8. clio3ds (biggest) — battery: missile1.3DS 2KB first, then all 38 models
9. cliotga (+packet fns), cliopng, cleojpeg (stub-verify)
10. heightmap (build_heightmap 1630B)

## Test assets
zf_new/data/models: 38 .3DS (missile1.3DS = 2099B smallest, battery.3DS 4012B)
zf_new/data/textures: 70 PNG, 24 TGA.  heightmaps present.
zf extension refs: models .3DS only; textures .PNG; screendump .jpg (save path
is stub? verify clioSaveImage).

## ABI fix discovered during Phase 5 (affects libCL too!)
ALL clInit*/clDefault*/clClear*/clCopy* family functions RETURN their
first argument (disasm: `mov %esi,%eax` / `mov %edx,%eax` before ret).
cl.h/clinit.c/cldefault.c/clclear.c updated from `void` to returning
the pointer. clcopy.c was already correct. Verified by clio_default_mesh
doing `mov %eax,0x24(%esi)` after clDefaultPrimitiveSet.

## CLIOMesh/CLIOModel corrected semantics (from print/test/delete fns)
CLIOMesh +0x0c = num_vertices (face indices count), +0x10 = unsigned*
face vertex indices, +0x14 = num_colours, +0x18 = CLcolour** array,
+0x1c = num_texcoords, +0x20 = CLtexcoord* (values).
CLIOModel +0x00 num_vertices, +0x04 CLvertex** , +0x18 char*
texture_path, +0x20 char** texture_paths.
TestModel is type-agnostic: words at +0 ("context"), +4 (count), +8
(array); called with intermediate models during load and (via
TestContext) with clean CLmodels.
TestMesh compares primitive-set indices against mesh->+0x14 (the
num_COLOURS field - faithful 2007 bug) and walks a nonexistent
"primitivesets" array at mesh+0x2c/+0x30 (heap overread quirk).

## Notes
- Battery runs need `setarch linux32 -R` for determinism when outputs
  embed raw heap addresses (mutators). Earlier greens were lucky.
- libCLU/libCLIO now link with NO NEEDED beyond libc, no SONAME:
  exact match to the originals.
- clio_print_model uses 'model->...' labels... NOT: it prints
  'del->...' prefixes (debug leftovers); Test fns print 'model->...'.

## libpng/libjpeg dependency (clio_load_PNG/CLIJPEG)
libCLIO imports png_create_read_struct/png_read_png/... (libpng-1.2 era)
and jpeg_CreateDecompress/... (libjpeg-62 era) with NO DT_NEEDED: they
resolve at runtime from libraries the *client* loads.  On a modern box
with libpng16 the ORIGINAL clio_load_PNG prints
"clio_load_PNG() : ERROR : Could not create libpng read struct"
(libpng16 rejects ver-string "1.2.8") and LoadImage falls back to the
pre-created clDefaultImage(clNewImage()) 2x2 image.  Reproduced by
linking ours against libpng16 with the same hardcoded 1.2.8 string.

## clioLoadImage dispatch (decoded @0x2744)
image = clDefaultImage(clNewImage());
dot = strrchr(name,'.'); lowercase/UPPERCASE ext:
  png -> clio_load_PNG(image, name)   [in-place fill, (image,name) order!]
  jpg -> clio_load_JPEG(image, name)
  tga -> clio_load_TGA(image, name)
  else printf("clioLoadImage() : ERROR : image format unknown.\n")
return image (ALWAYS the pre-made image, even on error!).

## clioLoadTexture (decoded @0x2928)
img = clioLoadImage(name); if (!img) return NULL;
tex = clInitTexture(clNewTexture());
tex->+0x14 = 0x2703; +0x18 = 0x2601; +0x1c = 0x2901; +0x20 = 0x2901;
cluSetTextureImage(tex, img); clDeleteImage(img); return tex;

## CLtexture layout CONFIRMED by hex-dump probe (0x28 bytes)
image(0x14: w,h,format,type,data*), min@0x14, mag@0x18, f1c@0x1c,
f20@0x20, texture_object@0x24.
clDefaultTexture sets min=mag=0x2600 (GL_NEAREST) and f1c=f20=0x2901
(GL_MODULATE - sic, NOT GL_REPEAT; earlier GL_REPEAT guess was wrong;
it escaped the values battery because clDefaultTexture touches GL).

## probe-clioload results (TGA + texture battery)
24 TGAs + PNG behaviour, per-file oracle-vs-rebuild:
- ALL 32/24-bit TGAs + all PNGs (identical libpng-import failures) match
  byte-for-byte, including the LoadTexture GL call trace under mock GL.
- 3 files diverge (END_PLA2/START_P2/WAS2 .TGA): all are 8-bit (bpp=8 ->
  element size 1) "fake-RLE" files where the ORIGINAL leaks *uninitialised
  stack bytes* (decode_raw/rle 'pixel' locals, bytes 1..2) into the image.
  The residue value differs per call history (0x00 in one file, 0x55 in
  another) - pure UB; unreproducible at source level.  Accepted divergence.
- LoadTexture on ammo_drone/AMMO_DRO.TGA heap-corrupts and aborts
  (rc 134) identically on both builds; battery runs one file per process.
- clio_load_TGA prints ENTRY/EXIT unconditionally here because
  clIsEnabled(0x10000) is on by default (CL mask = 0xFFFFFFFF).

## clioLoadModel @0x299c structure (fully mapped, not yet implemented)
model = clioLoadModel(CLcontext* ctx @0x8, const char* name @0xc)
  dot = strrchr(name,'.');  ext = dot+1;  handled=0; inter=NULL
  'cl'/'CL'  : fopen(name,"rb"); clReadContext(f); fclose; handled=1
               (returns context-dump; -0x29 flag marks it)
  '3ds'/'3DS': clio_load_3DS(name)  [returns CLIOModel*]
  'obj'/'OBJ': clio_load_OBJ(name)
  'zfx'/'ZFX': clio_load_ZFX(name)
  'ply'/'PLY': strcmp(ext,"ply2\0\0")-style 5-byte repz-cmpsb compare at
               -0x2228/-0x2223 selects clio_load_PLY2(name) vs
               clio_load_PLY(name)  [both take filename ONLY, return CLIOModel*]
  unknown    : printf("%s() : ERROR : model format unknown.\n", "clioLoadModel")
  common tail (inter != NULL):
    verbose ? printf("%s() : translate intermediate structure into clean format\n", f)
    clean = clio_translate_model(ctx, inter)   [2 args! ctx first]
    if !clean -> error path 0x2ede
    verbose ? printf("%s() : delete intermediate structure\n", f)
    clio_delete_model(inter)
    for i < clean->num_meshes: if (clean->meshes[i]->+0x20 != NULL) -> 0x2eb7
        (large texture/material resolution block - TODO decode)
    if (!clioTestModel(clean)) { if verbose: WARNING 'loaded model did
        not pass model test'; }   [and 0x2d33 verbose branch re-tests]
    ... context registration block at 0x2ba8.. TODO

## clio_translate_model(ctx, inter) @0x3ac4 (1321 B)  TODO next
## clio_load_3DS @0x4048 (5874 B) + read_face @0x573c  TODO next
## clio_build_heightmap @0x8dc0, clioLoadHeightmap @0x2f04  TODO later

## Session state snapshot (end of this session)
Batteries: values OK | mutators OK | gl OK | clu 2-line 1-ULP | probe-clio OK
| probe-clioload: 3 known-UB 8-bit TGA diffs, rest OK.
Implemented: full libCL + libCLU + libCLIO core/state/objects/testers/
printers/image-loaders. Missing: clioLoadModel, clio_translate_model,
clio_load_3DS/OBJ/PLY/PLY2/ZFX, clio_build_heightmap, clioLoadHeightmap.
Clients use ONLY clioLoadModel(.3DS)+clioLoadTexture(TGA/PNG)+LoadImage.
=> next critical path: translate_model -> load_3DS -> LoadModel -> battery
   on 38 .3DS models (missile1.3DS 2KB first).

## Session 6 checkpoint (model pipeline)
DONE since last checkpoint:
- clio_load_PLY2 @0x86c4 -> src/clio/clioply2.c  [oracle-verified incl. its
  NULL face-pointer crash; .ply2 end-to-end aborts inside
  clio_delete_model on both builds (material_names NULL) - faithful]
- clio_translate_model @0x3ac4 -> src/clio/cliotranslate.c [ctx,inter -> CLmodel]
- clioLoadModel @0x299c -> src/clio/cliomodel.c  [.cl path byte-identical
  incl verbose; unknown-format path identical; verbose logging identical]
- clioTestMesh rewritten (type-agnostic slots 0x0c/0x14/0x24/0x2c/0x30;
  two error strings swapped to correct conditions; bounds loop uses the
  *primitivesets* slots that only CLmesh actually populates)
- clioTestModel confirmed already-faithful (null-context print not a
  failure; unconditional invalid-context printf)
- clReadContext back-patches context into models AND meshes (6f70/6f7e)
- header fixes: CLIOMesh.colours inline CLcolour*; CLIOModel.vertices
  flat CLvertex*; loaders take filename only (ZFX takes ctx) and return
  CLIOModel* (ZFX returns CLmodel* straight into the post-stage)
- src/clio/cliostubs.c: clio_load_3DS/OBJ/PLY/ZFX = return NULL placeholders

NEXT SESSION - critical path (only real assets are 3DS):
1. clio_load_3DS @0x4048 (5874B) + read_face @0x573c (549B), source file
   name 'clio3ds.c' (from error reporter string at ebx-0x1c35).
   Verbose strings at 0xa3a4.. 'File length = %ld', 'Texture path =%s',
   '%u polys in mesh', 'num_texcoords = %u', '(0x4D4D) MAIN CHUNK START',
   '%ld/%ld : chunk_id = 0x%x, chunk_length = %ld', '(0x4120) FACES CHUNK
   END'; WARNING strings for 0x4140 TEXCOORDS chunk near 0x552c.
   Full annotated disasm saved: /tmp/load3ds.asm (rebuild with the
   python snippet in git history if lost; ebx = 0xc0e0).
   Test assets: zf_new/data/models/missile1.3DS (2099B), battery.3DS.
2. clio_load_ZFX @0x39?? (3445B) takes (ctx,name), builds CLEAN model.
3. clio_load_OBJ @0x5964(4893B) / clio_load_PLY @0x6?? (3272B) after.
4. Model battery: clioLoadModel on 38 .3DS -> print full CLmodel trees
   (vertices/meshes/ps + stderr logs) oracle vs new, one file per proc.
5. clio_build_heightmap/clioLoadHeightmap; then libCLUT.

---

## Session 8 checkpoint — clio_load_3DS COMPLETE (76/76 battery)

`src/clio/clio3ds.c` now passes the full model battery: 38 .3DS files x {verbose
trace, quiet data dump via /tmp/tr2.c probe printing materials, context
textures incl. image format/type, per-mesh vertices/texcoords/colours,
primitive-set index lists} = 76/76 byte-identical vs the oracle, including
the previously failing UB files (12clearing_ring etc.).

### Hard-won 3DS facts (all verified with an fseek-tracing LD_PRELOAD shim)

- **Two passes with DIFFERENT dispatch tables.**
  pass 1 (counting): handles only 0x4120 (+poly count), 0x4000 (name
  string), 0x4100 (mesh++), 0x4110 (vertex count +=), 0x4130 (name string +
  face-table count), 0x3D3D/0x4D4D (descend, consume nothing), 0xA200
  (texture++), 0xAFFF (material++). EVERYTHING ELSE = default
  fseek(chunk_length-6).
  **The pass-1 blob skips have NO -6**: 0x4110 seeks n*12, 0x4120 n*8,
  0x4130 n*2 (the handler jumps into the middle of the default fseek
  argument sequence, skipping its `sub $6`).
- pass 2 (filling): full handler set as reconstructed; state chunks
  0xA010-0xA050 consume NOTHING (colour_type only); 0x0011 reads exactly 3
  bytes (rgb/255 -> ambient/diffuse/specular by colour_type 1/2/3, alpha
  forced 1.0, emission reset to (0,0,0,1)); 0x0030 reads u16 percent:
  state4 shininess=pct/100*128, state5 shininess*=pct/100,
  state6 diffuse.a=1-pct/100; bad state prints and exit(1).
  0x0002/0x0100 = verbose prints + fseek(4); 0x4150 = prints +
  skip(len-6); 0x4160/0x4165 = plain default skip (no prints).
- 0x4130 = string, u16 count, gather ps indices from the private face
  scratch (written by pass-2 0x4120, faces stored as 3 u32),
  mesh->vertices = identity range from model->num_vertices.
- 0x4140 guard: `num_meshes >= total_meshes` (from -0x48 saved after
  pass 1) -> warn + skip.
- fopen failure: prints "clio3ds.c(119)" style line and returns NULL.
- fclose failure prints "clio3ds.c(664)".

### Other session-8 changes

- `mock/imagemocks.c` + mock/libpng16.so.16 + mock/libjpeg.so.62: mock
  image libraries (identical early-return behavior on both sides; the
  original libCLIO has NO DT_NEEDED for libpng/libjpeg - clients supply
  them; undefined-symbol death on PNG textures is thus identical too).
- cliotranslate.c: added the verbose "add model to context" print.
- cliostubs.c reduced to OBJ/PLY/ZFX only.
- `tests/Makefile`: mock target now builds image mocks.

### Remaining Phase 5
- clio_load_OBJ / clio_load_PLY / clio_load_ZFX (still stubs).
- clioLoadHeightmap + clio_build_heightmap.
- libCLUT reconstruction.

---

## Session 9 checkpoint — heightmap loader + 8-bit TGA stack-residue mystery

### clioLoadHeightmap / clio_build_heightmap (src/clio/clioheight.c) — DONE

Fully reconstructed from disassembly + black-box fitting:

- signature `CLmodel* clioLoadHeightmap(CLcontext*, const char*)`
  (header was wrong: returned CLimage*; fixed).
- build phase uses **static scratch slots** (gp+0x270..0x290): image ptr,
  num heights, heights array, clDefaultNormal() normal, and float consts
  (10.0, 2.0, 10.0).  All progress printed UNCONDITIONALLY (no IsEnabled
  guard); the heights sub-phase prints under the name "create_heights".
- heights[i] = (signed char)data[i*element_size] * (1/256) * 2.0.
- vertex grid: outer loop bound = image WIDTH, inner = HEIGHT (swapped);
  vertex idx = j*width + k; out-of-range -> prints
  `get_array_index(k, j) : ERROR : about to return IDX, but num_heights is N`
  and exit(1)  (=> width > height images always die; width <= height fine).
- x = k*10/width - 5 ; z = j*10/width - 4 ; y = heights[idx].
  (fitted from 2000-sample vertex check on a 512x512 oracle dump: exact.)
- texcoords: s = k/(height-1), t = j/(width-1); malloc is n*12 (over-sized
  for 8-byte texcoords - faithful quirk).
- primitive set: mode = GL_TRIANGLES; num_indices = 6*(w-1)*(h-1);
  per cell (i<w-1, j<h-1): indices (tl, br, tr, tl, bl, br).
- then clMeshAddPrimitiveSet / clModelAddMesh / clContextAddModel /
  cluMeshGenerateNormals; 'primitive_count' printed at the end.

New battery `make probe-height`: 24 TGA assets, full vertex + index dumps
+ texcoord samples = **24/24 identical** (heap-garbage heights included!).

### 8-bit TGA 'unsure' path: the 0x55 leak explained (src/clio/cliotga.c)

decode_raw_packet/decode_rle_packet read the per-pixel temp with
`fread(1, element_size, local)`; for element_size < 3 the UNWRITTEN high
bytes leak into the image.  The residue is whatever stack value last
occupied the slot: read_packet's own fread pushed the **FILE* pointer**
there, so leaked bytes 1..3 are FILE-pointer bytes (0x55/0x56 at 32-bit
PIE heaps - the long-sought '0x55 pattern').  Modelled as
`memcpy(pixel, &file, 4)` before fread.  This made the three 8-bit TGAs
that were previously filed as 'irreproducible UB' (WAS2.TGA etc.)
byte-identical: PROBE-CLIOLOAD now 94/94 files (was 91/94).

Also confirmed: original TGA calloc is calloc(w*h*element_size, 1) and
8-bit files hit 'Image has N bytes per pixel, unsure' but STILL return
the image with calloc'd buffer + leak-filled pixel data.

### Full battery status after session 9
equiv-check OK, equiv-gl OK, equiv-clu OK, probe-clio OK,
probe-clioload OK (94 files), probe-height OK (24 files).

## Session 10: clio_load_OBJ + the normalise-precision fix

### clio_load_OBJ (src/clio/clioobj.c) - COMPLETE, 22/22 byte-identical

Three-pass text loader with persistent static counters (0x228..0x248):
face_seen, mtl_seen, mesh_vertex_base, num_vertices, num_normals,
num_texcoords, num_meshes, num_tris, num_quads, line_count.

* pass 1: pure counting; creates the CLIOMeshes (defaulted, textured=0,
  material_index=0, texture_index=-1, primitiveset mode=GL_TRIANGLES).
* pass 2: materials (mtllib/usemtl) + ps->num_indices counting +
  ps->indices mallocs.
* pass 3: vertex fill (sscanf "v %f %f %f") + face fill + per-mesh
  vertex-array finalisation (mesh->vertices[j] = base + j).

read_face(FILE*, CLIOModel*) (0x573c) decodes surprisingly simply:
tokenise line[1..] on space/'/''tab; strtol ONLY when the previous char
is a space (so v/vt/vn extra numbers are silently skipped); arr has 4
slots at ebp-0xc8 with the line buffer immediately after (5th+ token
clobbers the line itself - emulated with an ARR() alias macro);
arr[j]-- then arr[j]-=mesh_vertex_base; >0x989680 =>
'UNDERFLOW : vertex_indices[%u] is %u' + exit(1); n==3 stores 3 indices,
n==4 stores SIX (v0,v1,v2, v0,v2,v3 - quads are triangulated at read
time into ps->indices at slot (tris+2*quads)*3); any other n prints
'WARNING : num_vertices = %u' (model non-NULL) then
'WARNING : degenerate primitive, num_vertices = %u (%s) (%u) ' and
RETURNS (no exit).

mtl parse: fopen'd mtl file is NEVER closed (faithful fd leak).
Structure: fresh name_buf+material at 63de entry; a private inner loop
reads lines until a blank/EOF line triggers the add.  Indented lines are
SKIPPED (the space-skip result is never used - dl stays ' ').
'Ns'->strtod(line+3) shininess; 'Ka/Kd/Ks'->three strchr(' ')+1 strtod
chains; 'd'->strtod(line+2)->diffuse.a; 'n'->strcpy(name,line+7).
usemtl: strrchr(line,' ')+1, \n-trimmed, strcmp against material_names,
LAST match wins -> mesh->material_index.  Material add:
cliomodel_add_material now matches original: materials NULL =>
malloc(0x4c) (!), names/mti NULL => malloc(4), else realloc(num*4).
No materials at end => synthesised 'default' material with
ambient=(1,0,0,1) diffuse=(0,1,0,1) specular=(0,0,1,1), mti=-1, all
meshes material_index=0.

Verbose-only print quirks: '%s() : !%s!' has NO trailing newline (next
print continues on the closing '!'), while 'line_pointer=!%s!' and
'material_filename=!%s!' DO end with \n.  The four line_pointer prints
show: strchr(' ') result (with leading space!), after +1, after \n-cut,
after trailing-space-cut.  The 'mesh %u has %u faces' loop only runs in
verbose mode.

Edge cases verified identical: 5-vertex face (degenerate warning), no
slash in filename (texture_path = whole name via huge-unsigned
substring), empty OBJ (mode stays 4, nv=0 skip at 60ba), badidx
(UNDERFLOW path never fires since indices stay small).

### cluNormalNormalise / cluQuaternionNormalise: divide by the FLOAT magnitude

cluSetMatrixOrientation in the original normalises each row via
cluNormalNormalise, which divides EXTENDED values by the FLOAT-ROUNDED
magnitude (sqrt result is fstp'd to a DWORD before the fdivs).  The
battery's 90-degree axis-angle case sits exactly at a float midpoint:
extended divide -> 0x33800000 (wrong), float-rounded divisor -> value
lands above midpoint -> 0x33800001 (matches).  Fixing normalise to
`(float)((long double)v / mag_float)` (and mag>0 guard, NULL return on
zero magnitude) made EQUIV CLU byte-green for the first time.
cluSetMatrixOrientation now calls cluNormalNormalise on the three row
triples exactly like the original.

clio_fgets is (char* str, FILE* file) - confirmed by the read_face call
site push order; do not 'fix' it.

### Full battery status after session 10
equiv-check OK, equiv-gl OK, equiv-clu OK (fully byte-green now),
probe-clio OK, probe-clioload OK (94 files), probe-height OK (24 files),
probe-obj OK (22 runs: 8 crafted + 3 game models x {quiet,verbose}).

## Session 11: clio_load_PLY (src/clio/clioply.c) - COMPLETE, 22/22 byte-identical

Third loader in the family; source file 'clioply.c' (error line numbers
90/98/399 embedded in messages).  A 'default' material + names/mti
arrays + empty texture_path are pre-created before fopen.

Structure:
* magic: memcmp(first 3 bytes, "ply") -> else 'clioply.c(98)... No ply
  magic number' + return NULL (buffer+model leak).
* 'format <type> <version>' line: type tested at line+7 against
  ascii/binary_big_endian/binary_little_endian; version =
  strtod(WHOLE LINE) which ALWAYS yields 0.0 because the type token
  comes first ('PLY version is:0.000000' everywhere).
* header loop re-checks EVERY line against format/element/comment/
  end_header prefixes; 'element vertex N' / 'element face N' store the
  counts (guarded prints num_vertices=/num_faces=); 'comment' echoes
  line+8 with fmt '%s() : %s' (no \n - the line supplies it).
  strtol offsets: vertex count at line+15, face count at line+13.
* 'end of header at %ld' and 'ply file contains %u vertices, %u tris
  and %u quads' print UNCONDITIONALLY (no IsEnabled guard!).  START/END
  are guarded.
* pre-count: discards num_vertices raw lines (fgets), then reads
  num_faces lines counting (unsigned char)strtol(token)==3/4.  For
  binary: discards num_vertices*3 words then per face reads count byte
  + consumes count words.  fseek back to header end.
* MAIN READ LOOPS both start at header end: vertices read the FIRST
  num_vertices lines; faces read the NEXT num_faces lines.  Vertex
  lines whose first token strtol's to 3/4 get miscounted as faces -
  faithful and verified with the 'weird.ply'/'v3start.ply' tests.
* binary mode: fclose + freopen "rb" (both error prints UNCONDITIONAL;
  a failed fclose still continues); data is read with the BIG-ENDIAN
  readers for BOTH binary types, so binary_little_endian files load
  byteswapped garbage - matches oracle bit-for-bit.
* tris mesh (mode 4, ni=3*tris) added FIRST, quads mesh (mode 7,
  ni=4*quads, 4 raw indices per face - no triangulation!) second;
  each mesh later gets num_vertices = model nv and vertices[j] = j.
* main binary face loop does NOT consume index words when count is
  neither 3 nor 4 (the pre-pass does) - stream desync quirk kept.
* count==0 lines: pre-passes skip without consumption; final fclose
  error prints clioply.c(399).

Batteries now: equiv-check/gl/clu, probe-clio, probe-clioload(94),
probe-height(24), probe-obj(22), probe-ply(22) - all OK.

## Session 12: clio_load_ZFX (src/clio/cliozfx.c) - COMPLETE, 14/14 byte-identical

Fourth loader; source 'cliozfx.c'. TEXT format (not binary!): junk-prefixed
count lines (value after the first space), space-separated float/int lines,
geometry/material/texture sections in sequence for N objects. The model is
registered in the context; materials and default textures are added to the
context in object order; mesh->material_index = object index. Face indices
0-based, stored raw. ps->num_indices = face COUNT (rendering bug IO-31).
normals/texcoords mallocs sized by num_vertices (IO-32). Statics hold the
counts; final summary shows the last object. Gating: three different print
regimes (IO-35). Texture lines echoed after last '\\' and never loaded
(IO-34); tabs crash the parser (IO-33, tabs.zfx segfaults BOTH binaries).
Battery: probe-zfx (7 files x {quiet,verbose}).

## Session 13: libCLUT reconstruction + recovered CL_* header layer

libCLUT (the 4th lib) has NO surviving binary or header; include/clut.h +
src/clut/clut.c are reconstructed from the 37 xg demo programs that link
-lCLUT. 15 functions exported; demo usage contract (register_callbacks
before own glut funcs; translate/rotate inside glPushMatrix bracket)
honoured. NOT oracle-verifiable; new battery `make -C tests
check-xg-sources` proves all 37 demos still COMPILE (37/37).

Byproduct gold from that compile sweep - the original cl.h provided a
macro/type layer entirely absent from the binaries:
* CL_PRINTF(...) / CL_ERROR(...) variadic; CL_FUNCENTRY()/CL_FUNCEXIT()
  (gated on CL_VERBOSE; the '%s:%u:%s() : ERROR :' error-reporter style
  found throughout the 2007 libraries IS this macro; 'read_object() :
  ENTRY' traces are CL_FUNCENTRY with __FUNCTION__).
* CL_MALLOC/CL_MEMCPY wrappers; CL_PI, CL_EPSILON, CL_MAX/CL_MIN,
  CL_CROP (clamp), CL_BOOLEAN, CL_DEG2RAD/CL_RAD2DEG.
* typedef CLenum; typedef CLprimitiveset (lowercase alias, used by xg).
* cl.h must include math.h/float.h/limits.h (clients rely on it: FLT_MAX,
  UINT_MAX, sin/acos all used without their own includes).
* cluDefault* RETURN their argument (xg: x = cluDefaultSphere
  (cluNewSphere()); confirmed against libCLU disassembly mov %esi,%eax).
  Header + implementations corrected; all 9 batteries still green.
* clModelRemoveMesh: used by xg, ABSENT from 2007 libCL -> client code is
  a later API generation; added with sensible semantics (index-based).
* clut_render_ray_destination NOT in original clut.h (xgraytrace has a
  file-static version) - kept as undeclared libCLUT export only.
* include/GL/glut.h + include/GL/glu.h: minimal stand-in headers (no
  32-bit freeglut/glu-dev on this box).

zf_new compile sweep blocked on its external 2005 deps (glib headers,
FMOD3 SDK, SDL1) - an end-to-end-phase concern, not Clean3D's.

## Session 14: xg END-TO-END — real windows on real Mesa GL

32-bit runtime deps obtained by apt-get download + dpkg -x into
external/prefix (untracked, gitignored): libglut3.12 (freeglut 3.4),
libglu1-mesa, libglvnd0+libopengl0 (freeglut 3.4 needs libOpenGL.so.0),
libjpeg-turbo8 (i386 libpng16 already on system). Dev symlinks made by
hand. Link exes with -Wl,--disable-new-dtags (DT_RPATH: RUNPATH is NOT
consulted for libglut's own libOpenGL dep!) + -Wl,--allow-shlib-undefined
(libCLUT's glut refs + libCLIO's png refs intentionally unresolved at lib
link time). xwd for grabs comes from the x11-apps deb (x11-utils no
longer ships it; this ImageMagick's import lacks working X11).

cl.h include chain grew again: <assert.h> (xg.c uses bare assert()).

Built libXG.so from all 27 xg sources + linked ALL 35 demo binaries
against the reconstructed libs. Smoke: no-DISPLAY runs prove the full
ld.so chain (algorithm demos run interactive menus; param demos print
usage; render demos die only at "failed to open display").

Key discovery: xg demos consume their OWN binary format .xgm via
xg_model_read (libXG) - NOT clio loaders. (Feeding leech.obj as xgm:
both lib generations grind at 100% CPU on garbage identically.)
xgheightmap (the only .xgm writer) heap-corrupts on every TGA tried
(8bpp & 24bpp 64x64) - ORIGINALS ABORT IDENTICALLY (SIGABRT, zero
flushed output; abort message varies run to run = 2007-era bug, new
QUIRK XX-04). Workaround: tests/mkxgm.c builds a tetrahedron CLmodel in
exactly the loader-output shape and xg_model_write's it (2280 bytes).

FINAL PROOF: xgmrender /tmp/tetra.xgm on DISPLAY :0 maps a 600x600
window and RENDERS (xwd capture: center-crop mean brightness 0.287 vs
0.0 for blank; wireframe + clut stroke-font overlay alive at 3% CPU).
xgmodeltest's segfault inside xg's own xg_list_test on small models is
likewise identical across both lib generations (SAME-OUT up to crash).

freeglut 3.4 nags "missing enum handle 257/258" from xgmrender's
glutGet() - our minimal glut.h lacks two enums; harmless, TODO someday.

## Session 15: ZYBERFLUX END-TO-END - the game runs

All 53 game sources compile (glxdump excluded; needs libDevil, absent
from repos).  Zyberflux binary links and RUNS on Mesa GL: window
"The Zyber: The Flux" 800x600, ONETWENTY splash -> menu transition
observed live through the reconstructed libs.

Support artifacts now tracked under tools/zf-fmod3/ (reconstructed
fmod.h/fmod_errors.h matching the surviving 2007 libfmod.so - which is
itself FMOD 3.75, GetVersion returns exactly 3.75; zf_shim.c no-op for
the cut torpedo weapon; full build recipe).  Client bit-rot repairs
applied in ~/working/zf_new (renamed colliding kill() pair in
zf_boss_1.c/zf_droid.c - they ALSO collided with EACH OTHER at link
time, so that snapshot never built clean; restored missing ZF_TORPEDO
define; MAXFLOAT fallback in cl.h).

Library-side correction from client archaeology: cluMeshScale/
cluModelScale take a UNIFORM float (i386 pushes the same arg word three
times into cluMeshResize(sx,sy,sz) - earlier "pointer quirk" reading
wrong; battery still byte-green after the fix).  gluProject/gluUnProject
added to the minimal glu.h.

Both client projects (xg AND zyberflux) now build and run against the
reconstructed Clean3D suite.

## Session 16: zyberflux in-game PNGs - the libpng ABI wall

User played the rebuilt game: splash + menu OK, but starting a level
spammed "Application built with libpng-1.2.8 but running with 1.6.57" +
clio_load_PNG ERROR.  VERIFIED FAITHFUL: the original libCLIO.so
carries the literal "1.2.8" version string into png_create_read_struct
(.rodata) and fails IDENTICALLY on this machine - textures loaded in
2007 because libpng 1.2 was installed then.

Added PORTABILITY EXTENSION: CLIO_LIBPNG_VERSION env var overrides the
version string (default stays the faithful "1.2.8"; all batteries run
unchanged).  With CLIO_LIBPNG_VERSION=1.6.57 clioLoadTexture loads real
game PNGs (512->pow2 etc verified with a live GL context).

Side-by-side cluSetTextureImage probes surfaced two fidelity fixes:
* width/height-vs-max comparison must be UNSIGNED (i386 cmp/jbe) -
  signed vs unsigned diverges when glGetIntegerv leaves `max` as stack
  garbage (no GL context); under a real context both generations now
  produce identical results (300x200 -> 256x256, zero -> 1x1, data size
  262144).
* original performs no NULL guard (clClearImage runs unconditionally).
Also: our minimal GL/glu.h lacked gluScaleImage/gluBuild2DMipmaps
declarations (libCLU imports them!).  The earlier "garbage vs 0x0"
probe divergence was pure uninitialised-stack luck, now proven
semantically aligned.

Run the game as:  CLIO_LIBPNG_VERSION=1.6.57 ./zyberflux   (from a repo
subdirectory!)

## Session 17: forensics on the ORIGINAL 2007 zyberflux executable

~/working/zf_new/src/zyberflux is the authentic Nullarbor build
(28-Mar-2007, 198 KB, NOT stripped, GCC 3.4.6 + 4.0.3 Ubuntu mixed).
Cross-examined against the reconstruction:

* Clean3D API coverage: every cl*/clu*/clio* entry the 2007 exe imports
  exists in our rebuilt libraries - zero missing exports.
* Game function sets: 2007 symtab vs today's compiled sources =
  IDENTICAL function sets (modulo old-gcc `static.NNNN` local naming).
  The zf_new source really is the shipped tree.
* zf_torpedo: ZERO symbols in the 2007 exe, and set_weapon has NO
  callers at all - the torpedo weapon AND the keyboard weapon-changer
  postdate the binary.  Our no-op shoot_torpedo stub + unused
  ZF_TORPEDO (1<<25) define reproduce shipped behaviour exactly; the
  bit value is unobservable either way.
* kill(): exactly ONE kill symbol in 2007 -> the second one (zf_droid)
  is a post-2007 source addition; our rename repair touches nothing the
  original shipped.
* DT_NEEDED: libSDL-1.2.so.0 libjpeg.so.62 libpng12.so.0 libGL/GLU/
  glut libCL/CLU/CLIO libpthread libfmod libz libglib-2.0 - the game
  process itself carried the png/jpeg deps that resolved libCLIO's
  undefineds (the 2007-ld habit).  libpng12.so.0 no longer exists on
  this box, which is precisely why the CLIO_LIBPNG_VERSION hatch is the
  practical way to run even the faithful build today.
* The exe has no RPATH - it expects its libs on the system search path.
