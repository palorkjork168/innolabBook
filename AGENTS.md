# InnoLab Kampong Thom — Multi-Agent System & Project Directives

## 1. Project Identity & Build
Official project publication for ASIP InnoLab Kampong Thom.
- **Engine**: Typst `0.15.1` (strict)
- **Compile Target**: `typst compile main.typ main.pdf`
- **Output Standard**: 74 pages, A4 vertical, pre-press clean.

## 2. Palette & Visual Standards
- **Palette**: InnoLab Deep Teal (`#114554`), Warm Gold/Sand (`#B39246` / `#D8B86C`), Clean Paper Cream (`#F7F7F3`), Neutral Dark (`#2B2D2F`), Pure White (`#FFFFFF`).
- **Typography**: Kantumruy Pro (Body), Moul / Siemreap (Headings). Enforce `justify: false` on all Khmer blocks.
- **Zero-Box Editorial Principle**: Strictly avoid enclosing content in rounded container boxes, thick borders, or saturated background pill cards. Rely on generous negative space, clear typographic hierarchy, subtle accent lines, and editorial grid structures.

## 3. Typst 0.15.1 Implementation Safeguards
- **Clipping**: Never use `rect(..., clip: true)`. Always use `block(..., clip: true)`.
- **Block Margins**: `block(margin: ...)` is invalid syntax in Typst 0.15.1. Use `pad(...)` or `inset`.
- **Page Dimensions**: Standard A4 (`210mm x 297mm`), margins: top 2.5cm, bottom 2.5cm, inside 2.8cm, outside 2.2cm.

## 4. Source of Truth & Content Rules
- Text content source of truth: `sources/original-docx-searchable.txt`.
- Never invent institutional data, statistics, SME names, or official ministry titles.
- Khmer spelling, orthography, and official nomenclature must be strictly preserved.

## 5. Agent Architecture & Delegation Matrix
Work is routed to specialized subagents located in `.agents/agents/`:
- `khmer-editor` (`model: pro`): Khmer grammar, institutional tone, orthography, source verbatim accuracy.
- `editorial-designer` (`model: flash`): Typography hierarchy, zero-box layouts, visual grids, color distribution.
- `typst-engineer` (`model: inherit`): Typst markup, functions, layout code, compilation fixes, build validation.
- `publication-qa` (`model: flash`): Automated pre-flight checks, page count verification, broken asset checks.

## 6. Delegation & Token Optimization Policy
- **Concurrency**: Maximum 2 subagents running in parallel.
- **File Access Scope**: Subagents must only read the specific chapter or component assigned; never load the full publication tree.
- **Line Budget**: Read files in targeted ranges (<150 lines per read) using line numbers.
- **Validation**: Every modification must be validated with `python tools/validate_build.py` before completion.
- **Git Safety**: Never run `git commit`, `git reset`, `git stash`, or `git checkout --`. Protect user working tree.

