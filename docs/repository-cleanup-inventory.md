# InnoLab Kampong Thom — Repository Cleanup Inventory

**Generated**: 2026-11-11  
**Project**: ASIP InnoLab Kampong Thom Publication (Typst 0.15.1)  
**Baseline Publication Target**: 74 pages, pre-press clean.

---

## 1. Executive Summary

| Category | Item Count | Total Size | Description |
| :--- | :--- | :--- | :--- |
| **Git Repository (`.git`)** | 228 objects | 2,190.89 MB | Underlying commit history and LFS/blob packfiles |
| **Scratch Space (`scratch/`)** | 1,049 files | 529.09 MB | Intermediate test PNGs, test PDFs, and scratch Python snippets |
| **Official Assets (`assets/`)** | 139 files | 117.29 MB | SME portraits, figures, photos, logos, diagrams, SVGs |
| **Build Artifacts (`build/`)** | 1 file | 101.28 MB | Temporary validation compilation target (`test_validate.pdf`) |
| **Production Target (`main.pdf`)** | 1 file | 101.29 MB | Compiled pre-press PDF |
| **Source Materials (`sources/`)** | 8 files | 1.44 MB | Original docx searchable extract, consolidated text, chapter texts |
| **Publication Code (`.typ`)** | 24 files | ~1.08 MB | Root main, chapters, frontmatter, backmatter, components |
| **Antigravity Multi-Agent** | 8 files | ~0.02 MB | `.agents/agents/` and `.agents/skills/` |
| **QA Scripts (`tools/`)** | 4 files | ~0.01 MB | Standalone deterministic validation scripts |

---

## 2. Directory-by-Directory Classification

Every item is classified into one of three operational tiers:
- **A. SAFE TO DELETE**: Proven generated, obsolete, or redundant.
- **B. VERIFY FIRST**: Possible dependency or requires stakeholder signoff.
- **C. KEEP**: Conclusively required by the publication, build engine, or multi-agent workflow.

### A. Scratch Directory (`scratch/`) — 1,049 Files (529.09 MB)
- **Status**: Excluded from Git via `.gitignore`.
- **Classification**:
  - `stage5_before_30.png`, `stage5_before_31.png`, `stage5_after_30.png`, `stage5_after_31.png`: **KEEP** (Reference comparison assets for Stage 5 review).
  - 15 obsolete PDFs (`current-redesign.pdf`, `test_pages_24_30.pdf`, etc.): **SAFE TO DELETE** (~198 MB).
  - 525 obsolete intermediate test PNG renders (`test-*.png`, `page-*.png`): **SAFE TO DELETE** (~250 MB).
  - 355 obsolete one-off debug Python scripts (`test_*.py`): **SAFE TO DELETE** (~35 MB).
  - 104 obsolete scratch Typst test snippets (`test_*.typ`): **SAFE TO DELETE** (~45 MB).

### B. Build Directory (`build/`) — 1 File (101.28 MB)
- `build/temp/test_validate.pdf`: **SAFE TO DELETE**. Ephemeral build output generated dynamically by `tools/validate_build.py`. Excluded via `.gitignore`.

### C. Asset Directory (`assets/`) — 139 Files (117.29 MB)
- **Directly Referenced Assets (92 files, ~78 MB)**: **KEEP**. Verified present and compiled into `main.pdf` (all 20 SME portraits, photos, figures, chapter patterns).
- **Lucide SVGs (`assets/icons/lucide/`, 25 files)**:
  - 20 icons called via `lucide("name")` in `chapter-01.typ` and `catalogue.typ`: **KEEP**.
  - 5 icons (`briefcase`, `cpu`, `sparkles`, `target`): **VERIFY FIRST / KEEP**. Lightweight SVGs (<1 KB each) used as design component pool. Retained to prevent breaking component extensibility.
- **Figures vs Charts**:
  - `assets/figures/` (22 files, 37.8 MB): **KEEP**. Directly referenced by `chapter-04.typ`.
  - `assets/charts/` (22 files, 4.3 MB): **VERIFY FIRST**. Downscaled copies of figures. Unreferenced in active Typst code. Retained pending stakeholder decision.
- **Diagrams**:
  - `assets/diagrams/5_strategic_values.jpg`, `pentagon_alignment.jpg`: **VERIFY FIRST**. Referenced in reference documents. Retained safely.

### D. Source Materials (`sources/`) — 8 Files (1.44 MB)
- `sources/original-docx-searchable.txt` (1,078 KB, 6,047 lines): **KEEP**. The authoritative single source of truth for all Khmer quotations, ministry names, and enterprise data.
- `sources/innolab_full_source.txt` (213 KB, 739 lines): **KEEP**. Clean consolidated extract used for rapid full-text scanning.
- `sources/1_text.txt` to `5_text.txt` & `frontmatter_text.txt`: **KEEP**. Modular chapter-specific extracts allowing AI subagents to load single-chapter contexts without full-book overhead.

### E. Root Level Files
- `main.typ`, `styles.typ`, `cover-spread.typ`: **KEEP**. Primary Typst sources.
- `AGENTS.md`: **KEEP**. Main project instructions and multi-agent system directives.
- `INNOLAB_AI_ARCHITECTURE_HANDOFF.md`, `DESIGN_UPGRADE_PLAN.md`: **KEEP**. Project architecture and design specifications.
- `main.pdf` (101.29 MB): **KEEP**. Active compiled pre-press publication artifact.

---

## 3. Recommended Actions Summary

1. Clean `scratch/` down to essential active comparison assets (`stage5_*.png`), freeing **~480 MB** of disk space.
2. Clean `build/temp/test_validate.pdf`, freeing **~101 MB** of disk space.
3. Keep all 139 assets intact (zero risk of missing media).
4. Organize `sources/` with a comprehensive `sources/README.md`.
5. Enhance `.gitignore` and `README.md` to establish a clean GitHub repository standard.

