# INNOLAB KAMPONG THOM — REPOSITORY AUDIT & AI AGENT ARCHITECTURE HANDOFF

> **Document Version:** 1.0.0  
> **Date:** November 11, 2026  
> **Target Audience:** Incoming AI Assistants, Chief Editor, Lead Typst Engineers  
> **Repository Path:** `d:\palorkJork\innolabBook\innolabBook`  
> **Publication Output:** `main.pdf` (74 pages, A4 Format, Print-Ready)  
> **Audit Status:** Read-Only Complete Repository Inspection

---

## A. Executive Summary

The **InnoLab Kampong Thom (Season 1, 2025–2026)** publication is a high-level official bilingual (Khmer-primary, English-secondary) report documenting the incubation, mentorship, prototype innovation, and final pitch competition of 20 Small and Medium Enterprises (SMEs) across 8 districts in Kampong Thom province, Cambodia. The project is led by the **Angkor Social Innovation Park (ASIP)** in formal partnership with the **Skills Development Fund (SDF)**, **Khmer Enterprise (KE)**, and the **Kampong Thom Provincial Administration**.

Technically, the project has been fully migrated from an outdated 141-page legacy draft to a clean, highly refined 74-page master publication built with **Typst 0.15.1**. 

This audit assesses the repository architecture, diagnoses severe token-consumption bottlenecks caused by oversized monolithic `.typ` files (several exceeding 1,700–2,500 lines), verifies native Antigravity environment capabilities, and presents an institutional AI agent architecture to ensure token-efficient, publication-grade collaboration for future editorial tasks.

---

## B. Actual Repository Architecture

The repository is structured into modular publication tiers:

```
d:\palorkJork\innolabBook\innolabBook\
├── main.typ                         # Master entry point (59 lines, 1 KB)
├── styles.typ                       # Master styling, root layout & legacy macros (2,173 lines, 59 KB)
├── DESIGN_UPGRADE_PLAN.md           # Master design specification & typography audit (442 lines, 40 KB)
│
├── frontmatter/                     # Frontmatter spreads (Cover, Credits, TOC, Exec Summary)
│   ├── cover.typ                    # Cover include pointer (3 lines)
│   ├── credits.typ                  # Institutional metadata & partners (3 lines)
│   ├── toc.typ                      # Dynamic 2-page Table of Contents (273 lines, 13 KB)
│   ├── acknowledgements.typ         # Partner statements & acknowledgements (118 lines, 7 KB)
│   ├── executive-summary.typ        # Executive summary narrative & KPIs (91 lines, 7 KB)
│   └── title.typ                    # Title page stub (3 lines)
│
├── chapters/                        # The 5 Core Report Chapters
│   ├── chapter-01.typ               # Provincial context & Pentagon Strategy (1,477 lines, 81 KB)
│   ├── chapter-02.typ               # 7 Project Implementation Stages (1,746 lines, 111 KB)
│   ├── chapter-03.typ               # 4 Core Sectors Spread & 20 SME Profiles (639 lines, 131 KB)
│   ├── chapter-04.typ               # Impact Analytics & Survey Data (911 lines, 80 KB)
│   └── chapter-05.typ               # Strategic Roadmap 2026-2028 (274 lines, 26 KB)
│
├── components/                      # Reusable Typst layout & graphic components
│   ├── report-elements.typ          # Core editorial layouts, spreads, cards (2,589 lines, 96 KB)
│   ├── editorial.typ                # Editorial banners, grids, collages (730 lines, 17 KB)
│   ├── case-study.typ               # Legacy case study layout (562 lines, 22 KB)
│   ├── charts.typ                   # Typst data charts & metric bars (535 lines, 9 KB)
│   ├── photos.typ                   # Photo resolution & placement helpers (450 lines, 16 KB)
│   ├── catalogue.typ                # Design tokens & color aliases (380 lines, 11 KB)
│   ├── final-pitch.typ              # Final pitch stage & award templates (209 lines, 3 KB)
│   └── patterns.typ                 # Traditional Khmer kbach & SVG dividers (67 lines, 2 KB)
│
├── backmatter/                      # Appendices & Back Cover
│   ├── appendix.typ                 # KPI metrics, activity logs, legal records (207 lines, 11 KB)
│   └── back-cover.typ               # Back cover spread include (3 lines)
│
├── assets/                          # Static media assets (139 files, 117.2 MB total)
│   ├── 20SME/                       # 20 Official SME Headshot Portraits (.webp, 20 files, 0.7 MB)
│   ├── aboutKampongThom/            # Provincial GIS & provincial maps (.png, 1 file, 0.4 MB)
│   ├── chapter-openers/             # Hero imagery for chapter dividers (.jpg/.png, 2 files)
│   ├── charts/                      # Rendered survey charts (.png, 22 files, 4.2 MB)
│   ├── cover/                       # High-res vector cover artwork (.svg, 3 files)
│   ├── diagrams/                    # Pentagon Strategy & value diagrams (.jpg, 2 files, 0.1 MB)
│   ├── figures/                     # Fieldwork & workshop high-res figures (.jpg/.png, 22 files, 36.2 MB)
│   ├── icons/ & icons/lucide/       # Lucide vector UI icons (.svg, 26 files)
│   ├── logos/                       # Official partner logos: ASIP, SDF, KE, RPITST (.png/.webp, 4 files)
│   ├── photos/                      # InnoLab high-res fieldwork archive (.jpg, 22 files, 42.3 MB)
│   └── training/                    # Field visits & training sessions (.jpg/.png, 13 files, 33.1 MB)
│
├── sources/                         # Plaintext reference extracts (NO DOCX)
│   ├── 1_text.txt to 5_text.txt     # Extracted chapter reference text (200 KB)
│   ├── frontmatter_text.txt         # Extracted frontmatter text (14 KB)
│   ├── innolab_full_source.txt      # Full consolidated source dump (208 KB)
│   └── original-docx-searchable.txt # Archived searchable text of deleted DOCX (1,053 KB)
│
└── scratch/                         # Ephemeral build artifacts & test files (992 files)
```

