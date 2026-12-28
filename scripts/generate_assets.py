#!/usr/bin/env python3
"""Generate Connect IQ BMFont fonts from assets/generation.json."""
import json
import math
import os
import xml.etree.ElementTree as ET
from fontTools.ttLib import TTFont
from pathlib import Path
from PIL import Image, ImageColor, ImageDraw, ImageFont

PROJECT_DIR = Path(__file__).resolve().parent.parent
RES_DIR = PROJECT_DIR / "resources"
JSON_DIR = RES_DIR / "json"
FONTS_DIR = RES_DIR / "fonts"
ASSETS_DIR = PROJECT_DIR / "assets"
WHITE = ImageColor.getrgb("white")
TRANSPARENT_WHITE = (*WHITE, 0)
OPAQUE = WHITE[0]


def find_ttf(filename: str) -> Path:
    local = ASSETS_DIR / "fonts" / Path(filename).name
    if local.exists():
        return local
    env = os.environ.get("CYCLONE_FONT_DIR")
    dirs = [Path(env)] if env else []
    for d in dirs:
        for p in (d / filename, d / Path(filename).name):
            if p.exists():
                return p
    raise FileNotFoundError(f"Font not found: {filename}")


def generate_bmfont(
    ttf_path: Path,
    font_size: int,
    chars: str,
    out_stem: Path,
    atlas_w: int,
    pad: int,
    weight=None,
    bold=True,
    advance_path=None,
    center_glyphs=False,
    font_index=0,
    fallback=None,
) -> None:
    font = ImageFont.truetype(str(ttf_path), font_size, index=font_index)
    if weight is not None:
        axes = font.get_variation_axes()
        font.set_variation_by_axes([
            weight if (
                ax["name"].decode() if isinstance(ax["name"], bytes) else ax["name"]
            ).lower() == "weight" else ax["default"]
            for ax in axes
        ])
    ascent, _ = font.getmetrics()
    advance_font = font
    if advance_path is not None:
        advance_font = ImageFont.truetype(str(advance_path), font_size)
    fallback_font = None
    primary_cmap = {}
    if fallback is not None:
        fallback_font = ImageFont.truetype(
            str(fallback["path"]), fallback["size"], index=fallback["index"]
        )
        primary_cmap = TTFont(ttf_path, fontNumber=font_index).getBestCmap()
    glyphs = []
    for ch in dict.fromkeys(chars):
        glyph_font = font
        glyph_advance = advance_font
        if fallback_font is not None and ord(ch) not in primary_cmap:
            glyph_font = fallback_font
            glyph_advance = fallback_font
        adv = max(1, int(round(glyph_advance.getlength(ch))))
        x0, y0, x1, y1 = glyph_font.getbbox(ch, anchor="la")
        if x1 <= x0 or y1 <= y0:
            glyphs.append((ch, None, 0, 0, 0, 0, adv))
            continue
        gw, gh = x1 - x0, y1 - y0
        gimg = Image.new("L", (gw, gh), 0)
        ImageDraw.Draw(gimg).text((-x0, -y0), ch, font=glyph_font, fill=OPAQUE, anchor="la")
        actual = gimg.getbbox()
        if actual is None:
            glyphs.append((ch, None, 0, 0, 0, 0, adv))
            continue
        gimg = gimg.crop(actual)
        x0 += actual[0]
        y0 += actual[1]
        gw, gh = gimg.size
        glyphs.append((ch, gimg, gw, gh, x0, y0, adv))

    if center_glyphs:
        visible = [g for g in glyphs if g[1] is not None]
        digit_center = (
            min(g[5] for g in visible) + max(g[5] + g[3] for g in visible)
        ) / 2.0
    else:
        ref = font.getbbox("0", anchor="la")
        digit_center = (ref[1] + ref[3]) / 2.0
    half = int(math.ceil(max(
        max(abs(g[5] - digit_center), abs(g[5] + g[3] - digit_center))
        for g in glyphs if g[1] is not None
    )))
    shift = int(round(half - digit_center))

    x_cur, y_cur, row_h = pad, pad, 0
    placed = []
    for ch, gimg, gw, gh, xoff, yoff, adv in glyphs:
        if gimg is None:
            placed.append((ch, None, 0, 0, 0, 0, xoff, yoff, adv))
            continue
        if x_cur + gw + pad > atlas_w:
            x_cur = pad
            y_cur += row_h + pad
            row_h = 0
        placed.append((ch, gimg, x_cur, y_cur, gw, gh, xoff, yoff + shift, adv))
        x_cur += gw + pad
        row_h = max(row_h, gh)

    atlas_h = y_cur + row_h + pad
    atlas = Image.new("RGBA", (atlas_w, atlas_h), TRANSPARENT_WHITE)
    for ch, gimg, px, py, gw, gh, xoff, yoff, adv in placed:
        if gimg is not None:
            rgba = Image.new("RGBA", (gw, gh), TRANSPARENT_WHITE)
            rgba.putalpha(gimg)
            atlas.paste(rgba, (px, py))

    png_path = out_stem.with_suffix(".png")
    fnt_path = out_stem.with_suffix(".fnt")
    atlas.save(png_path, format="PNG", optimize=True)
    lines = [
        (
            f'info face="{ttf_path.stem}" size={font_size} '
            f'bold={int(bool(bold))} italic=0 charset="" unicode=1 '
            f'stretchH=100 smooth=1 aa=1 padding=0,0,0,0 spacing=1,1 outline=0'
        ),
        (
            f'common lineHeight={half * 2} base={ascent + shift} '
            f'scaleW={atlas_w} scaleH={atlas_h} pages=1 packed=0 alphaChnl=0 '
            f'redChnl=4 greenChnl=4 blueChnl=4'
        ),
        f'page id=0 file="{png_path.name}"',
        f'chars count={len(placed)}',
    ]
    for ch, gimg, px, py, gw, gh, xoff, yoff, adv in placed:
        lines.append((
            f"char id={ord(ch)} x={px} y={py} width={gw} height={gh} "
            f"xoffset={xoff} yoffset={yoff} xadvance={adv} page=0 chnl=15"
        ))
    fnt_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Generated {fnt_path.name}: {atlas_w}x{atlas_h}")


