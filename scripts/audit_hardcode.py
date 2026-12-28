#!/usr/bin/env python3
"""Automated hardcode audit for the Cyclone Connect IQ project."""
import argparse
import json
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

PROJECT_DIR = Path(__file__).resolve().parent.parent
AUDIT_CONFIG = PROJECT_DIR / "assets" / "audit.json"


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--report", type=Path,
                        help="Write the JSON report to this path outside the project.")
    args = parser.parse_args()
    config = json.loads(AUDIT_CONFIG.read_text(encoding="utf-8"))
    manifest = ET.parse(PROJECT_DIR / "manifest.xml").getroot()
    models = [
        element.attrib["id"]
        for element in manifest.iter()
        if element.tag.split("}")[-1] == "product"
    ]
    model_pattern = re.compile(
        r"\b(?:" + "|".join(re.escape(model) for model in models) + r")\b",
        re.IGNORECASE,
    )
    absolute_paths = [
        re.escape(pattern) if pattern.startswith("/") else pattern
        for pattern in config["absolutePathPatterns"]
    ]
    common = [
        ("abs_path", re.compile("|".join(absolute_paths))),
        ("model_id", model_pattern),
        ("hex_color", re.compile(config["colorPattern"])),
    ]
    visible = re.compile(config["visibleTextPattern"])
    generation = json.loads(
        (PROJECT_DIR / "assets" / "generation.json").read_text(encoding="utf-8")
    )["fonts"]
    screen_sizes = {str(generation["referenceSize"])}
    for screen in generation["screens"]:
        screen_sizes.update((str(screen["width"]), str(screen["height"])))
    screen_pattern = re.compile(
        r"(?<![\w.])(?:" + "|".join(sorted(screen_sizes)) + r")(?![\w.])"
    )
    logic_suffixes = set(config["logicSuffixes"])
    code_suffixes = logic_suffixes | set(config["resourceSuffixes"])
    excluded = set(config["excludedDirectories"])
    generated = set(config["generatedDataFiles"])

    violations = []
    checked = []
    for path in sorted(PROJECT_DIR.rglob("*")):
        if not path.is_file() or path.suffix not in code_suffixes:
            continue
        rel = path.relative_to(PROJECT_DIR).as_posix()
        if set(Path(rel).parts[:-1]) & excluded:
            continue
        checked.append(rel)
        if rel in generated:
            continue
        is_logic = path.suffix in logic_suffixes
        for lineno, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
            stripped = line.strip()
            found = []
            if len(line) > config["maxLineLength"]:
                found.append(("line_length", str(len(line))))
            comment = (
                (path.suffix in {".py", ".sh", ".ps1"} and stripped.startswith("#"))
                or (path.suffix in {".mc", ".js"} and stripped.startswith("//"))
            )
            if is_logic and not comment:
                patterns = list(common)
                patterns.append(("screen_size", screen_pattern))
                if path.suffix in {".mc", ".js"}:
                    patterns.append(("visible_text", visible))
                for kind, pattern in patterns:
                    for match in pattern.finditer(line):
                        found.append((kind, match.group(0)))
            elif not is_logic and path != AUDIT_CONFIG:
                for match in common[0][1].finditer(line):
                    found.append(("abs_path", match.group(0)))
            for kind, value in found:
                violations.append({
                    "file": rel,
                    "line": lineno,
                    "kind": kind,
                    "match": value,
                    "text": stripped,
                })

    counts = {}
    for violation in violations:
        kind = violation["kind"]
        counts[kind] = counts.get(kind, 0) + 1
    report = {
        "checked_count": len(checked),
        "checked_files": checked,
        "violation_count": len(violations),
        "violations_by_kind": counts,
        "violations": violations,
    }
    if args.report:
        destination = args.report.resolve()
        if destination == PROJECT_DIR or PROJECT_DIR in destination.parents:
            parser.error("The report must be written outside the project.")
        destination.write_text(
            json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
        )
    print(f"Checked {len(checked)} files. Violations: {len(violations)}.")
    for violation in violations:
        print(f"  [{violation['kind']}] {violation['file']}:{violation['line']}"
              f" -> {violation['match']} | {violation['text']}")
    return 1 if violations else 0


if __name__ == "__main__":
    sys.exit(main())
