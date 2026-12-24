# InnoLab Kampong Thom — Multi-Agent System & Project Directives

## 1. Project Identity & Build
Official project publication for ASIP InnoLab Kampong Thom.
- **Engine**: Typst `0.15.1` (strict)
- **Compile Target**: `typst compile main.typ main.pdf`
- **Output Standard**: 72 pages (post-removal of unrelated 2-page spread in Ch 3), A4 vertical, pre-press clean.

## 2. Palette & Visual Standards
- **Palette**: InnoLab Deep Teal (`#114554`), Warm Gold/Sand (`#B39246` / `#D8B86C`), Clean Paper Cream (`#F7F7F3`), Neutral Dark (`#2B2D2F`), Pure White (`#FFFFFF`).
- **Chapter Design**: Chapter 1 V3 is the approved reference. Automatically use [`innolab-chapter-design`](.agents/skills/innolab-chapter-design/SKILL.md) and [the chapter design guide](docs/innolab-chapter-design.md) for InnoLab chapter design, layout edits, and chapter PDF previews or production reviews, including Chapter 1 revisions.
- **Chapter Typography**: Use native Kantumruy Pro `400` at 12 pt for narrative, `500` for inline emphasis in the same color, `600` for subheadings and paired numbers, and `650` for primary titles and their section numbers. Use justified narrative with simple line breaking and a flush-left final line. Keep captions and headings left aligned.
- **Body Alignment Review**: Apply the approved Chapter 1 body alignment by default. Check every rendered page in the requested scope at reading size, including short paragraphs. Verify both edges of full lines and a flush-left final line, and correct conspicuous gaps, awkward wraps, and isolated punctuation.
- **Facing Spreads**: Carry the approved type scale, spacing and palette into new chapters. Adapt layouts to their subject and use selected cross-gutter connections. Keep chapter revisions in scratch pending separate production integration approval.
- **Zero-Box Editorial Principle**: Strictly avoid enclosing content in rounded container boxes, thick borders, or saturated background pill cards. Rely on generous negative space, clear typographic hierarchy, subtle accent lines, and editorial grid structures.

## 3. Mandatory Editorial Directives (Creative Director Rules)
- **Permanent Cover Lock (Highest Priority)**: Cover B "Golden sun" (front, spine and back; approved by the user 2026-12-24) is permanently locked. It consists of `frontmatter/cover.typ`, `backmatter/back-cover.typ`, `cover-spread.typ`, the `cov-*` definitions in `styles.typ`, and `assets/cover/cover-panorama-night.png`. Never replace, redesign, or substitute the cover, or use the building photograph or any alternative image in its place, unless the user explicitly asks. Exclude the cover from all future redesign and refactoring scopes. The earlier artwork (`cover-panorama-v2.jpg`, `cover-front-art.svg`) is kept as the source.
- **Khmer Primary Language Strictness**: NEVER translate Khmer headings, subtitles, chapter indicators, or labels into English. Preserve `ជំពូក ០១`, `ជំពូក ០២` as authentic Khmer (never "CHAPTER ONE"). Khmer numerals and official nomenclature must remain intact. English text is permitted only when it is already an official bilingual term in the source document.
- **Face-First Portrait Rule**: All profile and founder photography must prioritize the human head and face. Never crop or cut off faces. Maintain top-aligned framing for vertical portraits.
- **Compositional Balance**: Maintain balanced vertical distribution across A4 spreads. Avoid awkward empty lower spaces or excessive clustering.

## 4. Typst 0.15.1 Implementation Safeguards
- **Clipping**: Never use `rect(..., clip: true)`. Always use `block(..., clip: true)`.
- **Block Margins**: `block(margin: ...)` is invalid syntax in Typst 0.15.1. Use `pad(...)` or `inset`.
- **Page Dimensions**: Standard A4 (`210mm x 297mm`), margins: top 2.5cm, bottom 2.5cm, inside 2.8cm, outside 2.2cm.

## 5. Source of Truth & Content Rules
- Text content source of truth: `sources/original-docx-searchable.txt`.
- Never invent institutional data, statistics, SME names, or official ministry titles.
- Khmer spelling, orthography, and official nomenclature must be strictly preserved.

## 6. Agent Architecture & Delegation Matrix
Work is routed to specialized subagents located in `.agents/agents/`:
- `khmer-editor` (`model: pro`): Khmer grammar, institutional tone, orthography, source verbatim accuracy.
- `editorial-designer` (`model: flash`): Typography hierarchy, zero-box layouts, visual grids, color distribution.
- `typst-engineer` (`model: inherit`): Typst markup, functions, layout code, compilation fixes, build validation.
- `publication-qa` (`model: flash`): Automated pre-flight checks, page count verification, broken asset checks.

## 7. Delegation & Token Optimization Policy
- **Concurrency**: Maximum 2 subagents running in parallel.
- **File Access Scope**: Subagents must only read the specific chapter or component assigned; never load the full publication tree.
- **Line Budget**: Read files in targeted ranges (<150 lines per read) using line numbers.
- **Validation**: Every modification must be validated with `python tools/validate_build.py` before completion.
- **Git Safety**: Never run `git commit`, `git reset`, `git stash`, or `git checkout --`. Protect user working tree.

## 8. Workspace Cleanup & Design Asset Lifecycle
All future AI agents must strictly follow the repository lifecycle policy:
- **Central Principle**: Temporary design previews and prototypes must not accumulate indefinitely. Once a design has been explicitly approved, successfully implemented, compiled, and verified in production, remove its unnecessary temporary review files. Preserve all production dependencies, official sources, and essential project documentation.
- **Stage A (Design Exploration)**: Keep temporary prototypes and exploratory files strictly isolated inside designated chapter directories (e.g. `scratch/ch1-redesign/`). Never scatter temporary previews across the root directory or production folders.
- **Stage B (User Review)**: Retain all active preview PNGs, prototype PDFs, and Typst test sources while awaiting user approval. Never delete active review files while a decision is pending. If rejected, clean up rejected experimental files when no longer needed.
- **Stage C (Approved Design)**: Once approved, preserve the approved design files until successfully integrated into production.
- **Stage D (Production Integration & Cleanup)**: After the design is merged into production, Typst compilation succeeds, QA passes, and assets are confirmed, safely purge the temporary review materials associated with that completed stage.
- **Protected Elements**: Never delete production files (`main.typ`, `main.pdf`, `styles.typ`, `chapters/*.typ`), production-referenced assets in `assets/`, official source texts in `sources/`, the locked cover (`frontmatter/cover.typ`), design system documentation, or QA tools.
