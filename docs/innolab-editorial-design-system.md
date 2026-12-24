# InnoLab Kampong Thom — Master Editorial Design System & Typography Standard
**Season 1: 2025–2026 Official Publication**
*Document Version: 2.2 (Final Quality-Control & Font-Weight Resolution Release)*
*Engine: Typst 0.15.1 · Target Format: A4 (210 x 297mm) Vertical*

**Current chapter preview standard**. Use the [approved Chapter 1 V3 design guide](innolab-chapter-design.md) for Chapter 2 and later chapter previews. It supersedes the V2.2 chapter typography, spacing and paragraph alignment below. The rest of this document records the original system and its design rationale.

---

## 1. Executive Summary & Design Philosophy

The publication for **ASIP InnoLab Kampong Thom** is an official monograph documenting the entrepreneurial revitalization, agro-industrial transformation, and technological innovation ecosystem in Kampong Thom province.

The editorial design system is built upon four foundational pillars:
1. **Dignity & Documentary Authenticity**: Every page treats Cambodian provincial reality with respect, showcasing real entrepreneurs, authentic agricultural production, and verified fieldwork without corporate superficiality or stock imagery.
2. **Khmer Typographic Supremacy**: Khmer is the sovereign language of the book. Typography is engineered for effortless readability, ample vertical breathing room, and optical balance on standard A4 print.
3. **The Refined Zero-Box Principle**: Content is freed from decorative container boxes, rounded card widgets, and saturated pill shapes. Information hierarchy is articulated through intentional negative space, architectural typography, authentic photography, and delicate hairline rules. Subtle tonal fields (`#F7F7F3` / `#FBFBFA`) and architectural panels are permitted only where they genuinely aid clarity, structure, and contrast.
4. **Contextual Layout Precision**: Page compositions adapt to content density, balancing structured 2-column narrative grids with dynamic documentary spreads.

---

## 2. Documentary Editorial Direction

The approved visual direction for InnoLab Kampong Thom is **Documentary Editorial Monograph**:
* **Tactile Paper Atmosphere**: The book operates on warm, breathable paper cream backgrounds (`#FBFBFA` / `#F7F7F3`), creating an intimate monograph feel reminiscent of international art, documentary, and institutional monographs (e.g. Phaidon, Steidl, Lars Müller).
* **Photographic Integrity**: Project photography is treated as documentary evidence, never as decorative filler. Full-bleed hero photographs feature 100% natural daylight color without murky full-page colored overlays or heavy artificial tinting.
* **Asymmetrical Balance**: Layouts employ asymmetric tensions (e.g. pairing an open geographic context map with an authentic enterprise documentary photograph) rather than rigid, repetitive commercial templates.
* **Architectural Typography**: Bold Khmer display typography (`Kdam Thmor Pro`) serves as an architectural anchor for chapter titles, section numerals, and statistics, while humanist sans-serif (`Kantumruy Pro`) guarantees smooth, fatigue-free body reading.

---

## 3. Brand Color Palette

The publication enforces a strict, calibrated 5-tier color palette:

