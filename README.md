# InnoLab Kampong Thom — Official Project Publication

[![Typst 0.15.1](https://img.shields.io/badge/Typst-0.15.1-239dad.svg)](https://typst.app)
[![Pages](https://img.shields.io/badge/Pages-74%20Pages-114554.svg)](#pre-flight-qa--validation)
[![License](https://img.shields.io/badge/License-Proprietary-sand.svg)](#)

Official book publication for the **ASIP InnoLab Kampong Thom** initiative, documenting the innovation incubation process, 20 participating Small and Medium Enterprises (SMEs), and regional entrepreneurial ecosystem development.

---

## 1. Project Overview & Tech Stack

- **Publishing Engine**: [Typst 0.15.1](https://typst.app) (Strict standard)
- **Document Standard**: 74 pages, A4 vertical, pre-press clean
- **Design System**: Zero-box editorial architecture with InnoLab Deep Teal (`#114554`), Warm Gold/Sand (`#B39246` / `#D8B86C`), Clean Paper Cream (`#F7F7F3`), and Neutral Dark (`#2B2D2F`)
- **Typography**: Kantumruy Pro (body copy), Moul / Siemreap (Khmer headings), Barlow (Latin display headings)
- **Validation Suite**: Python 3 standard library automated pre-flight testing

---

## 2. Repository Structure

```
innolabBook/
├── AGENTS.md                 # Main Antigravity multi-agent directives & rules
├── README.md                 # Project technical documentation & developer guide
├── main.typ                  # Main Typst publication entrypoint
├── styles.typ                # Global design system tokens, colors, & typography
├── .gitignore                # Git exclusions (build artifacts, scratch, temp PDFs)
│
├── .agents/                  # Native Antigravity Multi-Agent System
│   ├── agents/               # Custom specialized subagents (khmer-editor, editorial-designer, etc.)
│   └── skills/               # Custom domain skills (editorial rules, QA protocols)
│
├── frontmatter/              # Preface, acknowledgements, executive summary, & TOC
├── chapters/                 # Core narrative chapters
│   ├── chapter-01.typ        # Context, background, & 4 innovation dimensions
│   ├── chapter-02.typ        # 10 project activity stages & photo galleries
│   ├── chapter-03.typ        # 4 core sectors & 20 SME profiles
│   ├── chapter-04.typ        # Project monitoring, evaluation metrics, & survey results
│   └── chapter-05.typ        # Lessons learned, policy recommendations, & sustainability
├── backmatter/               # Appendix, partner acknowledgements, & references
├── components/               # Modular reusable Typst components & layout helpers
│
├── assets/                   # Publication media (SME portraits, photos, logos, SVGs)
├── sources/                  # Authoritative verbatim text sources & chapter extracts
├── tools/                    # Automated QA and validation test scripts
└── docs/                     # Project audit reports, cleanup inventories, & architecture
```

---

## 3. Quick Start & Build Instructions

### Prerequisites
- Install **Typst 0.15.1**:
  ```bash
  # Check installed version
  typst --version
  ```
- Install **Python 3.10+** (for QA validation tools)

### Compilation
To compile the complete publication into `main.pdf`:
```bash
typst compile main.typ main.pdf
```

To compile and preview in watch mode:
```bash
typst watch main.typ main.pdf
```

---

## 4. Pre-Flight QA & Validation

Before finalizing any changes, run the automated verification suite:

```bash
# 1. Test compilation into an isolated temporary artifact
python tools/validate_build.py

# 2. Audit all image references across .typ files against filesystem assets
python tools/check_asset_links.py

# 3. Verify page budget against the 74-page pre-press standard
python tools/verify_pdf.py
```

---

## 5. Antigravity Multi-Agent Architecture

This repository is optimized for autonomous, token-efficient AI agent collaboration:

| Agent | Model | Primary Responsibility |
| :--- | :--- | :--- |
| **`khmer-editor`** | `pro` | Khmer orthography, Chuon Nath standards, institutional nomenclature, verbatim accuracy |
| **`editorial-designer`**| `flash` | Zero-box layout principles, typography hierarchy, negative space, color harmony |
| **`typst-engineer`** | `inherit` | Typst 0.15.1 syntax safeguards (`block(clip: true)`), component refactoring, build health |
| **`publication-qa`** | `flash` | Automated test suite execution, asset auditing, page count stability |

---

## 6. Content Integrity Guidelines
- **Source of Truth**: All enterprise data, stakeholder quotes, and official titles must be verified against [`sources/original-docx-searchable.txt`](file:///d:/palorkJork/innolabBook/innolabBook/sources/original-docx-searchable.txt).
- **Khmer Alignment**: Always use `justify: false` on Khmer text blocks to prevent word-spacing distortion.
- **Zero-Box Rule**: Avoid web-dashboard cards, saturated pill badges, and enclosed rounded boxes. Use open layouts and delicate architectural rules.

