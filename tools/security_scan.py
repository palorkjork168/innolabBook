import re
import sys
from pathlib import Path

PATTERNS = {
    'AWS Access Key': re.compile(r'AKIA[0-9A-Z]{16}'),
    'GitHub Token': re.compile(r'gh[pousr]_[0-9a-zA-Z]{36}'),
    'JWT / Supabase Key': re.compile(r'eyJh[a-zA-Z0-9_\-\.]+\.[a-zA-Z0-9_\-\.]+'),
    'Google API Key': re.compile(r'AIza[0-9A-Za-z\-_]{35}'),
    'OpenAI Secret': re.compile(r'sk-[a-zA-Z0-9]{32,}'),
    'Private Key': re.compile(r'-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----'),
}

def scan():
    findings = []
    root = Path('.')
    for p in root.rglob('*'):
        if not p.is_file():
            continue
        if any(part in ('.git', 'scratch', 'build', '.gemini', 'node_modules') for part in p.parts):
            continue
        try:
            content = p.read_text(encoding='utf-8', errors='ignore')
            for name, pat in PATTERNS.items():
                m = pat.findall(content)
                if m:
                    findings.append((str(p), name, len(m)))
        except Exception:
            pass

    print(f"Total security scan findings: {len(findings)}")
    for f in findings:
        print(f"  Target: {f[0]} | Pattern: {f[1]} | Matches: {f[2]}")

if __name__ == '__main__':
    scan()

