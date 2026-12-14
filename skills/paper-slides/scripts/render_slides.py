#!/usr/bin/env python3
"""Verify compiled PDF slide count and render all slides to PNG for visual QA.

Requires: pymupdf (`pip install pymupdf`).
Usage:
  python render_slides.py --pdf ./UPAIR_10min_Talk.pdf --out-dir ./preview --expected-pages 11 --dpi 140
"""

import argparse
import glob
import os
import sys
import pymupdf


def main() -> None:
    parser = argparse.ArgumentParser(description="Render compiled PDF slides for visual verification.")
    parser.add_argument("--pdf", required=True, help="Path to compiled slide deck PDF.")
    parser.add_argument("--out-dir", required=True, help="Directory to save slide_01.png, slide_02.png, ...")
    parser.add_argument("--dpi", type=int, default=140, help="Preview DPI (default: 140).")
    parser.add_argument(
        "--expected-pages",
        type=int,
        default=None,
        help="Optional expected slide count; exits non-zero if actual page count differs.",
    )
    args = parser.parse_args()

    os.makedirs(args.out_dir, exist_ok=True)
    for old_png in glob.glob(os.path.join(args.out_dir, "slide_*.png")):
        os.remove(old_png)

    doc = pymupdf.open(args.pdf)
    n_pages = len(doc)
    print(f"Compiled PDF pages: {n_pages}")
    for i, page in enumerate(doc):
        pix = page.get_pixmap(dpi=args.dpi)
        out_path = os.path.join(args.out_dir, f"slide_{i + 1:02d}.png")
        pix.save(out_path)
    print(f"Rendered {n_pages} slides to {args.out_dir}")

    if args.expected_pages is not None and n_pages != args.expected_pages:
        print(
            f"[ERROR] Page count mismatch: expected {args.expected_pages}, got {n_pages} "
            "(likely a slide overflowed onto an extra page).",
            file=sys.stderr,
        )
        sys.exit(1)


if __name__ == "__main__":
    main()
