"""Generate the web demo data and assets from the watch face resources."""
import html
import json
import re
import xml.etree.ElementTree as ET
from pathlib import Path

PROJECT_DIR = Path(__file__).resolve().parent.parent
OUT_DIR = PROJECT_DIR / "docs" / "demo"
ASSETS_DIR = OUT_DIR / "assets"


def read_json(path: Path):
    return json.loads(path.read_text(encoding="utf-8"))


COPIED_ASSETS: dict[bytes, str] = {}


def copy_asset(source: Path, root: str, name: str) -> str:
    content = source.read_bytes()
    if content in COPIED_ASSETS:
        return COPIED_ASSETS[content]
    destination = ASSETS_DIR / root / name
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_bytes(content)
    result = f"assets/{root}/{name}"
    COPIED_ASSETS[content] = result
    return result


def read_font(root: str, name: str) -> dict:
    folder = PROJECT_DIR / root / "fonts"
    result = {"chars": {}}
    for line in (folder / f"{name}.fnt").read_text(encoding="utf-8").splitlines():
        if line.startswith("common "):
            fields = dict(token.split("=") for token in line.split()[1:])
            result["lineHeight"] = int(fields["lineHeight"])
        elif line.startswith("char "):
            fields = dict(token.split("=") for token in line.split()[1:])
            result["chars"][chr(int(fields["id"]))] = {
                key: int(fields[key])
                for key in ("x", "y", "width", "height", "xoffset", "yoffset", "xadvance")
            }
    result["image"] = copy_asset(folder / f"{name}.png", root, f"{name}.png")
    return result


def read_strings(path: Path) -> dict:
    return {
        item.attrib["id"]: item.text or ""
        for item in ET.parse(path).getroot()
    }


def main() -> None:
    COPIED_ASSETS.clear()
    resources = PROJECT_DIR / "resources"
    layout = read_json(resources / "json" / "layout.json")
    layout["icons"] = read_json(resources / "json" / "icons.json")
    theme = read_json(resources / "json" / "theme.json")
    thresholds = read_json(resources / "json" / "thresholds.json")
    thresholds["notifications"].pop("storageKey", None)
    generation = read_json(PROJECT_DIR / "assets" / "generation.json")
    cfg = generation["fonts"]

    roots = [(cfg["referenceSize"], "resources")]
    for screen in cfg["screens"]:
        roots.append((
            screen["width"],
            f'resources-{screen["shape"]}-{screen["width"]}x{screen["height"]}',
        ))

    screens = {}
    for size, root in roots:
        fonts = {
            key: read_font(root, definition["file"])
            for key, definition in cfg["definitions"].items()
        }
        for language, overrides in cfg["localized"].items():
            for key, definition in overrides.items():
                fonts[f"{key}_{language}"] = read_font(root, definition["file"])
        screen = {"fonts": fonts}
        screens[str(size)] = screen

    base = read_strings(resources / "strings" / "strings.xml")
    strings = {"eng": base}
    for path in sorted(PROJECT_DIR.glob("resources-*/strings/strings.xml")):
        language = path.parent.parent.name[len("resources-"):]
        strings[language] = {**base, **read_strings(path)}

    # GitHub Pages serves only the docs directory, so the demo needs its own assets.
    retained = {OUT_DIR / path for path in COPIED_ASSETS.values()}
    for folder in ASSETS_DIR.glob("resources*"):
        if folder.is_dir():
            for path in folder.glob("*.png"):
                if path not in retained:
                    path.unlink()
            if not any(folder.iterdir()):
                folder.rmdir()

    demo = read_json(PROJECT_DIR / "assets" / "demo.json")
    sizes = sorted(size for size, _ in roots)
    if len(demo["screens"]) != len(sizes):
        raise ValueError("Demo screen labels do not match the configured screen sizes.")
    for screen, size in zip(demo["screens"], sizes):
        screen["size"] = size

    data = {
        "referenceSize": cfg["referenceSize"],
        "layout": layout,
        "theme": theme,
        "thresholds": thresholds,
        "screens": screens,
        "strings": strings,
        "demo": demo,
    }
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    page = demo["page"]
    css = [":root {", f'  color-scheme: {page["colorScheme"]};']
    for name, value in page["colors"].items():
        css.append(f"  --{name}: {value};")
    css.append("}")
    (OUT_DIR / page["stylesheet"]).write_text("\n".join(css) + "\n", encoding="utf-8")
    index_path = OUT_DIR / "index.html"
    index = index_path.read_text(encoding="utf-8")
    language = demo["languages"][demo["defaultLanguage"]]
    fallback = html.escape(demo["repository"] + language["readme"], quote=True)
    index, count = re.subn(
        r'<a href="[^"]*" data-t="back">',
        lambda _: f'<a href="{fallback}" data-t="back">',
        index,
    )
    if count != 1:
        raise ValueError("Demo page must contain one repository fallback link.")
    index_path.write_text(index, encoding="utf-8")
    serialized = json.dumps(data, ensure_ascii=False, separators=(",", ":"))
    (OUT_DIR / "data.js").write_text(f"window.CYCLONE_DATA = {serialized};\n", encoding="utf-8")


if __name__ == "__main__":
    main()
