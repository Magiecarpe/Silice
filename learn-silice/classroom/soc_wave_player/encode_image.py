#!/usr/bin/env python3
"""Convert any image (PNG/JPG/BMP) into 128x128 RGB332 raw format for ULX3S HWFBUFFER.

Usage:
  ./encode_image.py <input_image> [output.raw.img]

Example:
  ./encode_image.py cover.jpg music.raw.img
"""
import sys

try:
    from PIL import Image
except ImportError:
    print("Error: Pillow is required (pip install pillow)", file=sys.stderr)
    sys.exit(1)


def main():
    if len(sys.argv) < 2:
        print(f"Usage: {sys.argv[0]} <input_image> [output.raw.img]")
        sys.exit(1)

    in_path = sys.argv[1]
    out_path = sys.argv[2] if len(sys.argv) >= 3 else "music.raw.img"

    img = Image.open(in_path).convert("RGB")
    # Center-crop to square so aspect ratio is preserved
    w, h = img.size
    side = min(w, h)
    left = (w - side) // 2
    top = (h - side) // 2
    img = img.crop((left, top, left + side, top + side))
    img = img.resize((128, 128), Image.Resampling.LANCZOS)

    # Framebuffer layout in display.c / gfx.c is column-major: fb[y + (x << 7)]
    buf = bytearray(128 * 128)
    px = img.load()
    for x in range(128):
        col = x << 7
        for y in range(128):
            r, g, b = px[x, y]
            buf[y + col] = ((r >> 5) << 5) | ((g >> 5) << 2) | (b >> 6)

    with open(out_path, "wb") as f:
        f.write(buf)

    print(f"Generated {out_path} (128x128 RGB332, {len(buf)} bytes)")


if __name__ == "__main__":
    main()
