#!/usr/bin/env python3
"""Render vector PDF figures (or normalized subfigure crops) to crisp PNG assets.

Requires: pymupdf (`pip install pymupdf`).
Usage:
  # Render all PDFs in a figure directory at 250 DPI:
  python extract_figures.py --src-dir ./src/figure --out-dir ./assets --dpi 250

  # Render a single PDF figure with normalized crop box (x0,y0,x1,y1 in [0,1]):
  python extract_figures.py --pdf ./src/figure/exp_fi.pdf --out ./assets/fig3b.png --dpi 300 --crop 0.336,0,0.722,1
"""

import argparse
import glob
import os
import pymupdf


def render_pdf(pdf_path: str, out_png: str, dpi: int, page_index: int = 0, crop=None) -> None:
    doc = pymupdf.open(pdf_path)
    page = doc[page_index]
    rect = page.rect
    clip = None
    if crop is not None:
        x0, y0, x1, y1 = crop
        clip = pymupdf.Rect(
            rect.x0 + rect.width * x0,
            rect.y0 + rect.height * y0,
            rect.x0 + rect.width * x1,
            rect.y0 + rect.height * y1,
        )
    pix = page.get_pixmap(dpi=dpi, clip=clip)
    os.makedirs(os.path.dirname(os.path.abspath(out_png)), exist_ok=True)
    pix.save(out_png)
    print(f"[OK] {os.path.basename(pdf_path)} -> {out_png} ({pix.width}x{pix.height})")


def main() -> None:
    parser = argparse.ArgumentParser(description="Render PDF figures to high-DPI PNG assets.")
    parser.add_argument("--src-dir", help="Directory containing vector PDF figures.")
    parser.add_argument("--out-dir", help="Output directory when using --src-dir.")
    parser.add_argument("--pdf", help="Single PDF file path.")
    parser.add_argument("--out", help="Output PNG path when using --pdf.")
    parser.add_argument("--page", type=int, default=0, help="0-based page index (default: 0).")
    parser.add_argument("--dpi", type=int, default=250, help="Render DPI (default: 250).")
    parser.add_argument(
        "--crop",
        help="Normalized crop box x0,y0,x1,y1 in [0,1], e.g. 0.336,0,0.722,1",
    )
    args = parser.parse_args()

    crop = None
    if args.crop:
        parts = [float(v.strip()) for v in args.crop.split(",")]
        if len(parts) != 4:
            raise ValueError("--crop must have 4 comma-separated floats: x0,y0,x1,y1")
        crop = tuple(parts)

    if args.pdf:
        if not args.out:
            raise ValueError("--out is required when using --pdf")
        render_pdf(args.pdf, args.out, args.dpi, args.page, crop)
    elif args.src_dir:
        if not args.out_dir:
            raise ValueError("--out-dir is required when using --src-dir")
        pdfs = sorted(glob.glob(os.path.join(args.src_dir, "*.pdf")))
        if not pdfs:
            print(f"[WARN] No PDF files found in {args.src_dir}")
        for p in pdfs:
            stem = os.path.splitext(os.path.basename(p))[0]
            render_pdf(p, os.path.join(args.out_dir, f"{stem}.png"), args.dpi, args.page, crop)
    else:
        parser.error("Specify either --src-dir or --pdf.")


if __name__ == "__main__":
    main()
