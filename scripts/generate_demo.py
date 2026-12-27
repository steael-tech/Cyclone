"""Generate the web demo data and assets from the watch face resources."""
import json
import shutil
import xml.etree.ElementTree as ET
from pathlib import Path

PROJECT_DIR = Path(__file__).resolve().parent.parent
OUT_DIR = PROJECT_DIR / "docs" / "demo"
ASSETS_DIR = OUT_DIR / "assets"


def read_json(path: Path):
    return json.loads(path.read_text(encoding="utf-8"))


def copy_asset(source: Path, root: str, name: str) -> str:
    destination = ASSETS_DIR / root / name
    destination.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(source, destination)
    return f"assets/{root}/{name}"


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
    resources = PROJECT_DIR / "resources"
    layout = read_json(resources / "json" / "layout.json")
    layout["icons"] = read_json(resources / "json" / "icons.json")
    theme = read_json(resources / "json" / "theme.json")
    thresholds = read_json(resources / "json" / "thresholds.json")
    thresholds["notifications"].pop("storageKey", None)
    cfg = read_json(PROJECT_DIR / "assets" / "generation.json")["fonts"]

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
        for mode in ("main", "aod"):
            screen[mode] = copy_asset(
                PROJECT_DIR / root / "drawables" / f"logo_garmin_{mode}.png",
                root,
                f"logo_{mode}.png",
            )
        screens[str(size)] = screen

    base = read_strings(resources / "strings" / "strings.xml")
    strings = {"eng": base}
    for path in sorted(PROJECT_DIR.glob("resources-*/strings/strings.xml")):
        language = path.parent.parent.name[len("resources-"):]
        strings[language] = {**base, **read_strings(path)}

    data = {
        "layout": layout,
        "theme": theme,
        "thresholds": thresholds,
        "screens": screens,
        "strings": strings,
    }
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    serialized = json.dumps(data, ensure_ascii=False, separators=(",", ":"))
    (OUT_DIR / "data.js").write_text(f"window.EPIX_DATA = {serialized};\n", encoding="utf-8")


if __name__ == "__main__":
    main()