def write_aod_outlines(layout: dict) -> None:
    """Store glyph outlines so the watch can choose a time font that fits the screen."""
    ref = int(layout["fonts"]["referenceSize"])
    precision = layout["precision"]
    outlines = {}
    for key in layout["aod"]["timeFonts"]:
        definition = layout["fonts"]["definitions"][key]
        path = FONTS_DIR / (definition["file"] + ".fnt")
        atlas = Image.open(path.with_suffix(".png")).convert("RGBA").getchannel("A")
        line_height = 0
        chars = {}
        for line in path.read_text(encoding="utf-8").splitlines():
            if line.startswith("common "):
                line_height = int(dict(t.split("=") for t in line.split()[1:])["lineHeight"])
            elif line.startswith("char "):
                c = {k: int(v) for k, v in (t.split("=") for t in line.split()[1:])}
                points = []
                for yy in range(c["height"]):
                    xs = [
                        xx for xx in range(c["width"])
                        if atlas.getpixel((c["x"] + xx, c["y"] + yy)) > 0
                    ]
                    if xs:
                        for xx in (xs[0], xs[-1] + 1):
                            for dy in (0, 1):
                                points.append((xx + c["xoffset"], yy + dy + c["yoffset"]))
                # Conservative envelope: divide the glyph into horizontal bands.
                # Store only the outer corners of each band.
                envelope = []
                bands = int(layout["outlineBands"])
                if points:
                    top = min(p[1] for p in points)
                    bottom = max(p[1] for p in points)
                    for band in range(bands):
                        y0 = top + (bottom - top) * band / bands
                        y1 = top + (bottom - top) * (band + 1) / bands
                        subset = [p for p in points if y0 <= p[1] <= y1]
                        if subset:
                            left = min(p[0] for p in subset)
                            right = max(p[0] for p in subset)
                            for xx in (left, right):
                                for yy in (y0, y1):
                                    envelope.append([
                                        round(xx / ref, precision["envelope"]),
                                        round((yy - line_height / 2) / ref, precision["envelope"]),
                                    ])
                chars[chr(c["id"])] = envelope
        outlines[key] = chars
    # The same typeface is used for every candidate; keep one normalized outline.
    first = layout["aod"]["timeFonts"][0]
    first_size = layout["fonts"]["definitions"][first]["size"]
    shared = {}
    for ch, points in outlines[first].items():
        shared[ch] = [
            [
                round(xx * ref / first_size, precision["outline"]),
                round(yy * ref / first_size, precision["outline"]),
            ]
            for xx, yy in points
        ]
    layout["aod"]["timeOutlines"] = shared
    layout["aod"]["timeFontScales"] = {
        key: round(layout["fonts"]["definitions"][key]["size"] / ref, precision["scale"])
        for key in layout["aod"]["timeFonts"]
    }
    runtime = {k: v for k, v in layout.items() if k not in ("fonts", "outlineBands", "precision")}
    serialized = json.dumps(runtime, indent=2, ensure_ascii=False)
    (JSON_DIR / "layout.json").write_text(serialized + "\n", encoding="utf-8")


