---
name: innolab-editorial-rules
description: Authoritative editorial design system, typography guidelines, and zero-box principles for InnoLab Kampong Thom.
---

# InnoLab Editorial Rules & Design System

## 1. Palette Specifications
- **InnoLab Deep Teal**: `rgb("#114554")` — Primary institutional color, cover backgrounds, major section dividers, and key headers.
- **Warm Gold / Sand**: `rgb("#B39246")` or `rgb("#D8B86C")` — Accent color, stage numerals, badges, and secondary decorative rules.
- **Paper Cream**: `rgb("#F7F7F3")` — Soft reading background, subtle block highlights, clean contrast.
- **Neutral Dark**: `rgb("#2B2D2F")` — Primary body text color. Never use pure `#000000` for body copy.
- **Pure White**: `rgb("#FFFFFF")` — Contrast cards or reversed text on dark teal backgrounds.

## 2. Creative Director Mandatory Directives
- **Permanent Cover Lock (Highest Priority)**: The production cover (`frontmatter/cover.typ`) and its original vector artwork (`cover-front-art.svg`) as compiled in `main.pdf` are permanent and approved. Never alter, replace, or redesign the cover. Do not use the building photograph or any alternative image as a replacement. Exclude the cover from all future redesign and refactoring scopes.
- **Khmer Primary Language & Numbering**: NEVER translate Khmer headings, section names, chapter indicators, or labels into English (e.g. keep `ជំពូក ០២`, never "CHAPTER TWO"). Preserve Khmer numerals (`០១`, `០២`, `១០០%`) and institutional terms exactly as written in `sources/original-docx-searchable.txt`.
- **Face-First Portrait Rule**: All profile and winner photographs must prioritize the human head and face. Never crop off the head. Vertical portraits must align to the top of the container (`place(top + center)[#image(..., width: 100%)]`).
- **Compositional Balance**: Avoid large dead voids at the lower margins of pages. Use intentional, balanced vertical spacing and unboxed content flow.

## 3. The Zero-Box Design Principle
- **Rule**: Eliminate web-dashboard styled rounded rectangles, heavy drop shadows, and boxed containers around text.
- **Editorial Technique**:
  - Use whitespace (vertical spacing 1.5em to 2.5em) to group conceptual sections.
  - Use delicate vertical accent rules (`line(stroke: 1.5pt + rgb("#B39246"), angle: 90deg, length: ...)` or left-borders) rather than 4-sided boxes.
  - Allow images to interlock directly with text blocks in dynamic multi-column grids.

## 4. Typography Standards
- **Font Stack**:
  - Headings: `Siemreap`, `Moul`, `Kdam Thmor Pro`, or `Kantumruy Pro` (Bold).
  - Body: `Kantumruy Pro` with line spacing `0.85em` to `1.0em`.
- **Khmer Justification**:
  - Always set `justify: false` on Khmer paragraphs to avoid unsightly gaps caused by complex script word boundaries.
