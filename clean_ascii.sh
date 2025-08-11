#!/usr/bin/env bash
set -euo pipefail

python3 - <<'PY'
import sys, unicodedata, pathlib

subs = {
    "\u2018": "'", "\u2019": "'", "\u201C": '"', "\u201D": '"',
    "\u2013": "--", "\u2014": "---", "\u2026": "...",
    "\u00A0": " ",  # non-breaking space
    "\u2212": "-",  # minus
}

def clean_text(s: str) -> str:
    s = unicodedata.normalize("NFC", s)
    for k, v in subs.items():
        s = s.replace(k, v)
    return s.encode("ascii", "ignore").decode("ascii")

def clean_file(path: pathlib.Path):
    try:
        raw = path.read_bytes()
    except Exception:
        print(f"Skipping unreadable: {path}", file=sys.stderr)
        return
    for enc in ("utf-8", "latin-1"):
        try:
            txt = raw.decode(enc)
            break
        except UnicodeDecodeError:
            continue
    else:
        print(f"Could not decode: {path}", file=sys.stderr)
        return
    out = clean_text(txt)
    if out != txt:
        path.write_text(out, encoding="ascii")
        print(f"Cleaned non-ASCII from: {path}")
    else:
        print(f"No changes: {path}")

# collect targets: main.tex, references.bib, any *.bib in cwd
targets = []
for name in ("main.tex", "references.bib"):
    p = pathlib.Path(name)
    if p.exists():
        targets.append(p)
for p in pathlib.Path(".").glob("*.bib"):
    if p not in targets:
        targets.append(p)

for p in targets:
    clean_file(p)
print("ASCII cleanup complete.")
PY