def generate_definition(definition: dict, layout: dict, folder: Path, lang,
                        scale: float = 1.0) -> None:
    """Generate a font with every character used by its localized strings."""
    cfg = layout["fonts"]
    chars = definition.get("chars", "")
    caption_mode = definition.get("captionMode")
    if caption_mode is not None:
        strings = ET.parse(RES_DIR / "strings" / "strings.xml").getroot()
        default = strings.find(f"string[@id='{definition['defaultString']}']")
        if default is None or default.text is None:
            raise ValueError(f"Missing default caption for {definition['file']}")
        chars = default.text
        default_text = default.text
    prefixes = definition.get("localizedStringPrefixes", [])
    if prefixes:
        files = [RES_DIR / "strings" / "strings.xml"]
        if lang is None:
            for path in sorted(PROJECT_DIR.glob("resources-*/strings/strings.xml")):
                code = path.parent.parent.name[len("resources-"):]
                overrides = cfg.get("localized", {}).get(code, {})
                if not any(
                        cfg["definitions"].get(key) is definition for key in overrides
                    ):
                    files.append(path)
        else:
            files.append(PROJECT_DIR / f"resources-{lang}" / "strings" / "strings.xml")
        if lang is not None and definition.get("localizedOnly", False):
            merged = {}
            for path in files:
                for item in ET.parse(path).getroot():
                    merged[item.attrib["id"]] = item.text or ""
            for ident, value in merged.items():
                if any(ident.startswith(prefix) for prefix in prefixes) \
                        and not ident.endswith("FontAlternate"):
                    chars += value
        else:
            for path in files:
                for item in ET.parse(path).getroot():
                    if any(item.attrib["id"].startswith(prefix) for prefix in prefixes):
                        chars += item.text or ""
    chars = "".join(dict.fromkeys(chars))
    ttf = find_ttf(definition["family"])
    font_index = int(definition.get("fontIndex", 0))
    cmap = dict(TTFont(ttf, fontNumber=font_index).getBestCmap())
    fallback = None
    if "fallback" in definition:
        spec = definition["fallback"]
        fallback_path = find_ttf(spec["family"])
        fallback_index = int(spec.get("fontIndex", 0))
        fallback_cmap = TTFont(fallback_path, fontNumber=fallback_index).getBestCmap()
        for code, glyph in fallback_cmap.items():
            cmap.setdefault(code, glyph)
        fallback = {
            "path": fallback_path,
            "index": fallback_index,
            "size": max(1, int(round(int(spec["size"]) * scale))),
        }
    missing = [ch for ch in chars if ord(ch) not in cmap]
    if missing:
        raise ValueError(f"Font {definition['file']} is missing characters: {''.join(missing)}")
    screen = int(round(int(cfg["referenceSize"]) * scale))
    if caption_mode is not None:
        caption = layout["caption"]
        mode = caption[caption_mode]
        font_size = max(1, int(math.floor(mode["fontSize"] * screen + 0.5)))
    else:
        font_size = max(1, int(round(int(definition["size"]) * scale)))
    if caption_mode is not None:
        while font_size > 1:
            font = ImageFont.truetype(ttf, font_size)
            half_height = font_size * caption["glyphHeightRatio"] / 2
            shift = mode["shiftMargin"] * screen
            dy = screen / 2 - (mode["y"] * screen - half_height) + shift
            radius = mode["radius"] * screen
            available = int(2 * math.sqrt(radius * radius - dy * dy) - 2 * shift) \
                if dy < radius else 0
            available = min(available, int(math.floor(mode["maxWidth"] * screen + 0.5)))
            width = sum(max(1, int(round(font.getlength(ch)))) for ch in default_text)
            if font_size * caption["glyphHeightRatio"] <= mode["maxHeight"] * screen \
                    and width <= available:
                break
            font_size -= 1

    generate_bmfont(
        ttf,
        font_size,
        chars,
        folder / definition["file"],
        int(definition.get("atlasWidth", cfg["atlasWidth"])),
        int(cfg["padding"]),
        definition.get("weight"),
        definition.get("bold", True),
        find_ttf(definition["advanceFamily"])
        if "advanceFamily" in definition else None,
        caption_mode is not None or bool(definition.get("centerGlyphs", False)),
        font_index,
        fallback,
    )


