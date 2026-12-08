---
name: typst-publication
description: Typst 0.15.1 compilation standards, layout safeguards, and best practices for the InnoLab publication.
---

# Typst Publication Standards (v0.15.1)

## 1. Syntax Safeguards & Breaking Changes
- **No `rect(clip: true)`**: In Typst 0.15.1, `clip: true` on `rect` is deprecated/invalid. Always wrap images in:
  ```typst
  #block(clip: true, radius: 4pt)[
    #image("assets/...", width: 100%, height: 120pt, fit: "cover")
  ]
  ```
- **No `block(margin: ...)`**: The `margin` parameter is not supported on `block`. Use `pad(x: ..., y: ...)[...]` or `inset: ...`.
- **Paragraphs**: For Chapter 2 and later previews, use `justify: true, linebreaks: "simple"` on Khmer narrative. Keep captions and headings left aligned. Follow the [approved chapter guide](../../../docs/innolab-chapter-design.md) for the full scale.

## 2. Page Setup & Document Structure
- **Dimensions**: Standard A4 (`210mm x 297mm`).
- **Margins**: Top: `2.5cm`, Bottom: `2.5cm`, Inside: `2.8cm`, Outside: `2.2cm`.
- **Compilation Command**:
  ```bash
  typst compile main.typ main.pdf
  ```

## 3. Modular Development Pattern
- Put reusable layout components in `components/`.
- Import components using relative module imports:
  ```typst
  #import "../components/report-elements.typ": *
  ```
- Keep chapters focused solely on content and layout composition.