---

## C. Typst Technical Architecture

1. **Compilation Engine & Version:**  
   - Typst CLI version **0.15.1 (9dfd3a08)** installed natively.
   - Master command: `typst compile main.typ main.pdf`.
   - Native root execution flag: `typst compile --root . main.typ main.pdf`.
   - Partial page rendering for visual inspection: `typst compile --pages <range> main.typ <output_{p}.png>`.

2. **Master Layout Pipeline (`main.typ`):**
   - Headings have numbering disabled (`#set heading(numbering: none)`) to allow custom Khmer numeral prefixes (`ជំពូកទី ១`, `២.១`, `៣.០១`).
   - `#include` directives load frontmatter sequentially before `#show: report-page` sets the global layout container.
   - Page counter resets cleanly after frontmatter via `#counter(page).update(1)`.
   - All 5 chapters and appendices are included with explicit `#pagebreak()` delimiters.

3. **Master Page Environment (`report-page` in `styles.typ`):**
   - Page Size: A4 (`width: 210mm`, `height: 297mm`).
   - Margins: `top: 23mm`, `bottom: 20mm`, `left: 22mm`, `right: 18mm`.
   - Usable Body Dimensions: Width: `170mm`, Height: `~238mm`.
   - Running Header: Context-aware, displays `"INNOLAB KAMPONG THOM"` (left) and `"របាយការណ៍គម្រោង"` (right) separated by a 0.6pt hairline.
   - Running Footer: Context-aware, displays `"INNOLAB KAMPONG THOM"` (left) and Khmer numeral page counter `#to-khmer-num(counter(page).get().first())` (right).

4. **Dynamic Introspection Architecture (`frontmatter/toc.typ`):**
   - The 2-page Table of Contents uses Typst 0.15.1 `#context query(label("..."))` introspection.
   - Target chapter openers set labels (`<ch-01>`, `<ch-02>`, `<ch-03>`, `<ch-04>`, `<ch-05>`).
   - The TOC automatically extracts exact physical page numbers and formats them in Khmer script digits (`០១`, `១០`, `៣២`), falling back to hardcoded strings only if introspection fails.

5. **Critical Syntax Constraints in Typst 0.15.1:**
   - **`clip: true` on `rect` is forbidden:** In Typst, `#rect` does not support `clip: true`. Attempting `#rect(clip: true)` triggers a compilation fatal error. Always use `#block(..., clip: true)` or `#box(..., clip: true)` for image masks.
   - **`margin` on `block` is forbidden:** `#block(margin: ...)` causes an error; use `inset` or explicit `#v()` spacing.