| Color Role | Color Name | Hex Code | Typst Variable | Usage & Application |
| :--- | :--- | :--- | :--- | :--- |
| **Primary Institutional** | InnoLab Deep Teal | `#114554` | `c-teal` | Main headings, chapter titles, key statistical numbers, primary divider accents |
| **Deep Contrast** | Nocturnal Teal Dark | `#0A2B35` | `c-teal-dark` | Photographic vignettes, high-contrast text over imagery, cover structure |
| **Accent Gold (Dark)** | Warm Sand Gold | `#B39246` | `c-sand-dark` | Section numbering, kicker tags, primary dividing lines, stat indicators |
| **Accent Gold (Light)** | Sand Gold Light | `#D8B86C` | `c-sand` | Fine divider rules, secondary highlights, subtle decorative borders |
| **Soft Highlight** | Pale Sand Cream | `#F4E8C1` | `c-sand-light` | Captions on dark backgrounds, badge text, subtle highlight zones |
| **Master Background** | Clean Paper Cream | `#FBFBFA` | `c-paper` | Master page background for all interior editorial spreads |
| **Secondary Background** | Architectural Cream | `#F7F7F3` | `c-cream` | Subtle alternating column fills, quiet metadata fields, informational panels |
| **Text Primary** | Neutral Charcoal | `#2B2D2F` | `c-charcoal` | Standard body paragraphs, narrative copy (superior print contrast) |
| **Text Secondary** | Muted Slate Gray | `#5A5E63` | `c-muted` | Image captions, running headers/footers, metadata, secondary notes |
| **Dividers** | Architectural Hairline | `#D9DCDD` | `c-line` | Subtle horizontal and vertical separation hairlines (`0.3pt`–`0.5pt`) |

---

## 4. Khmer Typography System & Font Family Evaluation

### Comprehensive Font-Engine Findings (Typst 0.15.1 / HarfBuzz)
A rigorous technical investigation was conducted across all installed Khmer fonts on the system to resolve reported glyph stuttering, cluster duplication, and stacking anomalies:

```
┌────────────────────────────────────────────────────────────────────────────────────────────────────────┐
│ KHMER FONT RENDERING & HARFBUZZ COMPATIBILITY AUDIT                                                    │
├──────────────────────────┬──────────────┬────────────────────────┬─────────────────────────────────────┤
│ Font Family Name         │ Format/Origin│ HarfBuzz Compatibility │ Technical Status & Recommendation   │
├──────────────────────────┼──────────────┼────────────────────────┼─────────────────────────────────────┤
│ Kantumruy Pro (Regular)  │ Variable TTF │ 100% Flawless          │ APPROVED: Primary Body Font (400)   │
│ Kantumruy Pro (Medium)   │ Variable TTF │ PDF Stream Anomaly     │ PROHIBITED: ActualText boundary bug │
│ Kdam Thmor Pro (Bold)    │ TTF (Google) │ 100% Flawless True Bold│ APPROVED: Display Headings & KPIs   │
│ AKbalthom Moul 1         │ TTF (Modern) │ Flawless (1-Line Only) │ CONDITIONAL: 1-Line Ceremonial Only │
│ Khmer OS Battambang      │ TTF (2007)   │ INCOMPATIBLE (Fails)   │ DISAPPROVED: Severe Glyph Stutter   │
│ Khmer OS Siemreap        │ TTF (2007)   │ INCOMPATIBLE (Fails)   │ DISAPPROVED: Severe Glyph Stutter   │
│ Khmer OS Muol            │ TTF (2007)   │ INCOMPATIBLE (Fails)   │ DISAPPROVED: Coeng Cluster Stutter  │
└──────────────────────────┴──────────────┴────────────────────────┴─────────────────────────────────────┘
```

#### Detailed Font Diagnostics
1. **The Origin of Battambang & Siemreap Rendering Failures**:
   - The installed `KhmerOSbattambang.ttf` and `KhmerOSsiemreap.ttf` files date from **2005–2007 (Version 1.10)** by Danh Hong / Open Forum of Cambodia.
   - These legacy binaries were engineered for the pre-2008 Microsoft Uniscribe engine in Windows XP/Vista using early OpenType `khmr` lookup tables.
   - Typst 0.15.1 utilizes the modern **HarfBuzz** complex script shaping engine, which strictly executes modern Unicode Khmer cluster reordering natively.
   - When HarfBuzz shapes text with these 2007 legacy fonts, the font's internal `abvf`, `blwf`, and `clig` lookups conflict with HarfBuzz's native cluster reordering.
   - **Empirical Failure Symptoms**:
     - Consonants followed by upper vowels duplicate: `ល` + `ិ` -> `លិលិត` (in `ផលិត`), `ន` + `ិ` -> `និនិិង` (in `និង`), `ទ` + `ិ` -> `ទិទិិស` (in `ទិស`), `ស` + `ិ` -> `កសិសិិ` (in `កសិ`).
     - Subscript coeng clusters duplicate: `ក` + `្` + `ន` + `ុ` -> `ក្នុក្នុង` (in `ក្នុង`), `ចន្ទី` -> `ចន្ទីន្ទី`, `ដំឡូង` -> `ដំដំឡូឡូង`.
   - **Conclusion**: `Khmer OS Battambang` and `Khmer OS Siemreap` **cannot be used in Typst 0.15.1**. They are formally disqualified.
