[English](README.md) | [Français](README.fr.md) | [Deutsch](README.de.md) | **Español** | [Русский](README.ru.md) | [日本語](README.ja.md) | [한국어](README.ko.md) | [简体中文](README.zh.md)

# Cyclone

Una esfera oscura inspirada en el océano para relojes Garmin con pantalla AMOLED redonda. Muestra la hora, la fecha, el viento, el tiempo meteorológico, la presión atmosférica, la frecuencia cardíaca, el nivel de batería y las notificaciones.

Cyclone está diseñada para pescadores, marineros, navegantes, turistas y cualquier persona que pase mucho tiempo al aire libre y vigile el viento y la presión atmosférica. También es útil para quienes quieren ver su frecuencia cardíaca y sus notificaciones en la misma pantalla que la hora y el tiempo.

**[Abrir la demostración interactiva](https://steael-tech.github.io/Cyclone/demo/)** · **[Ir a la instalación](#installation)**

| Pantalla principal | Pantalla atenuada |
|---|---|
| <img src="docs/images/eng-main.png" width="320" alt="Pantalla principal"> | <img src="docs/images/eng-aod.png" width="320" alt="Pantalla atenuada"> |

La pantalla atenuada se utiliza en el modo siempre activo. Sobre un fondo negro y con colores suaves, muestra el texto CYCLONE en tamaño grande de forma predeterminada, la hora sin segundos y una línea con la fecha, la frecuencia cardíaca y la presión. Sus elementos se desplazan ligeramente para ayudar a proteger la pantalla AMOLED del quemado.

*Las imágenes de la esfera son vistas previas generadas con datos de demostración, utilizando los mismos recursos gráficos y fuentes que la esfera.*

<a id="installation"></a>
## Instalación

Necesitas un ordenador y un cable USB de Garmin que permita transferir datos. Descarga un solo archivo listo para usar para tu reloj. No hay que descomprimir nada.

![Esquema de instalación de Cyclone](docs/images/install-es.png)

*Esquema de instalación, no una captura de pantalla de un ordenador.*

### 1. Averigua el modelo de tu reloj

1. Abre la aplicación **Garmin Connect** en tu teléfono.
2. Pulsa **Más** abajo a la derecha y abre **Dispositivos Garmin**.
3. Selecciona tu reloj y mira su nombre.
4. Comprueba el modelo exacto y el tamaño de la caja en el embalaje del reloj o en el recibo de compra. Fíjate en si el nombre incluye **Pro** y en el tamaño indicado: **42, 47 o 51 mm**.
5. Si aún no sabes el modelo, mantén pulsado **MENU** (el botón central de la izquierda) en el reloj y selecciona **Sistema → Acerca de**. Esta información ayudará al servicio de asistencia de Garmin a identificar tu modelo.

### 2. Descarga el archivo para tu reloj

Haz clic en un solo enlace, junto a tu modelo:

| Tu reloj | Descarga |
|---|---|
| Garmin epix (Gen 2) 47 mm | [Descargar: Cyclone-epix2.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2.prg) |
| Garmin epix Pro (Gen 2) 42 mm | [Descargar: Cyclone-epix2pro42mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro42mm.prg) |
| Garmin epix Pro (Gen 2) 47 mm | [Descargar: Cyclone-epix2pro47mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro47mm.prg) |
| Garmin epix Pro (Gen 2) 51 mm | [Descargar: Cyclone-epix2pro51mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro51mm.prg) |

El archivo se guarda en tu ordenador, generalmente en la carpeta **Descargas**. Su nombre termina en **.prg**.

### 3. Copia el archivo al reloj

Conecta un extremo del cable de Garmin a los contactos de la parte trasera del reloj y el otro a un puerto USB del ordenador. Los contactos del reloj deben estar secos.

#### Windows

1. Abre el **Explorador de archivos**: haz clic en el icono de carpeta de la barra de tareas o pulsa **Windows + E**.
2. Selecciona **Este equipo** a la izquierda.
3. Abre el dispositivo con el nombre de tu reloj Garmin.
4. Si ves **Internal Storage** o **Primary**, abre esa carpeta. Después abre **GARMIN → APPS**.
5. En **Descargas**, haz clic con el botón derecho en el archivo Cyclone y selecciona **Copiar**.
6. Vuelve a **GARMIN/APPS**, haz clic con el botón derecho en un espacio vacío y selecciona **Pegar**.
7. Si no ves el final del nombre del archivo, en Windows 11 selecciona **Ver → Mostrar → Extensiones de nombre de archivo** en el Explorador. En Windows 10, abre la pestaña **Vista** y activa **Extensiones de nombre de archivo**.

#### Mac

1. Abre el **Finder**. Si el reloj aparece allí, ábrelo y arrastra el archivo descargado a **GARMIN → APPS**.
2. Si el reloj no aparece, usa un ordenador con Windows, como recomienda Garmin: macOS ofrece compatibilidad limitada con la transferencia de archivos a estos relojes.
3. Otra opción es instalar Cyclone con la aplicación **Connect IQ Store** del teléfono, cuando la esfera esté disponible en esa tienda.

### 4. Desconecta el reloj de forma segura

1. **Windows:** haz clic en la flecha de iconos ocultos de la parte inferior derecha de la pantalla. Haz clic con el botón derecho en el icono para quitar hardware de forma segura y selecciona **Expulsar GARMIN** o la opción para expulsar tu dispositivo. Espera al mensaje que indica que puedes quitar el hardware.
2. Algunos relojes Garmin no muestran la opción de expulsar. En ese caso, desconecta el cable solo cuando la copia haya terminado por completo.
3. **Mac:** si el reloj aparece en el Finder, haz clic en el icono de expulsión situado a su lado. Si no aparece, desconecta el cable cuando termine la copia.
4. Desconecta el cable y espera unos segundos a que el reloj instale la esfera.

### 5. Selecciona Cyclone en el reloj

1. Muestra la hora actual en el reloj.
2. Mantén pulsado **MENU**, el botón central de la izquierda.
3. Selecciona **Pantalla para el reloj**.
4. Usa **UP** y **DOWN** para buscar **Cyclone**.
5. Pulsa **START** (el botón superior de la derecha).
6. Selecciona **Aplicar**.

### Cómo actualizar la esfera

1. Descarga el archivo nuevo para el mismo modelo con el enlace de arriba.
2. Conecta el reloj y abre **GARMIN/APPS**.
3. Copia el archivo nuevo en esta carpeta y elige **Reemplazar el archivo** si el ordenador lo pregunta.
4. Si el navegador añadió, por ejemplo, **(1)** al nombre del archivo nuevo, elimina del reloj solo el archivo Cyclone anterior y después copia el nuevo.
5. Desconecta el reloj de forma segura y selecciona **Cyclone**.

Si esta esfera estaba instalada con su nombre anterior, guarda una copia del archivo antiguo **EpixOcean.prg** en el ordenador y elimina **EpixOcean.prg** de **GARMIN/APPS** para evitar duplicados.

### Cómo eliminar la esfera

1. En el reloj, mantén pulsado **MENU**, abre **Pantalla para el reloj** y selecciona otra esfera.
2. Conecta el reloj al ordenador y abre **GARMIN/APPS**.
3. Elimina solo el archivo Cyclone que copiaste allí. No elimines otros archivos.
4. Desconecta el reloj de forma segura.

### Si Cyclone no aparece

1. Comprueba que el archivo está en **GARMIN/APPS** y no directamente en **GARMIN** ni en otra carpeta.
2. Comprueba que descargaste el archivo para tu modelo. Si es incorrecto, elimina ese archivo del reloj y copia el correcto.
3. Comprueba el final del nombre: debe ser **.prg**, sin **.zip** ni **.txt** después. Vuelve a descargar el archivo con el enlace directo.
4. Asegúrate de que solo hay un archivo Cyclone en el reloj y de que no queda ninguna versión anterior de esta esfera.
5. Si el ordenador no detecta el reloj, vuelve a conectar el cable o prueba otro puerto USB u otro cable de Garmin que transfiera datos.
6. Si el ordenador sigue sin detectar el reloj, desconecta el cable. En el reloj, mantén pulsado **MENU**, abre **Sistema** y comprueba que **Modo USB** está en **MTP**. Después vuelve a conectar el reloj.
7. Reinicia el reloj: mantén pulsado **LIGHT** (el botón superior de la izquierda) y selecciona **Apagar**. Después pulsa **LIGHT** para volver a encenderlo.
8. Si el reloj muestra el icono **IQ!**, elimina el archivo Cyclone del reloj y vuelve a instalar el archivo para tu modelo.
9. Si nada funciona, escribe al autor a través de [GitHub](https://github.com/steael-tech/Cyclone/issues) e indica el modelo de tu reloj.

Instrucciones oficiales de Garmin: [manual de epix (Gen 2)](https://www8.garmin.com/manuals/webhelp/GUID-E5C62F3F-DCE3-4197-8CA5-E419B2A55D12/ES-XM/epix_(Gen_2)_Series_OM_ES-XM.pdf) · [conexión a Windows](https://support.garmin.com/en-US/?faq=BAoGNOOLURAVh0AatVJiv5) · [desconexión segura](https://support.garmin.com/en-US/?faq=oboLdLIfkY8cuY6jauRem7).

## En la muñeca

<img src="docs/images/wrist-main.jpg" width="420" alt="Visualización de demostración de la pantalla principal en la muñeca"> <img src="docs/images/wrist-aod.jpg" width="420" alt="Visualización de demostración de la pantalla atenuada en la muñeca">

*Visualización de demostración, no una fotografía de un dispositivo real.*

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

Cuando llega una notificación nueva, un sobre naranja y el número de notificaciones sustituyen al corazón y a la frecuencia cardíaca. Cuando se abran correctamente, volverá a mostrarse la frecuencia cardíaca. El sobre aparece de nuevo cuando aumenta el número de notificaciones. Si hay más de 99, se muestra `99+`.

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

## Texto personalizado sobre la hora

**Puedes escribir cualquier texto que quieras.**

- **Garmin Connect:** abre **Más → Dispositivos Garmin**, selecciona tu reloj y luego **Actividades y aplicaciones**. Abre la categoría de esferas, selecciona **Cyclone** y abre **Configuración**.
- **Garmin Express:** conecta el reloj al ordenador, selecciona el dispositivo y abre **IQ Apps**. Haz clic con el botón derecho en **Cyclone** y selecciona **Configuración**.
- **Connect IQ Store:** abre **Dispositivo → Mis esferas → Cyclone → Configuración**.

Escribe tu texto en **Texto personalizado**, guarda los cambios y sincroniza el reloj. Se admiten letras latinas y cirílicas. El texto largo se reduce automáticamente para ajustarse a la pantalla. Borra el campo para volver a mostrar **CYCLONE**. Activa **Ocultar texto** para ocultarlo en la pantalla principal y en la pantalla atenuada; desactiva esta opción para volver a mostrarlo.

## Idiomas

La esfera sigue automáticamente el idioma del sistema del reloj, incluidos los días de la semana y los puntos cardinales:

- English (predeterminado y alternativo)
- Русский
- Deutsch
- Français
- Español
- Italiano
- Português
- 日本語
- 한국어
- 简体中文

Si el reloj utiliza otro idioma, la esfera se muestra en inglés.

<img src="docs/images/deu-main.png" width="180" alt="Deutsch"> <img src="docs/images/fre-main.png" width="180" alt="Français"> <img src="docs/images/spa-main.png" width="180" alt="Español"> <img src="docs/images/jpn-main.png" width="180" alt="日本語"> <img src="docs/images/kor-main.png" width="180" alt="한국어"> <img src="docs/images/zhs-main.png" width="180" alt="简体中文"> <img src="docs/images/rus-main.png" width="180" alt="Русский">

## Unidades de medida

| Modo | Temperatura | Viento | Presión | Fecha |
|---|---|---|---|---|
| Métrico (km/h, hPa) | °C | km/h | hPa | DD.MM (MM/DD en JA/KO/ZH) |
| Métrico (m/s, hPa) | °C | m/s | hPa | DD.MM (MM/DD en JA/KO/ZH) |
| Métrico (m/s, mmHg) | °C | m/s | mmHg | DD.MM (MM/DD en JA/KO/ZH) |
| Estados Unidos | °F | mph | inHg | MM/DD |
| Reino Unido | °C | mph | hPa | DD.MM (MM/DD en JA/KO/ZH) |

De forma predeterminada, la esfera usa el modo **Automático** y lee los ajustes de temperatura y velocidad del reloj.

Garmin Connect IQ no proporciona la unidad de presión ni el formato de fecha del reloj. Si la distancia o la velocidad están en unidades imperiales, Cyclone usa unidades de Estados Unidos (°F, mph, inHg, MM/DD) con Fahrenheit y del Reino Unido (°C, mph, hPa) con Celsius. Para ajustes métricos, Cyclone elige la configuración regional según el idioma del sistema: °C, m/s, mmHg para ruso; °C, m/s, hPa (con MM/DD) para japonés, coreano y chino simplificado; y °C, km/h, hPa para español, inglés y el resto de idiomas.

Para fijar un conjunto, abre los ajustes de la esfera en Garmin Connect o en la app Connect IQ y elige **Unidades de medida**. Su disponibilidad en instalaciones manuales depende de las apps de Garmin.

La temperatura se muestra con el signo de grado, la presión sin etiqueta de unidad y el viento siempre con su unidad.

<img src="docs/images/eng-main.png" width="240" alt="Unidades métricas"> <img src="docs/images/us-main.png" width="240" alt="Unidades de Estados Unidos"> <img src="docs/images/uk-main.png" width="240" alt="Unidades del Reino Unido">

*De izquierda a derecha: métrico (°C, km/h, hPa), Estados Unidos, Reino Unido.*

## Relojes compatibles

La disposición se adapta al tamaño de la pantalla. Esta esfera es compatible con los siguientes modelos. Los enlaces de descarga están en la sección de [instalación](#installation).

| Reloj | Pantalla |
| --- | --- |
| Garmin epix (Gen 2) 47 mm | 416 × 416 |
| Garmin epix Pro (Gen 2) 42 mm | 390 × 390 |
| Garmin epix Pro (Gen 2) 47 mm | 416 × 416 |
| Garmin epix Pro (Gen 2) 51 mm | 454 × 454 |

| 390 × 390 | 416 × 416 | 454 × 454 |
|---|---|---|
| <img src="docs/images/epix2pro42mm-main.png" width="240" alt="390 × 390"> | <img src="docs/images/eng-main.png" width="240" alt="416 × 416"> | <img src="docs/images/epix2pro51mm-main.png" width="240" alt="454 × 454"> |

## Para desarrolladores: compilación desde el código fuente

Instala el [SDK de Connect IQ](https://developer.garmin.com/connect-iq/sdk/) y los perfiles de los modelos que necesites. Crea tu propia clave de firma de desarrollador y guárdala como `developer_key.der` en la carpeta del proyecto. No publiques nunca esta clave.

- Windows: `powershell -ExecutionPolicy Bypass -File build.ps1 -Device epix2`
- Linux/macOS: `./build.sh epix2`

Los recursos generados están incluidos en el repositorio, por lo que puedes compilar sin volver a generarlos. Para regenerar las fuentes, instala Pillow y fontTools, asigna a `CYCLONE_FONT_DIR` una carpeta que contenga las fuentes indicadas en `assets/generation.json` y ejecuta `python3 scripts/generate_assets.py`. Después ejecuta `python3 scripts/generate_demo.py` para actualizar la demostración web.

## Autor

Roman — [steael-tech](https://github.com/steael-tech), Kazajistán.

¿Quieres una esfera hecha para ti? El autor, de Kazajistán, crea **esferas Garmin por encargo**, con el diseño y las funciones que necesites. Contacto: [steael-tech en GitHub](https://github.com/steael-tech).

## Fuentes

Las fuentes de mapa de bits se basan en Barlow Condensed, Barlow Semi Condensed, Roboto Condensed, Montserrat y Noto Sans CJK, distribuidas bajo la licencia SIL Open Font License 1.1.

[Barlow](third-party/Barlow-OFL.txt) · [Roboto Condensed](third-party/RobotoCondensed-OFL.txt) · [Liberation Sans](third-party/LiberationSans-OFL.txt) · [Montserrat](third-party/Montserrat-OFL.txt) · [Noto Sans CJK](third-party/NotoSansCJK-OFL.txt)
