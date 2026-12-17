# InnoLab chapter design guide

The implemented Chapter 1 in `main.pdf` is the approved design reference for Chapter 2 and later chapter previews. Use the same typography, reading rhythm, and palette. Let each chapter's subject, photographs, and content determine its layouts.

[Approved production PDF](../main.pdf) · [Chapter 1 source](../chapters/chapter-01.typ) · [Confirmed Chapter 1 decisions](chapter-01-review-decisions.md)

Chapter 1 is integrated into permanent production modules and assets. Its completed scratch previews were removed after final user confirmation; compact approval and QA records remain in `docs/chapter-01-archive/`. New chapter previews stay in scratch until separately approved and integrated.

## Typography

Use native **Kantumruy Pro** with Khmer language shaping. Support the hierarchy with size, weight, spacing, and contrast.

| Element | Weight | Size | Extra Typst leading |
| --- | --- | --- | --- |
| Chapter title | 650 | 34 pt | 13.5 pt |
| Primary titles & page mastheads | 650 | 19 pt | 11 pt for wrapped titles (`#114554` Deep Teal; 1 line preferred, 2 lines only if long) |
| Primary section number | 650 | 19 pt | Exact match to title size, color (`#114554`), and line (`columns: (auto, 1fr)`, `3.5 mm` gutter) |
| Subtitles / numbered subheadings (`០១`..) | 600 | 13.5 pt | Exact match on number & text (`13.5 pt`, `600`, `#114554`); 1 line preferred, 2 lines only if long |
| Narrative | 400 | 12 pt | 10–10.5 pt |
| Inline emphasis | 500 | 12 pt | Inherit the paragraph and surrounding color |
| Diagram explanation and supporting text | 400 | 10.5 pt | Inherit local rhythm |
| Image caption | 400 | 9.5 pt | 6.5 pt |
| Running heads, footers and folios | 400 | 9–9.5 pt | Generally single-line |

Give ALL **primary headings** (`១.១`..`១.៧`, finale `០៧`, mastheads) matched **`19 pt`, weight `650`, `#114554` Deep Teal** on both the number and the wording, on **1 single line** (`columns: (auto, 1fr)`, `3.5 mm` gutter), wrapping to **2 lines** only when long. Give ALL **numbered subtitles** (`០១`, `០២`, `០៣`, ...) matched **`13.5 pt`, weight `600`, `#114554` Deep Teal** on **both** the subtitle number and subtitle text, preferring **1 single line** (`columns: (auto, 1fr)`, `2.5 mm` gutter) and wrapping cleanly to **2 lines** only if long — never oversize numbers relative to subtitle text. Use 400 for unaccented index entries. In Typst, extra leading of 10–10.5 pt gives the 12 pt body roughly 19–19.5 pt between baselines. Justify narrative with `linebreaks: "simple"`. Full lines should meet both column edges, with the last line flush left. Keep captions and headings left aligned. Widen a cramped column, use a heading rail, or rebalance the spread when justification leaves conspicuous gaps.

## Page rhythm and palette