2. **Kantumruy Pro Variable-Font Weight Resolution & PDF Text Export Mechanism**:
   - **Native Variable Font Recognition**: Typst 0.15 introduced native variable-font support. Querying `typst fonts --variants` confirms that `Kantumruy Pro` is identified as a variable font (`KantumruyPro-VariableFont_wght.ttf`, weight axis 100–700, default 400).
   - **Variable Axis Instantiation**: Typst 0.15.1 dynamically configures the `wght` variation axis and instantiates a static subset directly into the PDF. It does **not** perform synthetic faux-bold double-striking; TTF table inspection confirms that glyph outlines and advance widths are dynamically calculated from the variable axis (advance widths scale from 624 to 632 units between 400 and 500), and each glyph is drawn exactly once on the visual canvas.
   - **The PDF Content Stream Duplication Mechanism**:
     - While visual rendering shows no doubled contours, Typst's PDF text generation pipeline wraps complex script clusters in PDF Tagged Structure `/Span <</ActualText ...>> BDC ... EMC` blocks for searchability.
     - In weight 500 (Medium), the slight vertical metric shift of the upper vowel (`ី`) causes Typst to emit a separate coordinate transform matrix (`cm`) for the upper vowel glyph.
     - In doing so, Typst prematurely closes the `/Span <</ActualText>>` structure with `EMC` before drawing the upper vowel, and then draws the vowel in an unspanned `q ... BT ... ET Q` block.
     - Because this trailing glyph is outside the `ActualText` span, Typst maps it in `/ToUnicode` to the entire cluster Unicode string (`<179317D2179117B8>` = `ន្ទី`).
     - Consequently, PDF text extractors (PyMuPDF, pdftotext, screen readers) read both the `ActualText` span (`ន្ទី`) AND the unspanned glyph via `/ToUnicode` (`ន្ទី`), resulting in duplicate cluster text extraction: `«រតនាគារស្វាយចន្ទីន្ទី»`.
     - At native `weight: "regular"` (400), all glyphs remain enclosed inside a single `ActualText` span, resulting in 100% clean text extraction with zero duplication.
   - **Conservative Production Rule**:
     - Until upstream Typst complex-script PDF cluster exporter behavior is updated, retain the conservative production standard:
       - **`Kantumruy Pro Regular (400)` only**.
       - **No Medium or Bold weight in `Kantumruy Pro`**.
       - **`Kdam Thmor Pro Bold (700)`** for display and headline emphasis.
       - Use **color contrast** (`c-teal` `#114554`) and **size differentiation** for supporting hierarchy.
3. **Kdam Thmor Pro (The Proven True-Bold Display Standard)**:
   - Dedicated geometric display font with true bold vector outlines.
   - Does not undergo synthetic faux-bolding; shapes 100% cleanly in HarfBuzz without double-strike artifacts or character stuttering.
   - Confirmed as the permanent **Display, Section Heading, KPI, and Bold-Accent Font**.
