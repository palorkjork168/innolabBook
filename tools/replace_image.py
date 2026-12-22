#!/usr/bin/env python3
"""
Easy Image Replacement Helper for InnoLab Kampong Thom Book (Chapters 1–5).

Two effortless ways to replace any duplicate or not-fit image:

1) DROP-FOLDER MODE (easiest — batch replace multiple photos at once!):
   - Put new photos into `assets/replace-queue/` named by Slot ID, e.g.:
       assets/replace-queue/DUP-01.jpg
       assets/replace-queue/DUP-02.png
       assets/replace-queue/FIT-01.jpg
   - Run:
       .venv/bin/python tools/replace_image.py --apply

2) SINGLE-COMMAND MODE:
   - Run:
       .venv/bin/python tools/replace_image.py DUP-01 /path/to/your/photo.jpg

3) VIEW ALL SLOTS & STATUS:
   - Run:
       .venv/bin/python tools/replace_image.py --list
"""

import argparse
import os
import shutil
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
QUEUE_DIR = os.path.join(ROOT, "assets", "replace-queue")
DEST_DIR = os.path.join(ROOT, "assets", "replacements")

# Ordered manifest of every flagged DUPLICATE and NOT-FIT slot across Chapters 1–5.
# Each entry targets the exact .typ file and current path occurrence so replacing a
# duplicate breaks the shared link cleanly without altering the original page!
SLOTS = [
    # --- CHAPTER OPENERS (HIGHEST VISUAL IMPACT: DUPLICATE + 125 DPI PORTRAIT CROP) ---
    {
        "id": "DUP-01",
        "chapter": "Ch 2",
        "folio": "២៥ (PDF p.34)",
        "tag": "DUPLICATE + LOW-DPI",
        "file": "chapters/chapter-02.typ",
        "old": "/assets/photos/04.jpg",
        "occurrence": 1,
        "recommended": "Vertical/A4 portrait hero photo (≥2500×3500px) of Inception Ceremony or strategic workshop for Chapter 2 Opener (currently same building photo as Ch 1 p.05 & Ch 5 Opener).",
    },
    {
        "id": "DUP-02",
        "chapter": "Ch 3",
        "folio": "៥៣ (PDF p.62)",
        "tag": "DUPLICATE + LOW-DPI",
        "file": "chapters/chapter-03.typ",
        "old": "/assets/photos/14.jpg",
        "occurrence": 1,
        "recommended": "Vertical/A4 portrait hero photo (≥2500×3500px) of an Kampong Thom SME artisan/production line for Chapter 3 Opener (currently reused from Ch 1 p.09 & p.11).",
    },
    {
        "id": "DUP-03",
        "chapter": "Ch 4",
        "folio": "៧៥ (PDF p.84)",
        "tag": "DUPLICATE + LOW-DPI",
        "file": "chapters/chapter-04.typ",
        "old": "/assets/photos/12.jpg",
        "occurrence": 1,
        "recommended": "Vertical/A4 portrait hero photo (≥2500×3500px) of field survey / impact evaluation interview for Chapter 4 Opener (currently reused from Ch 1 p.14 & p.16).",
    },
    {
        "id": "DUP-04",
        "chapter": "Ch 5",
        "folio": "៩១ (PDF p.100)",
        "tag": "DUPLICATE + LOW-DPI",
        "file": "chapters/chapter-05.typ",
        "old": "/assets/photos/04.jpg",
        "occurrence": 1,
        "recommended": "Vertical/A4 portrait hero photo (≥2500×3500px) of Kampong Thom campus / future vision / cohort graduation for Chapter 5 Opener (currently same as Ch 1 p.05 & Ch 2 Opener).",
    },
    # --- CHAPTER 1 DUPLICATES ---
    {
        "id": "DUP-05",
        "chapter": "Ch 1",
        "folio": "០៧ (PDF p.16)",
        "tag": "DUPLICATE",
        "file": "chapters/ch1-approved/section-12.typ",
        "old": "/assets/photos/13.jpg",
        "occurrence": 2,
        "recommended": "Landscape photo (3:2, ≥1800×1200px) of SME business resilience / digital adoption (currently `/assets/photos/13.jpg` appears on BOTH Folio 06 and Folio 07 back-to-back, plus Folio 09!).",
    },
    {
        "id": "DUP-06",
        "chapter": "Ch 1",
        "folio": "០៩ (PDF p.18)",
        "tag": "DUPLICATE (5-photo collage)",
        "file": "chapters/ch1-approved/page-09.typ",
        "old": "/assets/photos/13.jpg",
        "occurrence": 1,
        "recommended": "Landscape photo (3:2) of local agriculture/processing for Pentagonal Strategy strip #2 on Folio 09 (reused from Folio 06).",
    },
    {
        "id": "DUP-07",
        "chapter": "Ch 1",
        "folio": "០៩ (PDF p.18)",
        "tag": "DUPLICATE (5-photo collage)",
        "file": "chapters/ch1-approved/page-09.typ",
        "old": "/assets/photos/08.jpg",
        "occurrence": 1,
        "recommended": "Landscape photo (3:2) of SME workforce / skills development for Pentagonal Strategy strip #4 on Folio 09 (reused from Folio 04).",
    },
    {
        "id": "DUP-08",
        "chapter": "Ch 1",
        "folio": "១១ (PDF p.20)",
        "tag": "DUPLICATE",
        "file": "chapters/chapter-01.typ",
        "old": "/assets/photos/14.jpg",
        "occurrence": 1,
        "recommended": "Landscape photo (3:2, ≥1800×1200px) of local SME production workshop in Kampong Thom (reused on Folio 09 & Ch 3 Opener).",
    },
    {
        "id": "DUP-09",
        "chapter": "Ch 1",
        "folio": "១២ (PDF p.21)",
        "tag": "DUPLICATE (with Frontmatter)",
        "file": "chapters/chapter-01.typ",
        "old": "/assets/photos/03.jpg",
        "occurrence": 1,
        "recommended": "Landscape photo (3:2, ≥1800×1200px) of Kampong Thom agro-processing / cashew or rice value chain (currently repeats Executive Summary photo).",
    },
    {
        "id": "DUP-10",
        "chapter": "Ch 1",
        "folio": "១៦ (PDF p.25)",
        "tag": "DUPLICATE",
        "file": "chapters/ch1-approved/sections-14-15.typ",
        "old": "/assets/photos/12.jpg",
        "occurrence": 2,
        "recommended": "Landscape photo (3:2, ≥1800×1200px) of collaborative workshop / group mentoring (currently `/assets/photos/12.jpg` is used on BOTH Folio 14 and Folio 16).",
    },
    {
        "id": "DUP-11",
        "chapter": "Ch 1",
        "folio": "១៨ (PDF p.27)",
        "tag": "DUPLICATE",
        "file": "chapters/chapter-01.typ",
        "old": "/assets/chapter1/ch1_ph06.jpg",
        "occurrence": 1,
        "recommended": "Landscape photo (3:2, ≥1800×1200px) of institutional partners / governance meeting (repeats Folio 07 photo).",
    },
    {
        "id": "DUP-12",
        "chapter": "Ch 1",
        "folio": "២២ (PDF p.31)",
        "tag": "DUPLICATE",
        "file": "chapters/ch1-approved/section-17.typ",
        "old": "/assets/training/training1/kimhak_98.jpg",
        "occurrence": 1,
        "recommended": "Landscape photo (3:2, ≥1800×1200px) of training session discussion (repeats Folio 09 & Ch 2 Folio 41).",
    },
    {
        "id": "DUP-13",
        "chapter": "Ch 1",
        "folio": "២២ (PDF p.31)",
        "tag": "DUPLICATE",
        "file": "chapters/ch1-approved/section-17.typ",
        "old": "/assets/training/training4/DSCF0230.jpg",
        "occurrence": 1,
        "recommended": "Landscape photo (3:2, ≥1800×1200px) of SME presentation / pitching activity (repeats Folio 09).",
    },
    {
        "id": "DUP-14",
        "chapter": "Ch 1",
        "folio": "២៣ (PDF p.32)",
        "tag": "DUPLICATE (with Frontmatter)",
        "file": "chapters/chapter-01.typ",
        "old": "/assets/photos/18.jpg",
        "occurrence": 1,
        "recommended": "Wide landscape photo (3:2, ≥2200×1466px) of Kampong Thom cohort / campus panorama for Ch 1 closing spread (repeats Frontmatter background).",
    },
    # --- CHAPTER 2 DUPLICATES & NOT-FIT ---
    {
        "id": "DUP-15",
        "chapter": "Ch 2",
        "folio": "២៧ (PDF p.36)",
        "tag": "DUPLICATE (with Frontmatter p.v)",
        "file": "chapters/chapter-02.typ",
        "old": "/assets/photos/replace.jpg",
        "occurrence": 1,
        "recommended": "Different ceremony/keynote portrait (vertical/A4 full-bleed, ≥2200×3000px) of H.E. Vongsey Vissoth speaking at the Inception Ceremony (currently identical to Frontmatter p.v portrait).",
    },
    {
        "id": "FIT-01",
        "chapter": "Ch 2",
        "folio": "៣១ (PDF p.40)",
        "tag": "NOT FIT (91 DPI wide photo stretched to portrait)",
        "file": "chapters/chapter-02.typ",
        "old": "/assets/photos/ឯកឧត្ដម គី សុខគីម new.jpg",
        "occurrence": 1,
        "recommended": "Vertical or high-res portrait (≥2200×3000px, face in upper half) of H.E. Ky Sokkim delivering remarks (current 2048×1073 wide banner drops to 91 DPI on full-bleed A4).",
    },
    {
        "id": "DUP-16",
        "chapter": "Ch 2",
        "folio": "៣៣ (PDF p.42)",
        "tag": "DUPLICATE + GRAPHIC NOT PHOTO",
        "file": "chapters/chapter-02.typ",
        "old": "/assets/photos/innolabPoster.jpg",
        "occurrence": 1,
        "recommended": "Real documentary photo (16:9 or 3:2, ≥1800×1100px) of outreach / roadshow / applicant briefing team in Kampong Thom (currently repeats digital poster graphic from Ch 1 Folio 08).",
    },
    {
        "id": "DUP-17",
        "chapter": "Ch 2",
        "folio": "៣៩ (PDF p.48)",
        "tag": "DUPLICATE (renamed copy of 16.jpg)",
        "file": "chapters/chapter-02.typ",
        "old": "/assets/chapters/ch02/ph08_trainer_module1.jpg",
        "occurrence": 1,
        "recommended": "Landscape photo (3:2, ≥1800×1200px) of Module 1 trainer / business model canvas lecture (currently identical to `/assets/photos/16.jpg` on Ch 1 Folio 19).",
    },
    {
        "id": "DUP-18",
        "chapter": "Ch 2",
        "folio": "៤១ (PDF p.50)",
        "tag": "DUPLICATE (renamed copy of kimhak_98.jpg)",
        "file": "chapters/chapter-02.typ",
        "old": "/assets/chapters/ch02/ph12_timeline_review.jpg",
        "occurrence": 1,
        "recommended": "Landscape photo (3:2, ≥1800×1200px) of Module 3/4 financial or marketing group exercise (currently identical to `kimhak_98.jpg` in Ch 1).",
    },
    {
        "id": "DUP-19",
        "chapter": "Ch 2",
        "folio": "៤៥ (PDF p.54)",
        "tag": "DUPLICATE (renamed copy of fieldVisit/image.png)",
        "file": "chapters/chapter-02.typ",
        "old": "/assets/chapters/ch02/ph15_istories_warehouse.jpg",
        "occurrence": 1,
        "recommended": "Landscape photo (3:2, ≥1800×1200px) of InnoTour Siem Reap / I.Stories factory visit (currently identical to `fieldVisit/image.png` on Ch 1 Folio 15).",
    },
    {
        "id": "FIT-02",
        "chapter": "Ch 2",
        "folio": "៤៧–៤៨ (PDF pp.56–57)",
        "tag": "NOT FIT (92 DPI placeholder spread `replace.jpg`)",
        "file": "chapters/chapter-02.typ",
        "old": "/assets/replace.jpg",
        "occurrence": 1,
        "recommended": "High-res wide landscape photo (≥3200×2100px) of on-site SME mentorship / coaching for the 2-page bottom background panorama (current `1422×948` `/assets/replace.jpg` renders at 92 DPI).",
    },
    # --- CHAPTER 4 & CHAPTER 5 HIDDEN RENAMED DUPLICATES ---
    {
        "id": "DUP-20",
        "chapter": "Ch 4",
        "folio": "៨៨ (PDF p.97)",
        "tag": "DUPLICATE (identical to Ch 2 Folio 48)",
        "file": "chapters/chapter-04.typ",
        "old": "/assets/training/fieldVisit/image copy 10.png",
        "occurrence": 1,
        "recommended": "Landscape photo (3:2, ≥1800×1200px) of survey interview / listening to SME support needs (currently byte-identical to `ph28_prototype_review.jpg` on Ch 2 Folio 48).",
    },
    {
        "id": "DUP-21",
        "chapter": "Ch 5",
        "folio": "៩២ (PDF p.101)",
        "tag": "DUPLICATE (identical to Ch 1 Folio 06)",
        "file": "chapters/chapter-05.typ",
        "old": "/assets/chapters/ch05/ph02_kpit_exhibition.jpg",
        "occurrence": 1,
        "recommended": "Landscape photo (3:2, ≥1800×1200px) of product exhibition booth or Season 2 preparation at KPIT (currently used on both Ch 1 Folio 06 and Ch 5 Folio 92).",
    },
    {
        "id": "DUP-22",
        "chapter": "Ch 5",
        "folio": "៩៦ (PDF p.105)",
        "tag": "DUPLICATE (identical to Ch 2 Folio 49)",
        "file": "chapters/chapter-05.typ",
        "old": "/assets/chapters/ch05/ph05_ecosystem_leaders.jpg",
        "occurrence": 1,
        "recommended": "Landscape photo (3:2, ≥1800×1200px) of institutional ecosystem leaders / closing ceremony group (currently byte-identical to `image copy 11.png` on Ch 2 Folio 49).",
    },
    # --- OPTIONAL PRINT-DPI UPGRADES ---
    {
        "id": "FIT-03",
        "chapter": "Ch 1",
        "folio": "០១ (PDF p.10)",
        "tag": "OPTIONAL DPI UPGRADE (152 DPI)",
        "file": "chapters/chapter-01.typ",
        "old": "/assets/chapter-openers/ch01-elephant-dimmed.jpg",
        "occurrence": 1,
        "recommended": "Higher-res A4 portrait version (≥2480×3508px) of Kampong Thom elephant monument if printing commercially at 300 DPI.",
    },
    {
        "id": "FIT-04",
        "chapter": "Ch 1",
        "folio": "០៣ (PDF p.12)",
        "tag": "OPTIONAL DPI UPGRADE (872×766px)",
        "file": "chapters/chapter-01.typ",
        "old": "/assets/aboutKampongThom/kt_map_editorial.png",
        "occurrence": 1,
        "recommended": "Higher-res PNG/SVG export (≥1800×1600px) of the Kampong Thom map for sharper map labels in print.",
    },
]


