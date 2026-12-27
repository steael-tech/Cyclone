#!/usr/bin/env python3
"""Generate Connect IQ logos and BMFont fonts from resources/json/*."""
import json
import math
import os
import xml.etree.ElementTree as ET
from fontTools.ttLib import TTFont
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont, ImageOps, ImageFilter

PROJECT_DIR = Path(__file__).resolve().parent.parent
RES_DIR = PROJECT_DIR / "resources"
JSON_DIR = RES_DIR / "json"
DRAWABLES_DIR = RES_DIR / "drawables"
FONTS_DIR = RES_DIR / "fonts"
ASSETS_DIR = PROJECT_DIR / "assets"


def find_ttf(filename: str, layout: dict) -> Path:
    local = ASSETS_DIR / "fonts" / Path(filename).name
    if local.exists():
        return local
    env = os.environ.get("EPIXOCEAN_FONT_DIR")
    dirs = [Path(env)] if env else []
    for d in dirs:
        for p in (d / filename, d / Path(filename).name):
            if p.exists():
                return p
    raise FileNotFoundError(f"Font not found: {filename}")


def hex_to_rgb(h: str) -> tuple[int, int, int]:
    h = h.lstrip("#")
    return (int(h[0:2], 16), int(h[2:4], 16), int(h[4:6], 16))


def generate_logo(
    src_path: Path,
    target_width: int,
    color_hex: str,
    out_path: Path,
    word_right_ratio: float,
    logo_cfg=None,
    word_only: bool = False,
) -> None:
    src = Image.open(src_path).convert("RGBA")
    bbox = src.getbbox()
    if bbox:
        src = src.crop(bbox)
    w, h = src.size
    if logo_cfg is not None and logo_cfg.get("strokeReduction"):
        alpha = src.getchannel("A")
        radius = max(1, int(round(w * float(logo_cfg["strokeReduction"]))))
        kernel = radius + radius + 1
        padded = ImageOps.expand(alpha, border=radius, fill=0)
        thin = padded.filter(ImageFilter.MinFilter(kernel))
        thin = thin.crop((radius, radius, radius + w, radius + h))
        # Keep the brand triangle and the small registered mark intact.
        top = int(round(h * float(logo_cfg["lettersTopRatio"])))
        right = int(round(w * word_right_ratio))
        thin.paste(alpha.crop((0, 0, w, top)), (0, 0))
        thin.paste(alpha.crop((right, 0, w, h)), (right, 0))
        src.putalpha(thin)
    new_h = max(1, int(round(h * (target_width / float(w)))))
    resized = src.resize((target_width, new_h), Image.Resampling.LANCZOS)
    # Balance the registered mark so the GARMIN word itself is centered.
    padding = max(0, int(round(target_width * (1 - word_right_ratio))))
    cr, cg, cb = hex_to_rgb(color_hex)
    colored = Image.new("RGBA", resized.size, (cr, cg, cb, 0))
    colored.putalpha(resized.getchannel("A"))
    tinted = Image.new("RGBA", (target_width + padding, new_h), (cr, cg, cb, 0))
    tinted.paste(colored, (padding, 0))
    if word_only:
        if logo_cfg is None:
            raise ValueError("Logo configuration is required to extract the word")
        top = int(round(new_h * float(logo_cfg["lettersTopRatio"])))
        # Skip the gap between the removed triangle and the letters.
        while top < new_h - 1 and tinted.getchannel("A").crop(
                (0, top, tinted.width, top + 1)).getextrema()[1] <= 1:
            top += 1
        right = padding + int(round(target_width * word_right_ratio))
        word = tinted.crop((padding, top, right, new_h))
        bounds = word.getchannel("A").getbbox()
        if bounds is None:
            raise ValueError("The generated GARMIN word is empty")
        tinted = word.crop(bounds)
    tinted.save(out_path, format="PNG", optimize=True)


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
) -> None:
    font = ImageFont.truetype(str(ttf_path), font_size)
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
    glyphs = []
    for ch in dict.fromkeys(chars):
        adv = max(1, int(round(advance_font.getlength(ch))))
        x0, y0, x1, y1 = font.getbbox(ch, anchor="la")
        if x1 <= x0 or y1 <= y0:
            glyphs.append((ch, None, 0, 0, 0, 0, adv))
            continue
        gw, gh = x1 - x0, y1 - y0
        gimg = Image.new("L", (gw, gh), 0)
        ImageDraw.Draw(gimg).text((-x0, -y0), ch, font=font, fill=255, anchor="la")
        actual = gimg.getbbox()
        if actual is None:
            glyphs.append((ch, None, 0, 0, 0, 0, adv))
            continue
        gimg = gimg.crop(actual)
        x0 += actual[0]
        y0 += actual[1]
        gw, gh = gimg.size
        glyphs.append((ch, gimg, gw, gh, x0, y0, adv))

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
    atlas = Image.new("RGBA", (atlas_w, atlas_h), (255, 255, 255, 0))
    for ch, gimg, px, py, gw, gh, xoff, yoff, adv in placed:
        if gimg is not None:
            rgba = Image.new("RGBA", (gw, gh), (255, 255, 255, 0))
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
                                        round(xx / ref, 5),
                                        round((yy - line_height / 2) / ref, 5),
                                    ])
                chars[chr(c["id"])] = envelope
        outlines[key] = chars
    # The same typeface is used for every candidate; keep one normalized outline.
    first = layout["aod"]["timeFonts"][0]
    first_size = layout["fonts"]["definitions"][first]["size"]
    shared = {}
    for ch, points in outlines[first].items():
        shared[ch] = [
            [round(xx * ref / first_size, 4), round(yy * ref / first_size, 4)]
            for xx, yy in points
        ]
    layout["aod"]["timeOutlines"] = shared
    layout["aod"]["timeFontScales"] = {
        key: round(layout["fonts"]["definitions"][key]["size"] / ref, 6)
        for key in layout["aod"]["timeFonts"]
    }
    runtime = {k: v for k, v in layout.items() if k not in ("fonts", "outlineBands")}
    runtime["logo"] = {
        k: v for k, v in layout["logo"].items() if k in ("mainY", "aodY")
    }
    serialized = json.dumps(runtime, indent=2, ensure_ascii=False)
    (JSON_DIR / "layout.json").write_text(serialized + "\n", encoding="utf-8")