4. **AKbalthom Moul 1 (Monospaced Proportions & 1-Line Ceremonial Restriction)**:
   - Modern OpenType Moul font with clean cluster shaping that eliminates the coeng stuttering of legacy `Khmer OS Muol`.
   - **Architectural Characteristic**: Features monumental, ornamental glyph proportions and wide character advances designed for temple inscriptions, royal seals, and ceremonial decrees.
   - **Multi-Line Failure in Narrative Text**: When forced into multi-line justified narrative paragraphs, its wide advances produce gaping white spaces ("rivers") and awkward phrasing gaps.
   - **Strict Protocol**: `AKbalthom Moul 1` is strictly restricted to **single-line ceremonial headings** (`1-line maximum`, e.g. `ព្រះរាជាណាចក្រកម្ពុជា`). It is **strictly prohibited for continuous body/narrative text, table cells, or captions**.
5. **Laboratory Specimen Annotations vs. Publication Typography Floor**:
   - The small technical labels (5pt–7.5pt) on the 4 specimen sheets (e.g. `[LAB SPECIMEN: ...]`, `Weight: Regular (400)`) are diagnostic engineering metadata only.
   - They do **NOT** belong to the publication typography system.
   - The publication's absolute minimum supporting text floor remains firmly locked at $\ge 8.5\text{pt}$ for all interior elements (running headers/footers, table data, captions, notes).

---

## 5. Refined Master Typography Scale (13 Core Elements)

Following specimen verification, all supporting typography levels sit at $\ge 8.5\text{pt}$ to guarantee print clarity:

```
┌────────────────────────────────────────────────────────────────────────────────────────────────────┐
│ 13-ELEMENT REFINED MASTER TYPOGRAPHY SCALE (V2.1)                                                  │
├────┬─────────────────────────────┬─────────────────┬──────────┬─────────────┬───────────┬──────────┤
│ No │ Element Name                │ Font Family     │ Weight   │ Size Range  │ Leading   │ Color    │
├────┼─────────────────────────────┼─────────────────┼──────────┼─────────────┼───────────┼──────────┤
│ 01 │ Chapter Title (One Line)    │ Kdam Thmor Pro  │ Bold     │ 17.5–22.0pt │ 16.0–20pt │ Teal     │
│ 02 │ Section Heading             │ Kdam Thmor Pro  │ Bold     │ 14.5–18.0pt │ 14.0–16pt │ Teal     │
│ 03 │ Subheading                  │ Kdam Thmor Pro  │ Bold     │ 12.0–14.0pt │ 12.0–14pt │ Gold     │
│ 04 │ Lead Narrative Block        │ Kantumruy Pro   │ Regular  │ 10.5–11.0pt │ 15.0–16pt │ Charcoal │
│ 05 │ Standard Body Text          │ Kantumruy Pro   │ Regular  │ 10.0pt      │ 14.2pt    │ Charcoal │
│ 06 │ Compact Body (Conditional)  │ Kantumruy Pro   │ Regular  │ 9.2pt       │ 12.8pt    │ Charcoal │
│ 07 │ Pull Quote                  │ Kdam Thmor Pro  │ Bold     │ 12.5–13.5pt │ 17.0–18pt │ Teal     │
│ 08 │ Image Caption               │ Kantumruy Pro   │ Regular  │ 9.0–9.5pt   │ 12.5pt    │ Muted    │
│ 09 │ Chart Title                 │ Kdam Thmor Pro  │ Bold     │ 11.0–12.0pt │ 12.0pt    │ Teal     │
│ 10 │ Chart / Table Labels        │ Kantumruy Pro   │ Regular  │ 9.0–9.5pt   │ 11.5pt    │ Teal/Dark│
│ 11 │ Table Data Text             │ Kantumruy Pro   │ Regular  │ 9.0–9.5pt   │ 12.2pt    │ Charcoal │
│ 12 │ Statistical Numerals (KPIs) │ Kdam Thmor Pro  │ Bold     │ 20.0–24.0pt │ 21.0pt    │ Teal     │
│ 13 │ Running Header & Footer     │ Kantumruy Pro   │ Regular  │ 8.5–9.0pt   │ 11.0pt    │ Muted    │
└────┴─────────────────────────────┴─────────────────┴──────────┴─────────────┴───────────┴──────────┘
```

