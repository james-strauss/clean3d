# Fix plan — IO-17: TGA packet-framing heap overflow

> **STATUS: DONE ON MAIN (session 23)** — implemented in place, not via
> the dual-build below (the `CL3D_CLEAN` mechanism was obsoleted by the
> v1.0.0 freeze: the faithful behaviour now lives at the tag, so main
> fixes directly).  Verification: `tests/gen_tga.py` +
> `tests/probe_tga.c` + `tests/run_tga_corpus.sh` — 30-file corpus
> (dims x bpp x raw/RLE) decoded byte-exact under ASAN; 24bpp-RLE
> cross-variant byte-identical to the faithful 32-bit v1.0.0 build;
> the tag still aborts on type-2 (uncompressed) inputs, pinning the
> preserved bug.  Spec note: the register's "type 1 = uncompressed /
> type 2 = RLE" labels are inverted vs the Truevision spec (1/2/3 =
> uncompressed, 9/10/11 = RLE; client assets are type 10) - the
> finding itself was correct.  Historical plan follows verbatim.
>
> **STATUS (was): PLANNED — PARKED (session 18).**  All research is
> complete (root cause ASAN-proven, XX-04 resolved, corpus + battery
> design final); implementation deliberately deferred.  See README
> "Backlog".

**Chosen quirk: IO-17 (`clio_load_TGA`).**  Session 18 made it the
highest-value fix in the register:

