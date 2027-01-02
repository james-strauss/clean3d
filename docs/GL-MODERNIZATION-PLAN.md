# GL Modernization Plan (main branch only)

> STATUS: PLANNED (session 24). Bounded policy: the faithful fixed-
> function behaviour is preserved at tag `v1.0.0`; `main` may move.
> Decisions needed are marked **[DECIDE]**.

## 0. Why this pass is different from all previous ones

Every earlier modernization (toolchain, IO-17, CL-18, CU-09,
const/bool, XX-05) was output-verifiable: the 2007 libraries ARE the
oracle for anything that computes or decodes. Rendering is the one
subsystem where the oracle cannot travel: the 2007 look lives on
2007-era fixed-function drivers that no longer exist, and modern Mesa
implements fixed-function "correctly but not identically." The plan
below therefore separates *contract-preserving* steps (verifiable
against existing behaviour on the SAME Mesa, via headless golden
images and GL-trace batteries) from the *cosmetic-risk* step (M3, a
shader backend) which is opt-in and needs a product decision.

## 1. Inventory (measured, session 24)

| site | GL1.x surface | notes |
|---|---|---|
| `src/cl/clglrender.c` (35 calls) | client-state arrays (`glVertexPointer` &co x5), `glDrawElements` x3, display-list capture (`glNewList/glGenLists/glEndList`), `glTexEnvf`, `glColor4fv`, `glPush/Pop(Client)Attrib` | NO immediate mode in libCL; array-based + display lists |
| `src/cl/clglstate.c` (37 calls) | `glLightfv` x10, `glMaterialfv` x4, texture upload (`glGenTextures/glTexParameteri/glBindTexture`), `glDrawPixels`, `glPixelStorei`, display-list upkeep incl. unconditional deletes | hosts quirks CL-20 (delete handle 0), CL-21 (`glPixelStorei(0xcf5,1)` + enum-range upload test) |
| `src/cl/cl{clear,copy,default}.c` | `glDeleteLists` inside Clear/Copy/Default | GL calls on free paths (CL-03/CL-17 family) |
| `src/cl/cluset`… `src/clu/cluset.c` | `gluScaleImage` (the cluSetTextureImage path, XX-05 area) | GLU user #1 |
| `src/cl/clglstate.c` (cont.) | `gluBuild2DMipmaps` (textured-mesh update), `glDrawPixels` (187: debug pixel dump) | GLU user #2 — both severable |
| `src/clio` | none | GL-free |
| `src/clut/clut.c` (39 calls) | glut scaffolding, immediate mode (`glBegin/glEnd` x3), matrix stacks, `gluPerspective`, `glutWireCone/Sphere`, `glShadeModel` | demo/app scaffolding |
| headers | `cl.h -> <GL/gl.h>` (system Mesa); vendored thin `include/GL/glu.h`, `glut.h` | vendored GLU/GLUT headers persist because system `libglu1-mesa-dev`/`freeglut` dev packages are not installed (user-local prefix64 only) |

Target profile baseline: OpenGL 4.6 **compatibility** profile (Mesa
24.x native). Everything libCL uses today (display lists, client
arrays, `glDrawPixels`, fixed-function lighting) is legal there; the
2007 code already runs on modern Mesa in the smoke runs. The pass is
therefore not about *compiling*, it is about *deciding what to keep*.

## 2. Phases

### M0 — Header & link hygiene (low risk, half a session)
- Pin the GL contract: assert the exact GL version the libraries
  require (document as 1.1-era compat feature set) in README + a
  compile-time `GL_VERSION_*` check.
- Move vendored `glu.h`/`glut.h` behind a build flag so a system
  install can replace them (`USE_SYSTEM_GLDEV=1`), keeping the thin
  vendored headers as fallback (they are ABI-faithful reconstructions
  from the 32-bit era).
- Acceptance: both builds (vendored/system) warning-free; native +
  ARCH=-m32 batteries unchanged (no codegen change).