> [!IMPORTANT]
> **No Supporting Text Shrinkage**: Supporting typography (captions, chart labels, table data, and footers) must **NEVER be reduced below 8.5pt** simply to force content onto a page. Legibility and print dignity take priority over arbitrary compaction.

---

## 6. Proportional Leading & Vertical Clearance Guidelines

Khmer script contains multi-tiered vertical structures consisting of base consonants, stacked sub-consonants (`ជើង`), upper vowels (`ិ`, `ី`, `ឹ`, `ឺ`), and superior diacritics (`៍`, `័`, `៌`).

### Calibrated Leading Principles
* **Evidence-Based Clearance**: Leading values are determined through actual specimen rendering with `Kantumruy Pro` rather than an inflexible mathematical dogma.
* **Standard Leading Baseline**:
  * For **10.0pt Body Text**: Calibrated leading is **`14.2pt`** (proportional clearance ~1.42×). This provides generous breathing room and completely prevents diacritic collisions.
  * For **9.2pt Compact Body**: Calibrated leading is **`12.8pt`** (~1.39×).
  * For **10.5pt Lead Narrative**: Calibrated leading is **`15.0pt`** (~1.43×).
  * For **9.2pt Captions & Table Cells**: Calibrated leading is **`12.2pt`–`12.5pt`** (~1.33×–1.36×).
* **Collision Threshold Warning**: Leading $< 1.0\times$ causes upper vowels and lower subscripts on consecutive lines to collide. The legacy `8.2pt` font with `7.3pt` leading found in older drafts is strictly prohibited.

---

## 7. Contextual Paragraph Alignment Rules

Khmer typography behaves fundamentally differently from Latin typography because Khmer does not use spaces between words; zero-width spaces define lexical boundaries, and spaces indicate phrase or clause pauses.

Rather than imposing an absolute rule that all narrative must be justified, alignment is applied contextually based on measure (column width) and content type:

### A. When to Use Fully Justified (`justify: true`)
* **Standard 2-Column Editorial Narratives**: When column width is $\ge 70\text{mm}$, justification creates clean, authoritative typographic edges that match the architectural dignity of the monograph.
* **Formal Lead Paragraphs**: Broad opening narrative blocks spanning wide margins where word density is sufficient to prevent loose spacing.
* **Chapter Introductions**: Formal introductory addresses and institutional executive summaries.

### B. When to Use Left-Aligned / Ragged-Right (`justify: false`)
* **Narrow Column Layouts**: Any column width $< 65\text{mm}$ (e.g. 3-column layouts or asymmetrical sidebar notes) where justification would introduce unsightly "rivers" or artificial gaps between Khmer words.
* **Image Captions**: Explanatory notes below photography must always be left-aligned (`justify: false`) to preserve natural phrasing.
* **Table Cells & Data Listings**: Data values, company profiles, and metric descriptions must be left-aligned for rapid visual scanning.
* **Pull Quotes & Callouts**: Asymmetrical editorial quotes and highlight snippets must remain left-aligned or center-aligned as designed.
* **Running Headers and Footers**: Always left-aligned or right-aligned flush to the outer margins.

---

## 8. The Nuanced Zero-Box Principle

The InnoLab publication strictly enforces a **Zero-Box editorial architecture**, defined with precision:

### What Is Strictly Prohibited:
* ❌ Enclosing text blocks inside rounded container cards (`radius: 4pt–8pt`).
* ❌ Heavy 4-sided borders around standard content.
* ❌ Saturated, multi-colored pill containers or web-dashboard card styling.
* ❌ Arbitrary drop shadows or elevated card effects.

