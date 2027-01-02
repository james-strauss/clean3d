# Clean3D — Register of original bugs & quirks

Every intentional-faithfulness decision made during the reconstruction
is recorded here in one place, so a later "cleanup pass" (a fixed
Clean3D variant) can work through this list.  IDs are stable; the
source files carry matching narrative comments (search for the
function name — tags like "faithful", "2007 bug", "sic").

Policy so far: **reproduce everything unless it aborts the test
harness on modern glibc** — deviations are listed in §6 and are few.

Categories: [CRASH] [CORRUPT] [LOGIC] [PRECISION] [LEAK] [API] [FORMAT]
[PRINT] [ODDITY]

---

## 1. libCL

### CL-01 [CORRUPT] clCopyMesh edgeflags 16x heap overflow — PROVEN BUG
`src/cl/clcopy.c`. Allocates `malloc(num_vertices * sizeof(CLedgeflag))`
but fills with `memcpy(dst, src, num_vertices * sizeof(CLcolour))` —
16 bytes/element into a 1-byte/element buffer. The original aborts
inside malloc ("assertion failed: old_top...") when exercised; our
rebuild overflows identically. Fix: memcpy the right size.

### CL-02 [CORRUPT] clCopyTexture use-after-free
`src/cl/clcopy.c`. After a struct word-copy aliases the embedded image
buffer, it runs clClearImage(dst) — freeing the *source* buffer — then
memcpy's from the freed pointer. Works on 2007 glibc by luck. Fix:
copy image before word-copying, or clone the buffer first.

### CL-03 [CORRUPT] clClear* frees owned memory but does NOT reset fields
`src/cl/clclear.c`. Double-free landmine: clear twice, or clear+print
afterwards, reads freed pointers. (clDelete* = clear + free is fine;
but clClear* on a reused struct is a trap.) Fix: NULL fields after
freeing.

### CL-04 [LOGIC] clNew* for scalar types returns uninitialised memory
`src/cl/clnew.c`. clNewColour/Vertex/Normal/Texcoord/Edgeflag/Matrix are
bare malloc, no init. Compound types DO clInit* — but the clInit*
themselves are minimal stores (CL-05), so garbage propagates into
prints and .cl files.

### CL-05 [ODDITY] clInit* are minimal stores, not zeroers
`src/cl/clinit.c` (disassembly truth; an early "all zeros" belief was a
fresh-heap artifact).
- clInitMaterial / clInitLight: `display_list = 0` ONLY
- clInitPrimitiveSet: num_indices/indices; mode untouched
- clInitImage: width/height/data; format/type untouched
- clInitTexture: InitImage + texture_object; filters untouched
- clInitMesh: skips texture_env_mode
- clNewModel etc. leak uninitialised fields into output identically to
  the original (verified). Fix: real init.

### CL-06 [CRASH] clDelete* frees the struct itself
Stack-allocated structs must use clClear*, not clDelete* — the oracle
and the rebuild crash identically when misused. Design trap worth
documenting in the fixed headers.

### CL-07 [LOGIC] clMeshRemoveVertex over-read + unconditional shrink
`src/cl/clmesh.c`. Shift loop reads one element past the end; then, even
when `index >= num_vertices`, it decrements the count and reallocs
smaller every attribute array (memory corruption by count
underflow). Returns 1 unconditionally.

### CL-08 [LEAK] clMeshRemovePrimitiveSet does not delete the removed set
`src/cl/clmesh.c`. Shifted-out CLprimitiveSet is never freed (unless the
caller happens to own it).

### CL-09 [LOGIC] clMeshOpaque and clMeshTranslucent can BOTH be true
`src/cl/clmesh.c`. TEXTURE_INDEX feature gates first; a mesh with
texture_index != -1 reports opaque and translucent simultaneously.

### CL-10 [ODDITY] clContextAddModel back-patches context pointers
`src/cl/clmodel.c`/`src/cl/clstate.c`. Only the append path sets
model->context AND every current mesh's context; later-added meshes do
not get patched. Asymmetric state coupling.

