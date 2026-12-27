[English](README.md) | [Français](README.fr.md) | **Deutsch** | [Español](README.es.md) | [Русский](README.ru.md)

# Epix Ocean

## Für wen ist dieses Zifferblatt?

Epix Ocean richtet sich an Angler, Seeleute, Segler, Touristen und alle, die viel Zeit im Freien verbringen und Wind und Luftdruck beobachten. Es eignet sich auch für Menschen, die Herzfrequenz und Benachrichtigungen auf demselben Bildschirm wie Uhrzeit und Wetter sehen möchten.

## Überblick

Ein dunkles Zifferblatt im Meeresstil für Garmin-Uhren mit rundem AMOLED-Display. Es zeigt Uhrzeit, Datum, Wind, Wetter, Luftdruck, Herzfrequenz, Akkustand und Benachrichtigungen.

**[Interaktive Demo öffnen](https://steael-tech.github.io/EpixOcean/demo/?lang=de)**

**[Download für Garmin epix (Gen 2) 47 mm](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2.prg)** · [Alle Versionen und weitere Modelle](https://github.com/steael-tech/EpixOcean/releases/latest)

| Hauptansicht | Abgedunkelte Ansicht |
|---|---|
| <img src="docs/images/deu-main.png" width="320" alt="Hauptansicht"> | <img src="docs/images/deu-aod.png" width="320" alt="Abgedunkelte Ansicht"> |

Die abgedunkelte Ansicht wird im Always-On-Modus verwendet. Auf schwarzem Hintergrund zeigt sie in gedämpften Farben ein großes GARMIN-Logo, die Uhrzeit ohne Sekunden und eine Zeile mit Datum, Herzfrequenz und Luftdruck. Die Elemente verschieben sich leicht, um das AMOLED-Display vor dem Einbrennen zu schützen.

## Am Handgelenk

<img src="docs/images/wrist-main.jpg" width="420" alt="Demonstrationsvisualisierung der Hauptansicht am Handgelenk"> <img src="docs/images/wrist-aod.jpg" width="420" alt="Demonstrationsvisualisierung der abgedunkelten Ansicht am Handgelenk">

*Demonstrationsvisualisierung, kein Foto eines tatsächlichen Geräts. Die Bilder des Zifferblatts sind Aufnahmen aus dem Connect-IQ-Simulator.*

## Übersicht der Anzeigen

<img src="docs/images/guide-de.png" width="1000" alt="Nummerierte Übersicht der Hauptansicht und der abgedunkelten Ansicht">

### Wind

Die dreieckige Markierung am äußeren Ring zeigt, **woher der Wind kommt**. Der Ring ist eine feste Richtungsskala und kein aktiver Kompass. Die Markierung, der Punkt neben der Windgeschwindigkeit und der Wert selbst verwenden dieselben Farben:

| Windgeschwindigkeit | Farbe |
|---|---|
| Unter 3 m/s (unter etwa 6,7 mph) | Türkis |
| Ab 3 bis unter 9 m/s (etwa 6,7–20,1 mph) | Gelb |
| Ab 9 bis unter 25 m/s (etwa 20,1–55,9 mph) | Orange |
| Ab 25 m/s (ab etwa 55,9 mph) | Leuchtendes Rot |

Die Farben werden aus der ursprünglichen Windgeschwindigkeit vor der Umrechnung berechnet. Ab 9 m/s erhält die Windmarkierung zusätzlich einen weißen Rand.

### Luftdruck und Akku

- **Luftdruck:** Orange bedeutet steigend, Rot fallend und Türkis unverändert. Das Diagramm und der Wert darunter zeigen die Änderung über bis zu 6 Stunden des verfügbaren Verlaufs. Reicht der Verlauf nicht aus, um einen Trend zu bestimmen, ist die Anzeige graublau.
- **Akku:** 0–20 % Rot, 21–50 % Orange, 51–100 % ein Verlauf von Orange zu Türkis.
- Nicht verfügbare Sensor- oder Wetterdaten werden als `--` angezeigt.

### Benachrichtigungen

Bei einer neuen Benachrichtigung ersetzen ein orangefarbener Umschlag und die Anzahl der Benachrichtigungen das Herz und die Herzfrequenz. Halten Sie die linke untere Spalte gedrückt, um die Benachrichtigungen zu öffnen. Nach erfolgreichem Öffnen wird wieder die Herzfrequenz angezeigt. Der Umschlag erscheint erneut, wenn die Anzahl der Benachrichtigungen steigt. Mehr als 99 Benachrichtigungen werden als `99+` angezeigt.

### Bedienung

Wecken Sie die Uhr auf, sodass die Hauptansicht aktiv ist. **Berühren Sie den gewünschten Bereich und halten Sie den Finger ruhig darauf**, bis sich der entsprechende Bereich öffnet. Lassen Sie dann los. Eine kurze Berührung öffnet diese Bereiche nicht. Das Garmin-System der Uhr bestimmt die erforderliche Dauer; sie ist für alle unten aufgeführten Bereiche gleich.

| Bereich | Öffnet |
|---|---|
| Linke untere Spalte | Herzfrequenz oder Benachrichtigungen, wenn der Umschlag angezeigt wird |
| Wetter und Wind | Wetter |
| Luftdruck | Luftdruck |
| Akku | Akku |
| Datum | Kalender |

In der abgedunkelten Ansicht sind diese Verknüpfungen deaktiviert.

## Sprachen

Das Zifferblatt übernimmt automatisch die Systemsprache der Uhr, auch für Wochentage, Himmelsrichtungen und Einheiten:

- English (Standard- und Ersatzsprache)
- Русский
- Deutsch
- Français
- Español
- Italiano
- Português

Wenn die Uhr eine andere Sprache verwendet, wird das Zifferblatt auf Englisch angezeigt.

<img src="docs/images/eng-main.png" width="200" alt="Englisch"> <img src="docs/images/rus-main.png" width="200" alt="Russisch"> <img src="docs/images/fre-main.png" width="200" alt="Französisch"> <img src="docs/images/spa-main.png" width="200" alt="Spanisch">

## Maßeinheiten

| Modus | Temperatur | Wind | Luftdruck |
|---|---|---|---|
| Metrisch | °C | m/s | mmHg |
| USA | °F | mph | inHg |
| Vereinigtes Königreich | °C | mph | hPa |

Standardmäßig verwendet das Zifferblatt den Modus **Automatisch** und liest die Einheiteneinstellungen der Uhr unabhängig von der Sprache:

- Die Temperatur folgt der Temperatureinstellung der Uhr.
- Der Wind folgt der Geschwindigkeitseinstellung der Uhr.
- Garmin Connect IQ stellt die Einstellung der Druckeinheit der Uhr nicht bereit. Wenn Entfernung oder Geschwindigkeit auf angloamerikanische Einheiten eingestellt ist, wird der Luftdruck bei Fahrenheit in inHg und bei Celsius in hPa angezeigt. Andernfalls wird der Luftdruck in mmHg angezeigt.

Um einen festen Satz zu wählen, öffnen Sie die Einstellungen des Zifferblatts in Garmin Connect oder in der Connect-IQ-App und wählen Sie **Maßeinheiten**: Automatisch, USA, Vereinigtes Königreich oder Metrisch. Ob diese Einstellungen bei einem manuell installierten Zifferblatt verfügbar sind, hängt von den Garmin-Apps ab.

Das Zifferblatt zeigt die Temperatur mit einem Gradzeichen und den Luftdruck ohne Einheitenbeschriftung, entsprechend dem ursprünglichen Design. Die Windgeschwindigkeit wird immer mit ihrer Einheit angezeigt. In der Hauptansicht und in der abgedunkelten Ansicht werden dieselben Druckeinheiten verwendet.

<img src="docs/images/eng-main.png" width="240" alt="Metrische Einheiten"> <img src="docs/images/us-main.png" width="240" alt="US-Einheiten"> <img src="docs/images/uk-main.png" width="240" alt="Britische Einheiten">

*Von links nach rechts: metrisch, USA, Vereinigtes Königreich.*

## Getestete Uhren

Das Layout passt sich an die Displaygröße an. Diese Modelle wurden erstellt und im Connect-IQ-Simulator geprüft:

| Uhr | Display | Download |
|---|---|---|
| Garmin epix (Gen 2) 47 mm | 416 × 416 | [EpixOcean-epix2.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2.prg) |
| Garmin epix Pro (Gen 2) 42 mm | 390 × 390 | [EpixOcean-epix2pro42mm.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2pro42mm.prg) |
| Garmin epix Pro (Gen 2) 47 mm | 416 × 416 | [EpixOcean-epix2pro47mm.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2pro47mm.prg) |
| Garmin epix Pro (Gen 2) 51 mm | 454 × 454 | [EpixOcean-epix2pro51mm.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2pro51mm.prg) |

| 390 × 390 | 416 × 416 | 454 × 454 |
|---|---|---|
| <img src="docs/images/epix2pro42mm-main.png" width="240" alt="390 × 390"> | <img src="docs/images/eng-main.png" width="240" alt="416 × 416"> | <img src="docs/images/epix2pro51mm-main.png" width="240" alt="454 × 454"> |

## Installation

1. Laden Sie aus der obigen Tabelle die `.prg`-Datei für **genau Ihr Uhrenmodell** herunter.
2. Verbinden Sie die Uhr über ein USB-Kabel mit Ihrem Computer.
3. Öffnen Sie den Speicher der Uhr und kopieren Sie die `.prg`-Datei nach **`GARMIN/APPS`**.
4. Trennen Sie die Uhr sicher vom Computer.
5. Wählen Sie **Epix Ocean** aus den Zifferblättern Ihrer Uhr.

Zum Entfernen löschen Sie dieselbe `.prg`-Datei aus `GARMIN/APPS`.

## Aus dem Quellcode erstellen

Installieren Sie das [Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/) und die Geräteprofile der benötigten Modelle. Erstellen Sie einen eigenen Entwicklerschlüssel und speichern Sie ihn als `developer_key.der` im Projektordner. Veröffentlichen Sie diesen Schlüssel niemals.

- Windows: `powershell -ExecutionPolicy Bypass -File build.ps1 -Device epix2`
- Linux/macOS: `./build.sh epix2`

Die erzeugten Ressourcen sind im Repository enthalten, sodass Sie ohne erneute Erzeugung kompilieren können. Um Schriftarten und Logos neu zu erzeugen, installieren Sie Pillow und fontTools, setzen Sie `EPIXOCEAN_FONT_DIR` auf einen Ordner mit den in `assets/generation.json` aufgeführten Schriftarten und führen Sie `python3 scripts/generate_assets.py` aus. Führen Sie anschließend `python3 scripts/generate_demo.py` aus, um die Webdemo zu aktualisieren.

## Individuelle Zifferblätter

Sie möchten ein eigenes Zifferblatt? Der Autor aus Kasachstan erstellt **Garmin-Zifferblätter auf Bestellung**, mit jedem gewünschten Design und den benötigten Funktionen. Kontakt: [steael-tech auf GitHub](https://github.com/steael-tech).

## Autor

Roman — [steael-tech](https://github.com/steael-tech), Kasachstan.

## Schriftarten

Die Bitmap-Schriftarten basieren auf Barlow Condensed, Barlow Semi Condensed und Roboto Condensed, die unter der SIL Open Font License 1.1 verbreitet werden.

[Barlow](third-party/Barlow-OFL.txt) · [Roboto Condensed](third-party/RobotoCondensed-OFL.txt)
