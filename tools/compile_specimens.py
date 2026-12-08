import subprocess
import fitz
import os
import shutil

typ_path = 'scratch/design-system/typography-specimens.typ'
pdf_path = 'scratch/design-system/typography-specimens.pdf'

cmd = ['typst', 'compile', '--root', '.', typ_path, pdf_path]
res = subprocess.run(cmd, capture_output=True, text=True)
print('Typst returncode:', res.returncode)
if res.stderr:
    print('Typst stderr:', res.stderr)

if res.returncode == 0:
    doc = fitz.open(pdf_path)
    page_count = len(doc)
    print(f'Rendered PDF has {page_count} pages.')
    sheet_names = [
        'specimen_sheet_1_body_sizes.png',
        'specimen_sheet_2_font_families.png',
        'specimen_sheet_3_vertical_stress_test.png',
        'specimen_sheet_4_master_scale_13_elements.png',
    ]
    art_dir = 'C:/Users/ROG/.gemini/antigravity/brain/a3b6aff4-af3d-46ed-8b27-f1111dbdf464'
    for i in range(page_count):
        pix = doc[i].get_pixmap(dpi=150)
        name = sheet_names[i] if i < len(sheet_names) else f'specimen_sheet_{i+1}.png'
        out_name = f'scratch/design-system/{name}'
        pix.save(out_name)
        art_path = os.path.join(art_dir, name)
        shutil.copy(out_name, art_path)
        print(f'Saved Sheet {i+1}: {out_name} -> {art_path}')
