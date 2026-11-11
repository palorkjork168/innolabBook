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

## 2. The Zero-Box Design Principle
- **Rule**: Eliminate web-dashboard styled rounded rectangles, heavy drop shadows, and boxed containers around text.
- **Editorial Technique**:
  - Use whitespace (vertical spacing 1.5em to 2.5em) to group conceptual sections.
  - Use delicate vertical accent rules (`line(stroke: 1.5pt + rgb("#B39246"), angle: 90deg, length: ...)` or left-borders) rather than 4-sided boxes.
  - Allow images to interlock directly with text blocks in dynamic multi-column grids (`grid(columns: (1fr, 1.2fr), gutter: 20pt, ...)`).
  - Use large, subtle background numerals (opacity 15%) for stage indicators rather than badge pills.

## 3. Typography Standards
- **Font Stack**:
  - Headings: `Siemreap`, `Moul`, or `Kantumruy Pro` (Bold).
  - Body: `Kantumruy Pro` with line spacing `0.85em` to `1.0em`.
- **Khmer Justification**:
  - Always set `justify: false` on Khmer paragraphs to avoid unsightly gaps caused by complex script word boundaries.

