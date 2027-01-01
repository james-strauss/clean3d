# zyberflux build support files

The zyberflux client (2007) needs three things that no longer exist:

1. **`fmod.h` / `fmod_errors.h`** - the FMOD 3.75 SDK headers.  The game's
   own `libfmod.so` (i386, exports FSOUND 3.x symbols,
   `FSOUND_GetVersion() == 3.75`) survived inside the project tree, so
   these headers were reconstructed to match the ~36 entry points and
   callback shapes the game actually calls, with period-plausible FMOD3
   constant values.  (Two signatures follow the GAME's usage rather than
   the historic SDK: `FMUSIC_GetGlobalVolume(module)` and
   `FSOUND_Stream_GetTime(stream)` take an argument here because the
   client passes one; the six mixer enums are given distinct values
   because the game's switch() labels all of them.)

2. **`zf_shim.c`** - provides `zf_weapon_control_shoot_torpedo()` as a
   no-op.  The function is referenced by `zf_game_loop.c` but missing
   from the snapshot (the torpedo weapon was dropped from
   `src/Makefile DEPS`; shipped behaviour: weapon slot 5 fires nothing).

3. **32-bit dev/runtime debs** extracted with `dpkg -x` into
   `external/prefix` (gitignored, regenerating recipe):
   `libsdl1.2-dev:i386 + libsdl1.2debian:i386`, `libgio-2.0-dev:i386`
   (ships the glib headers on modern Ubuntu), `libxml2-dev:i386`,
   `libglut3.12/libglu1-mesa/libglvnd0/libopengl0/libjpeg-turbo8`
   (shared with the xg end-to-end build).

Client-side bit-rot repairs applied to `~/working/zf_new` sources
(2026, documented in-place):

* `zf_boss_1.c` / `zf_droid.c`: local `kill()` functions renamed - they
  clashed with POSIX `kill()` now visible through the modern glib->
  signal.h include chain (they ALSO collided with each other at link
  time, proving the snapshot predates a clean build).
* `include/zf.h`: `#define ZF_TORPEDO (1<<25)` restored (used by
  game_loop/torpedo but absent; reuses the tool-only ZFT_REMOVE_RAY bit).
* our `include/cl.h` gained a `MAXFLOAT` fallback (BSD-era float.h
  provided it; modern glibc's does not).

Build recipe (from `src/`):

```
INC="-I../include -I<clean>/include -I<clean>/external/prefix/usr/include
     -I<clean>/external/prefix/usr/lib/i386-linux-gnu/glib-2.0/include
     -I<clean>/external/prefix/usr/include/libxml2"
RELAX="-Wno-error=incompatible-pointer-types -Wno-error=int-conversion
       -Wno-error=implicit-function-declaration -Wno-error=return-mismatch"
gcc -m32 -O2 -w $RELAX $INC -c <file>.c ...
gcc -m32 -o zyberflux <objs> zf_shim.o \
    -L<clean>/lib -lCL -lCLU -lCLIO \
    -L<clean>/external/prefix/usr/lib/i386-linux-gnu \
    -lSDL -ljpeg -lpng16 -lGL -lGLU -lglut -lglib-2.0 -lz -lpthread -lm \
    -L~/working/zf_new -lfmod \
    -Wl,--allow-shlib-undefined -Wl,--disable-new-dtags \
    -Wl,-rpath,...   (clean/lib, prefix, zf_new)
```

NOTE: run the binary from a SUBDIRECTORY of the repo (it opens
`../data/level/highscores.sc` without an fopen check - segfault at
`zf_menu_loop_init` otherwise, exactly as in 2007).

Run the game with `CLIO_LIBPNG_VERSION=1.6.57` set, else PNG textures
fail exactly as the original 2007 binaries fail against modern libpng
(the original hard-codes the 1.2.8 version string; see docs/PHASE5.md
session 16).

Result: window "The Zyber: The Flux" 800x600, ONETWENTY splash -> menu ->
level start (with the env var), rendered through the reconstructed
libCL/libCLU/libCLIO on Mesa GL.
