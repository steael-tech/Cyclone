[English](README.md) | **Français** | [Deutsch](README.de.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.ja.md) | [한국어](README.ko.md) | [简体中文](README.zh.md)

# Cyclone

Un cadran sombre inspiré de l’océan pour les montres Garmin à écran AMOLED rond. Il affiche l’heure, la date, le vent, la météo, la pression atmosphérique, la fréquence cardiaque, le niveau de batterie et les notifications.

Cyclone s’adresse aux pêcheurs, aux marins, aux plaisanciers, aux touristes et à toutes les personnes qui passent beaucoup de temps à l’extérieur et surveillent le vent et la pression atmosphérique. Il convient également à ceux qui souhaitent consulter leur fréquence cardiaque et leurs notifications sur le même écran que l’heure et la météo.

**[Ouvrir la démonstration interactive](https://steael-tech.github.io/Cyclone/demo/)** · **[Aller à l’installation](#installation)**

| Écran principal | Écran atténué |
|---|---|
| <img src="docs/images/eng-main.png" width="320" alt="Écran principal"> | <img src="docs/images/eng-aod.png" width="320" alt="Écran atténué"> |

L’écran atténué est utilisé en mode toujours actif. Sur un fond noir, il affiche en couleurs tamisées le texte CYCLONE en grand par défaut, l’heure sans les secondes et une ligne indiquant la date, la fréquence cardiaque et la pression. Ses éléments se décalent légèrement pour aider à protéger l’écran AMOLED contre le marquage.

*Les images du cadran sont des aperçus générés avec des données de démonstration, en utilisant les mêmes ressources graphiques et polices que le cadran.*

<a id="installation"></a>
## Installation

Vous avez besoin d’un ordinateur et d’un câble USB Garmin permettant le transfert de données. Téléchargez un seul fichier prêt à l’emploi pour votre montre. Il n’y a rien à décompresser.

![Schéma d’installation de Cyclone](docs/images/install-fr.png)

*Schéma d’installation, et non une capture d’écran d’un ordinateur.*

### 1. Identifiez votre modèle de montre

1. Ouvrez l’application **Garmin Connect** sur votre téléphone.
2. Appuyez sur **Plus** en bas à droite, puis ouvrez **Appareils Garmin**.
3. Sélectionnez votre montre et regardez son nom.
4. Vérifiez le modèle exact et la taille du boîtier sur la boîte de la montre ou sur votre facture. Regardez si le nom contient **Pro** et quelle taille est indiquée : **42, 47 ou 51 mm**.
5. Si vous ne connaissez toujours pas le modèle, maintenez **MENU** (bouton du milieu à gauche) sur la montre et sélectionnez **Système → Infos produit**. Ces informations aideront l’assistance Garmin à identifier votre modèle.

### 2. Téléchargez le fichier pour votre montre

Cliquez sur un seul lien, en face de votre modèle :

| Votre montre | Téléchargement |
|---|---|
| Garmin epix (Gen 2) 47 mm | [Télécharger: Cyclone-epix2.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2.prg) |
| Garmin epix Pro (Gen 2) 42 mm | [Télécharger: Cyclone-epix2pro42mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro42mm.prg) |
| Garmin epix Pro (Gen 2) 47 mm | [Télécharger: Cyclone-epix2pro47mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro47mm.prg) |
| Garmin epix Pro (Gen 2) 51 mm | [Télécharger: Cyclone-epix2pro51mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro51mm.prg) |

Le fichier est enregistré sur votre ordinateur, généralement dans le dossier **Téléchargements**. Son nom se termine par **.prg**.

### 3. Copiez le fichier sur la montre

Branchez une extrémité du câble Garmin aux contacts situés au dos de la montre et l’autre à un port USB de l’ordinateur. Les contacts de la montre doivent être secs.

#### Windows

1. Ouvrez l’**Explorateur de fichiers** : cliquez sur l’icône de dossier dans la barre des tâches ou appuyez sur **Windows + E**.
2. Sélectionnez **Ce PC** à gauche.
3. Ouvrez l’appareil portant le nom de votre montre Garmin.
4. Si vous voyez **Internal Storage** ou **Primary**, ouvrez ce dossier. Ouvrez ensuite **GARMIN → APPS**.
5. Dans **Téléchargements**, faites un clic droit sur le fichier Cyclone et sélectionnez **Copier**.
6. Revenez dans **GARMIN/APPS**, faites un clic droit dans une zone vide et sélectionnez **Coller**.
7. Si la fin du nom du fichier n’est pas visible, sous Windows 11 sélectionnez **Affichage → Afficher → Extensions de noms de fichiers** dans l’Explorateur. Sous Windows 10, ouvrez l’onglet **Affichage** et cochez **Extensions de noms de fichiers**.

#### Mac

1. Ouvrez le **Finder**. Si la montre y apparaît, ouvrez-la et faites glisser le fichier téléchargé dans **GARMIN → APPS**.
2. Si la montre n’apparaît pas, utilisez un ordinateur Windows, comme le recommande Garmin : macOS prend en charge de façon limitée le transfert de fichiers vers ces montres.
3. Vous pouvez aussi installer Cyclone avec l’application **Connect IQ Store** sur un téléphone, lorsque le cadran sera disponible dans cette boutique.

### 4. Déconnectez la montre en toute sécurité

1. **Windows :** cliquez sur la flèche des icônes masquées en bas à droite de l’écran. Faites un clic droit sur l’icône de retrait sécurisé du matériel et sélectionnez **Éjecter GARMIN** ou l’éjection de votre appareil. Attendez le message indiquant que le matériel peut être retiré.
2. Certains appareils Garmin ne proposent pas d’option d’éjection. Dans ce cas, débranchez le câble uniquement lorsque la copie est complètement terminée.
3. **Mac :** si la montre apparaît dans le Finder, cliquez sur l’icône d’éjection à côté d’elle. Sinon, débranchez le câble après la fin de la copie.
4. Débranchez le câble et attendez quelques secondes que la montre installe le cadran.

### 5. Sélectionnez Cyclone sur la montre

1. Affichez l’heure actuelle sur votre montre.
2. Maintenez **MENU**, le bouton du milieu à gauche.
3. Sélectionnez **Cadran de montre**.
4. Utilisez **UP** et **DOWN** pour trouver **Cyclone**.
5. Appuyez sur **START** (bouton supérieur à droite).
6. Sélectionnez **Appliquer**.

### Comment mettre à jour le cadran

1. Téléchargez le nouveau fichier pour le même modèle avec le lien ci-dessus.
2. Branchez la montre et ouvrez **GARMIN/APPS**.
3. Copiez le nouveau fichier dans ce dossier et choisissez **Remplacer le fichier** si l’ordinateur le demande.
4. Si le navigateur a ajouté, par exemple, **(1)** au nom du nouveau fichier, supprimez de la montre uniquement l’ancien fichier Cyclone, puis copiez le nouveau.
5. Déconnectez la montre en toute sécurité et sélectionnez **Cyclone**.

Si ce cadran était installé sous son ancien nom, enregistrez une copie de l’ancien fichier **EpixOcean.prg** sur l’ordinateur et supprimez **EpixOcean.prg** de **GARMIN/APPS** pour éviter les doublons.

### Comment supprimer le cadran

1. Sur la montre, maintenez **MENU**, ouvrez **Cadran de montre** et sélectionnez un autre cadran.
2. Branchez la montre à l’ordinateur et ouvrez **GARMIN/APPS**.
3. Supprimez uniquement le fichier Cyclone que vous y avez copié. Ne supprimez pas les autres fichiers.
4. Déconnectez la montre en toute sécurité.

### Si Cyclone n’apparaît pas

1. Vérifiez que le fichier se trouve bien dans **GARMIN/APPS**, et non directement dans **GARMIN** ou dans un autre dossier.
2. Vérifiez que vous avez téléchargé le fichier correspondant à votre modèle. En cas d’erreur, supprimez ce fichier de la montre et copiez le bon.
3. Vérifiez la fin du nom : elle doit être **.prg**, sans **.zip** ni **.txt** après. Téléchargez de nouveau le fichier avec le lien direct.
4. Vérifiez qu’il n’y a qu’un seul fichier Cyclone sur la montre et aucune ancienne version de ce cadran.
5. Si l’ordinateur ne détecte pas la montre, rebranchez le câble, essayez un autre port USB ou un autre câble Garmin permettant le transfert de données.
6. Si l’ordinateur ne détecte toujours pas la montre, débranchez le câble. Sur la montre, maintenez **MENU**, ouvrez **Système** et vérifiez que **Mode USB** est réglé sur **MTP**. Rebranchez ensuite la montre.
7. Redémarrez la montre : maintenez **LIGHT** (bouton supérieur à gauche) et sélectionnez **Éteindre**. Appuyez ensuite sur **LIGHT** pour rallumer la montre.
8. Si la montre affiche l’icône **IQ!**, supprimez le fichier Cyclone de la montre et réinstallez le fichier correspondant à votre modèle.
9. Si rien ne fonctionne, contactez l’auteur sur [GitHub](https://github.com/steael-tech/Cyclone/issues) en indiquant le modèle de votre montre.

Instructions officielles Garmin : [manuel epix (Gen 2)](https://www8.garmin.com/manuals/webhelp/GUID-E5C62F3F-DCE3-4197-8CA5-E419B2A55D12/FR-FR/epix_(Gen_2)_Series_OM_FR-FR.pdf) · [connexion à Windows](https://support.garmin.com/en-US/?faq=BAoGNOOLURAVh0AatVJiv5) · [déconnexion sécurisée](https://support.garmin.com/en-US/?faq=oboLdLIfkY8cuY6jauRem7).

## Au poignet

<img src="docs/images/wrist-main.jpg" width="420" alt="Visualisation de démonstration de l’écran principal au poignet"> <img src="docs/images/wrist-aod.jpg" width="420" alt="Visualisation de démonstration de l’écran atténué au poignet">

*Visualisation de démonstration, et non photographie d’un appareil réel.*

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

Lorsqu’une nouvelle notification arrive, une enveloppe orange et le nombre de notifications remplacent le cœur et la fréquence cardiaque. Une fois celles-ci ouvertes, la fréquence cardiaque réapparaît. L’enveloppe s’affiche de nouveau lorsque le nombre de notifications augmente. Au-delà de 99, le compteur indique `99+`.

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

## Texte personnalisé au-dessus de l’heure

**Vous pouvez saisir le texte de votre choix.**

- **Garmin Connect :** ouvrez **Plus → Appareils Garmin**, sélectionnez votre montre, puis **Activités et applications**. Ouvrez la catégorie des cadrans, sélectionnez **Cyclone**, puis **Paramètres**.
- **Garmin Express :** connectez votre montre à l’ordinateur, sélectionnez l’appareil et ouvrez **IQ Apps**. Cliquez avec le bouton droit sur **Cyclone** et sélectionnez **Paramètres**.
- **Connect IQ Store :** ouvrez **Appareil → Mes cadrans → Cyclone → Paramètres**.

Saisissez votre texte dans **Texte personnalisé**, enregistrez et synchronisez la montre. Les alphabets latin et cyrillique sont pris en charge. Un texte long est automatiquement réduit pour s’adapter à l’écran. Effacez le champ pour rétablir **CYCLONE**. Activez **Masquer le texte** pour masquer le texte sur l’écran principal et sur l’écran atténué ; désactivez cette option pour l’afficher à nouveau.

## Langues

Le cadran suit automatiquement la langue du système de la montre, y compris pour les jours de la semaine et les points cardinaux :

- English (langue par défaut et langue de secours)
- Русский
- Deutsch
- Français
- Español
- Italiano
- Português
- 日本語
- 한국어
- 简体中文

Si la montre utilise une autre langue, le cadran s’affiche en anglais.

<img src="docs/images/deu-main.png" width="180" alt="Deutsch"> <img src="docs/images/fre-main.png" width="180" alt="Français"> <img src="docs/images/spa-main.png" width="180" alt="Español"> <img src="docs/images/jpn-main.png" width="180" alt="日本語"> <img src="docs/images/kor-main.png" width="180" alt="한국어"> <img src="docs/images/zhs-main.png" width="180" alt="简体中文"> <img src="docs/images/rus-main.png" width="180" alt="Русский">

## Unités de mesure

| Mode | Température | Vent | Pression | Date |
|---|---|---|---|---|
| Métrique (km/h, hPa) | °C | km/h | hPa | JJ.MM (MM/JJ en JA/KO/ZH) |
| Métrique (m/s, hPa) | °C | m/s | hPa | JJ.MM (MM/JJ en JA/KO/ZH) |
| Métrique (m/s, mmHg) | °C | m/s | mmHg | JJ.MM (MM/JJ en JA/KO/ZH) |
| États-Unis | °F | mph | inHg | MM/JJ |
| Royaume-Uni | °C | mph | hPa | JJ.MM (MM/JJ en JA/KO/ZH) |

Par défaut, le cadran utilise le mode **Automatique** et lit les réglages de température et de vitesse de la montre.

Garmin Connect IQ ne fournit pas les réglages d’unité de pression ni de format de date de la montre. Si la distance ou la vitesse est en unités impériales, Cyclone utilise les unités américaines (°F, mph, inHg, MM/JJ) en Fahrenheit, et britanniques (°C, mph, hPa) en Celsius. Pour les réglages métriques, Cyclone choisit la valeur régionale selon la langue système : °C, m/s, mmHg en russe ; °C, m/s, hPa (avec MM/JJ) en japonais, coréen et chinois simplifié ; et °C, km/h, hPa en français, anglais et pour toutes les autres langues.

Pour choisir un jeu fixe, ouvrez les réglages du cadran dans Garmin Connect ou l’application Connect IQ et sélectionnez **Unités de mesure**. La disponibilité de ces réglages pour une installation manuelle dépend des applications Garmin.

La température est affichée avec le symbole degré, la pression sans unité et la vitesse du vent toujours avec son unité.

<img src="docs/images/eng-main.png" width="240" alt="Unités métriques"> <img src="docs/images/us-main.png" width="240" alt="Unités américaines"> <img src="docs/images/uk-main.png" width="240" alt="Unités britanniques">

*De gauche à droite : métrique (°C, km/h, hPa), États-Unis, Royaume-Uni.*

## Montres compatibles

La disposition s’adapte à la taille de l’écran. Ce cadran est compatible avec les modèles suivants. Les liens de téléchargement se trouvent dans la section [installation](#installation).

| Montre | Écran |
| --- | --- |
| Garmin epix (Gen 2) 47 mm | 416 × 416 |
| Garmin epix Pro (Gen 2) 42 mm | 390 × 390 |
| Garmin epix Pro (Gen 2) 47 mm | 416 × 416 |
| Garmin epix Pro (Gen 2) 51 mm | 454 × 454 |

| 390 × 390 | 416 × 416 | 454 × 454 |
|---|---|---|
| <img src="docs/images/epix2pro42mm-main.png" width="240" alt="390 × 390"> | <img src="docs/images/eng-main.png" width="240" alt="416 × 416"> | <img src="docs/images/epix2pro51mm-main.png" width="240" alt="454 × 454"> |

## Pour les développeurs : compilation depuis les sources

Installez le [SDK Connect IQ](https://developer.garmin.com/connect-iq/sdk/) et les profils des modèles souhaités. Créez votre propre clé de signature de développeur et enregistrez-la sous le nom `developer_key.der` dans le dossier du projet. Ne publiez jamais cette clé.

- Windows : `powershell -ExecutionPolicy Bypass -File build.ps1 -Device epix2`
- Linux/macOS : `./build.sh epix2`

Les ressources générées sont incluses dans le dépôt : vous pouvez compiler sans les régénérer. Pour régénérer les polices, installez Pillow et fontTools, définissez `CYCLONE_FONT_DIR` sur un dossier contenant les polices indiquées dans `assets/generation.json`, puis exécutez `python3 scripts/generate_assets.py`. Exécutez ensuite `python3 scripts/generate_demo.py` pour mettre à jour la démonstration web.

## Auteur

Roman — [steael-tech](https://github.com/steael-tech), Kazakhstan.

Vous souhaitez un cadran personnel ? L’auteur, basé au Kazakhstan, crée **des cadrans Garmin sur commande**, avec le design et les fonctions de votre choix. Contact : [steael-tech sur GitHub](https://github.com/steael-tech).

## Polices

Les polices bitmap sont dérivées de Barlow Condensed, Barlow Semi Condensed, Roboto Condensed, Montserrat et Noto Sans CJK, distribuées sous la licence SIL Open Font License 1.1.

[Barlow](third-party/Barlow-OFL.txt) · [Roboto Condensed](third-party/RobotoCondensed-OFL.txt) · [Liberation Sans](third-party/LiberationSans-OFL.txt) · [Montserrat](third-party/Montserrat-OFL.txt) · [Noto Sans CJK](third-party/NotoSansCJK-OFL.txt)