- A4 portrait with 25 mm top and bottom, 28 mm inside, and 22 mm outside on standard text pages. Keep reading blocks inside the safe area when images reach the page edge, maintain balanced bottom fill (no large dead white space), and keep `~8–9 mm` visual clearance above the `274 mm` footer rule (`7 mm` spacing below bottom blocks).
- Ensure **facing-page sequential logic** (left verso introduces context/mission, right recto presents numbered roles/actions `01–04` — never place the overarching action heading on Page 2 after items `01–02` ran on Page 1), **aligned cross-gutter timeline lines** (identical `y` distance from top of page on both facing pages), and **soft `i–ii`-style top `c-paper` gradient fades** for bottom cross-gutter background photos (`២៣–២៤`).
- Use 11 pt paragraph spacing, a 2.8 mm heading-to-copy gap, 4 mm between related content groups, and a 2.2 mm standard photo-to-caption gap. Adjust local transitions evenly without leaving crowded lines near hairlines or empty voids above dividers.
- Use deep teal `#114554`, deep teal shade `#0A2B35`, gold `#B39246` or `#D8B86C`, paper cream `#FBFBFA` or `#F7F7F3`, charcoal `#2B2D2F`, muted `#5A5E63`, and white `#FFFFFF`. Use white text over sufficiently dark photo overlays.
- Preserve the open editorial layout with unboxed captions and pull-statements (`14.5 pt`, `600`, `#B39246` Warm Gold — avoid unnecessary background strips behind manifesto headlines), fine `0.4 pt` hairlines separating stacked blocks, and aligned columns. On narrative-plus-photo pages, prefer **full-width (`160 mm`) documentary plates** with left-aligned bottom captions (controlled vertical crop preserving heads and key banners) over narrow side-caption splits that leave blank whitespace beside captions. When KPI/vision indicator blocks need borders (`០៣`, `០៨`, `២៤`), use separate equal-height stroke-only boxes (`radius: 0pt`, clean `c-paper` background, no colored accent bars) with a delicate soft-black hairline (`0.4pt`, `#2B2D2F` at 28% opacity). Retain Khmer headings, folios, and official wording. Keep faces and important details clear of the gutter and crop edges. For visual reviews in `scratch/`, export SVG spread and page previews alongside Typst compilation.

## Facing pages

Treat a spread as one reading sequence. Connect selected spreads where an image, timeline, process, or sequence benefits from crossing the gutter. Give the rest of the chapter space between these larger moments.

| Chapter 1 spread | Transferable idea |
| --- | --- |
| 1–2 | Pair a full-bleed, evenly dimmed documentary photo with a white reading page. Set the chapter marker and two-line title in matching 40 pt white type. A soft teal fade at the bottom supports the oversized Khmer numeral and folio. |
| 11–12 | Carry a short sequence across both pages on a shared teal field and gold line. |
| 15–16 | Keep two documentary photographs on a common horizontal edge. Extend one just past the gutter and use a small paper gap before the next image. |
| 23–24 | Let the timeline and a shared photograph close the chapter across both pages. |

For Chapter 2 (`២៥–៤៨`, 24 pages), strictly apply the **production Chapter 1 (`០១–២៤`) visual system and rules**:
- **Chapter 2 Opening Spread (`២៥–២៦`) Must Match Chapter 1 (`០១–០២`):** Folio `២៥` uses the same full-bleed atmospheric dark-teal photo fade (`c-teal-dark` dim + bottom teal blend), `40 pt` bold `650` white chapter marker and 2-line title (`ជំពូក ០២` / `យុទ្ធសាស្ត្រ និងដំណាក់កាលនៃគម្រោង`) anchored at the top safe area (`#v(26 mm)`), monumental two-tone `400 pt` outlined/filled `០២` (`rgb("#9CB7B9")`) at `dy: 154 mm`, and the gold `274 mm` footer rule. Folio `២៦` carries the opening thesis narrative, structured `មាតិកាសំខាន់ៗក្នុងជំពូក ០២` section index (`២.១–២.៧` + right-aligned Khmer folios), a `0.55 pt` Warm Gold divider, and a `19 pt c-teal` masthead with the Inception Ceremony overview — matching `០២` in rhythm and white-space balance.
- **Headings, Subtitles & Hanging Indent:** Unify all numbered primary sections (`២.១–២.៧`, `២.៣.១–២.៣.៣`) and unnumbered page mastheads at `19 pt`, `650`, `#114554` Deep Teal; unify all numbered subheadings (`១១១/៥០/២៥/២០`, `០១..០៤`, `ក/ខ/គ`) at `12.5–13.5 pt`, `600`, `#114554` Deep Teal; wrap all multi-line headings and subtitles with left hanging indent (`columns: (auto, 1fr)`).
- **Portraits, Quotes, Blends & Bottom Balance:** Center dignitary and cohort names directly underneath portraits (zero clipped arms or heads at page edges/gutters); frame qualitative quotes cleanly with crisp editorial accent hierarchy; frame key training/finale quantitative deltas inside separate delicate `0.4 pt` soft-black stroke-only KPI boxes (`០៣` / `២៤` style); apply smooth `i–ii` / `២៣–២៤` top `c-paper` gradient fades to bottom-bleed spread photography (`២.៦` / `២.៧`) instead of abrupt hard edges or unmotivated solid dark slabs; eliminate large bottom whitespace voids across all 24 pages. Check shared edges at facing-page scale and export SVG previews alongside the scratch PDF for review.

