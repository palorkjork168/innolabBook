# InnoLab Kampong Thom — Phase 1 Editorial Redesign: Corrected Prototype Plan

**Document Version**: 2.0 (Corrected & Verified Baseline)  
**Date**: 2026-11-14  
**Status**: Pre-Implementation Proposal (Awaiting Approval)  
**Creative Direction**: Direction 1 — The Human Documentary Monograph  
**Publication Standard**: 74 Pages, A4 Vertical, Typst 0.15.1  

---

## 1. Corrections & Verifications Required by Stakeholders

### A. Resolution of SME Winner Spotlight & Entrepreneur Identity
1. **PDF Pages 40–41 vs. Pages 42–43**:
   - **Verified**: In `main.pdf`, **PDF Pages 40–41** (Printed Folios `៣៤`–`៣៥`) contain the **Chapter 3 Introduction & 4 Core Sectors Spread** (`ស្វែងយល់ពីវិស័យស្នូលទាំង ៤ នៃសហគ្រាសធុនតូច និងមធ្យមទាំង ២០`), not the winner profiles.
   - The individual SME Profiles begin on **PDF Page 42** (Printed Folio `៣៦`).
2. **Clarification of "KS Seed & Meng Leang vs. Lok Kien Sry"**:
   - **Official Record Verification** (from `sources/original-docx-searchable.txt#L508`, `chapters/chapter-03.typ#L229-L255`, and `chapters/chapter-02.typ#L1699-L1702`):
     - **1st Place Champion**: **លោក ឡុក គៀនស្រ៊ី (Lok Kien Sry)** — Founder of **ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក (KS Seed Co., Ltd.)** (SME #3.01, hybrid corn seed biotechnology). Photo: `assets/20SME/9lokKienSry.webp`.
     - **2nd Place Winner**: **លោកស្រី ភិន ភិរម្យ (Phin Phirom)** — Founder of **សិប្បកម្មសុវណ្ណភូមិ (Sovannaphum Handicrafts)** (SME #3.17, traditional krama weaving). Photo: `assets/20SME/17pinPhirom.webp`.
     - **3rd Place Winner**: **លោក អុល ចំណាប់ (Oul Chomnab)** — Founder of **បច្ចេកវិទ្យាគ្រឿងយន្ដ 007 AI (007 AI Machinery)** (SME #3.03, automated agriculture drone/machinery). Photo: `assets/20SME/6oulChomNab.webp`.
     - **SME #3.02**: **លោក ម៉ៅ សៃ (Mao Sai)** — Founder of **កសិដ្ឋាន ម៉ៅ សៃ (Mao Sai Farm)** (free-range chicken breeding).
     - **Note on "Meng Leang"**: **ហេង ម៉េងលាង (Heng Mengleang)** was an early applicant name in draft working notes, but the official finalized publication profile for chicken farming in Chapter 3 is **លោក ម៉ៅ សៃ** (`កសិដ្ឋាន ម៉ៅ សៃ`).
   - **Conclusion**: There is no confusion between enterprise and founder. The 1st Place Champion is **លោក ឡុក គៀនស្រ៊ី** of **ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក**.

---

## 2. Authentic Project Photography Audit for the Cover

We audited all 22 official photographs in `assets/photos/` and 13 photos in `assets/training/` to evaluate authentic cover candidates without generating artificial or synthetic imagery:

| Asset Path | Resolution / Size | Visual Content | Suitability for Monograph Cover |
| :--- | :--- | :--- | :--- |
| **`assets/photos/04.jpg`** | 5.17 MB (High-res) | Real Kampong Thom cashew farmer inspecting harvested cashew nuts in natural sunlight. Rich golden/earthy tones. | **Highest Recommendation (Option A)**. Authentic, emotive, deeply grounded in the province's primary agricultural identity. |
| **`assets/training/fieldVisit/DSC_8583.jpg`** | 1.76 MB (High-res) | ASIP InnoLab expert team conducting an on-site field assessment with an entrepreneur in a rural plantation. | **Strong Candidate (Option B)**. Represents innovation connecting with grassroots field enterprise. |
| **`assets/photos/02.jpg`** | 3.17 MB (High-res) | Wide landscape of community agricultural landscape in Kampong Thom. | **Strong Candidate (Option C)**. Expansive, dignified, documentary scale. |
| **`assets/cover/cover-front-art.svg`** | Vector SVG | Existing vector geometric artwork with bilingual institutional titles. | **Retained as Fallback (Option D)** if stakeholders prefer a purely typographic/vector cover. |

---

## 3. The 6 Prototype Pages: Distinct Layout Typologies

To ensure the publication does not fall into another repetitive formula, each prototype implements a distinct editorial cadence:

```
+-------------------------------------------------------------------------------------------------------------+
|                                    PROTOTYPE LAYOUT TYPOLOGIES                                              |
+---------------------+---------------------+--------------------+--------------------+-----------------------+
| Proto 1: Cover      | Proto 2: TOC Spread | Proto 3: Opener    | Proto 4: Climax    | Proto 5: Spotlight    |
| [Cinematic Hero]    | [Light Multi-Col]   | [Editorial Essay]  | [Photo Reportage]  | [Founder Monograph]   |
+---------------------+---------------------+--------------------+--------------------+-----------------------+
```

---

### Detailed Specification for Each Prototype Page

#### Prototype 1: Front Cover
- **PDF Page**: `1` | **Printed Folio**: None (Cover)
- **Source File**: [`frontmatter/cover.typ`](file:///d:/palorkJork/innolabBook/innolabBook/frontmatter/cover.typ) & [`styles.typ`](file:///d:/palorkJork/innolabBook/innolabBook/styles.typ#L52-L130)
- **Existing Problem**: Vector SVG illustration with flat shapes; zero human presence; looks like an academic report rather than an authentic documentary.
- **Proposed Documentary Layout (Cinematic Hero)**:
  - Authentic high-resolution photograph (`assets/photos/04.jpg` or `DSC_8583.jpg`) occupying the upper two-thirds with an architectural transition to InnoLab Deep Teal at the base.
  - Refined bilingual typography: `មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ` in Moul/Siemreap paired with `INNOLAB KAMPONG THOM` in letter-spaced Barlow.
  - Delicate Sand accent rule (`stroke: 1.5pt + c-sand`) and clean institutional partner credits along the lower margin.
- **Required Assets**: `assets/photos/04.jpg` (or `DSC_8583.jpg`), `assets/logos/innolab-official.svg`, partner logos.

---

#### Prototype 2: Table of Contents Spread
- **PDF Pages**: `3` (Left) & `4` (Right) | **Printed Folios**: `ii` & `iii`
- **Source File**: [`frontmatter/toc.typ`](file:///d:/palorkJork/innolabBook/innolabBook/frontmatter/toc.typ)
- **Existing Problem**: Two consecutive solid Deep Teal pages creating a dense, intimidating dark wall before any reading begins.
- **Proposed Documentary Layout (Light Multi-Column Editorial Spread)**:
  - Transition to Clean Paper Cream (`#F7F7F3`) reading background.
  - Left Page (`ii`): Frontmatter & Chapters 1–2 organized with asymmetric leading, generous margins, and subtle Warm Sand numeral markers (`០១`, `០២`).
  - Right Page (`iii`): Chapters 3, 4, 5, and Appendix arranged in clean rhythm, ending with a small candid workshop photograph (`assets/photos/11.jpg`) anchored at the lower corner.
- **Required Assets**: `assets/photos/11.jpg`, InnoLab typography tokens.

---

#### Prototype 3: Chapter 2 Opener
- **PDF Pages**: `17` (Left) & `18` (Right) | **Printed Folios**: None (Divider spread before page `១៣`)
- **Source File**: [`chapters/chapter-02.typ`](file:///d:/palorkJork/innolabBook/innolabBook/chapters/chapter-02.typ#L9-L16) & [`components/report-elements.typ`](file:///d:/palorkJork/innolabBook/innolabBook/components/report-elements.typ) (`chapter-opener`)
- **Existing Problem**: Monotonous formula (165pt isolated numeral on teal left page, full-bleed photo on right page) repeated identically across all 5 chapters.
- **Proposed Documentary Layout (Asymmetric Narrative Opener)**:
  - Break the formula: Left page becomes an **Editorial Narrative Gateway** on Clean Paper Cream featuring:
    - Large architectural chapter indicator (`ជំពូក ០២` with vertical Sand bar).
    - Chapter title: `យុទ្ធសាស្ត្រ និងដំណាក់កាលនៃគម្រោង`.
    - A 2-column introductory contextual essay introducing the 10-stage methodology.
  - Right page features a full-height documentary photograph of the inception workshop (`assets/training/fieldVisit/DSC_8583.jpg`) with an authentic caption and location credit.
- **Required Assets**: `assets/training/fieldVisit/DSC_8583.jpg`.

---

#### Prototype 4: Final Pitch Day Feature & Climax
- **PDF Page**: `33` (Intro) and/or `36` (Top 3 Winners Showcase) | **Printed Folios**: `២៧` & `៣០`
- **Source File**: [`chapters/chapter-02.typ`](file:///d:/palorkJork/innolabBook/innolabBook/chapters/chapter-02.typ#L1414-L1460, L1656-L1705)
- **Existing Problem**: The emotional climax of the 6-month program is constrained into generic 3-box cards, identical small badges, and standard data lists.
- **Proposed Documentary Layout (Photo Reportage Spread)**:
  - Dynamic photo reportage pacing: Combining authentic stage photos (`assets/photos/finnal-pitching-2.jpg`, `assets/training/training4/DSC_8562.jpg`) with candid pitch moments.
  - A dedicated **Champion Podium Showcase**:
    - 1st Place (KS Seed / Lok Kien Sry) positioned with prominence, accompanied by winning valuation and judges' commentary vignette.
    - 2nd Place (Sovannaphum / Phin Phirom) and 3rd Place (007 AI / Oul Chomnab) balanced with clean unboxed editorial profiles.
- **Required Assets**: `assets/photos/finnal-pitching-2.jpg`, `assets/20SME/9lokKienSry.webp`, `17pinPhirom.webp`, `6oulChomNab.webp`.

---

#### Prototype 5: SME 1st Place Champion Spotlight
- **PDF Page**: `42` | **Printed Folio**: `៣៦`
- **Source File**: [`chapters/chapter-03.typ`](file:///d:/palorkJork/innolabBook/innolabBook/chapters/chapter-03.typ#L226-L260) & [`components/report-elements.typ`](file:///d:/palorkJork/innolabBook/components/report-elements.typ)
- **Existing Problem**: 1st Place Champion **លោក ឡុក គៀនស្រ៊ី (ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក)** is paired with SME #3.02 on a single page, confined to a small $38\text{mm} \times 48\text{mm}$ ID box.
- **Proposed Documentary Layout (Founder Monograph Spotlight)**:
  - Transform Page 42 into a prestigious **Full-Page Entrepreneur Feature**:
    - Generous environmental photo block showing the founder/hybrid corn seeds.
    - Prominent pull-quote highlighting their mission to eliminate Cambodia's reliance on imported crop seeds.
    - Unboxed story columns detailing the biotechnology breakthrough, field testing metrics, and enterprise roadmap.
    - Distinctive Gold Champion Seal (`ជ័យលាភីលេខ ១ · InnoLab Season 1 Champion`).
- **Required Assets**: `assets/20SME/9lokKienSry.webp`, authentic field photos from Chapter 3 assets.

---

#### Prototype 6: Chapter 4 Key Impact & Survey Metrics
- **PDF Page**: `54` | **Printed Folio**: `៤៨`
- **Source File**: [`chapters/chapter-04.typ`](file:///d:/palorkJork/innolabBook/innolabBook/chapters/chapter-04.typ#L17-L79)
- **Existing Problem**: Three heavy teal boxes at the top with rounded corners overpower the page, detaching the impact numbers from the analytical narrative below.
- **Proposed Documentary Layout (Zero-Box Editorial Infographic)**:
  - Eliminate the dark rounded container boxes.
  - Set the core impact numbers (`១០០%`, `៦៦.៧%`, `៥៣.៣%`) directly on Clean Paper Cream in prominent Deep Teal and Warm Sand typography with delicate hairline baseline rules.
  - Pair each stat directly with its qualitative explanation in a balanced 3-column architectural grid, followed by an integrated documentary photo of SME monitoring (`assets/photos/12.jpg`).
- **Required Assets**: `assets/photos/12.jpg`, InnoLab metric typography styles.

---

## 4. Prototype Verification & Execution Architecture

1. **Dedicated Prototype Driver**: All 6 prototypes will be created in an isolated workspace file:
   `prototypes/phase1_prototypes.typ`
   This guarantees that `main.typ` and `main.pdf` remain completely untouched until you explicitly approve the results.
2. **Side-by-Side Visual Renders**: High-resolution before/after PNGs will be exported into `scratch/prototypes/` for side-by-side inspection.
3. **Automated QA Check**: The prototype driver will be compiled and validated with `tools/validate_build.py` to confirm zero Typst 0.15.1 syntax errors.

---

## 5. Summary Table for Quick Reference

| Prototype | Section | PDF Page | Printed Page | Key Visual Asset | Layout Typology |
| :---: | :--- | :---: | :---: | :--- | :--- |
| **Proto 1** | Front Cover | `1` | None | `assets/photos/04.jpg` (Cashew Farmer) | Cinematic Hero Monograph |
| **Proto 2** | Table of Contents | `3` & `4` | `ii` & `iii` | `assets/photos/11.jpg` (Workshop) | Light Multi-Column Editorial |
| **Proto 3** | Chapter 2 Opener | `17` & `18` | None | `assets/training/fieldVisit/DSC_8583.jpg` | Asymmetric Narrative Gateway |
| **Proto 4** | Final Pitch Day | `33` & `36` | `២៧` & `៣០` | `assets/photos/finnal-pitching-2.jpg` | Photo Reportage & Winner Podium |
| **Proto 5** | SME Champion Spotlight | `42` | `៣៦` | `assets/20SME/9lokKienSry.webp` (KS Seed) | Full-Page Founder Monograph |
| **Proto 6** | Chapter 4 Impact Data | `54` | `៤៨` | `assets/photos/12.jpg` (Monitoring) | Zero-Box Editorial Infographic |

---

### Request for Approval
This corrected plan addresses all historical discrepancies and provides verifiable page references, entrepreneur identities, authentic photographic assets, and distinct layout typologies.

Please confirm if you approve this plan so we can proceed to implement and render the isolated prototypes in `prototypes/phase1_prototypes.typ`.