* It is a **proven, unbounded-ish heap overflow** (up to 255 pixels,
  ≤1 KB past a calloc'd buffer), ASAN-localised to
  `decode_raw_packet()` in `src/clio/cliotga.c`, reproduced bit-for-bit
  by both the 2007 binaries and the reconstruction.
* It **explains the last unsolved mystery** (XX-04): the "xgheightmap
  always crashes" story was never an xg bug — any uncompressed (type-1)
  TGA input silently heap-overflows and aborts later, anywhere.
* It **affects both clients' primary texture format** (TGA), so every
  consumer of `clioLoadImage`/`clioLoadTexture`/`clioLoadHeightmap`
  inherits it.
* The fix is contained in one function; no API change; correctly
  encoded files (all shipped assets) keep loading **byte-identically**.

## 1. Root cause (established)

```c
clio_element_size = bpp >> 3;
image->data = calloc(width * height * element, 1);
while (width * height > clio_row_cursor)
    read_packet(file, image->data);          /* packet framing ALWAYS */
```

* `image_type` (header byte 2) is read but **never used**: type 1
  (uncompressed) streams carry no packet headers; their pixel bytes are
  consumed as count/type bytes.
* Each (mis)parsed packet may copy `count+1` (≤256) pixels starting at
  `clio_row_cursor`, which the loop only checks *before* the packet —
  so writes overshoot the buffer by up to 255 pixels.
* RLE-flagged packets on desynced streams (`decode_rle_packet`) can
  overshoot the same way; 4-byte `pixel[]` writes for 3-byte elements
  also add up to 1 byte per pixel of slop in the final rows.
* `clio_row_cursor`/`clio_packet_count` are process-global and reset
  only at ENTRY (non-reentrant, interacts badly with retries).

## 2. Fix specification (clean variant)

Faithful variant stays byte-frozen (all 10 batteries keep it honest).
The clean variant changes `clio_load_TGA` as follows:

1. **Honour `image_type`.**
   * type 0/1 (none/uncompressed, +10 for RLE per TGA spec… see 2b) →
     read exactly `width*height*element` bytes directly, no packets.
   * type 2/3 (RLE/BW-RLE) → packet loop (today's path, fixed per 2c).
   * Unknown type → the existing "unsure" printf, then treat as
     uncompressed (never packet-loop).
2. **Bound every write.**
   a. Packet loop gains the clamp:
      `n = min(n, width*height - row_cursor)`; a packet that wants to
      cross the end consumes its file bytes, writes the clamped prefix,
      sets an internal error flag, loop exits.
   b. Type constants follow the TGA spec: types 8/9 are colour-mapped
      (loader historically treats all types the same; clean variant
      prints the "unsure" error and treats them as unsupported →
      returns with the default image, no writes).
   c. Pixel copies use `element_size` bytes (no 4-byte writes into
      3-byte-stride rows).
3. **Per-load state.** Move `clio_row_cursor`/`clio_packet_count` into
   `clio_load_TGA` locals passed by pointer (kills IO-18's residue
   dependency *and* the cross-file state leak).  (IO-18's deliberate
   stack-residue pixel padding is a FAITHFUL-only behaviour; the clean
   variant zeroes the pixel buffer — documented diff, visible only in
   sub-8bpp dumps.)
4. **Error path hygiene:** on truncation/overshoot, fclose, report via
   the standard error reporter, leave the pre-made defaulted image
   (IO-20's "always return an image" contract is *kept* — clients
   depend on non-NULL).

Out of scope here (separate IDs): IO-21 enum overrides, IO-20 (kept),
bottom-up vs top-down rows (descriptor bit 5 — today both generations
load bottom-up blindly; NOT part of the overflow fix).

## 3. Dual-build mechanism (pilot for ALL future fixes)

Same source, two builds:

```
CFLAGS_faithful = (as today)
CFLAGS_clean    = -DCL3D_CLEAN=1        # per-quirk: #if CL3D_CLEAN guards
make all        -> lib/libCLIO.so         (faithful, batteries pin it)
make clean-lib  -> lib/clean/libCLIO.so   (fixed variant)
```

Every fix in the register becomes one `#if defined(CL3D_CLEAN)` block
at its QUIRK site, tagged `/* QUIRK: IO-17 */`.  The clean libs are
clearly *not* oracle-pinned; they get their own batteries (§4).
Clients that want the fixes relink against `lib/clean/` only.

## 4. Verification

1. **Corpus generator** `tests/gen_tga.py`: bpp {8,24,32} × dims
   {8..512 incl. primes, square & non-square} × type {1,2} ×
   (RLE packet sizes {raw-packet only, mixed RLE}).
2. **Faithful battery (`probe-tga-faithful`)**: for every corpus file,
   run the grid probe against BOTH the ORIGINAL libraries and our
   faithful build → stdout + exit-status class (OK vs abort) must
   match (abort-message text excluded: heap-state dependent).
   This *pins* the bug as faithfully as the byte batteries pin formats.
3. **Clean battery (`probe-tga-clean`)**: same corpus under the clean
   build with **ASAN** + `MALLOC_CHECK_=3`: zero sanitizer errors, zero
   aborts, and for well-formed files (type-2 framed, all bpp) the
   decoded pixel buffers must equal the generator's ground truth
   (byte-compare image->data through a dump helper).
4. **Cross-variant equality on healthy inputs**: for every *type-2*
   corpus file, faithful and clean builds produce identical
   `width/height/format/type/data` — proving the fix only changes
   broken-input behaviour.
5. **End-to-end**: `xgheightmap` + `xgmrender` with type-1 TGAs:
   faithful = old crash, clean = renders.  (Regression-pins XX-04's
   resolution.)
6. Existing 10 batteries: unchanged, must stay green (faithful
   default has zero code change).

## 5. Sequencing

1. Implement `CL3D_CLEAN` scaffolding + Makefile target (`make clean-lib`).
2. Implement §2 in `src/clio/cliotga.c` with `/* QUIRK: IO-17 */` guards.
3. Add `tests/gen_tga.py` + both batteries to `tests/Makefile`
   (faithful battery also runs the ORIGINAL libs for the OK/abort grid).
4. Run §4; commit.
5. Reap the pattern for the next fixes, in impact order:
   CL-01 (edgeflags 16× memcpy — one-line clamp + copy size),
   CL-02 (copy-texture UAF), CU-05 (remove-unused-vertices corruption),
   IO-10 (OBJ exit(1) → error return), IO-14 (clioLoadModel
   missing-'.' crash), CL-03 (clear-resets-fields).
   Note XX-04's lesson: *re-diagnose old "mysteries" before scheduling
   fixes — several [CRASH] entries may collapse into one root cause.*

## 6. Risks

* None for the faithful build (flag-gated).
* Clean-build consumers: 8bpp "unsure" files now fail differently
  (no writes at all vs residue-padded load).  Acceptable and logged
  per quirk; both variants print the same "unsure" message first.
* The `probe-tga-faithful` OK/abort matrix is heap-layout sensitive;
  we pin *behaviour class*, not glibc message text (same approach as
  the CU-05 battery).
