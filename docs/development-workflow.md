# InnoLab Kampong Thom — Editorial Development Workflow & File Lifecycle Policy

**Season 1: 2025–2026 Official Publication**  
**Engine**: Typst `0.15.1` · **Target Format**: A4 (`210mm x 297mm`)  
**Standard**: InnoLab Master Editorial Design System V2.2

---

## 1. Core Principle

> **"Temporary design previews and prototypes must not accumulate indefinitely. Once a design has been explicitly approved, successfully implemented, compiled, and verified in production, remove its unnecessary temporary review files. Preserve all production dependencies, official sources, and essential project documentation."**

---

## 2. The 4-Stage Editorial Design Lifecycle

Every chapter redesign or major layout modification must proceed through four disciplined stages:

```
┌────────────────────────────────────────────────────────────────────────────────────────┐
│ 4-STAGE EDITORIAL DESIGN ASSET LIFECYCLE                                               │
├─────────────────────┬──────────────────────┬────────────────────┬──────────────────────┤
│ STAGE A: EXPLORATION│ STAGE B: USER REVIEW │ STAGE C: APPROVED  │ STAGE D: INTEGRATION │
├─────────────────────┼──────────────────────┼────────────────────┼──────────────────────┤
│ • Isolated in       │ • Retain all active  │ • Preserve approved│ • Merge to production│
│   scratch/ch<N>/    │   preview PNGs, PDFs,│   design version   │ • Verify Typst build │
│ • No root clutter   │   and test Typst src │ • Ready for direct │ • Run QA check suite │
│ • Multiple variants │ • Present to user for│   implementation   │ • Purge temp reviews │
│   allowed in scratch│   visual approval    │ • Do not finalize  │ • Keep production    │
│                     │ • Purge rejected files│   until implemented│   assets & doc record│
└─────────────────────┴──────────────────────┴────────────────────┴──────────────────────┘
```

### Stage A — Design Exploration
- When starting work on a chapter (e.g. Chapter 1, Chapter 2), all exploratory layouts, prototypes, experimental PDFs, and test PNGs must be isolated inside a dedicated scratch folder:
  ```text
  scratch/
    ch1-redesign/
    ch2-redesign/
    ch3-redesign/
  ```
- **Prohibition**: Never scatter temporary previews, test PDFs, or one-off PNGs across the repository root directory or production folders (`chapters/`, `frontmatter/`, `assets/`).

### Stage B — User Review
- When presenting proposed designs to the user, ensure all review deliverables are accessible:
  - High-resolution (150+ DPI) individual page PNG previews.
  - Multi-page combined prototype PDF.
  - Isolated prototype Typst source file.
  - Clear design rationale and asset documentation.
- **Rule**: Never delete or overwrite active preview files while a design is awaiting the user's review and decision.
- **Rejection Handling**: If the user rejects an exploratory direction, remove or archive the rejected materials before starting the next iteration.

### Stage C — Approved Design
- Once the user provides explicit written approval for a design prototype:
  - Preserve the approved preview files and prototype source until the design has been successfully implemented in the production codebase (`chapters/chapter-XX.typ`).
  - Do not treat an unapproved prototype as final.

### Stage D — Successful Production Implementation & Cleanup
After all of the following conditions are satisfied:
1. The user explicitly approved the design.
2. The design was implemented in the production files (`chapters/*.typ` and `styles.typ`).
3. Typst compilation succeeds with exit code 0 (`python tools/validate_build.py`).
4. Publication QA passes (pre-flight asset checks, typography scaling, and language audits).
5. The final production PDF (`main.pdf`) has been verified.
6. All required production assets are confirmed to be referenced correctly.

**Cleanup Action**:
- Safely purge the temporary review materials associated with that completed chapter:
  - Temporary PNG preview images.
  - Superseded prototype PDFs.
  - Scratch Typst prototype files.
  - Intermediate render snapshots and one-off debug scripts.
- **CRITICAL EXCEPTION**: Any photograph, map, illustration, or graphic that is directly imported or referenced by the production document (`main.typ` or `chapters/*.typ`) is a **permanent production dependency** and must **NEVER** be deleted.

---

## 3. Protected Files & Directories

The following categories are permanently protected from deletion or arbitrary modification:

