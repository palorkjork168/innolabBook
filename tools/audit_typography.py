import os
import re
from collections import Counter

font_sizes = []
leadings = []
font_families = []
file_size_map = {}

size_pattern = re.compile(r'size:\s*([\d\.]+(?:pt|mm))')
leading_pattern = re.compile(r'leading:\s*([\d\.]+(?:pt|mm))')
font_pattern = re.compile(r'font:\s*([^\,\)\]]+)')

for root, dirs, files in os.walk('.'):
    if any(x in root for x in ['.git', 'brain', 'scratch', 'tools', 'node_modules']): continue
    for f in sorted(files):
        if f.endswith('.typ'):
            p = os.path.join(root, f)
            with open(p, 'r', encoding='utf-8', errors='ignore') as fl:
                content = fl.read()
            
            s = size_pattern.findall(content)
            l = leading_pattern.findall(content)
            fnt = font_pattern.findall(content)
            
            if s:
                font_sizes.extend(s)
                file_size_map[p] = Counter(s)
            if l:
                leadings.extend(l)
            if fnt:
                font_families.extend([x.strip(' \'"()') for x in fnt])

print("=== OVERALL FONT SIZE DISTRIBUTION ===")
size_counts = Counter(font_sizes)
for sz, count in size_counts.most_common(20):
    print(f"  {sz:<10}: {count:>4} times")

print("\n=== LEADING (LINE SPACING) DISTRIBUTION ===")
lead_counts = Counter(leadings)
for ld, count in lead_counts.most_common(15):
    print(f"  {ld:<10}: {count:>4} times")

print("\n=== FONT SIZES BY FILE (SAMPLE CHAPTERS) ===")
for p, counts in sorted(file_size_map.items()):
    if 'chapter' in p or 'styles' in p or 'frontmatter' in p:
        common = ', '.join(f"{k}:{v}" for k, v in counts.most_common(5))
        print(f"  {p:<35}: {common}")