def get_slot_status(slot):
    fp = os.path.join(ROOT, slot["file"])
    content = open(fp, encoding="utf-8").read()
    # Check if already replaced with /assets/replacements/<ID>.*
    for ext in (".jpg", ".jpeg", ".png", ".webp"):
        rep = f"/assets/replacements/{slot['id']}{ext}"
        if rep in content:
            return f"REPLACED ({rep})"
    return "PENDING"


def list_slots():
    print(f"{'ID':<8} {'CH':<5} {'FOLIO':<18} {'STATUS':<12} {'TAG'}")
    print("-" * 88)
    for s in SLOTS:
        st = "REPLACED" if get_slot_status(s).startswith("REPLACED") else "PENDING"
        print(f"{s['id']:<8} {s['chapter']:<5} {s['folio']:<18} {st:<12} {s['tag']}")
        print(f"         Current : {s['old']}  ({s['file']})")
        print(f"         Replace : {s['recommended']}\n")


def replace_nth(text, old, new, n):
    parts = text.split(f'"{old}"')
    if len(parts) <= n:
        return None
    return f'"{old}"'.join(parts[:n]) + f'"{new}"' + f'"{old}"'.join(parts[n:])


def apply_single(slot_id, src_img, compile_after=True):
    slot = next((s for s in SLOTS if s["id"].upper() == slot_id.upper()), None)
    if not slot:
        print(f"[ERROR] Unknown Slot ID: {slot_id}. Run with --list to see valid IDs.")
        sys.exit(1)
    if not os.path.exists(src_img):
        print(f"[ERROR] File not found: {src_img}")
        sys.exit(1)

    ext = os.path.splitext(src_img)[1].lower()
    if ext not in (".jpg", ".jpeg", ".png", ".webp"):
        print(f"[ERROR] Unsupported image extension '{ext}' (use .jpg, .jpeg, .png, or .webp).")
        sys.exit(1)

    os.makedirs(DEST_DIR, exist_ok=True)
    dest_rel = f"/assets/replacements/{slot['id']}{ext}"
    dest_abs = os.path.join(ROOT, dest_rel.lstrip("/"))
    shutil.copy2(src_img, dest_abs)

    typ_abs = os.path.join(ROOT, slot["file"])
    content = open(typ_abs, encoding="utf-8").read()

    # Check if previously replaced; if so, replace existing /assets/replacements/<ID>.*
    updated = None
    for prev_ext in (".jpg", ".jpeg", ".png", ".webp"):
        prev_rel = f"/assets/replacements/{slot['id']}{prev_ext}"
        if f'"{prev_rel}"' in content:
            updated = content.replace(f'"{prev_rel}"', f'"{dest_rel}"', 1)
            break

    if updated is None:
        updated = replace_nth(content, slot["old"], dest_rel, slot["occurrence"])

    if updated is None:
        print(f"[ERROR] Could not locate '{slot['old']}' (occurrence #{slot['occurrence']}) in {slot['file']}.")
        sys.exit(1)

    with open(typ_abs, "w", encoding="utf-8") as f:
        f.write(updated)

    print(f"[OK] {slot['id']} ({slot['chapter']} Folio {slot['folio']}) -> {dest_rel}")

    if compile_after:
        compile_pdf()


