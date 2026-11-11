# Sources Directory — InnoLab Kampong Thom Publication

This directory contains the authoritative text extracts and raw reference materials for the official ASIP InnoLab Kampong Thom publication.

---

## Retained Source Files & Functional Ownership

| File | Size | Lines | Purpose & Scope |
| :--- | :--- | :--- | :--- |
| **`original-docx-searchable.txt`** | 1,078 KB | 6,047 | **Authoritative Single Source of Truth**. Direct textual extraction of the official program documentation. Contains complete verbatim quotes, speeches by dignitaries, enterprise financial statistics, and official partner acknowledgements. Used by `khmer-editor` for factual and orthographic verification. |
| **`innolab_full_source.txt`** | 213 KB | 739 | **Clean Consolidated Publication Manuscript**. Formatted plain-text transcription of the publication chapters. Used for rapid full-publication searching, token analysis, and cross-chapter terminology consistency checks. |
| **`frontmatter_text.txt`** | 14 KB | 117 | **Frontmatter Extract**. Contains text for preface, acknowledgements, executive summary, and partner messages. |
| **`1_text.txt`** | 42 KB | 151 | **Chapter 1 Extract**. Context, background, and four innovation dimensions. |
| **`2_text.txt`** | 53 KB | 193 | **Chapter 2 Extract**. Complete 10-stage project roadmap and activities. |
| **`3_text.txt`** | 58 KB | 131 | **Chapter 3 Extract**. Profiles, sectors, and metrics for the 20 participating SMEs. |
| **`4_text.txt`** | 34 KB | 91 | **Chapter 4 Extract**. Program monitoring, evaluation metrics, and survey data. |
| **`5_text.txt`** | 11 KB | 51 | **Chapter 5 Extract**. Lessons learned, sustainability pathways, and future recommendations. |

---

## Token Efficiency & Multi-Agent Guidelines

1. **Targeted Agent Context**: AI subagents assigned to proofread or modify a single chapter should read only that chapter's source file (`N_text.txt`), reducing prompt context consumption by up to **90%** compared to loading the full source.
2. **Verification Priority**: When resolving spelling or institutional discrepancies, always check against `original-docx-searchable.txt` as the definitive authority.
3. **No Hallucinated Data**: Never extrapolate or create synthetic SME names, quotes, or metrics not grounded in these files.