1. **Production Code & Master Output**:
   - `main.typ` and `main.pdf`
   - `styles.typ`
   - `chapters/*.typ` (all chapter files)
   - `components/*.typ` (all reusable layout functions)
   - `frontmatter/*.typ` and `backmatter/*.typ`
   - **`frontmatter/cover.typ`, the `cov-*` definitions in `styles.typ`, and `cover-panorama-night.png`**: Cover B "Golden sun", approved and permanently locked.
2. **Official Source Materials**:
   - `sources/original-docx-searchable.txt` (the primary textual source of truth)
   - `sources/innolab_full_source.txt` and modular chapter texts
3. **Publication Assets (`assets/`)**:
   - All original photography (`assets/photos/`), training photos (`assets/training/`), SME portraits (`assets/20SME/`), vector icons (`assets/icons/`), maps (`assets/aboutKampongThom/`), and figures (`assets/figures/`).
   - Never compress, downsample, or delete original assets simply to meet an arbitrary storage target.
4. **Permanent Documentation & Governance**:
   - `docs/innolab-editorial-design-system.md` (Approved Master Design System V2.2)
   - `docs/development-workflow.md` (this workflow policy)
   - `AGENTS.md` and `.agents/skills/*`
5. **Reusable QA & Build Tools (`tools/`)**:
   - `tools/validate_build.py`
   - `tools/check_asset_links.py`
   - `tools/verify_pdf.py`
   - `tools/compile_specimens.py`
   - `tools/audit_typography.py`
   - `tools/audit_full_pdf.py`
   - `tools/audit_english.py`
   - `tools/security_scan.py`

---

## 4. Standard Repository Directory Structure

```text
innolabBook/
│
├── main.typ                         # Master Typst document entrypoint
├── main.pdf                         # Master compiled publication PDF
├── styles.typ                       # Global palette, fonts, and layout styles
├── AGENTS.md                        # Multi-agent system directives and governance
├── README.md                        # Project documentation and build instructions
│
├── frontmatter/                     # Cover, executive summary, TOC, acknowledgements
├── chapters/                        # Individual chapter content (chapter-01.typ to 05.typ)
├── components/                      # Modular Typst layout elements and templates
├── backmatter/                      # Appendix, references, and closing spreads
│
├── assets/                          # Permanent production visual assets
│   ├── cover/                       # Permanent locked vector cover artwork
│   ├── photos/                      # Authentic documentary photography
│   ├── aboutKampongThom/            # Provincial maps and geographic figures
│   ├── training/                    # Fieldwork and cohort training photo archives
│   ├── 20SME/                       # SME founder portraits and profile photos
│   ├── figures/                     # High-resolution charts and diagrams
│   └── icons/                       # SVG icon sets (Lucide vector collection)
│
├── sources/                         # Definitive textual source of truth
│   ├── original-docx-searchable.txt # Verbatim searchable source text
│   └── innolab_full_source.txt      # Consolidated reference manuscript
│
├── docs/                            # Design systems, workflows, and audit records
│   ├── innolab-editorial-design-system.md
│   ├── development-workflow.md
│   └── chapter-01-redesign-record.md
│
├── tools/                           # Deterministic QA and build validation tools
│   ├── validate_build.py            # Automated build integrity tester
│   ├── check_asset_links.py         # Missing and broken asset detector
│   ├── verify_pdf.py                # Pre-flight PDF validation
│   └── compile_specimens.py         # Design system specimen generator
│
├── .agents/                         # Specialized subagent definitions and skills
│   └── skills/
│       └── innolab-editorial-rules/ # Authoritative editorial guidelines
│
└── scratch/                         # Active chapter review and experimentation only
    ├── ch1-redesign/                # Active Chapter 1 design review (awaiting approval)
    └── design-system/               # Approved Master Typography Specimen Suite (V2.2)
```

---

## 5. Storage Health Auditing Protocol

To prevent workspace bloat from recurring, run periodic repository checks using:
```bash
python tools/validate_build.py
git status --short
```
- Ensure no temporary files reside outside `scratch/`.
- Ensure no giant debug PDFs or intermediate raster dumps accumulate.
- Keep the non-git repository footprint within the optimal $\sim 150\text{ MB}$ envelope.
