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
- `clNew*` = malloc(size) only (no default init!) — verified: clNewVertex
  is a bare `malloc(12)`; defaults come from clDefault*/clInit* pairs.
- Reference libraries DT_NEEDED only libc — GL/GLU/image symbols are
  expected from the linking program (zf links SDL/GL/jpeg/png itself).

## Compatibility surface (what must match)

Clients embed by value ONLY the math/value structs and `CLlight`
(zf ships `CLlight light0, light1` in its own structs). All containers
are pointer-only. So header-level compatibility needs exact layouts for
the types listed above and free rein inside containers, provided the API
behaves the same.

## Gaps / open issues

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
   -m32 works for tests here after `sudo apt install gcc-multilib
   libc6-dev-i386` (currently NOT installed; tests work around it with
   crt32.S + direct libc.so.6 linking).

## Reference-oracle harness (works today, no dev packages needed)

Phase 1 (value/resource/utility families) is now implemented in `src/`
and verified output-equivalent: `make && make -C tests equiv-check`.

```
cd tests && make            # builds 32-bit tests against the original .so
make test                   # runs oracle tests
make equiv-check            # our libCL/libCLU vs originals, diff stdout
```