---

## D. Design System & Editorial Rules

The project strictly follows a **Minimalist Editorial Publication System** inspired by high-end annual reports and publications (Michelin Guide, Kinfolk, McKinsey Quarterly).

### 1. Brand Color Palette (Verified Hex Codes)
* **Primary / InnoLab Teal:** `#114554` (Deep marine pine — institutional, dominant)
* **Teal Dark:** `#0A2B35` (Deep shadows, contrast accents)
* **Primary Accent / InnoLab Sand:** `#B39246` (Warm gold — awards, highlights, eyebrows)
* **Sand Light / Gold:** `#D8B86C` / `#E5C378` (Subtitles, dark page text)
* **Sand Dark:** `#96742A` (High-contrast gold for text on white)
* **Background Paper / Cream:** `#F7F7F3` / `#FAF9F5` (Warm editorial reading surface)
* **Clean White:** `#FFFFFF` (Pure contrast blocks)
* **Charcoal Text:** `#2B2D2F` / `#202627` (Deep neutral body text)
* **Muted Gray:** `#6A7375` / `#737B7C` (Captions, metadata, latin subtitles)
* **Hairline Rule:** `#E2E0D8` / `#D9DEDC` (Subtle 0.5pt dividers)

### 2. Typography Stack & Typesetting Rules
* **Khmer Display / Headlines:** `Moul` or `Kantumruy Pro` (Weight: 700 / 800 / 900).
* **Khmer Body Text:** `Kantumruy Pro` (Regular / Medium).
* **Latin Display / Numerals:** `Barlow`, `Plus Jakarta Sans`, `Playfair Display`.
* **Khmer Script Justification (STRICT):** `justify: false` is **MANDATORY**. Typst does not have native Khmer syllable-level hyphenation dictionaries; enabling `justify: true` causes severe, unnatural whitespace gaps between words.
* **Vertical Leading:** `leading: 5.5pt` to `7.5pt` (generous vertical clearance is required to prevent collisions of stacked Khmer subscripts / *coeng* and upper diacritics).

### 3. Core Editorial Principles (STRICT USER DIRECTIVE)
* **ZERO-BOX MINIMALISM:** The user has explicitly rejected heavy container boxes, nested card borders, thick gray rectangles, and artificial "pill" buttons. Content must sit directly on the paper surface.
* **Asymmetric Z-Pattern Rhythm:** Alternating spreads (e.g., Row 1: Text Left | Photo Right; Row 2: Photo Left | Text Right) without container frames.
* **Thin Accent Hairlines:** Use subtle 0.5pt–1.5pt colored rules (`stroke: 1.5pt + c-sand`) above section headers to establish structure cleanly.
* **No Emojis:** Strictly prohibited. Maintain formal publication dignity.
* **Single Source of Truth:** The original `.docx` file has been deleted. All active Typst code in `chapters/` constitutes the sole authoritative source of truth.

---

## E. Token Consumption Bottlenecks

Auditing past interactions and current files identifies massive inefficiencies in AI context consumption:

| File / Task | Line Count | Size | Token Cost (Estimate) | Bottleneck Description |
| :--- | :--- | :--- | :--- | :--- |
| `components/report-elements.typ` | 2,589 lines | 96 KB | ~32,000 tokens | Massive monolith containing dozens of unrelated full-spread macros. Reading it for one minor edit consumes 25% of standard context. |
| `styles.typ` | 2,173 lines | 59 KB | ~25,000 tokens | Contains both active styles and hundreds of lines of deprecated/unused card components. |
| `chapters/chapter-02.typ` | 1,746 lines | 111 KB | ~36,000 tokens | Contains all 7 project stages in one file. Modifying Stage 5 forces the model to read/rewrite 1,700 lines. |
| `chapters/chapter-01.typ` | 1,477 lines | 81 KB | ~28,000 tokens | 7 sections in one continuous file. |
| `chapters/chapter-03.typ` | 639 lines | 131 KB | ~40,000 tokens | Massive inline raw text arrays for 20 SME profiles embedded directly in the Typst file. |
| **Manual PDF Verification** | N/A | N/A | ~50,000+ tokens | Having AI read 10 full-page PNGs to check page numbers instead of running a 2-second Python introspection script. |
| **Repeated Prompt Directives** | N/A | N/A | ~4,000 tokens/turn | Repeating color codes, font names, and "remove boxes" instructions in every single prompt because no persistent Rule/Skill exists. |

