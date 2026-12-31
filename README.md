# clean — Clean3D reconstruction

Reconstruction of the Clean3D C graphics library (onetwenty.org, ~2005-2007),
whose source was lost. Original artefacts available: the 32-bit binaries
`libCL.so`, `libCLU.so`, `libCLIO.so` (in `~/working/zf_new`, not stripped)
and two client projects that link against them (`~/working/zf_new` =
Zyberflux, `~/working/xg` = eXperimental Geometry).

**Status: phase 2 complete (mutators, state, containers, full print
family).** Phases 1-2 of libCL and libCLU are reimplemented in `src/`
and verified byte-identical to the originals via
`make -C tests equiv-check` (two batteries: `equiv_values` and
`equiv_mutators`, both stdout-diffed with `%p` masked). The
recovered API surface, verified struct layouts, and a live oracle test
harness against the original binaries underpin this. See
`docs/FINDINGS.md` for everything proven so far, and
`docs/api_{CL,CLU,CLIO}.txt` for the complete recovered symbol lists
(151 + 165 + 48 functions). Prerequisite: Mesa 32-bit GL headers/libs
(`libgl-dev` + i386 multilib) plus `gcc-multilib libc6-dev-i386`.

## Layout

    include/cl.h    recovered core header (all struct layouts verified)
    include/clu.h   recovered utility header (partial: signatures TODO)
    include/clio.h  recovered I/O header (partial: signatures TODO)
                    build must use Mesa headers)
    docs/           findings + full recovered API lists + disassembly
    tests/          32-bit oracle tests linked against the ORIGINAL libs
    src/            (empty — implementation goes here)

## Tests

    make && cd tests && make equiv-check   # phase 1+2 equivalence, must say EQUIV OK twice
    cd tests && make test                  # oracle layout/ABI tests

Oracle tests run the *original* libraries to validate recovered layouts
and ABI. `test_header_sizes.c` pins every recovered struct's size and
field offsets. Prerequisite (installed 2026-01-01 on this machine):
`sudo apt install gcc-multilib libc6-dev-i386`.

## Suggested order of work

1. `src/` value + math families (cl*.c copies/defaults, clu maths, clu set)
   — fully oracle-testable today against the reference .so files.
2. Mesh/model/context management, print/read/write round-trips.
3. File loaders (3DS/OBJ/PLY/ZFX/JPEG/PNG/TGA/heightmap) — test against
   the 43 MB of assets in `~/working/zf_new/data`.
4. OpenGL render/load/state functions (needs a 32-bit GL context).
5. `clut` companion lib (only xg demos use it; reconstruct from calls).
6. Build & run `xg` and `zf_new` against the rebuilt library.
