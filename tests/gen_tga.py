#!/usr/bin/env python3
"""QUIRK: IO-17 verification corpus generator (session 23).

Writes a grid of TGA files + expected DECODED buffers (.exp) under the
output directory:

  dims   (8,8) (7,11) (64,64) (17,5) (33,64)
  bpp    8 (element 1), 24 (3), 32 (4)
  form   spec type 2  = uncompressed truecolor/greyscale (raw payload)
         spec type 10 = RLE (alternating raw/RLE packets, mixed sizes)

Ground truth (.exp) is in the loader's decoded order: pixels in file
order, BGR(A)->RGB(A) already swapped, element bytes per pixel.  A
manifest lists "file w h element" for the probe.

Pixel pattern: byte k of pixel (x,y) = (x*7 + y*13 + k*29) & 0xFF.
"""
import os, struct, sys

DIMS  = [(8, 8), (7, 11), (64, 64), (17, 5), (33, 64)]
BPPS  = [8, 24, 32]

def pixel(x, y, e):
    return bytes(((x * 7 + y * 13 + k * 29) & 0xFF) for k in range(e))

def header(imtype, w, h, bpp):
    return struct.pack('<BBBHHBHHHHBB', 0, 0, imtype, 0, 0, 0,
                       0, 0, w, h, bpp, 0x20)

def pixels_file_order(w, h, e):
    out = []
    for y in range(h):
        for x in range(w):
            out.append(pixel(x, y, e))
    return out

def to_disk(p, e):
    # BGR(A) on disk for element>=3; stored order is decoded swapped back
    if e >= 3:
        return bytes([p[2], p[1], p[0]]) + p[3:]
    return p

def write_raw(path, w, h, e):
    ps = pixels_file_order(w, h, e)
    with open(path, 'wb') as f:
        f.write(header(2, w, h, e * 8))
        for p in ps:
            f.write(to_disk(p, e))
    return ps

def write_rle(path, w, h, e):
    ps = pixels_file_order(w, h, e)
    with open(path, 'wb') as f:
        f.write(header(10, w, h, e * 8))
        i, alt, run = 0, 0, 3
        while i < len(ps):
            n = min(run + (alt % 3), len(ps) - i)
            if alt % 2 == 0:      # raw packet
                f.write(bytes([n - 1]))
                for p in ps[i:i + n]:
                    f.write(to_disk(p, e))
            else:                 # RLE packet (repeat ONE pixel)
                f.write(bytes([0x80 | (n - 1)]))
                f.write(to_disk(ps[i], e))
                # ground truth for an RLE run = the single pixel n times
                ps[i:i + n] = [ps[i]] * n   # NOTE: mutates truth to match
            i += n
            alt += 1
    return ps

def main(outdir):
    os.makedirs(outdir, exist_ok=True)
    man = []
    for (w, h) in DIMS:
        for bpp in BPPS:
            e = bpp // 8
            stem = os.path.join(outdir, f"{w}x{h}_{bpp}")
            for form, writer in (("raw", write_raw), ("rle", write_rle)):
                tga = f"{stem}_{form}.tga"
                ps = writer(tga, w, h, e)
                with open(f"{stem}_{form}.exp", 'wb') as f:
                    f.write(b''.join(ps))
                man.append(f"{tga} {w} {h} {e}")
    with open(os.path.join(outdir, "manifest.txt"), 'w') as f:
        f.write("\n".join(man) + "\n")
    print(f"generated {len(man)} tga/exp pairs in {outdir}")

if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "/tmp/tga_corpus")
