import subprocess
import os
import shutil
import pymupdf as fitz

typ_src = "scratch/ch1-redesign/ch1_pages_7_8_9.typ"
pdf_dst = "scratch/ch1-redesign/ch1_pages_7_8_9.pdf"
art_dir = r"C:\Users\ROG\.gemini\antigravity\brain\a3b6aff4-af3d-46ed-8b27-f1111dbdf464"

print("Compiling Typst prototype...")
res = subprocess.run(["typst", "compile", "--root", ".", typ_src, pdf_dst], capture_output=True, text=True)
print("Returncode:", res.returncode)
print("Stdout:", res.stdout)
print("Stderr:", res.stderr)

if res.returncode != 0:
    raise RuntimeError(f"Typst compile failed: {res.stderr}")

doc = fitz.open(pdf_dst)
num_pages = len(doc)
print(f"Total compiled pages: {num_pages}")
if num_pages != 3:
    print(f"WARNING: Expected exactly 3 pages, got {num_pages}!")

# Audit text and font sizes
print("\n=== TYPOGRAPHY & TEXT AUDIT ===")
all_sizes = []
for i, page in enumerate(doc):
    text = page.get_text()
    print(f"\n--- Page {i+1} (Document Page {i+7}) ---")
    blocks = page.get_text("dict")["blocks"]
    for b in blocks:
        if "lines" in b:
            for l in b["lines"]:
                for s in l["spans"]:
                    sz = round(s["size"], 1)
                    all_sizes.append(sz)
                    if sz < 8.5:
                        print(f"  [VIOLATION < 8.5pt] Font: {s['font']}, Size: {sz}pt, Text: {repr(s['text'][:30])}")
                    if "Kantumruy" in s["font"] and ("Bold" in s["font"] or "Medium" in s["font"]):
                        print(f"  [VIOLATION FONT WEIGHT] Font: {s['font']}, Text: {repr(s['text'][:30])}")

print(f"\nMinimum font size across all pages: {min(all_sizes)}pt")
print(f"Maximum font size across all pages: {max(all_sizes)}pt")

# Render 150 DPI PNG previews
png_names = ["page_7_preview.png", "page_8_preview.png", "page_9_preview.png"]
for i, page in enumerate(doc):
    pix = page.get_pixmap(dpi=150)
    out_local = os.path.join("scratch/ch1-redesign", png_names[i])
    pix.save(out_local)
    
    out_art = os.path.join(art_dir, png_names[i])
    pix.save(out_art)
    print(f"Saved Page {i+7} preview: {out_local} and {out_art} ({pix.width}x{pix.height})")

# Copy PDF to artifact dir
art_pdf = os.path.join(art_dir, "ch1_pages_7_8_9.pdf")
shutil.copy2(pdf_dst, art_pdf)
print(f"Copied PDF to artifact dir: {art_pdf} (size: {os.path.getsize(art_pdf)} bytes)")
