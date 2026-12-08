import os
import re

files = [
    'components/report-elements.typ',
    'frontmatter/acknowledgements.typ',
    'frontmatter/executive-summary.typ',
    'frontmatter/table-of-contents.typ',
    'chapters/chapter-01.typ',
    'chapters/chapter-02.typ',
    'chapters/chapter-03.typ',
    'chapters/chapter-04.typ',
    'chapters/chapter-05.typ'
]

with open('sources/original-docx-searchable.txt', 'r', encoding='utf-8') as f:
    docx_text = f.read().lower()

print('=== INVENTED ENGLISH (NOT IN DOCX) ===')
for path in files:
    if not os.path.exists(path):
        continue
    with open(path, 'r', encoding='utf-8') as f:
        lines = f.readlines()
    for idx, line in enumerate(lines):
        line_s = line.strip()
        # Find (English Words) inside text
        parentheses = re.findall(r'\(([A-Za-z\s\-–—/&]+)\)', line_s)
        for p in parentheses:
            p_strip = p.strip()
            # ignore short acronyms if valid (like SME, ASIP, SDF, PDF, ISO, etc.)
            if p_strip.upper() in ['SME', 'SMES', 'ASIP', 'SDF', 'MISTI', 'MAFF', 'MEF', 'RGC', 'UNIDO', 'USAID', 'JICA', 'GIZ', 'ISO', 'HACCP', 'GMP', 'GAP', 'QR', 'VAT']:
                continue
            if len(p_strip) > 2 and not p_strip.startswith(('auto', 'none', 'center', 'left', 'right', 'top', 'bottom', 'pt', 'mm', 'cm')):
                if p_strip.lower() not in docx_text:
                    print(f"[{path}:{idx+1}] ({p_strip}) --> {line_s}")
