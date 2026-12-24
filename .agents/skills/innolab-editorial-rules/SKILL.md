---
name: innolab-editorial-rules
description: Authoritative editorial design system, typography guidelines, and zero-box principles for InnoLab Kampong Thom.
---

# InnoLab Editorial Rules & Design System

## 1. Palette Specifications
- **InnoLab Deep Teal**: `rgb("#114554")` — Primary institutional color, cover backgrounds, major section dividers, and key headers.
- **Warm Gold / Sand**: `rgb("#B39246")` or `rgb("#D8B86C")` — Accent color, stage numerals, badges, and secondary decorative rules.
- **Paper Cream**: `rgb("#FBFBFA")` / `rgb("#F7F7F3")` — Soft reading background, subtle block highlights, clean contrast.
- **Neutral Dark**: `rgb("#2B2D2F")` — Primary body text color. Never use pure `#000000` for body copy.
- **Pure White**: `rgb("#FFFFFF")` — Contrast cards or reversed text on dark teal backgrounds.

## 2. Creative Director Mandatory Directives
- **Permanent Cover Lock (Highest Priority)**: Cover B "Golden sun" (approved 2026-12-24: the `cov-*` definitions in `styles.typ` and `assets/cover/cover-panorama-night.png`) is permanent and approved for the front, spine and back. Never alter, replace, or redesign the cover unless the user explicitly asks. Do not use the building photograph or any alternative image as a replacement. Exclude the cover from all future redesign and refactoring scopes.
- **Khmer Primary Language & Numbering**: NEVER translate Khmer headings, section names, chapter indicators, or labels into English (e.g. keep `ជំពូក ០២`, never "CHAPTER TWO"). Preserve Khmer numerals (`០១`, `០២`, `១០០%`) and institutional terms exactly as written in `sources/original-docx-searchable.txt`.
- **Face-First Portrait Rule**: All profile and winner photographs must prioritize the human head and face. Never crop off the head. Vertical portraits must align to the top of the container (`place(top + center)[#image(..., width: 100%)]`).
- **Compositional Balance**: Avoid large dead voids at the lower margins of pages. Use intentional, balanced vertical spacing and unboxed content flow.

## 3. The Refined Zero-Box Design Principle
- **Rule**: Eliminate web-dashboard styled rounded rectangles, heavy drop shadows, and boxed containers around text.
- **Permitted Architectural Elements**:
  - Intentional background tonal fields (`#F7F7F3`) for thematic grouping.
  - Subtle vertical and horizontal accent rules (`1.2pt + c-sand`, `0.4pt + c-line`) rather than 4-sided boxes.
  - Unboxed images interlocking directly with text blocks in dynamic multi-column grids.

## 4. Chapter typography

For Chapter 2 and later chapter previews, follow [the Chapter 1 V3 design guide](../../../docs/innolab-chapter-design.md) and [innolab-chapter-design](../innolab-chapter-design/SKILL.md). That guide supersedes the earlier chapter typography and alignment settings below.

### Previous master scale (V2.1)
- **Approved Font Stack**:
  - **Body & Supporting Copy**: `Kantumruy Pro` (**Regular 400 ONLY**). In Typst 0.15.1, `Kantumruy Pro` is a variable font whose weight axis is instantiated natively; however, at non-default weights (`medium` / 500), Typst's PDF text export engine exhibits an `ActualText` span boundary split on complex Khmer clusters (`ន្ទី`), causing duplicate cluster text extraction in PDF readers and accessibility tools (`«រតនាគារស្វាយចន្ទីន្ទី»`). At native `weight: 400` (Regular), cluster spans remain unified and extract 100% cleanly. Retain the conservative rule: **Regular 400 only** for `Kantumruy Pro`. Hierarchy for labels, table headers, and kickers must be achieved through **color contrast** (`c-teal` `#114554`), size differentiation, or pairing with `Kdam Thmor Pro Bold`.
  - **Display Headings & KPIs**: `Kdam Thmor Pro` (**Bold 700**). Modern geometric display font with true bold outlines; shapes 100% cleanly in HarfBuzz without double-strike artifacts. Section: `14.5–18.0pt`, Subheading: `12.0–14.0pt`, Chapter Title: `17.5–22.0pt`, Stat Callouts: `20.0–24.0pt`.
  - **Ceremonial Fallback**: `AKbalthom Moul 1` (Strictly restricted to **1-line ceremonial headings** for royal decrees and ministerial titles; strictly prohibited for continuous body/narrative text due to monumental proportions causing excessive line-break gaps and rivers).
  - **Banned Fonts**: `Khmer OS Battambang`, `Khmer OS Siemreap`, and `Khmer OS Muol` are strictly prohibited due to OpenType HarfBuzz shaping incompatibilities in Typst 0.15.1 that cause character stuttering and duplication.
- **Specimen Annotations Disclaimer**: Small technical annotations (5pt–7.5pt) on laboratory specimen sheets are diagnostic engineering metadata only; the actual publication's supporting-text floor remains firmly locked at $\ge 8.5\text{pt}$.
- **Target Sizes & Leading**:
  - Standard Body: `10.0pt` with `14.2pt` leading (Primary baseline).
  - Compact Body: `9.2pt` with `12.8pt` leading (Conditional fallback for tight 2-column layouts).
  - Lead Narrative: `10.5pt–11.0pt` with `15.0pt` leading.
  - Image Captions: `9.0–9.5pt` (`9.2pt` / `12.5pt` leading).
  - Chart & Table Labels: `9.0–9.5pt` (`9.2pt` / `11.5pt` leading).
  - Table Data: `9.0–9.5pt` (`9.2pt` / `12.2pt` leading).
  - Header & Footer: `8.5–9.0pt` (`8.8pt` / `11.0pt` leading).
  - Supporting Typography Floor: NEVER shrink text below `8.5pt`.
- **Paragraph Alignment**:
  - Set `justify: true` on standard 2-column body narrative ($\ge 70\text{mm}$).
  - Set `justify: false` (left-aligned) on captions, narrow sidebars ($< 65\text{mm}$), pull quotes, and table cells.

## 5. Workspace Cleanup & Design Asset Lifecycle
All future editorial redesign tasks must adhere to the 4-stage lifecycle:
- **Central Principle**: Temporary design previews and prototypes must not accumulate indefinitely. Once a design has been explicitly approved, successfully implemented, compiled, and verified in production, remove its unnecessary temporary review files. Preserve all production dependencies, official sources, and essential project documentation.
- **Stage A (Exploration)**: Keep temporary prototypes and exploratory files strictly isolated inside designated chapter directories (e.g. `scratch/ch1-redesign/`). Never scatter temporary previews across the root directory or production folders.
- **Stage B (User Review)**: Retain all active preview PNGs, prototype PDFs, and Typst test sources while awaiting user approval. Never delete active review files while a decision is pending. If rejected, clean up rejected experimental files when no longer needed.
- **Stage C (Approved Design)**: Once approved, preserve the approved design files until successfully integrated into production.
- **Stage D (Production Integration & Cleanup)**: After the design is merged into production, Typst compilation succeeds, QA passes, and assets are confirmed, safely purge the temporary review materials associated with that completed stage.
- **Protected Elements**: Never delete production files (`main.typ`, `main.pdf`, `styles.typ`, `chapters/*.typ`), production-referenced assets in `assets/`, official source texts in `sources/`, the locked cover (`frontmatter/cover.typ`), design system documentation, or QA tools.
