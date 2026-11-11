#!/usr/bin/env python3
"""
tools/check_asset_links.py
Scans all .typ files in the repository for #image(...) and image(...) calls,
resolves the file paths relative to project root or calling file, and verifies
their physical existence on disk.
Handles both relative paths and Typst project-root paths starting with '/'.
"""

import os
import re
import sys
from pathlib import Path

IMAGE_REGEX = re.compile(r'image\(\s*["\']([^"\']+)["\']', re.IGNORECASE)

def check_asset_links():
    repo_root = Path(__file__).resolve().parent.parent
    typ_files = list(repo_root.rglob("*.typ"))

    # Exclude scratch, build, and hidden directories
    filtered_files = [
        f for f in typ_files
        if not any(part.startswith(".") or part in ("scratch", "build", "node_modules") for part in f.parts)
    ]

    total_refs = 0
    missing_refs = []
    found_refs = 0

    print(f"--> Scanning {len(filtered_files)} .typ files for image references...")

    for fpath in filtered_files:
        try:
            content = fpath.read_text(encoding="utf-8", errors="replace")
        except Exception as e:
            print(f"[WARN] Could not read {fpath}: {e}")
            continue

        rel_dir = fpath.parent
        matches = IMAGE_REGEX.findall(content)
        for raw_ref in matches:
            total_refs += 1
            # Normalize path: in Typst, a leading '/' refers to project root
            ref_clean = raw_ref.lstrip("/\\")

            p_root = repo_root / ref_clean
            p_rel = rel_dir / raw_ref

            if p_root.exists() or p_rel.exists():
                found_refs += 1
            else:
                missing_refs.append((str(fpath.relative_to(repo_root)), raw_ref))

    print(f"--> Total image references found: {total_refs}")
    print(f"--> Verified existing assets: {found_refs}")

    if missing_refs:
        print(f"[FAIL] Found {len(missing_refs)} broken image link(s):", file=sys.stderr)
        for f, ref in missing_refs:
            print(f"  - In '{f}': {ref}", file=sys.stderr)
        return 1
    else:
        print("[SUCCESS] All asset references are valid and present on disk.")
        return 0

if __name__ == "__main__":
    sys.exit(check_asset_links())