### M1 — GLU severance + state-path quirks (low risk, 1 session) **[the high-value step]**
- **Replace `gluScaleImage`** (`src/clu/cluset.c`) and **`gluBuild2DMipmaps`** (`src/cl/clglstate.c`: replace with explicit `glTexParameteri` + `gluBuild`-equivalent mipmap chain, or plain `glTexImage2D` + optional in-house mips — era assets are power-of-two so most calls were 1:1) with a small in-house resampler
  (`clImageScale`, nearest/bilinear by power of two, matching the
  call sites' formats RGBA/RGB UNSIGNED_BYTE). Kills the last libGLU
  dependency of libCLU, kills the XX-05-adjacent environment landmine
  (prefix libGLU segfaults on real scaling without a context), and
  makes texture preprocessing oracle-testable on healthy inputs.
  Verify vs the 2007 `gluScaleImage` outputs for the power-of-two
  SAME-size and halve/double cases via golden buffers.
  **[DECIDE]** resample filter: Mesa GLU default was gluQuadric
  INTERP defaults; pick bilinear (documented deviation from the
  2007 pixel stream if it ever differed — era assets are power-of-two
  so the call was typically 1:1 and the filter is unobservable for
  them).
- **Fix CL-20** (skip `glDeleteLists`/`glDeleteTextures` when the
  handle is 0) and **CL-21** (`0xcf5` -> the enum that was MEANT,
  or drop the no-op; upload condition -> explicit enum set).
- Optional **[DECIDE]**: `glDrawPixels` in `clUpdateTexture` (debug
  texture dump?) — retire or keep behind the verbose feature bit.
- Acceptance: mock-GL trace batteries updated for the 3 fixed quirks
  ONLY (diff reviewed hunk-by-hunk); new `clImageScale` unit tests vs
  captured `gluScaleImage` goldens; zero libGLU DT_NEEDED in libCLU.

### M2 — Headless render harness + goldens (medium, 1-2 sessions)
  **[the infrastructure that unlocks everything else]**
- New native test rig: EGL surfaceless (llvmpipe) context in
  `tests/render_harness.c`: build a small scene (cube/quad from
  `tests/` + a TGA texture), drive `clUpdateMesh`/`clRenderModel*`/
  state paths, `glReadPixels` to PNG.
- Goldens generated from CURRENT main (pre-M3) on Mesa llvmpipe;
  regression gate = per-image max/mean abs diff thresholds (bit-exact
  is not promised across Mesa versions; thresholds + human review on
  drift).
- Also exercises: display lists, per-feature-flag render variants
  (the CL_* feature mask matrix), texture env modes.
- Acceptance: `make check` gains `render-goldens` (native only,
  graceful skip if no EGL); harness itself validated by an
  intentional-drift experiment during development (must catch a 1
  UBO colour change).

### M3 — Shader backend (big; opt-in; product decision) **[DECIDE whether ever]**
- Scope ONLY IF the goal is core-profile capability (e.g., future
  Wayland/modern GL contexts) or performance on large scenes:
  - new file `src/cl/clglrender_modern.c`: VAO/VBO upload path
    (cached per mesh+generation), GLSL 330 port of the fixed-
    function pipeline actually used: single-sided Blinn-SG with
    `glLightfv`-supplied lights, `glMaterialfv` materials,
    MODULATE/DECAL texenv, vertex colours, alpha blend, fog if
    present in demos;
  - matrices: library already maintains CLU matrix/frustum maths —
    pass uniforms from OUR state, not GL's matrix stacks;
  - display lists: replaced by draw-call replay of the same
    visibility/feature-mask logic (the CL-22 group-counter quirk
    logic stays where it lives today);
  - selection: runtime switch (new `clEnable(CL_RENDER_MODERN)`-style
    bit, default OFF on main) so the fixed-function path REMAINS the
    default until goldens prove parity to taste;
  - XG/Zyberflux compile-time impact: none (same public API).
- Acceptance: side-by-side golden comparison (fixed vs shader) over
  the M2 scene matrix; sign-off = human visual review, since "look"
  differences (spec/exponent split, attenuation, quad smooths) are
  aesthetic calls.
- NOT in M3: shadows/programmable pipeline beyond the fixed-function
  equivalent; picking shaders into libCLUT demo code (stays M4).

### M4 — libCLUT scaffolding (medium, 1 session) **[DECIDE scope]**
- Option A (recommended): keep freeglut (3.4 works), keep compat-
  profile immediate mode for the axis/string/wire-primitive helpers,
  replace `gluPerspective` with a local `gluPerspective` clone
  (severs the last libGLU use in the tree), and replace
  `glutWireCone/Sphere` with small built-in line primitives.
- Option B: GLFW/SDL backend rewrite of clut — only if glut is ever
  a blocking dependency; no current evidence it is.
- Demos in zf_new/xg keep their own GL use out of scope (their
  modernization belongs to those repos; XG already has its own plan).

### M5 — Register & freeze bookkeeping (end of each phase)
- QUIRKS annotations (CL-20/CL-21 FIXED-ON-MAIN; gluScaleImage
  removal note under XX-05), README behaviour-diff register entries,
  `docs/` golden images committed under `tests/golden/`.

## 3. Sequencing & effort

```
M0 (0.5) --> M1 (1) --> M2 (1-2) --+--> M4-A (1)
                                   +--> M3? (5+) only if [DECIDE yes]
```
M0-M2 + M4-A are contract-preserving and fully gated by the
trace/golden batteries; M3 is the only step that can change how the
libraries LOOK, and it ships behind a default-off switch.

## 4. Standing risks
- **Driver drift:** goldens pin behaviour on Mesa/llvmpipe only; on
  real GPUs minor AA/blending diffs are expected and NOT bugs.
- **2007 pixel parity is unrecoverable** anywhere; parity claims stop
  at the v1.0.0 tag's *call-sequence* equivalence (mock-GL traces).
- **32-bit legacy battery** keeps its dangling-GL link shape (that is
  the oracle regime); native declares the full graph (step 1). M1+
  code changes must compile cleanly in BOTH regimes.
- freeglut/GLU dev headers remain user-local (prefix64 + vendored
  thin headers) until system packages are installable.

## 5. Decision summary for the owner
1. M1 filter: bilinear resampler, deviation noted — OK?
2. M3: invest 5+ sessions for core-profile capability, or stop at
   compat (M0-M2, M4-A) and revisit only when a product need lands?
3. M4: Option A (keep freeglut, sever libGLU entirely) — OK?
4. `glDrawPixels` debug path: retire or keep behind CL_VERBOSE?
