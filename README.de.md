[English](README.md) | [Français](README.fr.md) | **Deutsch** | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.ja.md) | [한국어](README.ko.md) | [简体中文](README.zh.md)

# Cyclone

Ein dunkles Zifferblatt im Meeresstil für Garmin-Uhren mit rundem AMOLED-Display. Es zeigt Uhrzeit, Datum, Wind, Wetter, Luftdruck, Herzfrequenz, Akkustand und Benachrichtigungen.

Cyclone richtet sich an Angler, Seeleute, Segler, Touristen und alle, die viel Zeit im Freien verbringen und Wind und Luftdruck beobachten. Es eignet sich auch für Menschen, die Herzfrequenz und Benachrichtigungen auf demselben Bildschirm wie Uhrzeit und Wetter sehen möchten.

**[Interaktive Demo öffnen](https://steael-tech.github.io/Cyclone/demo/)** · **[Zur Installation](#installation)**

| Hauptansicht | Abgedunkelte Ansicht |
|---|---|
| <img src="docs/images/eng-main.png" width="320" alt="Hauptansicht"> | <img src="docs/images/eng-aod.png" width="320" alt="Abgedunkelte Ansicht"> |

Die abgedunkelte Ansicht wird im Always-On-Modus verwendet. Auf schwarzem Hintergrund zeigt sie in gedämpften Farben standardmäßig den großen Schriftzug CYCLONE, die Uhrzeit ohne Sekunden und eine Zeile mit Datum, Herzfrequenz und Luftdruck. Die Elemente verschieben sich leicht, um das AMOLED-Display vor dem Einbrennen zu schützen.

*Die Bilder des Zifferblatts sind gerenderte Vorschauen mit Beispieldaten. Sie verwenden dieselben Grafikressourcen und Schriftarten wie das Zifferblatt.*

<a id="installation"></a>
## Installation

Sie benötigen einen Computer und ein Garmin-USB-Kabel, das Daten übertragen kann. Laden Sie eine fertige Datei für Ihre Uhr herunter. Sie müssen nichts entpacken.

![Installationsschema für Cyclone](docs/images/install-de.png)

*Installationsschema, kein Screenshot eines Computers.*

### 1. Ermitteln Sie Ihr Uhrenmodell

1. Öffnen Sie die App **Garmin Connect** auf Ihrem Telefon.
2. Tippen Sie unten rechts auf **Mehr** und öffnen Sie **Garmin-Geräte**.
3. Wählen Sie Ihre Uhr aus und sehen Sie sich ihren Namen an.
4. Prüfen Sie das genaue Modell und die Gehäusegröße auf der Verpackung der Uhr oder auf Ihrem Kaufbeleg. Achten Sie darauf, ob der Name **Pro** enthält und welche Größe angegeben ist: **42, 47 oder 51 mm**.
5. Wenn Sie das Modell weiterhin nicht kennen, halten Sie an der Uhr **MENU** (die mittlere Taste links) gedrückt und wählen Sie **System → Info**. Mit diesen Angaben kann der Garmin-Support Ihr Modell bestimmen.

### 2. Laden Sie die Datei für Ihre Uhr herunter

Klicken Sie auf einen Link neben Ihrem Modell:

| Ihre Uhr | Download |
|---|---|
| Garmin epix (Gen 2) 47 mm | [Herunterladen: Cyclone-epix2.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2.prg) |
| Garmin epix Pro (Gen 2) 42 mm | [Herunterladen: Cyclone-epix2pro42mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro42mm.prg) |
| Garmin epix Pro (Gen 2) 47 mm | [Herunterladen: Cyclone-epix2pro47mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro47mm.prg) |
| Garmin epix Pro (Gen 2) 51 mm | [Herunterladen: Cyclone-epix2pro51mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro51mm.prg) |

Die Datei wird auf Ihrem Computer gespeichert, normalerweise im Ordner **Downloads**. Ihr Name endet auf **.prg**.

### 3. Kopieren Sie die Datei auf die Uhr

Verbinden Sie ein Ende des Garmin-Kabels mit den Kontakten auf der Rückseite der Uhr und das andere Ende mit einem USB-Anschluss des Computers. Die Kontakte der Uhr müssen trocken sein.

#### Windows

1. Öffnen Sie den **Datei-Explorer**: Klicken Sie auf das Ordnersymbol in der Taskleiste oder drücken Sie **Windows + E**.
2. Wählen Sie links **Dieser PC**.
3. Öffnen Sie das Gerät mit dem Namen Ihrer Garmin-Uhr.
4. Wenn Sie **Internal Storage** oder **Primary** sehen, öffnen Sie diesen Ordner. Öffnen Sie dann **GARMIN → APPS**.
5. Klicken Sie in **Downloads** mit der rechten Maustaste auf die Cyclone-Datei und wählen Sie **Kopieren**.
6. Gehen Sie zurück zu **GARMIN/APPS**, klicken Sie mit der rechten Maustaste auf eine freie Stelle und wählen Sie **Einfügen**.
7. Wenn Sie die Dateiendung nicht sehen, wählen Sie unter Windows 11 im Explorer **Anzeigen → Einblenden → Dateinamenerweiterungen**. Öffnen Sie unter Windows 10 die Registerkarte **Ansicht** und aktivieren Sie **Dateinamenerweiterungen**.

#### Mac

1. Öffnen Sie den **Finder**. Wenn die Uhr dort erscheint, öffnen Sie sie und ziehen Sie die heruntergeladene Datei nach **GARMIN → APPS**.
2. Wenn die Uhr nicht erscheint, verwenden Sie wie von Garmin empfohlen einen Windows-Computer: macOS unterstützt die Dateiübertragung auf diese Uhren nur eingeschränkt.
3. Alternativ können Sie Cyclone über die App **Connect IQ Store** auf einem Telefon installieren, sobald das Zifferblatt dort verfügbar ist.

### 4. Trennen Sie die Uhr sicher

1. **Windows:** Klicken Sie unten rechts auf den Pfeil für ausgeblendete Symbole. Klicken Sie mit der rechten Maustaste auf das Symbol zum sicheren Entfernen von Hardware und wählen Sie **GARMIN auswerfen** oder das Auswerfen Ihres Geräts. Warten Sie auf die Meldung, dass die Hardware sicher entfernt werden kann.
2. Bei manchen Garmin-Uhren gibt es keine Auswurfoption. Trennen Sie das Kabel in diesem Fall erst, wenn das Kopieren vollständig abgeschlossen ist.
3. **Mac:** Wenn die Uhr im Finder erscheint, klicken Sie daneben auf das Auswurfsymbol. Andernfalls trennen Sie das Kabel nach Abschluss des Kopierens.
4. Trennen Sie das Kabel und warten Sie einige Sekunden, bis die Uhr das Zifferblatt installiert hat.

### 5. Wählen Sie Cyclone auf der Uhr

1. Zeigen Sie auf der Uhr die aktuelle Uhrzeit an.
2. Halten Sie **MENU** gedrückt, die mittlere Taste links.
3. Wählen Sie **Displaydesign**.
4. Suchen Sie mit **UP** und **DOWN** nach **Cyclone**.
5. Drücken Sie **START** (die obere Taste rechts).
6. Wählen Sie **Anwenden**.

### So aktualisieren Sie das Zifferblatt

1. Laden Sie über den obigen Link die neue Datei für dasselbe Modell herunter.
2. Schließen Sie die Uhr an und öffnen Sie **GARMIN/APPS**.
3. Kopieren Sie die neue Datei in diesen Ordner und wählen Sie **Datei ersetzen**, wenn der Computer danach fragt.
4. Wenn der Browser dem neuen Dateinamen beispielsweise **(1)** hinzugefügt hat, löschen Sie auf der Uhr nur die vorherige Cyclone-Datei und kopieren Sie dann die neue.
5. Trennen Sie die Uhr sicher und wählen Sie **Cyclone**.

Wenn dieses Zifferblatt zuvor unter seinem alten Namen installiert war, speichern Sie eine Kopie der alten Datei **EpixOcean.prg** auf dem Computer und löschen Sie **EpixOcean.prg** aus **GARMIN/APPS**, damit es nicht doppelt vorhanden ist.

### So entfernen Sie das Zifferblatt

1. Halten Sie an der Uhr **MENU** gedrückt, öffnen Sie **Displaydesign** und wählen Sie ein anderes Zifferblatt.
2. Schließen Sie die Uhr an den Computer an und öffnen Sie **GARMIN/APPS**.
3. Löschen Sie nur die Cyclone-Datei, die Sie dorthin kopiert haben. Löschen Sie keine anderen Dateien.
4. Trennen Sie die Uhr sicher.

### Wenn Cyclone nicht erscheint

1. Prüfen Sie, ob die Datei in **GARMIN/APPS** liegt und nicht direkt in **GARMIN** oder in einem anderen Ordner.
2. Prüfen Sie, ob Sie die Datei für Ihr Modell heruntergeladen haben. Falls sie falsch ist, löschen Sie diese Datei von der Uhr und kopieren Sie die richtige.
3. Prüfen Sie das Ende des Dateinamens: Es muss **.prg** sein, ohne **.zip** oder **.txt** danach. Laden Sie die Datei erneut über den direkten Link herunter.
4. Stellen Sie sicher, dass sich nur eine Cyclone-Datei und keine ältere Version dieses Zifferblatts auf der Uhr befindet.
5. Wenn der Computer die Uhr nicht erkennt, schließen Sie das Kabel erneut an oder versuchen Sie einen anderen USB-Anschluss oder ein anderes Garmin-Kabel mit Datenübertragung.
6. Wenn der Computer die Uhr weiterhin nicht erkennt, trennen Sie das Kabel. Halten Sie an der Uhr **MENU** gedrückt, öffnen Sie **System** und prüfen Sie, ob **USB-Modus** auf **MTP** steht. Schließen Sie die Uhr dann wieder an.
7. Starten Sie die Uhr neu: Halten Sie **LIGHT** (die obere Taste links) gedrückt und wählen Sie **Ausschalten**. Drücken Sie anschließend **LIGHT**, um die Uhr wieder einzuschalten.
8. Wenn die Uhr das Symbol **IQ!** zeigt, löschen Sie die Cyclone-Datei von der Uhr und installieren Sie die Datei für Ihr Modell erneut.
9. Wenn nichts hilft, wenden Sie sich über [GitHub](https://github.com/steael-tech/Cyclone/issues) an den Autor und nennen Sie Ihr Uhrenmodell.

Offizielle Anleitungen von Garmin: [Handbuch epix (Gen 2)](https://www8.garmin.com/manuals/webhelp/GUID-E5C62F3F-DCE3-4197-8CA5-E419B2A55D12/DE-DE/epix_(Gen_2)_Series_OM_DE-DE.pdf) · [Verbindung mit Windows](https://support.garmin.com/en-US/?faq=BAoGNOOLURAVh0AatVJiv5) · [sicheres Trennen](https://support.garmin.com/en-US/?faq=oboLdLIfkY8cuY6jauRem7).

## Am Handgelenk

<img src="docs/images/wrist-main.jpg" width="420" alt="Demonstrationsvisualisierung der Hauptansicht am Handgelenk"> <img src="docs/images/wrist-aod.jpg" width="420" alt="Demonstrationsvisualisierung der abgedunkelten Ansicht am Handgelenk">

*Demonstrationsvisualisierung, kein Foto eines tatsächlichen Geräts.*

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

Bei einer neuen Benachrichtigung ersetzen ein orangefarbener Umschlag und die Anzahl der Benachrichtigungen das Herz und die Herzfrequenz. Nach erfolgreichem Öffnen wird wieder die Herzfrequenz angezeigt. Der Umschlag erscheint erneut, wenn die Anzahl der Benachrichtigungen steigt. Mehr als 99 Benachrichtigungen werden als `99+` angezeigt.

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

## Eigener Text über der Uhrzeit

**Sie können einen beliebigen eigenen Text eingeben.**

- **Garmin Connect:** Öffnen Sie **Mehr → Garmin-Geräte**, wählen Sie Ihre Uhr und dann **Aktivitäten und Apps**. Öffnen Sie die Kategorie für Zifferblätter, wählen Sie **Cyclone** und dann **Einstellungen**.
- **Garmin Express:** Verbinden Sie die Uhr mit dem Computer, wählen Sie das Gerät und öffnen Sie **IQ Apps**. Klicken Sie mit der rechten Maustaste auf **Cyclone** und wählen Sie **Einstellungen**.
- **Connect IQ Store:** Öffnen Sie **Gerät → Meine Zifferblätter → Cyclone → Einstellungen**.

Geben Sie Ihren Text unter **Eigener Text** ein, speichern Sie die Änderung und synchronisieren Sie die Uhr. Lateinische und kyrillische Buchstaben werden unterstützt. Langer Text wird automatisch verkleinert. Leeren Sie das Feld, um wieder **CYCLONE** anzuzeigen. Aktivieren Sie **Text ausblenden**, um den Text in der Hauptansicht und in der abgedunkelten Ansicht auszublenden; deaktivieren Sie die Option, um ihn wieder anzuzeigen.

## Sprachen

Das Zifferblatt übernimmt automatisch die Systemsprache der Uhr, auch für Wochentage und Himmelsrichtungen:

- English (Standard- und Ersatzsprache)
- Русский
- Deutsch
- Français
- Español
- Italiano
- Português
- 日本語
- 한국어
- 简体中文

Wenn die Uhr eine andere Sprache verwendet, wird das Zifferblatt auf Englisch angezeigt.

<img src="docs/images/deu-main.png" width="180" alt="Deutsch"> <img src="docs/images/fre-main.png" width="180" alt="Français"> <img src="docs/images/spa-main.png" width="180" alt="Español"> <img src="docs/images/jpn-main.png" width="180" alt="日本語"> <img src="docs/images/kor-main.png" width="180" alt="한국어"> <img src="docs/images/zhs-main.png" width="180" alt="简体中文"> <img src="docs/images/rus-main.png" width="180" alt="Русский">

## Maßeinheiten

| Modus | Temperatur | Wind | Luftdruck | Datum |
|---|---|---|---|---|
| Metrisch (km/h, hPa) | °C | km/h | hPa | TT.MM (MM/TT für JA/KO/ZH) |
| Metrisch (m/s, hPa) | °C | m/s | hPa | TT.MM (MM/TT für JA/KO/ZH) |
| Metrisch (m/s, mmHg) | °C | m/s | mmHg | TT.MM (MM/TT für JA/KO/ZH) |
| USA | °F | mph | inHg | MM/TT |
| Vereinigtes Königreich | °C | mph | hPa | TT.MM (MM/TT für JA/KO/ZH) |

Standardmäßig verwendet das Zifferblatt den Modus **Automatisch** und liest die Temperatur- und Geschwindigkeitseinstellungen der Uhr aus.

Garmin Connect IQ stellt keine Einstellungen für Druckeinheiten oder das Datumsformat bereit. Bei imperialen Distanz- oder Geschwindigkeitseinheiten verwendet Cyclone US-Einheiten (°F, mph, inHg, MM/TT) bei Fahrenheit und britische Einheiten (°C, mph, hPa) bei Celsius. Bei metrischen Uhreneinstellungen richtet sich die Auswahl nach der Systemsprache: °C, m/s, mmHg für Russisch; °C, m/s, hPa (mit MM/TT) für Japanisch, Koreanisch und vereinfachtes Chinesisch; °C, km/h, hPa für Deutsch, Englisch und alle übrigen Sprachen.

Um einen festen Satz festzulegen, öffnen Sie die Zifferblatteinstellungen in Garmin Connect oder der Connect IQ App und wählen Sie **Maßeinheiten**. Die Verfügbarkeit bei manueller Installation hängt von den Garmin-Apps ab.

Die Temperatur wird mit Gradzeichen, der Luftdruck ohne Einheitsangabe und die Windgeschwindigkeit immer mit Einheit angezeigt.

<img src="docs/images/eng-main.png" width="240" alt="Metrische Einheiten"> <img src="docs/images/us-main.png" width="240" alt="US-Einheiten"> <img src="docs/images/uk-main.png" width="240" alt="Britische Einheiten">

*Von links nach rechts: Metrisch (°C, km/h, hPa), USA, Vereinigtes Königreich.*

## Unterstützte Uhren

Das Layout passt sich an die Displaygröße an. Dieses Zifferblatt unterstützt die folgenden Modelle. Die Download-Links finden Sie im Abschnitt [Installation](#installation).

| Uhr | Display |
| --- | --- |
| Garmin epix (Gen 2) 47 mm | 416 × 416 |
| Garmin epix Pro (Gen 2) 42 mm | 390 × 390 |
| Garmin epix Pro (Gen 2) 47 mm | 416 × 416 |
| Garmin epix Pro (Gen 2) 51 mm | 454 × 454 |

| 390 × 390 | 416 × 416 | 454 × 454 |
|---|---|---|
| <img src="docs/images/epix2pro42mm-main.png" width="240" alt="390 × 390"> | <img src="docs/images/eng-main.png" width="240" alt="416 × 416"> | <img src="docs/images/epix2pro51mm-main.png" width="240" alt="454 × 454"> |

## Für Entwickler: aus dem Quellcode erstellen

Installieren Sie das [Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/) und die Geräteprofile der benötigten Modelle. Erstellen Sie einen eigenen Entwicklerschlüssel und speichern Sie ihn als `developer_key.der` im Projektordner. Veröffentlichen Sie diesen Schlüssel niemals.

- Windows: `powershell -ExecutionPolicy Bypass -File build.ps1 -Device epix2`
- Linux/macOS: `./build.sh epix2`

Die erzeugten Ressourcen sind im Repository enthalten, sodass Sie ohne erneute Erzeugung kompilieren können. Um Schriftarten neu zu erzeugen, installieren Sie Pillow und fontTools, setzen Sie `CYCLONE_FONT_DIR` auf einen Ordner mit den in `assets/generation.json` aufgeführten Schriftarten und führen Sie `python3 scripts/generate_assets.py` aus. Führen Sie anschließend `python3 scripts/generate_demo.py` aus, um die Webdemo zu aktualisieren.

## Autor

Roman — [steael-tech](https://github.com/steael-tech), Kasachstan.

Sie möchten ein eigenes Zifferblatt? Der Autor aus Kasachstan erstellt **Garmin-Zifferblätter auf Bestellung**, mit jedem gewünschten Design und den benötigten Funktionen. Kontakt: [steael-tech auf GitHub](https://github.com/steael-tech).

## Schriftarten

Die Bitmap-Schriftarten basieren auf Barlow Condensed, Barlow Semi Condensed, Roboto Condensed, Montserrat und Noto Sans CJK, die unter der SIL Open Font License 1.1 verbreitet werden.

[Barlow](third-party/Barlow-OFL.txt) · [Roboto Condensed](third-party/RobotoCondensed-OFL.txt) · [Liberation Sans](third-party/LiberationSans-OFL.txt) · [Montserrat](third-party/Montserrat-OFL.txt) · [Noto Sans CJK](third-party/NotoSansCJK-OFL.txt)
