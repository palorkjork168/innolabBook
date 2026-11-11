# InnoLab Kampong Thom — Asset Audit & Dependency Analysis

**Date**: 2026-11-11  
**Total Assets Evaluated**: 139 files  
**Total Asset Directory Size**: 117.29 MB  
**Status**: 100% Asset Integrity Verified. Zero broken media paths in Typst compilation.

---

## 1. Asset Category Breakdown

| Category | Path | File Count | Size (MB) | Status | Dependency Reason |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **SME Portraits** | `assets/sme/` | 20 | ~14.8 MB | **Retained (100%)** | All 20 official SME entrepreneur photos rendered in Chapter 3 Catalogue. |
| **Documentary & Training Photos** | `assets/photos/`, `assets/training/` | 51 | ~52.1 MB | **Retained (100%)** | Used across Chapters 1, 2, 4, 5, and frontmatter photo collages. |
| **Statistical Figures & Charts** | `assets/figures/` | 22 | ~37.8 MB | **Retained (100%)** | Full-resolution chart figures rendered in Chapter 4 evaluation. |
| **Alternate Downscaled Charts** | `assets/charts/` | 22 | ~4.3 MB | **Retained** | Compressed variants of figure charts retained as production fallback. |
| **Logos & Badges** | `assets/logos/` | 13 | ~7.2 MB | **Retained (100%)** | Institutional partner logos (ASIP, MEF, EU, SDC, KE, etc.). |
| **Lucide Vector Icons** | `assets/icons/lucide/` | 25 | ~0.01 MB | **Retained (100%)** | High-precision vector UI icons used in Chapter 1 diagrammatic callouts. |
| **Decorative Patterns & Dividers** | `assets/patterns/`, root assets | 6 | ~1.1 MB | **Retained (100%)** | SVG background patterns and chapter opening textures. |

---

## 2. Dependency Analysis Details

### A. SME Portraits (`assets/sme/`)
All 20 SME entrepreneurs are individually mapped and rendered in `chapters/chapter-03.typ` via `components/catalogue.typ`:
1. `sme-01.jpg` — ឈិន ស្រីនាង (សិប្បកម្មកែច្នៃផ្លែឈើស្រស់)
2. `sme-02.jpg` — ហេង ម៉េងលាង (កសិដ្ឋានចិញ្ចឹមមាន់ស្រែ)
3. `sme-03.jpg` to `sme-20.jpg` — All enterprise owners verified present on disk and referenced in catalogue arrays.
*Zero SME portraits were deleted.*

### B. Lucide Icons (`assets/icons/lucide/`)
The `lucide()` function in `chapters/chapter-01.typ` dynamically loads SVGs via:
`let raw-svg = read("/assets/icons/lucide/" + name + ".svg")`
- **Active Icons**: `arrow-down`, `arrow-left`, `arrow-right`, `arrow-up`, `award`, `bar-chart-3`, `check-circle-2`, `cog`, `globe`, `handshake`, `landmark`, `layers`, `lightbulb`, `recycle`, `scale`, `shield-check`, `sprout`, `store`, `trending-up`, `user`, `users`.
- **Reserved Component Icons**: `briefcase`, `cpu`, `sparkles`, `target`. These lightweight files (<1 KB) are part of the design system icon library. Retained to support future section development.

### C. Figures vs Charts Analysis
- `assets/figures/` contains 22 high-resolution figures (e.g. `image10.png` at 1.89 MB) imported directly in `chapters/chapter-04.typ`.
- `assets/charts/` contains 22 lower-resolution versions (e.g. `image10.png` at 156 KB).
- **Decision**: Because total disk usage of `assets/charts/` is only 4.3 MB, keeping them prevents any potential breakages if secondary templates switch between web and print resolutions.

---

## 3. Audit Conclusion
- Total assets checked: 139
- Total broken links found: 0
- Total assets deleted: 0 (All official publication media safely preserved)
- Total publication pages validated: 74 pages