### CL-11 [CORRUPT] clWriteContext: DO-WHILE over materials
`src/cl/clwrite.c`. With num_materials==0 it still writes materials[0]
(faults if materials==NULL); a header-write failure skips all stages
yet returns 1 (success).

### CL-12 [FORMAT] .cl binary files embed raw pointer words
`src/cl/clwrite.c`/`src/cl/clread.c`. The wire format is a raw struct dump;
pointer fields are written as garbage (readers discard them). Not
portable across processes/architectures. A fixed format needs a header
+ version field.

### CL-13 [ODDITY] Read return convention `bytes_read*nmemb > size-1`
Unsigned compare quirk throughout clread.c; zero-count arrays become
NULL but are malloc'd by count.

### CL-14 [LOGIC] clImageElementSize: GL_UNSIGNED_SHORT (0x1403) -> 1
`src/cl/climage.c`. Should be 2. clImagePixelSize silently returns
(unsigned)-1 for GL_DEPTH_COMPONENT (0x1a00) but hard-errors for other
unknown enums.

### CL-15 [ODDITY] clDefaultMaterial face = GL_FRONT (0x404)
Not GL_FRONT_AND_BACK. clDefaultLight position = (0,0,1,**0**) [sic —
w=0 means directional, unusual default]. `src/cl/cldefault.c`.

### CL-16 [ODDITY] clDefaultTexture wrap_s/wrap_t = 0x2901 = GL_MODULATE
`src/cl/cldefault.c`. A texture *env* enum stuffed into wrap fields
(GL_REPEAT shares the value 0x2901, so it accidentally works).

### CL-17 [ODDITY] clDefault* deletes the struct's old contents first
Freeing a garbage-owned pointer crashes (verified on the oracle).
Combined with CL-05 (garbage fields), defaulting a freshly-malloc'd
struct is heap roulette.

### CL-18 [LEAK] clCopy* array pattern: alloc by count, leak when src NULL
> **FIXED ON MAIN (session 23)**, in place (post-freeze: the tag keeps
> the leak). The NULL source is now checked before allocating; every
> observable end-state is identical, only the leak is gone. Same block
> also carried the CL-01 defect (edgeflags malloc'd at 1 B/vertex but
> memcpy'd at 16 B/vertex, 16x heap overflow) - fixed together; the copy size is now
> `num_vertices * sizeof(CLedgeflag)`. A/B oracle INVERTED as designed:
> original libCL.so still leaks 75,776 B/4 allocs and ASAN-faults
> (heap-buffer-overflow in clCopyMesh) on the edgeflags probe, while
> the fixed build is clean on both and correct-byte (equiv batteries
> values/mutators/GL all still oracle-identical).
`src/cl/clcopy.c`. If destination alloc succeeds but the source array is
NULL, the fresh buffer is leaked and the field set NULL.
**Empirically confirmed faithful** (session 21) by A/B LeakSanitizer
oracle `tests/oracle_cl18_leak.c`: identical probe run against the
original 2007 `libCL.so` and the reconstruction leaks the identical
75,776 bytes in 4 allocations (colours+normals+texcoords+edgeflags for
a 2048-vertex mesh with those arrays NULL) - the original really does
discard every fresh buffer whose source is NULL. A CLEAN-variant fix
(free-or-skip instead of drop) is a candidate for the deferred
`CL3D_CLEAN` build, not the frozen one. Build/run recipe is in the
header comment of the oracle.

### CL-19 [API] clCopyContext returns a NEW object, not dst
`src/cl/clcopy.c`. Every other copy returns dst. Also clCopy* return NULL
when EITHER argument is NULL (including the scalar copies).

### CL-20 [LOGIC] clUpdate* delete GL objects unconditionally when feature off
`src/cl/clglstate.c`. glDeleteLists(0,1)/glDeleteTextures(&obj) called
even when the handle is 0; then the field is cleared.

### CL-21 [ODDITY] clUpdateTexture uses glPixelStorei(0xcf5, 1)
0xcf5 is NOT GL_UNPACK_ROW_LENGTH (0xcf2) — some other unpack enum.
Also upload condition is the *unsigned* range test
`(min_filter - GL_NEAREST) <= 1`. `src/cl/clglstate.c`.

### CL-22 [LOGIC] clRenderMeshVisible uninitialised group-counter carry
`src/cl/clglrender.c`. For modes > 8 the visibility lookup uses the
LEFTOVER group counter from the previous primitiveset's loop (stack
value carry); reproduced via explicit carry variable.