---

## F. Recommended InnoLab AI Team

To maximize quality while slashing token consumption, the workload should be divided across specialized roles:

```
                      ┌────────────────────────────────────────┐
                      │              MAIN AGENT                │
                      │  Chief Editor & Publication Director   │
                      │         (Model: Pro / Inherit)         │
                      └───────────────────┬────────────────────┘
                                          │
         ┌──────────────────┬─────────────┴───────┬──────────────────┐
         │                  │                     │                  │
┌────────┴────────┐ ┌───────┴─────────┐ ┌─────────┴─────────┐ ┌──────┴─────────┐
│ KHMER EDITORIAL │ │ EDITORIAL UI/UX │ │   SENIOR TYPST    │ │ QA & PRODUCTION │
│   SPECIALIST    │ │    DESIGNER     │ │     ENGINEER      │ │    ENGINEER     │
│  (Model: Pro)   │ │  (Model: Flash) │ │  (Model: Inherit) │ │(Model: FlashLite│
└─────────────────┘ └─────────────────┘ └───────────────────┘ └─────────────────┘
                                                           (CLI-Assisted)
```

### 1. Main Agent — Chief Editor & Project Manager
* **Model:** `inherit` (or `pro`)
* **Responsibilities:** Receives user prompts, enforces master publication vision, delegates subtasks, reviews diffs, validates `main.pdf` integration.
* **Context Required:** `main.typ`, `DESIGN_UPGRADE_PLAN.md`, Table of Contents, and this handoff report.
* **Modification Scope:** `main.typ`, coordination.

### 2. Khmer Editorial Specialist
* **Model:** `pro` (High linguistic reasoning required for Khmer syntax)
* **Responsibilities:** Proofreads Khmer orthography, validates grammatical phrasing, verifies official government/stakeholder titles (Deputy PM, ASIP, SDF, KE), enforces `justify: false` and line-height constraints.
* **Context Required:** Target chapter section text, `sources/` reference text.
* **Modification Scope:** Content text strings within individual section files.

### 3. Editorial UI/UX Designer
* **Model:** `flash` (Fast, highly creative, vision-capable)
* **Responsibilities:** Crafts clean, unboxed magazine layouts (Z-pattern grids, hero photo spreads, asymmetric columns, pull quotes). Translates user reference imagery into pure Typst geometry.
* **Context Required:** Design system tokens (`styles.typ`, `catalogue.typ`), reference images.
* **Modification Scope:** Visual layout code in component files.

### 4. Senior Typst Engineer
* **Model:** `inherit` (or `pro`)
* **Responsibilities:** Writes modular, error-free Typst 0.15.1 functions. Implements introspection (`context`, `query`, `counter`), handles `#block(clip: true)`, optimizes layout compilation speed.
* **Context Required:** Relevant component file, Typst documentation.
* **Modification Scope:** `components/*.typ`, `styles.typ`.

### 5. QA & Print Production Engineer
* **Model:** `flash_lite` (Fastest, lowest token cost) + Local Python Scripts
* **Responsibilities:** Executes automated validation: compiles `main.pdf`, validates image asset existence, runs pre-flight scripts to check page overflows and TOC number alignment.
* **Context Required:** Script outputs and error logs only (zero Typst source reading).
* **Modification Scope:** Scripts in `tools/` or `scratch/`.

### 6. Research & Data Analyst (On Demand)
* **Model:** `flash`
* **Responsibilities:** Fact-checks SME metrics, verifies survey percentages in Chapter 4, cross-references provincial agricultural data.
* **Context Required:** `sources/` text dumps and survey charts.
* **Modification Scope:** None (Read-only reporter).

---

## G. Recommended File Modularization Architecture

To eliminate the 30,000-token file-reading penalties, monolithic files should be broken into discrete, single-purpose includes:

### 1. Chapter 2 Refactoring (`chapters/chapter-02/`)
Currently 1,746 lines in a single file. Should be modularized as:
```
chapters/chapter-02/
├── index.typ               # Chapter opener & inception launch
├── stage-01-selection.typ  # 2.1 SME Selection Process
├── stage-02-outreach.typ   # 2.2 TVET Kampong Thom Outreach
├── stage-03-workshops.typ  # 2.3 Core Workshops (3 Training Sessions)
├── stage-04-innotour.typ   # 2.4 InnoTour Siem Reap Spread
├── stage-05-gallery.typ    # 2.5 Documentary Production 2-Page Spread
├── stage-06-mentorship.typ # 2.6 Innovation Advisory (Box-Free)
└── stage-07-pitching.typ   # 2.7 Final Pitch Day & Winners Spread
```
*Token Benefit:* An agent editing Stage 5 reads **140 lines (~2,500 tokens)** instead of **1,746 lines (~36,000 tokens)** — an **85% token reduction**.

### 2. Chapter 3 Refactoring (`chapters/chapter-03/`)
Currently embeds all 20 SME profile bios directly inside repetitive Typst markup. Should be separated into data + template:
```
chapters/chapter-03/
├── index.typ               # Chapter opener & 4 Core Sectors Spread
├── data/
│   └── smes.typ            # Pure dictionary array of all 20 SMEs
├── sector-01-agri.typ      # Profiles 01 to 05
├── sector-02-food.typ      # Profiles 06 to 18
├── sector-03-tourism.typ   # Profile 19
└── sector-04-crafts.typ    # Profile 20
```

### 3. Component Library Modularization (`components/`)
`components/report-elements.typ` (2,589 lines) should be decomposed into:
```
components/
├── tokens.typ              # Colors, fonts, measurements (Single Source of Truth)
├── chapter-openers.typ     # #chapter-opener, #bold-chapter-opener
├── editorial-spreads.typ   # #split-colorblock, #asymmetric-spread, #minimalist-spread
└── sme-cards.typ           # #sme-profile, #winner-card
```

---

## H. Skills Architecture

Antigravity supports custom Skills via `.antigravity/skills/<skill-name>/SKILL.md`.

We recommend creating a local project skill:  
**`innolab-editorial-rules`** (`.antigravity/skills/innolab-editorial-rules/SKILL.md`)

```yaml
---
name: innolab-editorial-rules
description: Editorial design rules, Khmer typography constraints, and Typst coding standards for the InnoLab Kampong Thom publication.
---

# InnoLab Kampong Thom Editorial Rules

## Design Principles
- ZERO BOXES: Never wrap text in rounded cards or rectangular containers.
- Use generous whitespace (breathing room), thin 0.5pt-1.5pt accent rules, and clean column alignments.
- Brand Colors: Teal (`#114554`), Sand (`#B39246`), Paper (`#F7F7F3`), Charcoal (`#2B2D2F`).

## Typography
- Khmer: `Kantumruy Pro` (Body, leading 5.5pt–7.5pt, `justify: false` MANDATORY).
- Titles: `Moul` or `Kantumruy Pro` Bold.
- Numerals: `Barlow` / `Plus Jakarta Sans`.

## Typst Coding Standards
- Never use `rect(..., clip: true)` -> use `block(..., clip: true)`.
- Never use `block(margin: ...)`.
- Compile via `typst compile main.typ main.pdf`.
```

*Expected Benefit:* The Chief Editor or any subagent automatically inherits these rules without needing them re-typed in prompt turns.

---

## I. MCP, Plugin & CLI Recommendations

| Tool / Plugin | Type | Purpose | Installation / Status | Benefit |
| :--- | :--- | :--- | :--- | :--- |
| **Typst CLI** | Native CLI | Core compilation & page rendering | Verified installed (`typst 0.15.1`) | Instant native PDF generation (0.8s) |
| **Python 3 Standard Library** | Native CLI | Scripted QA, string search, regex | Verified installed | Zero-token data validation |
| **Git CLI** | Native CLI | Worktrees, branches, revision control | Verified installed (`git 2.x`) | Safe isolated worktrees for subagents |
| **Marketplace Typst Plugins** | Plugin | None currently in marketplace | Verified (No search matches) | Standard CLI is superior |

---

## J. Automated QA Recommendations

To eliminate token waste from manual visual inspection, implement three lightweight Python automation scripts in a new `tools/` directory:

1. **`tools/validate_build.py`**:
   - Compiles `main.typ`.
   - Checks return code is 0.
   - Asserts generated PDF page count matches expected count (74 pages).

2. **`tools/check_asset_links.py`**:
   - Parses all `.typ` files for `#image("...")`.
   - Checks whether every image file exists on disk.
   - Flags missing images before compilation fails.

