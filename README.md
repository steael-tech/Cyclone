**English** | [Français](README.fr.md) | [Deutsch](README.de.md) | [Español](README.es.md) | [Русский](README.ru.md)

# Epix Ocean

## Who is it for?

Epix Ocean is designed for anglers, sailors, boaters, and tourists, and anyone who spends a lot of time outdoors and keeps an eye on wind and atmospheric pressure. It is also for people who want their heart rate and notifications on the same screen as the time and weather.

## Overview

A dark ocean-themed watch face for Garmin watches with round AMOLED displays. It shows the time, date, wind, weather, atmospheric pressure, heart rate, battery level, and notifications.

**[Open the interactive demo](https://steael-tech.github.io/EpixOcean/demo/?lang=en)**

**[Download for Garmin epix (Gen 2) 47 mm](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2.prg)** · [All releases and other models](https://github.com/steael-tech/EpixOcean/releases/latest)

| Main screen | Dimmed screen |
|---|---|
| <img src="docs/images/eng-main.png" width="320" alt="Main screen"> | <img src="docs/images/eng-aod.png" width="320" alt="Dimmed screen"> |

The dimmed screen is used in always-on mode. It has a black background and muted colors, shows a large GARMIN logo, the time without seconds, and a line with the date, heart rate, and pressure. Its elements shift slightly to help protect the AMOLED display from burn-in.

## On the wrist

<img src="docs/images/wrist-main.jpg" width="420" alt="Demo visualization of the main screen on the wrist"> <img src="docs/images/wrist-aod.jpg" width="420" alt="Demo visualization of the dimmed screen on the wrist">

*Demo visualization, not a photograph of an actual device. The watch face images are screenshots from the Connect IQ simulator.*

## Screen guide

<img src="docs/images/guide-en.png" width="1000" alt="Numbered guide to the main and dimmed screens">

### Wind

The triangular marker on the outer ring shows **where the wind comes from**. The ring is a fixed direction scale, not a live compass. The marker, the dot next to the wind speed, and the wind speed value use the same colors:

| Wind speed | Color |
|---|---|
| Below 3 m/s (below about 6.7 mph) | Turquoise |
| From 3 to below 9 m/s (about 6.7–20.1 mph) | Yellow |
| From 9 to below 25 m/s (about 20.1–55.9 mph) | Orange |
| 25 m/s and above (about 55.9 mph and above) | Bright red |

Colors are calculated from the original wind speed before conversion. From 9 m/s, the wind marker also has a white outline.

### Pressure and battery

- **Pressure:** orange means rising, red means falling, and turquoise means unchanged. The chart and the value below it show the change over up to 6 hours of available history. If there is not enough history to determine a trend, the indicator is gray-blue.
- **Battery:** 0–20% red, 21–50% orange, 51–100% a gradient from orange to turquoise.
- Unavailable sensor or weather data is shown as `--`.

### Notifications

When a new notification arrives, an orange envelope and the notification count replace the heart and heart rate. Press and hold the lower-left column to open notifications. After they open successfully, the heart rate returns. The envelope appears again when the notification count increases. Counts above 99 are shown as `99+`.

### Controls

Wake the watch so that the main screen is active. **Touch and hold** the desired field without moving your finger until the corresponding section opens, then release it. A short tap does not open these sections. The watch system determines how long you need to hold; the duration is the same for all fields below.

| Area | Opens |
|---|---|
| Lower-left column | Heart rate, or notifications when the envelope is shown |
| Weather and wind | Weather |
| Pressure | Pressure |
| Battery | Battery |
| Date | Calendar |

These shortcuts are disabled on the dimmed screen.

## Languages

The watch face automatically follows the watch's system language, including weekdays, cardinal directions, and units:

- English (default and fallback)
- Русский
- Deutsch
- Français
- Español
- Italiano
- Português

If the watch uses another language, the watch face displays English.

<img src="docs/images/rus-main.png" width="200" alt="Russian"> <img src="docs/images/deu-main.png" width="200" alt="German"> <img src="docs/images/fre-main.png" width="200" alt="French"> <img src="docs/images/spa-main.png" width="200" alt="Spanish">

## Units of measure

| Mode | Temperature | Wind | Pressure |
|---|---|---|---|
| Metric | °C | m/s | mmHg |
| United States | °F | mph | inHg |
| United Kingdom | °C | mph | hPa |

By default, the watch face uses **Automatic** mode and reads the watch's unit settings, independently of the language:

- Temperature follows the watch's temperature setting.
- Wind follows the watch's speed setting.
- Garmin Connect IQ does not provide the watch's pressure-unit setting. If distance or speed is set to statute units, pressure is shown in inHg when temperature is in Fahrenheit, and in hPa when temperature is in Celsius. Otherwise, pressure is shown in mmHg.

To choose a fixed set, open the watch face settings in Garmin Connect or the Connect IQ app and select **Units of measure**: Automatic, United States, United Kingdom, or Metric. Availability of these settings for a manually installed watch face depends on Garmin's apps.

The watch face shows temperature with a degree sign and pressure without a unit label, preserving its original design. Wind speed is always shown with its unit. The same pressure units are used on the main and dimmed screens.

<img src="docs/images/eng-main.png" width="240" alt="Metric units"> <img src="docs/images/us-main.png" width="240" alt="United States units"> <img src="docs/images/uk-main.png" width="240" alt="United Kingdom units">

*From left to right: metric, United States, United Kingdom.*

## Tested watches

The layout scales to the screen size. These models were built and checked in the Connect IQ simulator:

| Watch | Screen | Download |
|---|---|---|
| Garmin epix (Gen 2) 47 mm | 416 × 416 | [EpixOcean-epix2.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2.prg) |
| Garmin epix Pro (Gen 2) 42 mm | 390 × 390 | [EpixOcean-epix2pro42mm.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2pro42mm.prg) |
| Garmin epix Pro (Gen 2) 47 mm | 416 × 416 | [EpixOcean-epix2pro47mm.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2pro47mm.prg) |
| Garmin epix Pro (Gen 2) 51 mm | 454 × 454 | [EpixOcean-epix2pro51mm.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2pro51mm.prg) |

| 390 × 390 | 416 × 416 | 454 × 454 |
|---|---|---|
| <img src="docs/images/epix2pro42mm-main.png" width="240" alt="390 × 390"> | <img src="docs/images/eng-main.png" width="240" alt="416 × 416"> | <img src="docs/images/epix2pro51mm-main.png" width="240" alt="454 × 454"> |

## Installation

1. Download the `.prg` file for **your exact watch model** from the table above.
2. Connect the watch to your computer with a USB cable.
3. Open the watch storage and copy the `.prg` file into **`GARMIN/APPS`**.
4. Safely disconnect the watch.
5. Select **Epix Ocean** from the watch faces on your watch.

To remove it, delete the same `.prg` file from `GARMIN/APPS`.

## Building from source

Install the [Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/) and the device profiles for the models you need. Create your own developer signing key and save it as `developer_key.der` in the project directory. Never publish this key.

- Windows: `powershell -ExecutionPolicy Bypass -File build.ps1 -Device epix2`
- Linux/macOS: `./build.sh epix2`

The generated resources are included in the repository, so you can build without regenerating them. To regenerate fonts and logos, install Pillow and fontTools, set `EPIXOCEAN_FONT_DIR` to a directory containing the fonts listed in `assets/generation.json`, and run `python3 scripts/generate_assets.py`. Then run `python3 scripts/generate_demo.py` to update the web demo.

## Custom watch faces

Want a watch face made for you? The author, based in Kazakhstan, creates **custom Garmin watch faces to order**, with any design and features you need. Contact: [steael-tech on GitHub](https://github.com/steael-tech).

## Author

Roman — [steael-tech](https://github.com/steael-tech), Kazakhstan.

## Fonts

The bitmap fonts are derived from Barlow Condensed, Barlow Semi Condensed and Roboto Condensed, distributed under the SIL Open Font License 1.1.

[Barlow](third-party/Barlow-OFL.txt) · [Roboto Condensed](third-party/RobotoCondensed-OFL.txt)