### CL-23 [PRINT] Printer quirks
`src/cl/clprint.c`.
- clPrintModel prints closing "}" only on the non-empty path
- clPrintModelSummary prints the normals "zero" count as the present
  count (never computed)
- clPrintEnum prints the BYTE at the enum's address 4 times — never
  indexes past byte 0; pure debug doodle, returns 1
- printers return 1/0 (printf success), not void

### CL-24 [ODDITY] Feature mask initial value 0xFFFFFFFF in libCL
vs 0x0 in libCLIO (IO-30): inconsistent defaults across libraries.

---

## 2. libCLU

### CU-01 [API] cluVertexDifference returns float, ignores its args
`src/clu/clumaths.c`. Returns the MAGNITUDE of `*dst - *a` as a float
(x87), never writes dst, ignores b. Named like a void in-place helper.
A header that says "CLvertex*" silently poisons the x87 stack of
correctly-written callers (we discovered this the hard way — it
produced NaN frustum planes via leaked st(0)).

### CU-02 [PRECISION] cluNormalNormalise / cluQuaternionNormalise
divide by a FLOAT-rounded magnitude
`src/clu/clumaths.c`. x87 computes sqrtl in extended precision but stores
it to float memory before dividing (fstp DWORD; fdiv), so results are
1-ULP off pure-extended computation. Also: zero magnitude -> returns
NULL (components untouched); NaN magnitudes pass the `<=0` test and
normalise to NaN.

### CU-03 [LOGIC] Normal-generation jump table skips/mangles modes
`src/clu/cluset.c` (cluModelGenerateNormals handlers):
- GL_TRIANGLE_FAN: steps by TWO (half the fan never gets normals)
- GL_QUADS: adds ONE triangle (i,i+1,i+2) to all four vertices —
  the second triangle (i,i+2,i+3) is missing
- GL_QUAD_STRIP: SKIPPED ENTIRELY
- GL_POLYGON: ONE fan triangle from indices 0,1,2 only
Fixing these changes lighting of existing content.

### CU-04 [LOGIC] cluSetNormalTriangle leaves stale normal on degenerates
Early-returns without writing n when either edge magnitude is 0
(computes (a-b)x(a-c), unnormalised).

### CU-05 [CORRUPT] cluMeshRemoveUnusedVertices heap corruption
The 2007 library aborts in glibc when this runs; our rebuild
reproduces the identical abort. Needs a real rewrite (see tests
equiv-clu which compares the abort text).

### CU-06 [LOGIC] cluVertexTransform is pure affine (no w divide)
3x3 + translation only; points "behind" the camera are not projected.
Mislabeled as a general projective transform. `src/clu/clumaths.c`.

### CU-07 [API] Helpers are 2-arg in-place (dst op src)
cluVertexAdd/Subtract/Scale etc. mutate dst and return it; easy to
mis-use when a 3-arg form was intended.