3. **`tools/verify_toc.py`**:
   - Parses physical labels in compiled PDF or chapter files.
   - Compares physical page numbers with Table of Contents entries in `frontmatter/toc.typ`.
   - Flags any page drift automatically in 1 second.

---

## K. Git & Parallel Execution Strategy

1. **Branch Management:**
   - Active Branch: `main`
   - Uncommitted Changes: 17 modified files, 5 untracked files currently staged/active.
   - **Immediate Requirement:** Create a commit checkpoint (`git commit -m "feat(ch2-ch3): complete minimalist gallery and 4 core sectors"`) before any further edits.

2. **Parallel Subagent Execution via Git Worktrees:**
   - Antigravity supports `Workspace: "share"` in `invoke_subagent` and `swarm`.
   - `"share"` gives each subagent its own isolated git worktree sharing the parent repo object database.
   - *Example:* Subagent A can refactor `chapter-04.typ` on a dedicated worktree while Subagent B edits `chapter-01.typ`, with zero merge collisions and zero disk duplication.

---

## L. Implementation Roadmap

```
PHASE 1: Repository Hardening (Immediate)
├── Git commit of current snapshot (Pages 24-25, 26, 34-35 verified)
├── Clean up scratch/ directory (archive or prune 990+ temporary test files)
└── Create .antigravity/skills/innolab-editorial-rules/

PHASE 2: Modular Decomposition (Token Optimization)
├── Split chapter-02.typ into stages/ (Stage 01 to Stage 07)
├── Split chapter-03.typ into data/ + sectors/
└── Decompose components/report-elements.typ into focused modules

PHASE 3: Automated Tooling Setup
├── Implement tools/validate_build.py
├── Implement tools/check_asset_links.py
└── Implement tools/verify_toc.py

PHASE 4: Editorial Refinement with AI Team
├── Khmer Editorial Specialist reviews Chapter 1 & Chapter 4 narratives
├── Editorial Designer verifies Chapter 4 charts and tables (Annual Report style)
└── QA Engineer runs automated pre-flight checks and signs off on final main.pdf
```

---

## M. Risks & Safeguards

1. **Khmer Text Justification Hazard:**
   - *Risk:* An assistant might accidentally set `justify: true` in a block, causing severe word-stretching and broken typography.
   - *Safeguard:* Enforce `justify: false` in the project Skill and add a regex check in `validate_build.py`.

2. **Typst `rect(clip: true)` Regression:**
   - *Risk:* An assistant using outdated syntax habits tries `#rect(clip: true)` and breaks compilation.
   - *Safeguard:* Enforce `#block(..., clip: true)` via automated pre-compilation linter.

3. **Page Drift in Table of Contents:**
   - *Risk:* Adding or deleting content in earlier chapters pushes later chapters, desynchronizing the Table of Contents.
   - *Safeguard:* Always use Typst dynamic label queries (`query(label("..."))`) rather than hardcoded page numbers.

4. **Accidental Reversion to Container Cards:**
   - *Risk:* An assistant unaccustomed to the user's aesthetic preferences might reintroduce heavy rounded card rectangles.
   - *Safeguard:* Explicitly declare "Zero Container Boxes" in the custom Skill prompt.

---

## N. Questions & Missing Information

1. **User Sign-Off on File Modularization:** Does the user approve splitting `chapter-02.typ` and `chapter-03.typ` into clean sub-files, or do they prefer keeping single chapter files?
2. **Upcoming Chapter 4 & 5 Source Text:** Will the user provide updated text for Chapter 4 (Key Findings) and Chapter 5 (Roadmap) one by one in chat, or should existing chapter text be preserved as baseline?
3. **Print Finishing Specifications:** Does the print shop require a specific bleed margin (e.g. 3mm exterior bleed) or crop marks for commercial printing?

---

*Handoff Report compiled and verified for the InnoLab Kampong Thom technical architecture.*

