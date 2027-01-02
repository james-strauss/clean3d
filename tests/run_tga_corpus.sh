#!/bin/sh
# QUIRK: IO-17 verification runner (session 23).
#
#   sh tests/run_tga_corpus.sh
#
# 1) generates the corpus (dims x bpp x {type-2 raw, type-10 RLE})
# 2) MAIN build under ASAN: every file must load with ZERO sanitizer
#    findings and decode EXACTLY the ground-truth buffer
# 3) cross-variant equality: 24bpp type-10 (the historically working
#    client input class) must decode byte-identically to the v1.0.0
#    faithful build (worktree at /tmp/v100wt; see README diff-register
#    for why 8/32bpp are excluded: faithful residue/adjacent-slot
#    writes are deliberately fixed on main)
set -e
ROOT=$(cd "$(dirname "$0")/.." && pwd)
CORP=/tmp/tga_corpus
OUT=/tmp/tga_out
rm -rf $CORP $OUT; mkdir -p $OUT

python3 $ROOT/tests/gen_tga.py $CORP

echo "== building main probe + libs under ASAN =="
gcc -m64 -g -O1 -fsanitize=address -w \
    -I$ROOT/include $ROOT/tests/probe_tga.c \
    $ROOT/src/cl/*.c $ROOT/src/clu/*.c $ROOT/src/clio/*.c \
    -o $OUT/probe_main -lGL -lGLU -lpng16 -ljpeg -lm \
    -L$HOME/working/clean/external/prefix64/usr/lib/x86_64-linux-gnu \
    -Wl,-rpath,$HOME/working/clean/external/prefix64/usr/lib/x86_64-linux-gnu

echo "== main (ASAN) vs ground truth =="
pass=0; fail=0
while read -r tga w h e; do
    base=$(basename "$tga" .tga)
    if ! ASAN_OPTIONS=detect_leaks=0:halt_on_error=1 \
       $OUT/probe_main "$tga" "$OUT/$base.bin" "$e" >/dev/null 2>$OUT/$base.asan; then
        echo "ASAN/CRASH FAIL: $base"; head -8 $OUT/$base.asan; fail=$((fail+1)); continue
    fi
    if grep -q 'ERROR: AddressSanitizer' $OUT/$base.asan; then
        echo "ASAN FAIL: $base"; head -8 $OUT/$base.asan; fail=$((fail+1)); continue
    fi
    if cmp -s "$OUT/$base.bin" "${tga%.tga}.exp"; then
        pass=$((pass+1))
    else
        echo "DATA MISMATCH: $base"; fail=$((fail+1))
    fi
done < $CORP/manifest.txt
echo "main+ASAN: pass=$pass fail=$fail"
[ "$fail" = 0 ] || exit 1

echo "== cross-variant: 24bpp type-10 vs v1.0.0 faithful build =="
P32=$HOME/working/clean/external/prefix/usr/lib/i386-linux-gnu
if [ -d /tmp/v100wt ]; then
    # the faithful build is a 32-bit artefact (its 64-bit compile has
    # era-layout landmines by design) - baseline probe is i386
    ( cd /tmp/v100wt && make clean >/dev/null && make ARCH=-m32 >/dev/null 2>&1 )
    gcc -m32 -w -I/tmp/v100wt/include $ROOT/tests/probe_tga.c \
        -o $OUT/probe_v100 -L/tmp/v100wt/lib -lCLIO -lCLU -lCL -lm \
        -L$P32 -lGL -lGLU -lpng16 -ljpeg -Wl,--allow-shlib-undefined \
        -Wl,--disable-new-dtags \
        -Wl,-rpath,/tmp/v100wt/lib -Wl,-rpath,$P32
    xpass=0; xfail=0
    for f in $CORP/*_24_rle.tga; do
        base=$(basename "$f" .tga)
        $OUT/probe_v100 "$f" "$OUT/${base}_v100.bin" 3 >/dev/null 2>&1 || true
        if cmp -s "$OUT/${base}_v100.bin" "$OUT/${base}.bin"; then
            xpass=$((xpass+1))
        else
            echo "CROSS MISMATCH: $base"; xfail=$((xfail+1))
        fi
    done
    echo "cross-variant: pass=$xpass fail=$xfail"
    [ "$xfail" = 0 ] || exit 1
else
    echo "(v1.0.0 worktree not present - cross-check skipped)"
fi

echo "IO-17 CORPUS PASS"
