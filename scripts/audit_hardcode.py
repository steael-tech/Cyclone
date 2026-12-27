#!/usr/bin/env python3
"""Automated hardcode audit for Epix Ocean Connect IQ project."""
import json
import re
import sys
from pathlib import Path

PROJECT_DIR = Path(__file__).resolve().parent.parent

SOURCE_FILES = sorted((PROJECT_DIR / "source").glob("*.mc"))
SCRIPT_FILES = [
    PROJECT_DIR / "build.ps1",
    PROJECT_DIR / "build.sh",
    PROJECT_DIR / "install_to_watch.ps1",
    PROJECT_DIR / "scripts" / "generate_assets.py",
    PROJECT_DIR / "scripts" / "generate_demo.py",
]
CONFIG_FILES = [
    PROJECT_DIR / "manifest.xml",
    PROJECT_DIR / "monkey.jungle",
] + sorted((PROJECT_DIR / "resources").rglob("*.xml")) \
    + sorted((PROJECT_DIR / "resources").rglob("*.json"))

PATTERNS_MC = [
    ("hex_color", re.compile(r"0x[0-9A-Fa-f]{6}\b|#[0-9A-Fa-f]{6}\b")),
    ("screen_size", re.compile(r"\b(416|208|240|272|480)\b")),
    ("abs_path", re.compile(r"[A-Za-z]:\\|/tmp/|/Users/|/home/")),
    ("model_id", re.compile(r"\b(epix2)\b", re.IGNORECASE)),
    ("visible_unit", re.compile(r'"(m/s|GARMIN|6h|--)"')),
]

PATTERNS_SCRIPTS = [
    ("abs_path", re.compile(r"[A-Za-z]:\\Users\\|/tmp/")),
    ("hardcoded_device", re.compile(r"-d\s+epix2\b")),
]

violations = []
checked_files = []

for f in SOURCE_FILES:
    rel = f.relative_to(PROJECT_DIR).as_posix()
    checked_files.append(rel)
    text = f.read_text(encoding="utf-8")
    for lineno, line in enumerate(text.splitlines(), 1):
        stripped = line.strip()
        if stripped.startswith("//"):
            continue
        for kind, pat in PATTERNS_MC:
            for m in pat.finditer(line):
                violations.append({
                    "file": rel,
                    "line": lineno,
                    "kind": kind,
                    "match": m.group(0),
                    "text": stripped,
                })

for f in SCRIPT_FILES:
    if not f.exists():
        continue
    rel = f.relative_to(PROJECT_DIR).as_posix()
    checked_files.append(rel)
    text = f.read_text(encoding="utf-8")
    for lineno, line in enumerate(text.splitlines(), 1):
        stripped = line.strip()
        if stripped.startswith("#"):
            continue
        for kind, pat in PATTERNS_SCRIPTS:
            for m in pat.finditer(line):
                violations.append({
                    "file": rel,
                    "line": lineno,
                    "kind": kind,
                    "match": m.group(0),
                    "text": stripped,
                })

for f in CONFIG_FILES:
    if f.exists():
        checked_files.append(f.relative_to(PROJECT_DIR).as_posix())

MAX_LINE_LENGTH = 100
CODE_SUFFIXES = {".mc", ".xml", ".json", ".ps1", ".sh", ".py", ".jungle", ".js", ".html"}
REPORT_PATH = PROJECT_DIR / "hardcode_audit_report.json"

for f in sorted(PROJECT_DIR.rglob("*")):
    if not f.is_file() or f.suffix not in CODE_SUFFIXES or f == REPORT_PATH:
        continue
    rel = f.relative_to(PROJECT_DIR).as_posix()
    if rel.split("/")[0] in {"bin", "backups", ".git", "__pycache__"}:
        continue
    # Generated demo data and individual translated UI strings.
    if rel == "docs/demo/data.js":
        continue
    if rel not in checked_files:
        checked_files.append(rel)
    for lineno, line in enumerate(f.read_text(encoding="utf-8").splitlines(), 1):
        if len(line) > MAX_LINE_LENGTH:
            if rel == "docs/demo/app.js" and re.fullmatch(r"\s*'.*',?", line):
                continue
            if rel == "manifest.xml" and line.startswith("<iq:manifest "):
                continue
            violations.append({
                "file": rel,
                "line": lineno,
                "kind": "line_length",
                "match": str(len(line)),
                "text": line.strip(),
            })

report = {
    "checked_count": len(checked_files),
    "checked_files": checked_files,
    "violation_count": len(violations),
    "violations": violations,
}

REPORT_PATH.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
print(f"Checked {len(checked_files)} files. Violations: {len(violations)}.")
for v in violations:
    print(f"  [{v['kind']}] {v['file']}:{v['line']} -> {v['match']} | {v['text']}")
sys.exit(0 if len(violations) == 0 else 1)