### What Is Permitted & Encouraged:
* ✅ **Intentional Architectural Panels**: Full-width or column-wide subtle background tonal fields (`#F7F7F3` or `#FBFBFA`) that delineate thematic sections (e.g. the 2-column index panel on page 7).
* ✅ **Hairline Structural Rules**: Delicate horizontal rules (`0.4pt`–`0.5pt + c-line`) and warm gold accents (`1.2pt`–`1.5pt + c-sand`) that guide the eye without trapping content.
* ✅ **Photo Backdrops & Vignettes**: Controlled, natural photo backgrounds where text sits with high contrast and zero box borders.
* ✅ **Negative Space Grouping**: Grouping related conceptual blocks through intentional whitespace (`3mm`–`8mm`) rather than drawn outlines.

---

## 9. Page Dimensions, Margins & Editorial Grids

* **Page Geometry**: Standard A4 (`210mm x 297mm`), vertical orientation.
* **Standard Editorial Margins**:
  * Top Margin: `22mm`
  * Bottom Margin: `20mm`
  * Inside (Spine / Gutter) Margin: `24mm` (guarantees binding clearance for 74+ page bound print).
  * Outside Margin: `20mm`
* **Full-Bleed Photographic Margins**: `0mm` (edge-to-edge full bleed with critical text inset at least `22mm` from outer trim edges).
* **Grid Archetypes**:
  * **2-Column Balanced Grid**: `columns(2, gutter: 5mm)` — Optimal measure for Khmer body text on A4 (`75mm` column width, ~50–65 characters per line).
  * **3-Column Metric Grid**: `grid(columns: (1fr, 1fr, 1fr), gutter: 4.5mm)` — Used for KPI statistics, SME matrices, and multi-metric comparisons.
  * **Asymmetrical Split Grid**: `grid(columns: (1fr, 1.15fr), gutter: 6mm)` — Used for pairing maps with documentary photography.

---

## 10. Photography & Visual Storytelling Guidelines

1. **Documentary Authenticity**: Only authentic photographs from ASIP project activities, SME workshops, provincial field evaluations, and verified Kampong Thom locations may be used. Stock photography and synthetic AI imagery are strictly prohibited.
2. **Purity of Daylight Color**: Do NOT apply full-page color overlays, heavy gradient scrims, or saturated color washes across daylight scenes. Keep skies, landscapes, and human portraits in 100% natural color.
3. **Face-First Portrait Rule**: Vertical SME and leadership portraits must prioritize the human head and face. The top of the head must never be cropped. Framing must remain top-aligned.
4. **Hero Image Placement**: Full-page hero photographs are prioritized on spread right (recto) pages, with text positioned over subtle, dedicated bottom-edge vignettes. Full-bleed is NOT mandatory for every chapter, but reserved for documentary chapter openers.
5. **No Decorative Placeholders**: Never insert photographs merely to fill blank space. Every image must communicate a tangible project reality.

---

## 11. System Governance & Categorization Matrix

To guide design decisions clearly, every rule in this specification is categorized into one of four distinct levels:

| Governance Category | Status | Rules & Parameters |
| :--- | :--- | :--- |
| **1. Approved Rules** | **Firm Standards** (Mandatory across all pages) | • Permanent Cover Lock (Cover B "Golden sun": `cov-*` in `styles.typ` and `cover-panorama-night.png` never modified).<br>• Khmer sovereign language (no unnecessary English words or translated headings).<br>• Khmer numerals (`០`–`៩`) across all folios, statistics, and tables.<br>• Face-First portrait framing.<br>• Typst 0.15.1 compatibility (`block(clip: true)`, never `rect(clip: true)`).<br>• Primary Body Font: **`Kantumruy Pro Regular (400)`** at **10.0pt** / `14.2pt` leading. Non-default weights (`500+`) are avoided due to Typst PDF ActualText cluster boundary splitting.<br>• Display & Heading Font: **`Kdam Thmor Pro Bold (700)`** (true bold outlines, 100% clean).<br>• Supporting typography floor: **Minimum 8.5pt** (no micro-text; specimen annotations are diagnostic lab metadata only).<br>• Zero-Box: No rounded cards or saturated container boxes.<br>• Font Ban: **`Khmer OS Battambang`, `Khmer OS Siemreap`, and `Khmer OS Muol` are banned** due to Typst HarfBuzz glyph stuttering. |
| **2. Recommended Defaults** | **Primary Baseline** (Standard implementation) | • Palette: Primary Teal (`#114554`), Accent Gold (`#B39246`), Paper Cream (`#FBFBFA`).<br>• Alignment: Justified (`justify: true`) on standard 2-column body narrative ($\ge 70\text{mm}$).<br>• Recto hero photo placement on documentary openers. |
| **3. Conditional Exceptions** | **Contextual Allowances** (Permitted when justified) | • Compact Body: **9.2pt** with `12.8pt` leading (only on tight 2-column pages).<br>• Left-Aligned Body: Allowed on narrow columns ($< 65\text{mm}$) to eliminate loose word gaps.<br>• Subtle Architectural Tonal Panels: Permitted where thematic grouping benefits from soft paper fills (`#F7F7F3`).<br>• Ceremonial Font: **`AKbalthom Moul 1`** strictly permitted for 1-line ceremonial headings only (prohibited for narrative copy; legacy `Khmer OS Muol` is prohibited). |
| **4. Values Requiring Further Testing** | **Empirical Validation** (Validate during chapter work) | • Large multi-column financial and SME tables in Chapters 4 & 5 (test 9.0pt vs 9.5pt data cells).<br>• Multi-phase circular economy and value-chain diagrams (ensure vector line labels do not collide).<br>• Multi-tier bilingual institutional partner signature blocks. |

---

## 12. Pre-Flight Quality Assurance Checklist

Before finalizing any chapter or spread, verify against this pre-flight checklist:

- [ ] **Engine**: Compiled strictly with Typst `0.15.1` (exit code 0).
- [ ] **Color Palette**: Hex values conform to the InnoLab brand palette.
- [ ] **Body Typography**: Standard body is `10.0pt` (compact fallback `9.2pt` only when required).
- [ ] **Supporting Typography**: Captions and table data are `9.0–9.5pt`; headers/footers $\ge 8.5\text{pt}$.
- [ ] **Font Validation**: Uses `Kantumruy Pro` (Regular 400 only) and `Kdam Thmor Pro` (display). No legacy `Khmer OS` fonts.
- [ ] **Vertical Clearance**: Leading provides adequate breathing room; no colliding subscripts or vowels.
- [ ] **Alignment Logic**: Justified on broad narrative; left-aligned on captions, narrow notes, and tables.
- [ ] **Numerals**: All numbers use authentic Khmer digits (`០`–`៩`).
- [ ] **Zero-Box Audit**: No arbitrary rounded cards or saturated pill buttons.
- [ ] **Image Clipping**: Implemented via `block(..., clip: true)` (never `rect(..., clip: true)`).
- [ ] **Asset Quality**: All embedded photography $\ge 150$ DPI for print reproduction.
- [ ] **Cover Lock**: Cover B (`frontmatter/cover.typ`, `cov-*` in `styles.typ`, `cover-panorama-night.png`) remains permanently untouched.

---

## 13. AI Assistant Quick-Reference Card