### CU-09 [LOGIC] cluSetConeSphereVertex NaN on light-inside-sphere
`src/clu/cluset.c`. The tangent-cone half-angle `atan2(r,
sqrt(D^2 - r^2))` needs apex distance `D >= r`; the 2007 code has no
domain check (the cluSet* convention leaves no error channel) and an
apex INSIDE the sphere yields `sqrtf(negative)` -> NaN `half_angle`.
`D == 0` additionally leaves a zero-length `direction` (via CU-02's
normalise-refusal). **DELIBERATELY PRESERVED ON MAIN** (session 23,
unlike the fixed quirks): the NaN fail-CLOSES every cone containment
test downstream (XG silhouette/shadow-volume code never falsely
claims visibility through an occluder containing the light), and any
finite clamp would unmask geometrically impossible cones as plausible
ones. Companion post-v1.0.0 ADDITION: `bool cluTestConeSphereVertex
(s, v)` (pure predicate, "tangent cone defined?") so callers can check
the domain instead of pattern-matching NaNs. Pinned by
`tests/test_cone_domain.c` (`make -C tests cone-domain`) and by the
`csvn-inside/tangent/centre` cases in the equiv-clu oracle battery.
The XG-side consequence (its C9 entry) can now be closed with an
explicit `D <= r` skip in `xg_shadow_volume_set`.

### CU-08 [ODDITY] cluDefaultPlane = (0,0,1,0) but cluSetPlane order
plane normal lives in (a,b,c) with d; cluSetAlignedBox takes two
CLvertex*, not 6 floats. Minor API drift vs the natural signatures.

---

## 3. libCLIO

### IO-01 [FORMAT] PLY: version always 0.0
`src/clio/clioply.c`. version = strtod(whole 'format ascii 1.0' line) ->
parses 'format...' -> 0.0. Every file reports "PLY version is:0.000000".
Fix: strtod(line+13ish).

### IO-02 [LOGIC] PLY: vertex and face read windows OVERLAP
Both loops start at the header end: vertices read the first
`num_vertices` lines; faces read the *next* `num_faces` lines (a
pre-scan first discards nv lines and mis-counts face-shaped vertex
lines). Any file not laid out exactly "all vertices then all faces"
loads garbage. Verified with tests/plys/weird.ply + v3start.ply.

### IO-03 [LOGIC] PLY: binary_little_endian read with BIG-ENDIAN readers
Both binary types go through clio_get_32_bits_big_endian -> little
endian files load byteswapped garbage floats. Verified bit-identical
(binbe.ply/binle.ply/quadle.ply).

### IO-04 [CRASH] PLY2: face data stored through NULL pointer
`src/clio/clioply2.c`. The parsed triples are written via an uninitialised/
NULL face pointer — loading any PLY2 with faces segfaults; faithfully
reproduced (same SIGSEGV in both binaries).

### IO-05 [LOGIC] PLY: stream desync on odd face counts (binary)
Main face loop doesn't consume index words when count != 3/4 (the
pre-pass DOES) -> every subsequent read is misaligned.

### IO-06 [PRINT] PLY: unconditional prints
'end of header at', 'ply file contains', 'close file and reopen as
binary', 'current binary file progress is', and both fclose/reopen
error prints bypass clioIsEnabled. Also 'comment' echo and some OBJ
prints lack trailing '\n'.

### IO-07 [LEAK] PLY/OBJ: leaks on error paths
model + 150-byte line buffer leak on magic/open/reopen error returns;
OBJ MTL file handle `fd` is never closed. `src/clio/clioply.c`,
`src/clio/clioobj.c`.

### IO-08 [ODDITY] PLY quads stored raw (mode GL_QUADS=7, 4 indices);
PLY triangles: one mesh, mode 4; both meshes get vertices[j]=j
identity arrays. No triangulation anywhere in PLY path.

