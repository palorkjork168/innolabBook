---
name: print-production-qa
description: Pre-flight validation, asset verification, and page budget checking for the InnoLab publication.
---

# Print Production QA Protocols

## 1. Automated Script Suite
Run these verification scripts from repository root before marking any task as complete:
```bash
# 1. Test Typst compilation to temporary target
python tools/validate_build.py

# 2. Audit all image references in .typ files against filesystem assets
python tools/check_asset_links.py

# 3. Check page count against the 72-page production allocation
python tools/verify_pdf.py
```

## 2. Pre-Flight Checklist
- [ ] No compilation warnings or fatal errors.
- [ ] Production page count equals 72. For a chapter preview, pass the chapter PDF path and its verified allocation to `tools/verify_pdf.py`.
- [ ] Zero missing or unlinked image paths.
- [ ] Proper Khmer font rendering without empty square glyphs (.notdef).
- [ ] All headers and footers align correctly on odd/even facing spreads.

