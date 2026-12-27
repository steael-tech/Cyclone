[English](README.md) | **Français** | [Deutsch](README.de.md) | [Español](README.es.md) | [Русский](README.ru.md)

# Epix Ocean

## À qui s’adresse ce cadran ?

Epix Ocean s’adresse aux pêcheurs, aux marins, aux plaisanciers, aux touristes et à toutes les personnes qui passent beaucoup de temps à l’extérieur et surveillent le vent et la pression atmosphérique. Il convient également à ceux qui souhaitent consulter leur fréquence cardiaque et leurs notifications sur le même écran que l’heure et la météo.

## Présentation

Un cadran sombre inspiré de l’océan pour les montres Garmin à écran AMOLED rond. Il affiche l’heure, la date, le vent, la météo, la pression atmosphérique, la fréquence cardiaque, le niveau de batterie et les notifications.

**[Ouvrir la démonstration interactive](https://steael-tech.github.io/EpixOcean/demo/?lang=fr)**

**[Télécharger pour Garmin epix (Gen 2) 47 mm](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2.prg)** · [Toutes les versions et autres modèles](https://github.com/steael-tech/EpixOcean/releases/latest)

| Écran principal | Écran atténué |
|---|---|
| <img src="docs/images/fre-main.png" width="320" alt="Écran principal"> | <img src="docs/images/fre-aod.png" width="320" alt="Écran atténué"> |

L’écran atténué est utilisé en mode toujours actif. Sur un fond noir, il affiche en couleurs tamisées un grand logo GARMIN, l’heure sans les secondes et une ligne indiquant la date, la fréquence cardiaque et la pression. Ses éléments se décalent légèrement pour aider à protéger l’écran AMOLED contre le marquage.

## Au poignet

<img src="docs/images/wrist-main.jpg" width="420" alt="Visualisation de démonstration de l’écran principal au poignet"> <img src="docs/images/wrist-aod.jpg" width="420" alt="Visualisation de démonstration de l’écran atténué au poignet">

*Visualisation de démonstration, et non photographie d’un appareil réel. Les images du cadran sont des captures du simulateur Connect IQ.*

## Guide des écrans

<img src="docs/images/guide-fr.png" width="1000" alt="Guide numéroté des écrans principal et atténué">

### Vent

Le marqueur triangulaire de l’anneau extérieur indique **d’où vient le vent**. L’anneau est une échelle de direction fixe, et non une boussole en temps réel. Le marqueur, le point à côté de la vitesse du vent et la valeur de cette vitesse utilisent les mêmes couleurs :

| Vitesse du vent | Couleur |
|---|---|
| Moins de 3 m/s (moins d’environ 6,7 mph) | Turquoise |
| De 3 à moins de 9 m/s (environ 6,7–20,1 mph) | Jaune |
| De 9 à moins de 25 m/s (environ 20,1–55,9 mph) | Orange |
| 25 m/s et plus (environ 55,9 mph et plus) | Rouge vif |

Les couleurs sont calculées à partir de la vitesse du vent d’origine, avant conversion. À partir de 9 m/s, le marqueur de vent reçoit également un contour blanc.

### Pression et batterie

- **Pression :** l’orange indique une hausse, le rouge une baisse et le turquoise une pression inchangée. Le graphique et la valeur située en dessous montrent la variation sur un historique disponible de 6 heures maximum. Si l’historique est insuffisant pour déterminer une tendance, l’indicateur est gris-bleu.
- **Batterie :** rouge de 0 à 20 %, orange de 21 à 50 %, dégradé de l’orange au turquoise de 51 à 100 %.
- Les données des capteurs ou de la météo indisponibles sont remplacées par `--`.

### Notifications

Lorsqu’une nouvelle notification arrive, une enveloppe orange et le nombre de notifications remplacent le cœur et la fréquence cardiaque. Maintenez le doigt sur la colonne inférieure gauche pour ouvrir les notifications. Une fois celles-ci ouvertes, la fréquence cardiaque réapparaît. L’enveloppe s’affiche de nouveau lorsque le nombre de notifications augmente. Au-delà de 99, le compteur indique `99+`.

### Commandes

Réveillez la montre pour afficher l’écran principal. **Maintenez le doigt immobile** sur la zone souhaitée jusqu’à l’ouverture de la fonction correspondante, puis relâchez. Un appui bref n’ouvre pas ces fonctions. Le système Garmin de la montre détermine la durée de l’appui ; elle est identique pour toutes les zones ci-dessous.

| Zone | Fonction ouverte |
|---|---|
| Colonne inférieure gauche | Fréquence cardiaque, ou notifications si l’enveloppe est affichée |
| Météo et vent | Météo |
| Pression | Pression |
| Batterie | Batterie |
| Date | Calendrier |

Ces raccourcis sont désactivés sur l’écran atténué.

## Langues

Le cadran suit automatiquement la langue du système de la montre, y compris pour les jours de la semaine, les points cardinaux et les unités :

- English (langue par défaut et langue de secours)
- Русский
- Deutsch
- Français
- Español
- Italiano
- Português

Si la montre utilise une autre langue, le cadran s’affiche en anglais.

<img src="docs/images/eng-main.png" width="200" alt="Anglais"> <img src="docs/images/rus-main.png" width="200" alt="Russe"> <img src="docs/images/deu-main.png" width="200" alt="Allemand"> <img src="docs/images/spa-main.png" width="200" alt="Espagnol">

## Unités de mesure

| Mode | Température | Vent | Pression |
|---|---|---|---|
| Métrique | °C | m/s | mmHg |
| États-Unis | °F | mph | inHg |
| Royaume-Uni | °C | mph | hPa |

Par défaut, le cadran utilise le mode **Automatique** et lit les réglages d’unités de la montre, indépendamment de la langue :

- La température suit le réglage de température de la montre.
- Le vent suit le réglage de vitesse de la montre.
- Garmin Connect IQ ne fournit pas le réglage de l’unité de pression de la montre. Si la distance ou la vitesse est réglée en unités impériales, la pression s’affiche en inHg lorsque la température est en Fahrenheit, et en hPa lorsqu’elle est en Celsius. Sinon, la pression s’affiche en mmHg.

Pour choisir un ensemble fixe, ouvrez les réglages du cadran dans Garmin Connect ou dans l’application Connect IQ et sélectionnez **Unités de mesure** : Automatique, États-Unis, Royaume-Uni ou Métrique. La disponibilité de ces réglages pour un cadran installé manuellement dépend des applications Garmin.

Le cadran affiche la température avec un signe degré et la pression sans unité, conformément à son design d’origine. La vitesse du vent est toujours accompagnée de son unité. Les mêmes unités de pression sont utilisées sur les écrans principal et atténué.

<img src="docs/images/eng-main.png" width="240" alt="Unités métriques"> <img src="docs/images/us-main.png" width="240" alt="Unités des États-Unis"> <img src="docs/images/uk-main.png" width="240" alt="Unités du Royaume-Uni">

*De gauche à droite : métrique, États-Unis, Royaume-Uni.*

## Montres testées

La disposition s’adapte à la taille de l’écran. Ces modèles ont été compilés et vérifiés dans le simulateur Connect IQ :

| Montre | Écran | Téléchargement |
|---|---|---|
| Garmin epix (Gen 2) 47 mm | 416 × 416 | [EpixOcean-epix2.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2.prg) |
| Garmin epix Pro (Gen 2) 42 mm | 390 × 390 | [EpixOcean-epix2pro42mm.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2pro42mm.prg) |
| Garmin epix Pro (Gen 2) 47 mm | 416 × 416 | [EpixOcean-epix2pro47mm.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2pro47mm.prg) |
| Garmin epix Pro (Gen 2) 51 mm | 454 × 454 | [EpixOcean-epix2pro51mm.prg](https://github.com/steael-tech/EpixOcean/releases/latest/download/EpixOcean-epix2pro51mm.prg) |

| 390 × 390 | 416 × 416 | 454 × 454 |
|---|---|---|
| <img src="docs/images/epix2pro42mm-main.png" width="240" alt="390 × 390"> | <img src="docs/images/eng-main.png" width="240" alt="416 × 416"> | <img src="docs/images/epix2pro51mm-main.png" width="240" alt="454 × 454"> |

## Installation

1. Téléchargez dans le tableau ci-dessus le fichier `.prg` correspondant **exactement à votre modèle de montre**.
2. Connectez la montre à votre ordinateur avec un câble USB.
3. Ouvrez la mémoire de la montre et copiez le fichier `.prg` dans **`GARMIN/APPS`**.
4. Déconnectez la montre en toute sécurité.
5. Sélectionnez **Epix Ocean** parmi les cadrans de votre montre.

Pour le supprimer, effacez ce même fichier `.prg` du dossier `GARMIN/APPS`.

## Compilation depuis les sources

Installez le [SDK Connect IQ](https://developer.garmin.com/connect-iq/sdk/) et les profils des modèles souhaités. Créez votre propre clé de signature de développeur et enregistrez-la sous le nom `developer_key.der` dans le dossier du projet. Ne publiez jamais cette clé.

- Windows : `powershell -ExecutionPolicy Bypass -File build.ps1 -Device epix2`
- Linux/macOS : `./build.sh epix2`

Les ressources générées sont incluses dans le dépôt : vous pouvez compiler sans les régénérer. Pour régénérer les polices et les logos, installez Pillow et fontTools, définissez `EPIXOCEAN_FONT_DIR` sur un dossier contenant les polices indiquées dans `assets/generation.json`, puis exécutez `python3 scripts/generate_assets.py`. Exécutez ensuite `python3 scripts/generate_demo.py` pour mettre à jour la démonstration web.

## Cadrans sur mesure

Vous souhaitez un cadran personnel ? L’auteur, basé au Kazakhstan, crée **des cadrans Garmin sur commande**, avec le design et les fonctions de votre choix. Contact : [steael-tech sur GitHub](https://github.com/steael-tech).

## Auteur

Roman — [steael-tech](https://github.com/steael-tech), Kazakhstan.

## Polices

Les polices bitmap sont dérivées de Barlow Condensed, Barlow Semi Condensed et Roboto Condensed, distribuées sous la licence SIL Open Font License 1.1.

[Barlow](third-party/Barlow-OFL.txt) · [Roboto Condensed](third-party/RobotoCondensed-OFL.txt)
