#!/usr/bin/env python3
"""
tools/validate_build.py
Validates that Typst compiles main.typ successfully without touching or corrupting production outputs.
Compiles to a temporary file inside build/ or a temp folder.
"""

import os
import sys
import subprocess
import tempfile
from pathlib import Path

def validate_typst_build():
    repo_root = Path(__file__).resolve().parent.parent
    main_typ = repo_root / "main.typ"

    if not main_typ.exists():
        print(f"[ERROR] Main file not found: {main_typ}", file=sys.stderr)
        return 1

    temp_dir = repo_root / "build" / "temp"
    temp_dir.mkdir(parents=True, exist_ok=True)
    temp_pdf = temp_dir / "test_validate.pdf"

    print(f"--> Validating Typst compile: {main_typ.name} -> {temp_pdf.name}")
    cmd = ["typst", "compile", str(main_typ), str(temp_pdf)]

    try:
        res = subprocess.run(cmd, cwd=str(repo_root), capture_output=True, text=True, encoding="utf-8")
        if res.returncode != 0:
            print("[FAIL] Typst compilation failed:", file=sys.stderr)
            print(res.stderr, file=sys.stderr)
            return res.returncode
        
        file_size = temp_pdf.stat().st_size if temp_pdf.exists() else 0
        print(f"[SUCCESS] Typst compilation succeeded ({file_size:,} bytes).")
        if temp_pdf.exists():
            temp_pdf.unlink()
        return 0
    except FileNotFoundError:
        print("[ERROR] 'typst' CLI is not found on PATH.", file=sys.stderr)
        return 127
    except Exception as e:
        print(f"[ERROR] Unexpected exception: {e}", file=sys.stderr)
        return 1

if __name__ == "__main__":
    sys.exit(validate_typst_build())

