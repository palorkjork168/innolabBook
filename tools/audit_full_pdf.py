import pymupdf
import sys

def audit():
    doc = pymupdf.open('main.pdf')
    print('=== 74 Pages Full Audit ===')
    issues = []
    
    for i, page in enumerate(doc):
        text = page.get_text()
        images = page.get_images()
        lines = [l.strip() for l in text.split('\n') if l.strip()]
        first_few = ' | '.join(lines[:3]) if lines else '[FULL IMAGE/ARTWORK]'
        
        # Check for forbidden markers
        for bad in ['TODO', 'FIXME', 'UNDEFINED', 'NAN', 'Null', 'ERROR', 'Error:']:
            if bad in text:
                issues.append(f'Page {i+1}: Contains suspicious text "{bad}"')
                
        # Check for empty/missing glyphs (.notdef often shows up as square or special char)
        if chr(0xFFFD) in text:
            issues.append(f'Page {i+1}: Contains Unicode replacement character U+FFFD')
            
        print(f'P{i+1:02d} ({len(images)} img): {first_few[:75]}')

    if issues:
        print('\nISSUES FOUND:')
        for iss in issues:
            print(' -', iss)
    else:
        print('\n[PERFECT] No suspicious tokens or replacement characters found in any page!')

if __name__ == '__main__':
    audit()
