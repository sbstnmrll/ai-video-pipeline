"""
Deterministic grade nudge for approved stills that fall under a brand or project grade lock.

Prompting alone does not hold a grade across many separately generated shots: models read
"warm" or "retro" more aggressively than real references are. This script applies a small,
measurable correction toward a target measured from your own reference images.

What it does:
- a per-channel multiplicative gain toward a target red/blue ratio (preserves contrast,
  local detail and black point, unlike a mean/std remap)
- a light *relative* saturation trim (blends each pixel toward its own luminance, not a
  forced absolute saturation)

What it deliberately does not do: touch luminance, contrast or black point, or add grain.
Grain and texture are finishing work in post. An earlier version that remapped mean and
standard deviation together and forced an absolute saturation read as an opaque, flattening
filter; that is why this one only nudges temperature and saturation.

Set the two constants below from your own reference set (see /video-system/color-language.md).
The defaults are the values measured for one real production's reference set: a mild warm
bias, not a strong cast.

Requires: numpy, Pillow
Usage: python3 color_lock.py <input.png> <output.png> [strength 0-1, default 0.5]
"""
import sys
import numpy as np
from PIL import Image

TARGET_RB_RATIO = 1.07   # median R/B across the reference set; >1 is warm, <1 is cool
SATURATION_TRIM = 0.85   # relative reduction at strength 1.0, not an absolute target


def measure(path):
    im = np.asarray(Image.open(path).convert("RGB"), dtype=np.float64)
    flat = im.reshape(-1, 3)
    r, g, b = flat[:, 0], flat[:, 1], flat[:, 2]
    lum = 0.299 * r + 0.587 * g + 0.114 * b
    return {
        "rb_ratio": r.mean() / b.mean(),
        "contrast": lum.std() / lum.mean(),
        "p5_p95": (np.percentile(lum, 5), np.percentile(lum, 95)),
    }


def grade(input_path, output_path, strength=0.5):
    im = Image.open(input_path).convert("RGB")
    arr = np.asarray(im, dtype=np.float64)

    r, g, b = arr[..., 0], arr[..., 1], arr[..., 2]
    src_rb = r.mean() / max(b.mean(), 1e-6)

    # Multiplicative gain toward the target R/B ratio. Split the correction across both
    # channels so neither blue is crushed nor red blown out.
    needed = (TARGET_RB_RATIO / src_rb) ** (strength * 0.5)
    out = arr.copy()
    out[..., 0] = r * needed
    out[..., 2] = b / needed
    out = np.clip(out, 0, 255)

    # Light relative saturation trim toward each pixel's own luminance, so contrast and
    # detail survive.
    trim = 1 - strength * (1 - SATURATION_TRIM)
    out_lum = 0.299 * out[..., 0] + 0.587 * out[..., 1] + 0.114 * out[..., 2]
    for c in range(3):
        out[..., c] = out_lum + (out[..., c] - out_lum) * trim
    out = np.clip(out, 0, 255)

    Image.fromarray(out.astype(np.uint8)).save(output_path)

    src_stats = measure(input_path)
    result_stats = measure(output_path)
    print(f"source: R/B={src_stats['rb_ratio']:.3f} contrast={src_stats['contrast']:.3f} p5-p95={src_stats['p5_p95']}")
    print(f"result: R/B={result_stats['rb_ratio']:.3f} contrast={result_stats['contrast']:.3f} p5-p95={result_stats['p5_p95']}  (target R/B~{TARGET_RB_RATIO})")


if __name__ == "__main__":
    if len(sys.argv) < 3:
        print("usage: python3 color_lock.py <input.png> <output.png> [strength 0-1]", file=sys.stderr)
        sys.exit(1)
    inp, outp = sys.argv[1], sys.argv[2]
    strength = float(sys.argv[3]) if len(sys.argv) > 3 else 0.5
    grade(inp, outp, strength)