def compile_pdf():
    print("--> Recompiling main.pdf with Typst 0.15.1...")
    res = subprocess.run(["typst", "compile", "main.typ", "main.pdf"], cwd=ROOT)
    if res.returncode != 0:
        print("[ERROR] Typst compilation failed.")
        sys.exit(res.returncode)
    print("[SUCCESS] main.pdf updated cleanly!")


def apply_queue():
    os.makedirs(QUEUE_DIR, exist_ok=True)
    found = []
    for fn in sorted(os.listdir(QUEUE_DIR)):
        stem, ext = os.path.splitext(fn)
        if ext.lower() in (".jpg", ".jpeg", ".png", ".webp"):
            if any(s["id"].upper() == stem.upper() for s in SLOTS):
                found.append((stem.upper(), os.path.join(QUEUE_DIR, fn)))
    if not found:
        print(f"No matching slot images found in {QUEUE_DIR}.")
        print("Drop files named like DUP-01.jpg, FIT-01.png into assets/replace-queue/ and re-run --apply.")
        return
    for sid, path in found:
        apply_single(sid, path, compile_after=False)
    compile_pdf()


def main():
    os.makedirs(QUEUE_DIR, exist_ok=True)
    parser = argparse.ArgumentParser(description="Easy image replacer for InnoLab Book Chapters 1–5.")
    parser.add_argument("--list", action="store_true", help="List all flagged duplicate & not-fit image slots")
    parser.add_argument("--apply", action="store_true", help="Apply all images dropped in assets/replace-queue/")
    parser.add_argument("slot_id", nargs="?", help="Slot ID to replace (e.g. DUP-01, FIT-01)")
    parser.add_argument("image_path", nargs="?", help="Path to new replacement image")
    args = parser.parse_args()

    if args.list:
        list_slots()
    elif args.apply:
        apply_queue()
    elif args.slot_id and args.image_path:
        apply_single(args.slot_id, args.image_path, compile_after=True)
    else:
        parser.print_help()


if __name__ == "__main__":
    main()