### IO-09 [LOGIC] OBJ read_face tokenizes only after a SPACE
`src/clio/clioobj.c`. v/vt/vn and v//vn face notation silently contributes
only some numbers (slash-delimited tokens skipped when previous char
isn't a space); face indices beyond the 4th token alias the line
buffer and can corrupt the parse (stack arr[4] overlaps line_pointer).
Malformed lines risk strtol(NULL).

### IO-10 [CRASH] OBJ: negative face index -> exit(1) inside a loader
`src/clio/clioobj.c`. After `idx-- - mesh_vertex_base`, any index > 0x989680
prints UNDERFLOW and exit(1); an unknown `vX` directive line also
exit(1)s. Degenerate faces (n not 3/4) do NOT exit: they print up to
two different WARNINGs ('num_vertices = %u' and 'degenerate primitive
...') and are silently skipped, so the index buffer ends up smaller
than the file's face count implies. A malicious/malformed .obj still
kills the process.

### IO-11 [ODDITY] OBJ synthesized 'default' material is red/green/blue
No materials in file -> ambient=(1,0,0,1) diffuse=(0,1,0,1)
specular=(0,0,1,1). Loudly wrong if anything ever renders it.

### IO-12 [ODDITY] OBJ MTL parser: materials flush only on blank line/EOF
Material persists until a blank line or EOF triggers the add;
indented lines are silently skipped; usemtl matching keeps the LAST
match; fixed-offset strtol (Ns->line+3, d->line+2, n->line+7) breaks
on unusual spacing. `src/clio/clioobj.c`.

### IO-13 [ODDITY] cliomodel_add_material: first add mallocs 0x4c bytes
for materials, malloc(4) for name/index arrays, then realloc(num*4)
thereafter. Sizing is inconsistent but functional. `src/clio/cliomodel.c`.

### IO-14 [CRASH] clioLoadModel: missing '.' in filename -> crash by design
Extension scan via strrchr without NULL check. `src/clio/cliomodel.c`.

### IO-15 [ODDITY] 3DS: colour_type 4 shininess = value/100*128
magic 128 constant; type 5 scales existing shininess; type 6 inverts
into diffuse.a; any other type prints and exit(1).
`src/clio/clio3ds.c` (0x0030 handler).

### IO-16 [LOGIC] 3DS: 0x0011 RGB colour chunk resets emission alpha AND
overwrites previously-read material state in a fixed order — colour
chunks arriving out of canonical order produce different materials.
Verbose-only chunk handlers (0x0002/0x0100/0x4150) consume/skip bytes
but have no semantic effect. `src/clio/clio3ds.c`.

### IO-17 [CRASH] TGA: ALL image data parsed as RLE packets -> heap overflow
> **FIXED ON MAIN (session 23)** in place, per the plan minus the
> `CL3D_CLEAN` dual-build (obsolete since the freeze): spec-correct
> type dispatch, per-pixel clamps, element-sized writes, per-load
> state. Verified by `tests/run_tga_corpus.sh` (30-file ASAN corpus vs
> ground truth + byte-identical cross-check of 24bpp-RLE against the
> faithful 32-bit v1.0.0 build; the tag still aborts on uncompressed
> inputs as pinned). Behaviour PRESERVED at tag v1.0.0.
`src/clio/cliotga.c`. **ROOT CAUSE FULLY CHARACTERISED (session 18, ASAN):**
the packet loop (`while width*height > clio_row_cursor: read_packet`)
never checks the image `image_type`: uncompressed (type 1) streams have
no packet headers, so their first PIXEL BYTES are consumed as packet
headers; the parse free-wheels and a decode_raw/rle packet may write up
to 255 pixels (<=1 KB) PAST the calloc'd w*h*element buffer.
ASAN: heap-buffer-overflow WRITE in decode_raw_packet (cliotga.c:96),
"+3 bytes past 12288" on a 64x64x24 type-1 file; the ORIGINAL libs
corrupt identically (matrix tested over dims {8..192} x bpp {8,24,32},
square and non-square - detection varies with heap luck only).
This single bug also explains **XX-04 entirely**: xgheightmap aborts
solely for type-1 test TGAs; with properly packet-framed (type 2, even
all-raw-packet) TGAs it runs flawlessly on BOTH generations (verified:
64x64 -> valid 2.9 MB .xgm -> xgmrender renders it, mean 0.61).
Non-square RLE files (IO-17's original "24bpp double-free" symptom)
still need re-examination under the framing theory. 

### IO-18 [ODDITY] TGA: uninitialised stack residue lands in pixel data
`src/clio/cliotga.c`. decode_raw/rle_packet use a 4-byte pixel buffer but
fread only `element_size` bytes; for <3bpp the high bytes keep stale
stack content (observed: the FILE* pointer bytes). Modelled with
`memcpy(pixel, &file, 4)` so bytes match the original bit-for-bit
(WAS2.TGA etc.).

### IO-19 [LOGIC] TGA: "unsure" RLE error path continues loading anyway
The loader prints an error for odd element sizes but proceeds.
get_packet_type uses a LOGICAL shift (SHR $0x1f): negative packet
lengths become huge positive counts instead of erroring.

### IO-20 [LOGIC] clioLoadImage ALWAYS returns the pre-made defaulted
image, even when the format is unknown/missing. `src/clio/clioload.c`.

### IO-21 [ODDITY] clioLoadTexture hard-overrides 4 texture enums
min_filter=0x2703 (GL_TEXTURE_ENV! sic), mag_filter=0x2601,
wrap_s=wrap_t=0x2901 regardless of what clDefaultTexture set.
`src/clio/clioload.c`.

### IO-22 [CORRUPT] clioTestMesh is type-agnostic and over-reads
Reads raw slots (+0x0c/+0x14/+0x24/+0x2c/+0x30) of whatever object is
passed; heap overread by design. `src/clio/clioobjects.c`.

### IO-23 [ODDITY] clio_string_substring: filename without '/' ->
subtraction wraps to a huge unsigned length. Used by texture-path
splitting (dirname = everything before strrchr('/')). Also
clio_new_* texture_path derivation stores it with len+2 alloc and
terminates at dst[len+1] (an off-by-one that allocates just enough).
`src/clio/cliocore.c`.

### IO-24 [ODDITY] clio_fgets caps lines at 149 chars (fgetc loop)
Long OBJ/PLY lines split mid-token across two "lines".
`src/clio/cliocore.c`.

### IO-25 [CRASH] clioLoadHeightmap: width>height -> exit(1) via
get_array_index guard. `src/clio/clioheight.c`.

### IO-26 [LOGIC] Heightmap: swapped grid loops + wrong denominators
Vertex grid: outer loop bound = image WIDTH, inner = HEIGHT; x uses
`k*10/width-5` while z uses `j*10/width-4` (asymmetric constants -5/-4);
texcoords divide by (height-1)/(width-1) crossed. Index pattern per
cell (tl,br,tr, tl,bl,br). Static (non-reentrant) scratch storage.
Prints bypass clioIsEnabled. `src/clio/clioheight.c`.

### IO-27 [ODDITY] libCLIO feature mask initial value 0x0
Quiet-by-default (opposite of libCL, CL-24).

### IO-28 [LEAK] PNG loader leaks the FILE* (and image) on error paths
`src/clio/cliopng.c`. (Only the create_read_struct failure path is
testable without 32-bit libpng-dev; the mock-lib battery matches the
oracle byte-for-byte on it.)

### IO-29 [ODDITY] clio_translate_model passes spurious extra ignored
arguments to clNewMaterial/clNewPrimitiveSet (K&R-era call style);
failed translation returns NULL leaking everything. Vertex copies are
word-wise 3x4-byte. `src/clio/cliotranslate.c`.

### IO-30 [ODDITY] Error/diag prints embed hard-coded file:line strings
(clioply.c(90/98/399), clioobj.c line numbers, etc.) — valuable
archaeologically, brittle to maintain.

### IO-31 [LOGIC] ZFX: ps->num_indices = face COUNT, not 3×faces
`src/clio/cliozfx.c`. The mesh's single primitiveset mallocs 3×faces
index slots and fills all of them, but num_indices is set to the raw
face count — every ZFX mesh renders only its first face in GL.

### IO-32 [CORRUPT] ZFX: normals/texcoords arrays sized by the VERTEX count
normals = malloc(num_vertices*12), texcoords = malloc(num_vertices*8),
then filled with num_normals / num_texcoords entries. A file with more
normals than vertices overflows the heap. Verified via disassembly
(7cbe/7e21 use mesh->num_vertices, loops use the static counts).

### IO-33 [CRASH] ZFX: parser NULL-derefs / strtol(NULL)s on short lines
Count lines and the header REQUIRE a space (strtol(NULL) else); a
vertex line with fewer than 3 space-separated tokens segfaults
(strchr→NULL then deref) — tabs are not treated as separators
(only strchr(' ')), so tab-delimited files crash. Both binaries
crash identically (tests/zfxs/tabs.zfx).

### IO-34 [ODDITY] ZFX: texture lines are echoed, never loaded
strrchr(line,'\\')+1 is printed as 'texture filename=!%s!\n'
(unconditionally; a line without '\\' pushes (char*)1 to printf %s ->
SEGFAULT); a clDefaultTexture with no image is what actually lands in
the context. Texture ENTRY-print says 'START'.

### IO-35 [ODDITY] ZFX: print gating is a menagerie
START/END/num_*/colours/shininess/texture-filename: unconditional.
'read_object'/'read_material' ENTRY/EXIT: gated on libCL's
clIsEnabled(0x10000). 'read_texture' START/END + final per-counts
summary: gated on clioIsEnabled(1). The summary reports the LAST
object's counts (process-wide static slots, reset only at entry).

---

## 4. Cross-cutting

### XX-01 [FORMAT] All clInit*/clDefault*/clClear*/clCopy* RETURN their
first argument (x87 for none, EAX always). Non-idiomatic API surface.

### XX-02 [ODDITY] Error reporter style library-wide:
`fprintf(stderr, "%s:%u:%s() : ERROR : ", __FILE__, __LINE__, __func__)`
+ fwrite of message — file/line baked as string literals.

### XX-03 [API] Functions print to stdout (not stderr) when verbose;
progress/verbose convention inconsistent between loaders (some guarded,
some not — see IO-06, IO-26).

### XX-05 [CRASH / DIVERGENCE — RESOLVED] cluSetTextureImage:
uninitialised GL_MAX_TEXTURE_SIZE local (reconstruction fidelity bug)
Discovered via `tests/probe_clioload_new` 32-bit with the REAL libGLU
+ a 32bpp type-10 TGA (`zf_new/data/models/tree1/tree1_trunk.tga`):
our build SIGSEGVed inside `gluScaleImage` where the original
libraries exit 0 with a `w=0 h=0 data-hash=0` texture.

Root cause (original disassembly, `libCLU.so` `cluSetTextureImage`
+0x23): the 2007 code zeroes the `max` local BEFORE
`glGetIntegerv(GL_MAX_TEXTURE_SIZE, &max)`. Without a current GL
context glGetIntegerv does not write at all - so the ORIGINAL behaves
deterministically (max stays 0 -> both dimensions clamp to 0 ->
`gluScaleImage` to a 0x0 destination returns harmlessly; the observed
`data=00000000` is just the probe's hash over a zero-sized buffer).
Our reconstruction had `GLint max;` uninitialised: stack garbage
decided the branch, and a garbage max >= width routes a REAL 256->256
scale through the external/prefix 32-bit libGLU, which segfaults on
actual scaling without a context (isolated repro: 32-bit call
`gluScaleImage(256x256 RGBA -> 256x256)` standalone = SIGSEGV, while
`-> 0x0` returns fine - that libGLU limitation stays as an
environment note; the 2007-era GLU presumably did not).
Every other aspect checked FAITHFUL: `clioLoadTexture` disassembly
(load image, clInitTexture+defaults 0x2703/0x2601/0x2901/0x2901,
cluSetTextureImage, delete image) matches; all branches in
cluSetTextureImage funnel through one unconditional malloc+gluScaleImage;
the pow2 rounding constant at libCLU+0x8644 is 0.5f exactly, matching
our `nearest_pow2`; the unsigned cmp/jbe semantics match.

FIXED ON MAIN (`src/clu/cluset.c`: `GLint max = 0;`): after the fix
the probe pair is output-identical to the original leg EXCEPT the
already-documented IO-17 32bpp alpha decode hash (main stores true
alpha bytes; the era build left calloc-zero alpha). Note for the
record: this defect lived in EVERY reconstruction build including the
frozen v1.0.0 tag - a fidelity miss of ours, not an original quirk,
and exactly the kind the never-oracle-covered TGA->texture path was
prone to (equiv batteries mock GL).

---

## 5. Deliberate deviations from the original (NOT faithful)

1. **3DS texture-path malloc** (`src/clio/clio3ds.c`): original
   `malloc(strlen(...))` (missing NUL byte; one-byte heap overflow)
   sizes corrected to `strlen+1` — modern glibc fortify aborts the
   original code. Behaviorally invisible except the overflow is gone.
2. Test batteries only: `%.6g` formatting masks 1-ULP x87 differences;
   heap-address prints masked; `setarch linux32 -R` for determinism.
   (Not library behavior.)

Everything else reproduces the original exactly, bugs included.

## 6. Fix-up strategy (for the future "clean" variant)

- **Memory corruption fixes first**: CL-01, CL-02, CL-03, CL-07, CU-05,
  IO-17, IO-09 (arr aliasing), IO-04. These are latent UB; no client
  can be relying on them except by crashing.
- **Crash-instead-of-error fixes**: IO-10, IO-14, IO-25, IO-15 — change
  exit(1)/segfaults into error returns. Requires client audit (zf/xg
  call sites) since they might rely on "loader never returns bad data".
- **API cleanups** (source-breaking, only in a v2 header): CU-01
  (return type), CU-07 (3-arg helpers), CL-19 (uniform copy return),
  XX-01. Both client projects are ours, so a coordinated rebuild works.
- **Format changes** (data-breaking): CL-12 (pointer words in .cl files)
  and any 3DS/OBJ parser corrections that alter which vertices land in
  meshes — keep old loader + add versioned 'cl2' writer instead.
  Existing saved .cl files from 2007 must stay readable.
- **Precision**: CU-02 — switch to pure float or pure double consistently;
  expect tiny lighting diffs in rendered output.
- **Rendering normal-gen** CU-03: fixing FAN/QUAD/QUAD_STRIP/POLYGON
  changes vertex normals of existing models — visually "better" but
  different; gate behind a feature flag or version constant.
- Every fix must keep `tests/` batteries green for the FAITHFUL build;
  run the fixed variant under its own batteries.

## 7. Status vs batteries

| Battery | Covers | Quirks exercised |
|---|---|---|
| equiv-check (values/mutators/io) | libCL phases 1-2c | CL-03..CL-19 |
| equiv-gl | libCL GL paths | CL-20..CL-22 |
| equiv-clu | libCLU | CU-01..CU-06 (incl. identical abort of CU-05) |
| probe-clio | libCLIO core helpers | IO-23, IO-24 |
| probe-clioload (94 files) | TGA + texture path | IO-17..IO-21 |
| probe-height (24 files) | heightmaps | IO-25, IO-26 |
| probe-obj (22 runs) | OBJ | IO-09..IO-13 |
| probe-ply (22 runs) | PLY ascii/binary | IO-01..IO-08 |
| (clioLoadModel .cl path) | binary IO | CL-12 |

## XX-04 [RESOLVED -> see IO-17] formerly "xgheightmap heap corruption"
Earlier diagnosis ("xg_model_build/clCopyModel interplay") was WRONG.
Session 18: the aborts were the IO-17 TGA framing overflow (input files
were uncompressed type-1 TGAs, which the 2007 loader free-heap-overflows
identically on both generations). With packet-framed (type 2) TGAs the
whole heightmap->xgm->render pipeline works unchanged on 2007 AND
reconstruction. tests/mkxgm.c remains handy but is no longer the only
route to valid .xgm files.
