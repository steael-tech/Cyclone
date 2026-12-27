[English](README.md) | [Français](README.fr.md) | [Deutsch](README.de.md) | **Español** | [Русский](README.ru.md)

# Epix Ocean

## ¿Para quién es?

Epix Ocean está diseñada para pescadores, marineros, navegantes, turistas y cualquier persona que pase mucho tiempo al aire libre y vigile el viento y la presión atmosférica. También es útil para quienes quieren ver su frecuencia cardíaca y sus notificaciones en la misma pantalla que la hora y el tiempo.

## Descripción general

Una esfera oscura inspirada en el océano para relojes Garmin con pantalla AMOLED redonda. Muestra la hora, la fecha, el viento, el tiempo meteorológico, la presión atmosférica, la frecuencia cardíaca, el nivel de batería y las notificaciones.

**[Abrir la demostración interactiva](https://steael-tech.github.io/EpixOcean/demo/?lang=es)**

**[Descargar para Garmin epix (Gen 2) 47 mm](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2.prg)** · [Todas las versiones y otros modelos](https://github.com/steael-tech/EpixOcean/releases/latest)

| Pantalla principal | Pantalla atenuada |
|---|---|
| <img src="docs/images/spa-main.png" width="320" alt="Pantalla principal"> | <img src="docs/images/spa-aod.png" width="320" alt="Pantalla atenuada"> |

La pantalla atenuada se utiliza en el modo siempre activo. Sobre un fondo negro y con colores suaves, muestra un logotipo grande de GARMIN, la hora sin segundos y una línea con la fecha, la frecuencia cardíaca y la presión. Sus elementos se desplazan ligeramente para ayudar a proteger la pantalla AMOLED del quemado.

## En la muñeca

<img src="docs/images/wrist-main.jpg" width="420" alt="Visualización de demostración de la pantalla principal en la muñeca"> <img src="docs/images/wrist-aod.jpg" width="420" alt="Visualización de demostración de la pantalla atenuada en la muñeca">

*Visualización de demostración, no una fotografía de un dispositivo real. Las imágenes de la esfera son capturas del simulador de Connect IQ.*

## Guía de las pantallas

<img src="docs/images/guide-es.png" width="1000" alt="Guía numerada de las pantallas principal y atenuada">

### Viento

El indicador triangular del anillo exterior muestra **de dónde viene el viento**. El anillo es una escala de dirección fija, no una brújula en tiempo real. El indicador, el punto junto a la velocidad del viento y el valor de la velocidad utilizan los mismos colores:

| Velocidad del viento | Color |
|---|---|
| Menos de 3 m/s (menos de unas 6,7 mph) | Turquesa |
| De 3 a menos de 9 m/s (unas 6,7–20,1 mph) | Amarillo |
| De 9 a menos de 25 m/s (unas 20,1–55,9 mph) | Naranja |
| 25 m/s o más (unas 55,9 mph o más) | Rojo intenso |

Los colores se calculan a partir de la velocidad original del viento antes de convertirla. A partir de 9 m/s, el indicador del viento también tiene un contorno blanco.

### Presión y batería

- **Presión:** el naranja indica que sube, el rojo que baja y el turquesa que no cambia. El gráfico y el valor situado debajo muestran el cambio durante un máximo de 6 horas del historial disponible. Si no hay suficiente historial para determinar una tendencia, el indicador es gris azulado.
- **Batería:** rojo del 0 al 20 %, naranja del 21 al 50 % y degradado de naranja a turquesa del 51 al 100 %.
- Los datos de sensores o meteorológicos no disponibles se muestran como `--`.

### Notificaciones

Cuando llega una notificación nueva, un sobre naranja y el número de notificaciones sustituyen al corazón y a la frecuencia cardíaca. Mantén pulsada la columna inferior izquierda para abrir las notificaciones. Cuando se abran correctamente, volverá a mostrarse la frecuencia cardíaca. El sobre aparece de nuevo cuando aumenta el número de notificaciones. Si hay más de 99, se muestra `99+`.

### Controles

Activa el reloj para que se muestre la pantalla principal. **Mantén el dedo inmóvil** sobre la zona deseada hasta que se abra la sección correspondiente y luego suéltalo. Un toque breve no abre estas secciones. El sistema Garmin del reloj determina la duración de la pulsación, que es la misma para todas las zonas siguientes.

| Zona | Abre |
|---|---|
| Columna inferior izquierda | Frecuencia cardíaca, o notificaciones si se muestra el sobre |
| Tiempo y viento | Tiempo |
| Presión | Presión |
| Batería | Batería |
| Fecha | Calendario |

Estos accesos directos están desactivados en la pantalla atenuada.

## Idiomas

La esfera sigue automáticamente el idioma del sistema del reloj, incluidos los días de la semana, los puntos cardinales y las unidades:

- English (predeterminado y alternativo)
- Русский
- Deutsch
- Français
- Español
- Italiano
- Português

Si el reloj utiliza otro idioma, la esfera se muestra en inglés.

<img src="docs/images/eng-main.png" width="200" alt="Inglés"> <img src="docs/images/rus-main.png" width="200" alt="Ruso"> <img src="docs/images/deu-main.png" width="200" alt="Alemán"> <img src="docs/images/fre-main.png" width="200" alt="Francés">

## Unidades de medida

| Modo | Temperatura | Viento | Presión |
|---|---|---|---|
| Métrico | °C | m/s | mmHg |
| Estados Unidos | °F | mph | inHg |
| Reino Unido | °C | mph | hPa |

De forma predeterminada, la esfera utiliza el modo **Automático** y lee los ajustes de unidades del reloj, independientemente del idioma:

- La temperatura sigue el ajuste de temperatura del reloj.
- El viento sigue el ajuste de velocidad del reloj.
- Garmin Connect IQ no proporciona el ajuste de la unidad de presión del reloj. Si la distancia o la velocidad están configuradas en unidades imperiales, la presión se muestra en inHg cuando la temperatura está en Fahrenheit y en hPa cuando está en Celsius. En los demás casos, la presión se muestra en mmHg.

Para elegir un conjunto fijo, abre los ajustes de la esfera en Garmin Connect o en la aplicación Connect IQ y selecciona **Unidades de medida**: Automático, Estados Unidos, Reino Unido o Métrico. La disponibilidad de estos ajustes para una esfera instalada manualmente depende de las aplicaciones de Garmin.

La esfera muestra la temperatura con el símbolo de grado y la presión sin etiqueta de unidad, conservando su diseño original. La velocidad del viento siempre se muestra con su unidad. Las pantallas principal y atenuada utilizan las mismas unidades de presión.

<img src="docs/images/eng-main.png" width="240" alt="Unidades métricas"> <img src="docs/images/us-main.png" width="240" alt="Unidades de Estados Unidos"> <img src="docs/images/uk-main.png" width="240" alt="Unidades del Reino Unido">

*De izquierda a derecha: métrico, Estados Unidos, Reino Unido.*

## Relojes probados

La disposición se adapta al tamaño de la pantalla. Estos modelos se compilaron y comprobaron en el simulador de Connect IQ:

| Reloj | Pantalla | Descarga |
|---|---|---|
| Garmin epix (Gen 2) 47 mm | 416 × 416 | [EpixOcean-epix2.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2.prg) |
| Garmin epix Pro (Gen 2) 42 mm | 390 × 390 | [EpixOcean-epix2pro42mm.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2pro42mm.prg) |
| Garmin epix Pro (Gen 2) 47 mm | 416 × 416 | [EpixOcean-epix2pro47mm.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2pro47mm.prg) |
| Garmin epix Pro (Gen 2) 51 mm | 454 × 454 | [EpixOcean-epix2pro51mm.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2pro51mm.prg) |

| 390 × 390 | 416 × 416 | 454 × 454 |
|---|---|---|
| <img src="docs/images/epix2pro42mm-main.png" width="240" alt="390 × 390"> | <img src="docs/images/eng-main.png" width="240" alt="416 × 416"> | <img src="docs/images/epix2pro51mm-main.png" width="240" alt="454 × 454"> |

## Instalación

1. Descarga de la tabla anterior el archivo `.prg` para **tu modelo exacto de reloj**.
2. Conecta el reloj al ordenador con un cable USB.
3. Abre el almacenamiento del reloj y copia el archivo `.prg` en **`GARMIN/APPS`**.
4. Desconecta el reloj de forma segura.
5. Selecciona **Epix Ocean** entre las esferas de tu reloj.

Para eliminarla, borra ese mismo archivo `.prg` de `GARMIN/APPS`.

## Compilación desde el código fuente

Instala el [SDK de Connect IQ](https://developer.garmin.com/connect-iq/sdk/) y los perfiles de los modelos que necesites. Crea tu propia clave de firma de desarrollador y guárdala como `developer_key.der` en la carpeta del proyecto. No publiques nunca esta clave.

- Windows: `powershell -ExecutionPolicy Bypass -File build.ps1 -Device epix2`
- Linux/macOS: `./build.sh epix2`

Los recursos generados están incluidos en el repositorio, por lo que puedes compilar sin volver a generarlos. Para regenerar las fuentes y los logotipos, instala Pillow y fontTools, asigna a `EPIXOCEAN_FONT_DIR` una carpeta que contenga las fuentes indicadas en `assets/generation.json` y ejecuta `python3 scripts/generate_assets.py`. Después ejecuta `python3 scripts/generate_demo.py` para actualizar la demostración web.

## Esferas personalizadas

¿Quieres una esfera hecha para ti? El autor, de Kazajistán, crea **esferas Garmin por encargo**, con el diseño y las funciones que necesites. Contacto: [steael-tech en GitHub](https://github.com/steael-tech).

## Autor

Roman — [steael-tech](https://github.com/steael-tech), Kazajistán.

## Fuentes

Las fuentes de mapa de bits se basan en Barlow Condensed, Barlow Semi Condensed y Roboto Condensed, distribuidas bajo la licencia SIL Open Font License 1.1.

[Barlow](third-party/Barlow-OFL.txt) · [Roboto Condensed](third-party/RobotoCondensed-OFL.txt)
