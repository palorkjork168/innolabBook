#!/usr/bin/env python3
"""
tools/verify_pdf.py
Verifies PDF page count using pure Python standard library (regex parsing of PDF cross-reference / page tree)
with an optional fallback to pypdf if available.
Validates the output against the expected pre-press page count (default: 106).
"""

import os
import re
import sys
from pathlib import Path

EXPECTED_PAGE_COUNT = 106

def get_pdf_page_count_pure(pdf_path: Path) -> int:
    """Pure Python regex-based PDF page count extractor."""
    try:
        data = pdf_path.read_bytes()
    except Exception as e:
        print(f"[ERROR] Could not read PDF file {pdf_path}: {e}", file=sys.stderr)
        return -1

    # Typst PDFs include /Type /Pages /Count N
    # We search for /Count <number> within Pages objects
    matches = re.findall(rb'/Type\s*/Pages\b[^>]*?/Count\s+(\d+)', data)
    if matches:
        # Return the largest count found (which corresponds to root Pages object)
        counts = [int(m) for m in matches]
        return max(counts)

    # Fallback: Count /Type /Page objects (excluding /Pages)
    page_matches = re.findall(rb'/Type\s*/Page\b', data)
    pages_matches = re.findall(rb'/Type\s*/Pages\b', data)
    net_pages = len(page_matches) - len(pages_matches)
    if net_pages > 0:
        return net_pages

    return -1

def get_pdf_page_count(pdf_path: Path) -> int:
    # Try pure python first
    count = get_pdf_page_count_pure(pdf_path)
    if count > 0:
        return count

    # Try pypdf fallback if available
    try:
        import pypdf
        reader = pypdf.PdfReader(str(pdf_path))
        return len(reader.pages)
    except Exception:
        pass

    return count

def verify_pdf(target_pdf: str = "main.pdf", expected: int = EXPECTED_PAGE_COUNT):
    repo_root = Path(__file__).resolve().parent.parent
    pdf_file = repo_root / target_pdf

    if not pdf_file.exists():
        print(f"[ERROR] Target PDF file does not exist: {pdf_file}", file=sys.stderr)
        return 1

    print(f"--> Inspecting PDF: {pdf_file.name} (Expected: {expected} pages)")
    actual_pages = get_pdf_page_count(pdf_file)

    if actual_pages < 0:
        print("[FAIL] Unable to determine page count from PDF structure.", file=sys.stderr)
        return 1

    print(f"--> Detected page count: {actual_pages}")
    if actual_pages == expected:
        print(f"[SUCCESS] Page count matches pre-press allocation ({expected} pages).")
        return 0
    else:
        print(f"[WARNING] Page count mismatch! Expected {expected}, got {actual_pages}.", file=sys.stderr)
        return 1

if __name__ == "__main__":
    target = sys.argv[1] if len(sys.argv) > 1 else "main.pdf"
    exp = int(sys.argv[2]) if len(sys.argv) > 2 else EXPECTED_PAGE_COUNT
    sys.exit(verify_pdf(target, exp))

