# InnoLab Book (Chapters 1–5) — Image Audit & Easy Replacement Guide

Every rendered photograph across **Chapters 1–5** (PDF pp. 10–105, Folios `០១–៩៦`) was audited by pixel dimensions, effective print DPI, crop/aspect fit, and perceptual image hash (catching both exact duplicate paths and renamed copies).

---

## How to Replace Images Effortlessly (No Code Hunting!)

You don't need to search through `.typ` files—and you don't run the risk of changing 3 pages at once when overwriting a shared file! Use [tools/replace_image.py](file:///Users/palorkjork/Documents/software-project/innolabBook/tools/replace_image.py):

### Option A — Drop-Folder Batch Replace (Easiest)
1. Drop your new photos into **`assets/replace-queue/`** named after the **Slot ID** below (for example: `DUP-01.jpg`, `DUP-02.jpg`, `FIT-01.jpg`).
2. Run one command in terminal:
   ```bash
   .venv/bin/python tools/replace_image.py --apply
   ```
   It automatically copies each photo into `assets/replacements/`, updates **only** that exact page's `.typ` line, and recompiles `main.pdf`!

### Option B — Replace One Slot Directly
```bash
.venv/bin/python tools/replace_image.py DUP-01 /path/to/new-photo.jpg
```

### Option C — Check Status Anytime
```bash
.venv/bin/python tools/replace_image.py --list
```

---

## 1. High-Priority Chapter Openers (`[DUPLICATE + LOW-DPI]`)

Right now, **Chapters 2, 3, 4, and 5 Openers** all reuse horizontal interior photos cropped vertically to A4 (`125 DPI`), and Chapters 2 & 5 use the **exact same photo** (`04.jpg`):

| Slot ID | Chapter & Folio | Status Tag | Current Image | What Image Should Replace It |
| :--- | :--- | :--- | :--- | :--- |
| **`DUP-01`** | **Ch 2 Opener** · Folio `២៥` (PDF p. 34) | `DUPLICATE` + `125 DPI` | `/assets/photos/04.jpg` ([chapter-02.typ:476](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-02.typ#L476)) | **Vertical A4 portrait hero photo** (`≥2500×3500 px`) of the Inception Ceremony, keynote stage, or strategic workshop (currently identical to Ch 1 p.05 & Ch 5 Opener). |
| **`DUP-02`** | **Ch 3 Opener** · Folio `៥៣` (PDF p. 62) | `DUPLICATE` + `125 DPI` | `/assets/photos/14.jpg` ([chapter-03.typ:280](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-03.typ#L280)) | **Vertical A4 portrait hero photo** (`≥2500×3500 px`) of a Kampong Thom SME founder/artisan crafting or packaging products (currently reused from Ch 1 Folios `០៩` & `១១`). |
| **`DUP-03`** | **Ch 4 Opener** · Folio `៧៥` (PDF p. 84) | `DUPLICATE` + `125 DPI` | `/assets/photos/12.jpg` ([chapter-04.typ:205](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-04.typ#L205)) | **Vertical A4 portrait hero photo** (`≥2500×3500 px`) of field data collection, factory evaluation, or SME impact assessment (currently reused from Ch 1 Folios `១៤` & `១៦`). |
| **`DUP-04`** | **Ch 5 Opener** · Folio `៩១` (PDF p. 100) | `DUPLICATE` + `125 DPI` | `/assets/photos/04.jpg` ([chapter-05.typ:197](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-05.typ#L197)) | **Vertical A4 portrait hero photo** (`≥2500×3500 px`) of the campus exterior from a fresh angle or cohort graduation looking forward to 2026–2028 (currently identical to Ch 2 Opener & Ch 1 Folio `០៥`). |

---

## 2. Not-Fit / Low-Resolution / Stretched Images (`[NOT FIT]`)

| Slot ID | Chapter & Folio | Status Tag | Current Image | Issue & What Image Should Replace It |
| :--- | :--- | :--- | :--- | :--- |
| **`FIT-01`** | **Ch 2** · Folio `៣១` (PDF p. 40) | `NOT FIT (91 DPI)` | `/assets/photos/ឯកឧត្ដម គី សុខគីម new.jpg` ([chapter-02.typ:688](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-02.typ#L688)) | Wide `2048×1073` (`1.91:1`) banner is stretched vertically to `297 mm` A4 full-bleed (`91 DPI`, cropping >60% horizontally). Replace with a **vertical high-res portrait** (`≥2200×3000 px`, face in upper half) of **H.E. Ky Sokkim** speaking. |
| **`FIT-02`** | **Ch 2** · Folios `៤៧–៤៨` (PDF pp. 56–57) | `NOT FIT (92 DPI)` | `/assets/replace.jpg` ([chapter-02.typ:428](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-02.typ#L428)) | Temporary `1422×948` file named `replace.jpg` is stretched across a `390×260 mm` 2-page spread (`92 DPI`). Replace with a **high-res wide landscape photo** (`≥3200×2100 px`) of **1-on-1 SME mentorship / on-site coaching**. |
| **`FIT-03`** | **Ch 1 Opener** · Folio `០១` (PDF p. 10) | `OPTIONAL DPI (152 DPI)` | `/assets/chapter-openers/ch01-elephant-dimmed.jpg` ([chapter-01.typ:317](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-01.typ#L317)) | Fits compositionally well (`1260×1782 px`), optional upgrade to `≥2480×3508 px` for 300 DPI commercial offset print. |
| **`FIT-04`** | **Ch 1** · Folio `០៣` (PDF p. 12) | `OPTIONAL DPI` | `/assets/aboutKampongThom/kt_map_editorial.png` ([chapter-01.typ:461](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-01.typ#L461)) | `872×766 px` raster map; optional upgrade to `≥1800×1600 px` PNG/SVG so small district names print extra sharp. |
| *(Note)* | **Ch 3** · Folios `៥៥–៧៤` (PDF pp. 64–83) | `LOW-DPI (120–144 DPI)` | `/assets/20SME/*.webp` (`chapters/chapter-03.typ`) | All 20 SME founder portraits are `~600×640 px`. Composition & face framing are good, but if you have the original camera photos (`≥1400×1100 px`), overwriting the matching file in `assets/20SME/` will boost print sharpness to 300 DPI. |

---

## 3. Interior Duplicate & Hidden Renamed-Copy Images (`[DUPLICATE]`)

### Chapter 1 (`Folios ០១–២៤`)
| Slot ID | Folio & PDF Page | Current Image | Duplicate Of | What Image Should Replace It |
| :--- | :--- | :--- | :--- | :--- |
| **`DUP-05`** | Folio `០៧` (PDF p. 16) | `/assets/photos/13.jpg` ([section-12.typ:214](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/ch1-approved/section-12.typ#L214)) | Folio `០៦` (right next page!) & Folio `០៩` | **Landscape photo (`3:2`, `≥1800×1200 px`)** showing SME business resilience, digital tools, or quality control. |
| **`DUP-06`** | Folio `០៩` (PDF p. 18) | `/assets/photos/13.jpg` ([page-09.typ:25](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/ch1-approved/page-09.typ#L25)) | Folio `០៦` | **Landscape photo (`3:2`)** of local agriculture/processing for Pentagonal Strategy strip #2. |
| **`DUP-07`** | Folio `០៩` (PDF p. 18) | `/assets/photos/08.jpg` ([page-09.typ:29](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/ch1-approved/page-09.typ#L29)) | Folio `០៤` | **Landscape photo (`3:2`)** of SME skills / human capital training for Pentagonal Strategy strip #4. |
| **`DUP-08`** | Folio `១១` (PDF p. 20) | `/assets/photos/14.jpg` ([chapter-01.typ:780](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-01.typ#L780)) | Folio `០៩` & Ch 3 Opener | **Landscape photo (`3:2`, `≥1800×1200 px`)** of a local SME workshop or raw-material processing in Kampong Thom. |
| **`DUP-09`** | Folio `១២` (PDF p. 21) | `/assets/photos/03.jpg` ([chapter-01.typ:844](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-01.typ#L844)) | Frontmatter Exec Summary (pp. `viii–ix`) | **Landscape photo (`3:2`, `≥1800×1200 px`)** of Kampong Thom cashew/rice/food agro-processing ecosystem. |
| **`DUP-10`** | Folio `១៦` (PDF p. 25) | `/assets/photos/12.jpg` ([sections-14-15.typ:60](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/ch1-approved/sections-14-15.typ#L60)) | Folio `១៤` & Ch 4 Opener | **Landscape photo (`3:2`, `≥1800×1200 px`)** of collaborative SME group coaching or technical consultation. |
| **`DUP-11`** | Folio `១៨` (PDF p. 27) | `/assets/chapter1/ch1_ph06.jpg` ([chapter-01.typ:957](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-01.typ#L957)) | Folio `០៧` | **Landscape photo (`3:2`, `≥1800×1200 px`)** of institutional partners / ASIP–SDF–KE governance coordination. |
| **`DUP-12`** | Folio `២២` (PDF p. 31) | `/assets/training/training1/kimhak_98.jpg` ([section-17.typ:142](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/ch1-approved/section-17.typ#L142)) | Folio `០៩` & Ch 2 Folio `៤១` | **Landscape photo (`3:2`, `≥1800×1200 px`)** of classroom mentorship or entrepreneur Q&A. |
| **`DUP-13`** | Folio `២២` (PDF p. 31) | `/assets/training/training4/DSCF0230.jpg` ([section-17.typ:150](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/ch1-approved/section-17.typ#L150)) | Folio `០៩` | **Landscape photo (`3:2`, `≥1800×1200 px`)** of product prototype showcase or peer feedback session. |
| **`DUP-14`** | Folio `២៣` (PDF p. 32) | `/assets/photos/18.jpg` ([chapter-01.typ:1125](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-01.typ#L1125)) | Frontmatter Credits/TOC bg | **Wide landscape photo (`3:2`, `≥2200×1466 px`)** of cohort / Kampong Thom venue for Chapter 1 closing spread. |

### Chapter 2 (`Folios ២៥–៥២`)
| Slot ID | Folio & PDF Page | Current Image | Duplicate Of | What Image Should Replace It |
| :--- | :--- | :--- | :--- | :--- |
| **`DUP-15`** | Folio `២៧` (PDF p. 36) | `/assets/photos/replace.jpg` ([chapter-02.typ:597](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-02.typ#L597)) | Frontmatter p. `v` | **Vertical A4 full-bleed keynote photo (`≥2200×3000 px`)** of **H.E. Vongsey Vissoth** at the Inception Ceremony podium (so it differs from his Frontmatter foreword portrait). |
| **`DUP-16`** | Folio `៣៣` (PDF p. 42) | `/assets/photos/innolabPoster.jpg` ([chapter-02.typ:745](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-02.typ#L745)) | Ch 1 Folio `០៨` (also a poster graphic, not a photo) | **Landscape documentary photo (`16:9` or `3:2`, `≥1800×1100 px`)** of the outreach / application briefing team meeting local entrepreneurs. |
| **`DUP-17`** | Folio `៣៩` (PDF p. 48) | `/assets/chapters/ch02/ph08_trainer_module1.jpg` ([chapter-02.typ:1231](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-02.typ#L1231)) | Hidden copy of `/assets/photos/16.jpg` (Ch 1 Folio `១៩`) | **Landscape photo (`3:2`, `≥1800×1200 px`)** of Module 1 instructor teaching Business Model / Innovation fundamentals. |
| **`DUP-18`** | Folio `៤១` (PDF p. 50) | `/assets/chapters/ch02/ph12_timeline_review.jpg` ([chapter-02.typ:1391](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-02.typ#L1391)) | Hidden copy of `kimhak_98.jpg` (Ch 1 Folios `០៩` & `២២`) | **Landscape photo (`3:2`, `≥1800×1200 px`)** of Module 3/4 participants working on marketing or financial worksheets. |
| **`DUP-19`** | Folio `៤៥` (PDF p. 54) | `/assets/chapters/ch02/ph15_istories_warehouse.jpg` ([chapter-02.typ:1683](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-02.typ#L1683)) | Hidden copy of `fieldVisit/image.png` (Ch 1 Folio `១៥`) | **Landscape photo (`3:2`, `≥1800×1200 px`)** from the Siem Reap InnoTour / I.Stories study visit. |

### Chapters 4 & 5 (`Folios ៧៥–៩៦`)
| Slot ID | Chapter & Folio | Current Image | Duplicate Of | What Image Should Replace It |
| :--- | :--- | :--- | :--- | :--- |
| **`DUP-20`** | **Ch 4** · Folio `៨៨` (PDF p. 97) | `/assets/training/fieldVisit/image copy 10.png` ([chapter-04.typ:1136](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-04.typ#L1136)) | Byte-identical to `ph28_prototype_review.jpg` (Ch 2 Folio `៤៨`) | **Landscape photo (`3:2`, `≥1800×1200 px`)** of field consultation / interviewing an SME owner about future support needs. |
| **`DUP-21`** | **Ch 5** · Folio `៩២` (PDF p. 101) | `/assets/chapters/ch05/ph02_kpit_exhibition.jpg` ([chapter-05.typ:355](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-05.typ#L355)) | Identical to Ch 1 Folio `០៦` (`section-12.typ:193`) | **Landscape photo (`3:2`, `≥1800×1200 px`)** of SME product exhibition booths or Season 2 preparation at KPIT. |
| **`DUP-22`** | **Ch 5** · Folio `៩៦` (PDF p. 105) | `/assets/chapters/ch05/ph05_ecosystem_leaders.jpg` ([chapter-05.typ:663](file:///Users/palorkjork/Documents/software-project/innolabBook/chapters/chapter-05.typ#L663)) | Byte-identical to `image copy 11.png` (Ch 2 Folio `៤៩`) | **Landscape photo (`3:2`, `≥1800×1200 px`)** of institutional partners, mentors, and cohort leaders for the book's closing page. |