```markdown
================================================================================
INNOLAB EDITORIAL DESIGN SYSTEM — AI ASSISTANT CHEAT SHEET (V2.1)
================================================================================
1. LANGUAGE: Publication is 100% Khmer. Communication with user is 100% English.
2. NUMERALS: Always use Khmer digits (០១២៣៤៥៦៧៨៩).
3. FONTS:
   - Body & Supporting: Kantumruy Pro (Regular 400 ONLY; avoid 500+ due to PDF stream cluster split).
   - Display & Headings: Kdam Thmor Pro (Bold 700 - true bold).
   - Ceremonial Fallback: AKbalthom Moul 1 (1-line ceremonial headings only).
   - BANNED: Khmer OS Battambang, Siemreap, Muol (cause glyph stuttering in Typst).
4. SIZES & LEADING:
   - Standard Body: 10.0pt (leading: 14.2pt) -> PRIMARY BASELINE
   - Compact Body:  9.2pt  (leading: 12.8pt) -> ONLY WHEN NECESSARY
   - Lead Narrative:10.5pt (leading: 15.0pt)
   - Headings:      Section: 14.5–18.0pt | Subheading: 12.0–14.0pt | Chapter: 17.5–22.0pt
   - Supporting:    Captions: 9.0–9.5pt | Labels: 9.0–9.5pt | Tables: 9.0–9.5pt
   - Foliation:     Header & Footer: 8.5–9.0pt (NEVER < 8.5pt)
   - Stat Callouts: 20.0–24.0pt Bold
5. ALIGNMENT:
   - Justified (justify: true) on standard 2-col narrative (>= 70mm measure).
   - Left-aligned (justify: false) on captions, narrow sidebars (< 65mm), quotes, tables.
6. ZERO-BOX: No rounded container cards or pill shapes. Architectural tonal panels (#F7F7F3)
   and fine hairline rules (0.4pt c-line, 1.2pt c-sand) are permitted for structure.
7. COLORS: Teal (#114554), Sand Gold (#B39246 / #D8B86C), Paper Cream (#FBFBFA / #F7F7F3),
   Charcoal (#2B2D2F), Muted Slate (#5A5E63).
8. PHOTOS: Natural color only (no dark full-page tinting). Face-first vertical portraits.
9. MARGINS: A4 vertical, top 22mm, bottom 20mm, inside/gutter 24mm, outside 20mm.
10. PERMANENT LOCK: Never modify frontmatter/cover.typ, the cov-* definitions in styles.typ, or cover-panorama-night.png.
================================================================================
```

---

## 14. Document Version Changelog

* **Version 1.0 (Initial Draft)**: Baseline audit and preliminary style rules.
* **Version 2.0 (Master Standard)**: Introduction of 13-element master scale, 10.0pt body target, and zero-box principles.
* **Version 2.1 (Final QC Release)**:
  - Codified the technical diagnosis of legacy `Khmer OS` font failures in Typst 0.15.1 HarfBuzz shaper (glyph stuttering / duplication).
  - Formally approved `Kdam Thmor Pro Bold` as the display and heading font standard.
  - Designated modern `AKbalthom Moul 1` as the ceremonial decree display fallback.
  - Updated supporting typography floor to $\ge 8.5\text{pt}$ (captions, labels, and tables calibrated to `9.2pt`).
  - Implemented authentic Khmer numeral foliation (`សន្លឹកពិសោធន៍ទី ១`–`៤`) in the specimen PDF.
  - Refined paragraph alignment to contextual standards (justified on wide body, left-aligned on narrow sidebars/captions).
  - Clarified nuanced Zero-Box principle (prohibiting arbitrary rounded cards, permitting architectural tonal panels).
* **Version 2.2 (Technical Accuracy & PDF Stream Resolution Release)**:
  - Investigated Typst 0.15.1 variable font handling via `typst fonts --variants` and embedded TTF subset inspection.
  - Confirmed that Typst natively instantiates the variable font's `wght` variation axis (advance widths scale from 624 to 632 units); disproved synthetic faux-bold double-striking.
  - Discovered the exact root cause of duplicate text extraction in PDF readers for Medium (500): a PDF Tagged Structure / `ActualText` span boundary split during multi-tier complex script cluster export.
  - Reaffirmed conservative production standard: `Kantumruy Pro Regular (400)` only, using `Kdam Thmor Pro Bold (700)` and color contrast for visual hierarchy.
  - Restriced `AKbalthom Moul 1` strictly to 1-line ceremonial headings.
  - Clarified that specimen technical annotations (5pt–7.5pt) are diagnostic laboratory metadata, with publication floor firmly at $\ge 8.5\text{pt}$.