## Approved production references

Use [the current production PDF](../main.pdf) as the visual reference. Use the folios printed on the pages when comparing spreads.

| Folios | Approved treatment | Typst source |
| --- | --- | --- |
| i–ii | One campus panorama crosses the fold, with a gradual fade into the paper above and the caption area below. | [Credits](../frontmatter/credits.typ), [shared layout](../frontmatter/frontmatter-design.typ) |
| iii–iv | One evenly dimmed greenhouse photo spans both pages with a uniform primary-teal tint. The white contents title is 46 pt, and chapter markers and titles match in white at 18 pt. | [Contents](../frontmatter/toc.typ) |
| v–vi | Full-bleed portrait with a soft teal fade behind the name on folio v. Folio vi has a white field, teal headings, dark body text, and the group photo. | [Acknowledgements](../frontmatter/acknowledgements.typ) |
| ០១–០២ | Dimmed elephant monument with a soft bottom fade and an oversized Khmer numeral on folio ០១. Folio ០២ carries the introduction, section index, and context on white. | [Chapter 1](../chapters/chapter-01.typ) |

The current production baseline is 106 PDF pages. The project's 72-page target remains a separate pagination task. For layout revisions, verify actual folios, page count, and contents links against the current baseline.

## Antigravity handoff

Open the repository root as the workspace. The existing [chapter design skill](../.agents/skills/innolab-chapter-design/SKILL.md) uses Antigravity's workspace skill directory and links to this guide. [AGENTS.md](../AGENTS.md) supplies the book rules, including the cover lock. See [Antigravity customization discovery](https://antigravity.google/docs/customization-discovery).

Paste this when resuming the book in Antigravity:

```text
Continue the InnoLab Kampong Thom book in this repository. Read AGENTS.md
and use the innolab-chapter-design skill and docs/innolab-chapter-design.md.
Use the approved spreads in main.pdf as the visual reference. Preserve the
official Khmer wording and locked cover. Apply the approved Chapter 1 body
alignment and check every rendered page in scope, including short paragraphs.
Use Typst 0.15.1 and prepare the requested revision in scratch with a preview.
Integrate it into production after I approve it.

My next edit is [describe the edit and give the folios].
```

## Chapter review

1. Compile the existing chapter in an isolated scratch preview to measure its actual page count and folio sequence. Chapter 2 source currently declares the intended folios ២៥–៤៨. Verify that allocation in the rendered output.
2. Use the role-based settings above. Preserve the chapter's text, sequence, original references, and photo subjects as you refine the layouts. Check Khmer wording against `sources/original-docx-searchable.txt`.
3. Compile with Typst 0.15.1. Render all pages and a contact sheet in facing pairs. Check overflow, captions, justified margins, matched heading weights, cross-gutter registration, contrast, and folio order. Run `python tools/validate_build.py`.
4. Check text extraction as well as rendering. Typst 0.15.1 can duplicate some Khmer clusters in extracted PDF text at heavier weights. Verify the source and visual glyphs, record any extraction issue, and retain the approved weights for review.
5. Keep each revised chapter in its own `scratch/` directory for review. The locked cover and production files remain outside this guideline rollout unless the user separately approves integration.