def generate_definition(definition: dict, layout: dict, folder: Path, lang,
                        scale: float = 1.0) -> None:
    """Generate a font with every character used by its localized strings."""
    cfg = layout["fonts"]
    chars = definition.get("chars", "")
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
        for path in files:
            for item in ET.parse(path).getroot():
                if any(item.attrib["id"].startswith(prefix) for prefix in prefixes):
                    chars += item.text or ""
    chars = "".join(dict.fromkeys(chars))
    ttf = find_ttf(definition["family"], layout)
    cmap = TTFont(ttf).getBestCmap()
    missing = [ch for ch in chars if ord(ch) not in cmap]
    if missing:
        raise ValueError(f"Font {definition['file']} is missing characters: {''.join(missing)}")
    generate_bmfont(
        ttf,
        max(1, int(round(int(definition["size"]) * scale))),
        chars,
        folder / definition["file"],
        int(cfg["atlasWidth"]),
        int(cfg["padding"]),
        definition.get("weight"),
        definition.get("bold", True),
        find_ttf(definition["advanceFamily"], layout)
        if "advanceFamily" in definition else None,
    )


def generate_screen_assets(layout: dict, theme: dict) -> None:
    """Generate scaled fonts and logos for each additional screen size."""
    cfg = layout["fonts"]
    ref = int(cfg["referenceSize"])
    for screen in cfg.get("screens", []):
        width, height = int(screen["width"]), int(screen["height"])
        scale = min(width, height) / ref
        suffix = f'{screen["shape"]}-{width}x{height}'
        root = PROJECT_DIR / f"resources-{suffix}"
        fonts = root / "fonts"
        drawables = root / "drawables"
        fonts.mkdir(parents=True, exist_ok=True)
        drawables.mkdir(parents=True, exist_ok=True)

        for definition in cfg["definitions"].values():
            generate_definition(definition, layout, fonts, None, scale)
        (fonts / "fonts.xml").write_text(
            (FONTS_DIR / "fonts.xml").read_text(encoding="utf-8"), encoding="utf-8"
        )

        for mode, color in (("main", "wordmark"), ("aod", "aodLogo")):
            key = f"{mode}Width"
            generate_logo(
                ASSETS_DIR / "garmin_full_logo.png",
                int(round(float(layout["logo"][key]) * ref * scale)),
                theme["colors"][color],
                drawables / f"logo_garmin_{mode}.png",
                float(layout["logo"]["wordRightRatio"]),
                layout["logo"],
                bool(layout["logo"].get(f"{mode}WordOnly", False)),
            )
        tree = ET.parse(DRAWABLES_DIR / "drawables.xml")
        for item in list(tree.getroot()):
            if item.attrib.get("id") not in ("LogoMain", "LogoAod"):
                tree.getroot().remove(item)
        tree.write(drawables / "drawables.xml", encoding="utf-8", xml_declaration=False)

        for lang, overrides in cfg.get("localized", {}).items():
            for definition in overrides.values():
                generate_definition(definition, layout, fonts, lang, scale)


def main() -> None:
    theme = json.loads((JSON_DIR / "theme.json").read_text(encoding="utf-8"))
    layout = json.loads((JSON_DIR / "layout.json").read_text(encoding="utf-8"))
    generation = json.loads((ASSETS_DIR / "generation.json").read_text(encoding="utf-8"))
    layout["fonts"] = generation["fonts"]
    layout["logo"].update(generation["logo"])
    layout["outlineBands"] = generation["outlineBands"]
    cfg = layout["fonts"]
    ref_size = int(cfg["referenceSize"])
    DRAWABLES_DIR.mkdir(parents=True, exist_ok=True)
    FONTS_DIR.mkdir(parents=True, exist_ok=True)

    logo_src = ASSETS_DIR / "garmin_full_logo.png"
    ratio = float(layout["logo"]["wordRightRatio"])
    for mode, color in (("main", "wordmark"), ("aod", "aodLogo")):
        width = int(round(layout["logo"][mode + "Width"] * ref_size))
        generate_logo(
            logo_src, width, theme["colors"][color],
            DRAWABLES_DIR / f"logo_garmin_{mode}.png", ratio, layout["logo"],
            bool(layout["logo"].get(mode + "WordOnly", False))
        )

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

    generate_screen_assets(layout, theme)

    if "timeFonts" in layout["aod"]:
        write_aod_outlines(layout)


if __name__ == "__main__":
    main()
