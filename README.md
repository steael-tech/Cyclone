**English** | [Français](README.fr.md) | [Deutsch](README.de.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.ja.md) | [한국어](README.ko.md) | [简体中文](README.zh.md)

# Cyclone

A dark ocean-themed watch face for Garmin watches with round AMOLED displays. It shows the time, date, wind, weather, atmospheric pressure, heart rate, battery level, and notifications.

Cyclone is designed for anglers, sailors, boaters, and tourists, and anyone who spends a lot of time outdoors and keeps an eye on wind and atmospheric pressure. It is also for people who want their heart rate and notifications on the same screen as the time and weather.

**[Open the interactive demo](https://steael-tech.github.io/Cyclone/demo/)** · **[Go to installation](#installation)**

| Main screen | Dimmed screen |
|---|---|
| <img src="docs/images/eng-main.png" width="320" alt="Main screen"> | <img src="docs/images/eng-aod.png" width="320" alt="Dimmed screen"> |

The dimmed screen is used in always-on mode. It has a black background and muted colors, shows the large text CYCLONE by default, the time without seconds, and a line with the date, heart rate, and pressure. Its elements shift slightly to help protect the AMOLED display from burn-in.

*The watch face images are rendered previews using the same graphics and fonts as the watch face, with sample data.*

<a id="installation"></a>
## Installation

You need a computer and a Garmin USB charging cable that transfers data. Download one ready-to-use file for your watch. There is nothing to unzip.

![Cyclone installation diagram](docs/images/install-en.png)

*Installation diagram, not a screenshot of a computer.*

### 1. Find your watch model

1. Open the **Garmin Connect** app on your phone.
2. Tap **More** at the bottom right, then open **Garmin Devices**.
3. Select your watch and check its name.
4. Check the exact model and case size on the watch box or your purchase receipt. Look for the word **Pro** and the size: **42, 47 or 51 mm**.
5. If you still do not know the model, hold **MENU** (the middle button on the left) on the watch and select **System → About**. The information there can help Garmin Support identify your model.

### 2. Download the file for your watch

Click one link, next to your model:

| Your watch | Download |
|---|---|
| Garmin epix (Gen 2) 47 mm | [Download: Cyclone-epix2.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2.prg) |
| Garmin epix Pro (Gen 2) 42 mm | [Download: Cyclone-epix2pro42mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro42mm.prg) |
| Garmin epix Pro (Gen 2) 47 mm | [Download: Cyclone-epix2pro47mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro47mm.prg) |
| Garmin epix Pro (Gen 2) 51 mm | [Download: Cyclone-epix2pro51mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro51mm.prg) |

The file is saved on your computer, usually in the **Downloads** folder. Its name ends in **.prg**.

### 3. Copy the file to your watch

Connect one end of the Garmin cable to the contacts on the back of the watch and the other end to a USB port on your computer. The watch contacts must be dry.

#### Windows

1. Open **File Explorer**: click the folder icon on the taskbar or press **Windows + E**.
2. Select **This PC** on the left.
3. Open the device named after your Garmin watch.
4. If you see **Internal Storage** or **Primary**, open it. Then open **GARMIN → APPS**.
5. In **Downloads**, right-click the Cyclone file and select **Copy**.
6. Go back to **GARMIN/APPS**, right-click an empty area and select **Paste**.
7. If you cannot see file endings, in Windows 11 select **View → Show → File name extensions** in File Explorer. In Windows 10, open the **View** tab and enable **File name extensions**.

#### Mac

1. Open **Finder**. If the watch appears there, open it and drag the downloaded file into **GARMIN → APPS**.
2. If the watch does not appear, use a Windows computer, as Garmin recommends: macOS has limited support for transferring files to these watches.
3. Another option is to install Cyclone through the **Connect IQ Store** app on a phone, once the watch face is available in that store.

### 4. Safely disconnect the watch

1. **Windows:** click the arrow for hidden icons at the bottom right of the screen. Right-click the Safely Remove Hardware icon and select **Eject GARMIN** or eject your device. Wait for the message saying it is safe to remove the hardware.
2. If there is no eject option, this can happen with Garmin watches. Unplug the cable only after copying has completely finished.
3. **Mac:** if the watch appears in Finder, click the eject icon next to it. If it does not appear in Finder, unplug the cable after copying finishes.
4. Unplug the cable and wait a few seconds for the watch to install the watch face.

### 5. Select Cyclone on your watch

1. Show the current time on your watch.
2. Hold **MENU**, the middle button on the left.
3. Select **Watch Face**.
4. Use **UP** and **DOWN** to find **Cyclone**.
5. Press **START** (the upper button on the right).
6. Select **Apply**.

### How to update the watch face

1. Download the new file for the same model using the link above.
2. Connect the watch and open **GARMIN/APPS**.
3. Copy the new file into this folder and choose **Replace the file** if the computer asks.
4. If the browser saved the new file with an addition such as **(1)**, delete only the previous Cyclone file from the watch, then copy the new one.
5. Safely disconnect the watch and select **Cyclone**.

If this watch face was previously installed under its old name, save a copy of the old **EpixOcean.prg** file on your computer and delete **EpixOcean.prg** from **GARMIN/APPS** to avoid having two copies.

### How to remove the watch face

1. Select another watch face on the watch: hold **MENU**, open **Watch Face** and select another watch face.
2. Connect the watch to the computer and open **GARMIN/APPS**.
3. Delete only the Cyclone file that you copied there. Do not delete other files.
4. Safely disconnect the watch.

### If Cyclone does not appear

1. Check that the file is in **GARMIN/APPS**, not directly in **GARMIN** or another folder.
2. Check that you downloaded the file for your model. If it is wrong, delete that file from the watch and copy the correct one.
3. Check the end of the file name: it must be **.prg**, without **.zip** or **.txt** after it. Download the file again using the direct link.
4. Make sure there is only one Cyclone file on the watch and no previous version of this watch face.
5. If the computer does not detect the watch, reconnect the cable, try another USB port or try another Garmin cable that transfers data.
6. If the computer still does not detect the watch, unplug the cable. On the watch, hold **MENU**, open **System** and check that **USB Mode** is set to **MTP**. Then reconnect the watch.
7. Restart the watch: hold **LIGHT** (the upper button on the left) and select **Power Off**. Then press **LIGHT** to turn the watch on again.
8. If the watch shows an **IQ!** icon, delete the Cyclone file from the watch and install the file for your model again.
9. If nothing helps, contact the author through [GitHub](https://github.com/steael-tech/Cyclone/issues) and include your watch model.

Official Garmin instructions: [epix (Gen 2) manual](https://www8.garmin.com/manuals/webhelp/GUID-E5C62F3F-DCE3-4197-8CA5-E419B2A55D12/EN-US/epix_(Gen_2)_Series_OM_EN-US.pdf) · [connecting to Windows](https://support.garmin.com/en-US/?faq=BAoGNOOLURAVh0AatVJiv5) · [safe disconnection](https://support.garmin.com/en-US/?faq=oboLdLIfkY8cuY6jauRem7).

## On the wrist

<img src="docs/images/wrist-main.jpg" width="420" alt="Demo visualization of the main screen on the wrist"> <img src="docs/images/wrist-aod.jpg" width="420" alt="Demo visualization of the dimmed screen on the wrist">

*Demo visualization, not a photograph of an actual device.*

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

When a new notification arrives, an orange envelope and the notification count replace the heart and heart rate. After they open successfully, the heart rate returns. The envelope appears again when the notification count increases. Counts above 99 are shown as `99+`.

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

## Custom text above the time

**You can enter any text of your own.**

- **Garmin Connect:** open **More → Garmin Devices**, select your watch, then **Activities & Applications**. Open the watch face category, select **Cyclone**, and open **Settings**.
- **Garmin Express:** connect your watch to the computer, select the device, and open **IQ Apps**. Right-click **Cyclone** and select **Settings**.
- **Connect IQ Store:** open **Device → My Watch Faces → Cyclone → Settings**.

Enter your text in **Custom text**, save, and sync the watch. Latin and Cyrillic letters are supported. Long text is automatically reduced to fit. Clear the field to restore **CYCLONE**. Turn on **Hide text** to hide the text on both the main and dimmed screens; turn it off to show the text again.

## Languages

The watch face automatically follows the watch's system language, including weekdays and cardinal directions:

- English (default and fallback)
- Русский
- Deutsch
- Français
- Español
- Italiano
- Português
- 日本語
- 한국어
- 简体中文

If the watch uses another language, the watch face displays English.

<img src="docs/images/deu-main.png" width="180" alt="Deutsch"> <img src="docs/images/fre-main.png" width="180" alt="Français"> <img src="docs/images/spa-main.png" width="180" alt="Español"> <img src="docs/images/jpn-main.png" width="180" alt="日本語"> <img src="docs/images/kor-main.png" width="180" alt="한국어"> <img src="docs/images/zhs-main.png" width="180" alt="简体中文"> <img src="docs/images/rus-main.png" width="180" alt="Русский">

## Units of measure

| Mode | Temperature | Wind | Pressure | Date |
|---|---|---|---|---|
| Metric (km/h, hPa) | °C | km/h | hPa | DD.MM (MM/DD in JA/KO/ZH) |
| Metric (m/s, hPa) | °C | m/s | hPa | DD.MM (MM/DD in JA/KO/ZH) |
| Metric (m/s, mmHg) | °C | m/s | mmHg | DD.MM (MM/DD in JA/KO/ZH) |
| United States | °F | mph | inHg | MM/DD |
| United Kingdom | °C | mph | hPa | DD.MM (MM/DD in JA/KO/ZH) |

By default, the watch face uses **Automatic** mode and reads the watch's temperature and speed settings.

Garmin Connect IQ does not provide the watch's pressure-unit or date-format settings. If distance or speed is set to statute units, Cyclone uses United States units (°F, mph, inHg, MM/DD) when temperature is in Fahrenheit, and United Kingdom units (°C, mph, hPa) when temperature is in Celsius. For metric watch settings, Cyclone selects the regional default by system language: °C, m/s, mmHg for Russian; °C, m/s, hPa (with MM/DD) for Japanese, Korean, and Simplified Chinese; and °C, km/h, hPa for English and all other languages.

To choose a fixed set, open the watch face settings in Garmin Connect or the Connect IQ app and select **Units of measure**: Automatic, United States, United Kingdom, Metric (°C, m/s, mmHg), Metric (°C, km/h, hPa), or Metric (°C, m/s, hPa). Availability of these settings for a manually installed watch face depends on Garmin's apps.

Temperature is shown with a degree sign, pressure without a unit label, and wind speed always with its unit.

<img src="docs/images/eng-main.png" width="240" alt="Metric units"> <img src="docs/images/us-main.png" width="240" alt="United States units"> <img src="docs/images/uk-main.png" width="240" alt="United Kingdom units">

*From left to right: metric (°C, km/h, hPa), United States, United Kingdom.*

## Supported watches

The layout scales to the screen size. This watch face supports the following models. Download links are in the [installation section](#installation).

| Watch | Screen |
| --- | --- |
| Garmin epix (Gen 2) 47 mm | 416 × 416 |
| Garmin epix Pro (Gen 2) 42 mm | 390 × 390 |
| Garmin epix Pro (Gen 2) 47 mm | 416 × 416 |
| Garmin epix Pro (Gen 2) 51 mm | 454 × 454 |

| 390 × 390 | 416 × 416 | 454 × 454 |
|---|---|---|
| <img src="docs/images/epix2pro42mm-main.png" width="240" alt="390 × 390"> | <img src="docs/images/eng-main.png" width="240" alt="416 × 416"> | <img src="docs/images/epix2pro51mm-main.png" width="240" alt="454 × 454"> |

## For developers: building from source

Install the [Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/) and the device profiles for the models you need. Create your own developer signing key and save it as `developer_key.der` in the project directory. Never publish this key.

- Windows: `powershell -ExecutionPolicy Bypass -File build.ps1 -Device epix2`
- Linux/macOS: `./build.sh epix2`

The generated resources are included in the repository, so you can build without regenerating them. To regenerate fonts, install Pillow and fontTools, set `CYCLONE_FONT_DIR` to a directory containing the fonts listed in `assets/generation.json`, and run `python3 scripts/generate_assets.py`. Then run `python3 scripts/generate_demo.py` to update the web demo.

## Author

Roman — [steael-tech](https://github.com/steael-tech), Kazakhstan.

Want a watch face made for you? The author creates **custom Garmin watch faces to order**, with any design and features you need. Contact: [steael-tech on GitHub](https://github.com/steael-tech).

## Fonts

The bitmap fonts are derived from Barlow Condensed, Barlow Semi Condensed, Roboto Condensed, Montserrat and Noto Sans CJK, distributed under the SIL Open Font License 1.1.

[Barlow](third-party/Barlow-OFL.txt) · [Roboto Condensed](third-party/RobotoCondensed-OFL.txt) · [Liberation Sans](third-party/LiberationSans-OFL.txt) · [Montserrat](third-party/Montserrat-OFL.txt) · [Noto Sans CJK](third-party/NotoSansCJK-OFL.txt)