def generate_screen_assets(layout: dict) -> None:
    """Generate scaled fonts for each additional screen size."""
    cfg = layout["fonts"]
    ref = int(cfg["referenceSize"])
    for screen in cfg.get("screens", []):
        width, height = int(screen["width"]), int(screen["height"])
        scale = min(width, height) / ref
        suffix = f'{screen["shape"]}-{width}x{height}'
        root = PROJECT_DIR / f"resources-{suffix}"
        fonts = root / "fonts"
        fonts.mkdir(parents=True, exist_ok=True)

        for definition in cfg["definitions"].values():
            generate_definition(definition, layout, fonts, None, scale)
        (fonts / "fonts.xml").write_text(
            (FONTS_DIR / "fonts.xml").read_text(encoding="utf-8"), encoding="utf-8"
        )

        for lang, overrides in cfg.get("localized", {}).items():
            for definition in overrides.values():
                generate_definition(definition, layout, fonts, lang, scale)


def main() -> None:
    layout = json.loads((JSON_DIR / "layout.json").read_text(encoding="utf-8"))
    generation = json.loads((ASSETS_DIR / "generation.json").read_text(encoding="utf-8"))
    layout["fonts"] = generation["fonts"]
    layout["outlineBands"] = generation["outlineBands"]
    layout["precision"] = generation["precision"]
    fonts = layout["fonts"]
    for overrides in fonts.get("localized", {}).values():
        for key, definition in overrides.items():
            base = dict(fonts["definitions"][key])
            if definition.get("family", base["family"]) != base["family"]:
                for option in ("weight", "fontIndex", "advanceFamily", "fallback"):
                    base.pop(option, None)
            overrides[key] = {**base, **definition}
    cfg = layout["fonts"]
    FONTS_DIR.mkdir(parents=True, exist_ok=True)

    for definition in cfg["definitions"].values():
        generate_definition(definition, layout, FONTS_DIR, None)

    # Keep alternate fonts as separate resources: overriding a font in a language
    # folder can cause the compiler to discard the base font.
    lines = (FONTS_DIR / "fonts.xml").read_text(encoding="utf-8").splitlines()
    alternate_ids = {
        o["id"] for overrides in cfg.get("localized", {}).values() for o in overrides.values()
    }
    lines = [line for line in lines
             if not any(f'id="{font_id}"' in line for font_id in alternate_ids)]
    closing = lines.pop()
    for lang, overrides in cfg.get("localized", {}).items():
        for definition in overrides.values():
            generate_definition(definition, layout, FONTS_DIR, lang)
            lines.append(
                f'    <font id="{definition["id"]}" filename="{definition["file"]}.fnt" '
                'antialias="true"/>'
            )
    lines.append(closing)
    (FONTS_DIR / "fonts.xml").write_text("\n".join(lines) + "\n", encoding="utf-8")

    generate_screen_assets(layout)

    if "timeFonts" in layout["aod"]:
        write_aod_outlines(layout)


if __name__ == "__main__":
    main()
