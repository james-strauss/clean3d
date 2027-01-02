# Clean3D — reconstruction

A from-the-binaries reconstruction of **Clean3D** (onetwenty.org,
c. 2005–2007), a small C 3D graphics library built on OpenGL 1.x fixed
function pipeline. The original source was lost; what survived were the
stripped-free 32-bit shared libraries `libCL.so`, `libCLU.so`,
`libCLIO.so` (GCC 3.4.3, i386, 28 Mar 2007) and two client projects
that link against them: the game *Zyberflux* and *eXperimental
Geometry* (xg).

The goal is a **source-compatible, behaviour-equivalent** rebuild. The
method is a live-oracle test harness: every battery runs twice, once
linked against the 2007 binaries and once against the rebuild, and the
outputs are diffed byte-for-byte (including stderr, and in one case
including an identical `malloc()` abort).

## Release and versioning

**Tag `v1.0.0` = the faithful reconstruction freeze.** It is the closest
achievable reproduction of the lost 2007 sources: every function
recovered by disassembly of the original binaries, validated by the
live-oracle harness (byte-identical A/B output against the 2007
`libCL.so`/`libCLU.so`/`libCLIO.so`), with the original quirks and bugs
preserved deliberately and catalogued in `docs/QUIRKS.md` (including
faithful-proven ones like CL-18's `clCopyMesh` leaks). The 32-bit
i386 / OpenGL 1.x / early-libpng era constraints apply there and will
not be changed.

Development continues on `main` past that freeze: modernization
(64-bit, modern GL/GLUT/libpng, API cleanup, and the `CL3D_CLEAN`
quirk-fix track per `docs/QUIRK-FIX-PLAN.md` — IO-17, CL-18, and the
`cluSetConeSphereVertex` light-inside-occluder NaN) is fair game and is
**no longer bound** by byte-for-byte or behavioural fidelity to the
2007 binaries. Anything that must stay faithful lives behind the
frozen tag or the faithful build, not the other way around.

## Modernization (post-v1.0.0, in progress)

The native **64-bit build is now the default** (`make`), with the era
build kept as `make ARCH=-m32`. What modernization has landed so far:

* **Declared dependencies.** The 2007 binaries imported GL/GLU/png/jpeg
  symbols with no `DT_NEEDED` (resolved from the client toolkit at
  runtime) and had no SONAMEs. The native build declares the full
  dependency graph (`libCLU -> libCL,libGL,libGLU`; `libCLIO ->
  libCL,libCLU,libpng16,libjpeg`; `libCLUT -> libCL,libCLU,GL,GLU,glut`)
  with proper SONAMEs and runpaths, so consumers link with plain
  `-lCLIO` etc. - no `--allow-shlib-undefined`, no `LD_LIBRARY_PATH`.
  libGLU/libglut/libpng-dev stage in the user-local
  `external/prefix64/` (override with `make PREFIX64=...`); the legacy
  32-bit build keeps the original dangling-import shape untouched.
* **PNG works out of the box on modern systems.** `cliopng` now asks
  libpng for *its own* version string at runtime
  (`png_get_libpng_ver(NULL)`), so textures load with no workaround;
  `CLIO_LIBPNG_VERSION=1.2.8` reproduces the faithful 2007 ask (which
  modern libpng rejects - the error path the tag documents).
* **64-bit-safe loaders.** The `malloc(4)`-for-one-pointer slots in the
  OBJ/PLY loaders and the raw-32-bit-word `clioTestModel`/`clioTestMesh`
  sanity testers are typed now (`CLmodel`/`CLmesh`); their slot-offset
  versions - only ever correct on 32-bit - live at the v1.0.0 tag.
* The 2007-reference layout battery (`tests/test_header_sizes.c`)
  self-skips off 32-bit: layout fidelity is the tag's job.
* Behaviour deliberately changed since v1.0.0 (this list is the diff
  register for anything still linked against the frozen 32-bit build):
  new `cluTestConeSphereVertex` domain predicate (see CU-09: the cone NaN itself is deliberately KEPT on main);
  PNG version-string default; typed sanity testers (same checks for
  the one type actually passed); `clio_translate_model` no longer
  passes a dead extra argument through cast prototypes; **`clCopyMesh`
  (QUIRK CL-18)** no longer discards a fresh buffer per NULL source
  array (leak gone; its hand-written edgeflags block also no longer
  memcpy's 16 B/vertex into a 1 B/vertex allocation - the 2007 16x
  heap overflow (QUIRK CL-01), proven against the original); **TGA decoding
  (QUIRK IO-17)** honours the Truevision `image_type` byte (types 0-3
  raw payload, 8-11 packet loop, per-pixel clamps, per-load state)
  instead of "always packets" - uncompressed TGAs now decode correctly
  (they heap-overflowed on both 2007 and faithful builds; XX-04 is
  thereby fixed on main and pinned-crashing at the tag), and 8bpp TGA
  pixels are the actual greyscale bytes (the faithful loader stored
  adjacent-slot/stack-residue bytes there, quirk IO-18) - 24bpp RLE,
  the shipped-asset class, is byte-identical across both worlds
  (`tests/run_tga_corpus.sh`).

`make check` runs the native smoke tests (math + layout-battery
self-skip). The 32-bit live-oracle equivalence batteries are a
v1.0.0-era regime: run them from a `v1.0.0` checkout, or expect the
main-vs-2007 diffs listed above.

## Status

All of libCL (151 functions) and libCLU (165 functions) are complete
and equivalence-verified. libCLIO (48 functions) is complete except
the two libpng/libjpeg paths (untestable beyond
error paths without 32-bit dev images; implemented from disassembly
and exercised against mock libraries).

Verified by nine green batteries:

| command (`cd tests && make …`) | covers |
|---|---|
| `equiv-check`   | libCL values, mutators, state, print, binary `.cl` I/O |
| `equiv-gl`      | every GL call, traced against a recording mock libGL/libGLU |
| `equiv-clu`     | libCLU maths/geometry, incl. identical heap-corruption abort |
| `probe-clio`    | libCLIO internal helpers (bit readers, strings, feature state) |
| `probe-clioload`| 94 image files: TGA (incl. stack-residue bytes), PNG/JPEG error paths |
| `probe-height`  | 24 TGA heightmaps → CLmodel, vertex-by-vertex |
| `probe-obj`     | Wavefront OBJ: 3-pass loader, MTL, degenerate faces, 22 runs |
| `probe-ply`     | PLY: ASCII/binary-big/little-endian + every misparse quirk |
| `probe-zfx`     | Zyberflux text model format incl. identical-segfault case |
| `check-xg-sources` | all 37 eXperimental Geometry demos compile vs the rebuilt headers |

**End-to-end status:** both client projects build and *run* against the
reconstructed libraries - `xgmrender` renders `.xgm` models to a Mesa
window, and `zyberflux` boots its splash-and-menu loop (see
`tools/zf-fmod3/README.md` for the i386 build recipe).

Loaders reconstructed so far: binary `.cl` context format, 3DS
(76/76 byte-identical across two decode passes), OBJ, PLY, PLY2, ZFX,
TGA, PNG, JPEG, heightmaps. `libCLUT` (the companion lib, no surviving
binary) is reconstructed from its 37 consumer programs: `make -C tests
check-xg-sources` proves they all still compile; behavioural
verification is impossible for it by definition.

`docs/QUIRKS.md` is the register of every original bug faithfully
reproduced (heap overflows, use-after-free, PLY endianness confusion,
loaders that `exit(1)`…) together with a fix-up strategy for a future
clean variant.

## Layout

    include/   recovered headers: cl.h clu.h clio.h clut.h (struct layouts
               pinned by tests/test_header_sizes against the originals)
               plus minimal GL/glut.h + GL/glu.h stand-ins
    src/       rebuilt library sources (~9.5k lines), split by library:
               src/cl/  src/clu/  src/clio/  src/clut/
    tests/     32-bit oracle + equivalence batteries (see table above)
    mock/      sources for the recording mock libGL/libGLU and stub
               libpng/libjpeg used by the batteries (`make -C tests mock`)
    docs/      FINDINGS.md (running research log), PHASE5.md (loader
               sessions), QUIRKS.md, full disassembly of the three
               original libraries (CL.asm CLU.asm CLIO.asm io_disasm.txt)
               and recovered API listings (api_*.txt)

## Prerequisites

Building the libraries is a plain `make` but needs 32-bit tooling:
`gcc-multilib` and `libc6-dev-i386` on Debian/Ubuntu. The equivalence
batteries additionally need the original `libCL.so` `libCLU.so`
`libCLIO.so` and, for the asset-driven loaders, the Zyberflux `data/`
directory; both live outside this repository and are located via the
Make variable `ZFORIG` (default `~/working/zf_new`):

    ZFORIG=/path/to/zf_new make -C tests equiv-check

## Backlog (parked, in priority order)

1. **IO-17 TGA heap-overflow fix + `CL3D_CLEAN` dual-build pilot** —
   full spec and battery design in `docs/QUIRK-FIX-PLAN.md` (ready to
   implement; all research done).
2. Follow-on fixes in the order listed in that plan (CL-01, CL-02,
   CU-05, IO-10, IO-14, CL-03) reusing the dual-build mechanism.
3. License file decision for publication.
4. Minor: two missing GLUT enum values in `include/GL/glut.h`
   (freeglut's benign "missing enum handle 257/258" nag at runtime).

## Reading order for the curious

1. `docs/QUIRKS.md` — what the originals actually did (spoiler: a lot).
2. `docs/FINDINGS.md` — how each fact was proven (probes, disassembly).
3. `docs/PHASE5.md` — the file-format reverse-engineering sessions,
   including two-pass 3DS chunk decoding with an fseek-tracing shim.
4. The disassembly in `docs/*.asm` — the source of all truth.
5. The downstream **XG** (eXperimental Geometry) client library has its
   own code review, crash probes, and fix plan — now hosted in the XG
   repository itself (`doc/XG-REVIEW.md`, `doc/probes/`).
