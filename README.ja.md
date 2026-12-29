[English](README.md) | [Français](README.fr.md) | [Deutsch](README.de.md) | [Español](README.es.md) | [Русский](README.ru.md) | **日本語** | [한국어](README.ko.md) | [简体中文](README.zh.md)

# Cyclone

丸型AMOLEDディスプレイを搭載したGarminウォッチ用の、暗い海をイメージしたウォッチフェイスです。時刻、日付、風、天気、気圧、心拍数、バッテリー残量、通知を表示します。

Cycloneは、釣りをする人、船乗り、ボートを楽しむ人、旅行者など、屋外で過ごす時間が長く、風や気圧に注意を払うすべての人のために設計されています。時刻や天気と同じ画面で心拍数や通知も確認したい人にも適しています。

**[インタラクティブデモを開く](https://steael-tech.github.io/Cyclone/demo/)** · **[インストール手順へ](#installation)**

| メイン画面 | 常時表示画面 |
|---|---|
| <img src="docs/images/eng-main.png" width="320" alt="メイン画面"> | <img src="docs/images/eng-aod.png" width="320" alt="常時表示画面"> |

常時表示モードでは、黒い背景に控えめな色で、大きなテキスト（初期設定はCYCLONE）、秒なしの時刻、日付・心拍数・気圧の行を表示します。AMOLEDディスプレイの焼き付きを防ぐため、表示要素がわずかに移動します。

*ウォッチフェイスの画像は、実際のウォッチフェイスと同じグラフィックとフォントを使用し、サンプルデータで作成したプレビューです。*

<a id="installation"></a>
## インストール

パソコンと、データ転送に対応したGarminのUSB充電ケーブルが必要です。お使いのウォッチ用の完成したファイルを1つダウンロードしてください。解凍は不要です。

![Cycloneのインストール手順図](docs/images/install-ja.png)

*インストール手順の図です。パソコンのスクリーンショットではありません。*

### 1. ウォッチのモデルを確認する

1. スマートフォンで **Garmin Connect** アプリを開きます。
2. 右下の **詳細** をタップし、**Garminデバイス** を開きます。
3. お使いのウォッチを選択し、名前を確認します。
4. ウォッチの箱または購入時のレシートで、正確なモデルとケースサイズを確認します。**Pro** の表記と、**42、47、51 mm** のサイズを確認してください。
5. それでもモデルがわからない場合は、ウォッチの **MENU**（左側の中央ボタン）を長押しし、**システム → デバイス情報** を選択します。ここに表示される情報をもとに、Garminサポートがモデルを特定できます。

### 2. お使いのウォッチ用のファイルをダウンロードする

お使いのモデルの横にあるリンクを1つクリックします。

| お使いのウォッチ | ダウンロード |
|---|---|
| Garmin epix (Gen 2) 47 mm | [ダウンロード：Cyclone-epix2.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2.prg) |
| Garmin epix Pro (Gen 2) 42 mm | [ダウンロード：Cyclone-epix2pro42mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro42mm.prg) |
| Garmin epix Pro (Gen 2) 47 mm | [ダウンロード：Cyclone-epix2pro47mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro47mm.prg) |
| Garmin epix Pro (Gen 2) 51 mm | [ダウンロード：Cyclone-epix2pro51mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro51mm.prg) |

ファイルはパソコンの通常 **ダウンロード** フォルダーに保存されます。ファイル名の末尾は **.prg** です。

### 3. ファイルをウォッチにコピーする

Garminケーブルの一方をウォッチ背面の端子に、もう一方をパソコンのUSBポートに接続します。ウォッチの端子は乾いた状態にしてください。

#### Windows

1. **エクスプローラー** を開きます。タスクバーのフォルダーアイコンをクリックするか、**Windows + E** を押します。
2. 左側の **PC** を選択します。
3. Garminウォッチの名前が付いたデバイスを開きます。
4. **Internal Storage** または **Primary** が表示された場合は開き、**GARMIN → APPS** を開きます。
5. **ダウンロード** フォルダーでCycloneのファイルを右クリックし、**コピー** を選択します。
6. **GARMIN/APPS** に戻り、空いている場所を右クリックして **貼り付け** を選択します。
7. ファイル名の末尾が表示されない場合は、Windows 11のエクスプローラーで **表示 → 表示 → ファイル名拡張子** を選択します。Windows 10では **表示** タブを開き、**ファイル名拡張子** を有効にします。

#### Mac

1. **Finder** を開きます。ウォッチが表示されている場合は開き、ダウンロードしたファイルを **GARMIN → APPS** にドラッグします。
2. ウォッチが表示されない場合は、Garminの推奨に従ってWindowsパソコンを使用してください。macOSでは、これらのウォッチへのファイル転送のサポートが限られています。
3. ストアで公開された後は、スマートフォンの **Connect IQ Store** アプリからCycloneをインストールすることもできます。

### 4. ウォッチを安全に取り外す

1. **Windows：** 画面右下の隠れているインジケーターを表示する矢印をクリックします。「ハードウェアの安全な取り外し」アイコンを右クリックし、**GARMINの取り出し** またはお使いのデバイスの取り出しを選択します。安全に取り外せるというメッセージが表示されるまで待ちます。
2. Garminウォッチでは、取り出しの項目が表示されないことがあります。その場合は、コピーが完全に終了してからケーブルを抜いてください。
3. **Mac：** Finderにウォッチが表示されている場合は、その横の取り出しアイコンをクリックします。表示されていない場合は、コピーが終了してからケーブルを抜きます。
4. ケーブルを抜き、ウォッチにウォッチフェイスがインストールされるまで数秒待ちます。

### 5. ウォッチでCycloneを選択する

1. ウォッチに現在の時刻を表示します。
2. 左側の中央ボタン **MENU** を長押しします。
3. **ウォッチフェイス** を選択します。
4. **UP** と **DOWN** で **Cyclone** を探します。
5. **START**（右側の上ボタン）を押します。
6. **適用** を選択します。

### ウォッチフェイスを更新する

1. 上のリンクから、同じモデル用の新しいファイルをダウンロードします。
2. ウォッチを接続し、**GARMIN/APPS** を開きます。
3. 新しいファイルをこのフォルダーにコピーし、パソコンに確認が表示されたら **ファイルを置き換える** を選択します。
4. ブラウザーが **(1)** などの文字を付けて新しいファイルを保存した場合は、ウォッチから以前のCycloneファイルだけを削除し、新しいファイルをコピーします。
5. ウォッチを安全に取り外し、**Cyclone** を選択します。

以前の名前でこのウォッチフェイスをインストールしていた場合は、古い **EpixOcean.prg** のコピーをパソコンに保存し、重複を避けるため **GARMIN/APPS** から **EpixOcean.prg** を削除してください。

### ウォッチフェイスを削除する

1. ウォッチで別のウォッチフェイスを選択します。**MENU** を長押しし、**ウォッチフェイス** を開いて別のものを選択します。
2. ウォッチをパソコンに接続し、**GARMIN/APPS** を開きます。
3. そこにコピーしたCycloneのファイルだけを削除します。他のファイルは削除しないでください。
4. ウォッチを安全に取り外します。

### Cycloneが表示されない場合

1. ファイルが **GARMIN** の直下や他のフォルダーではなく、**GARMIN/APPS** にあることを確認します。
2. お使いのモデル用のファイルをダウンロードしたことを確認します。間違っている場合は、そのファイルをウォッチから削除し、正しいファイルをコピーします。
3. ファイル名の末尾が **.prg** で、その後に **.zip** や **.txt** が付いていないことを確認します。直接リンクからもう一度ダウンロードしてください。
4. ウォッチにCycloneのファイルが1つだけあり、このウォッチフェイスの以前のバージョンがないことを確認します。
5. パソコンがウォッチを認識しない場合は、ケーブルを接続し直すか、別のUSBポートまたはデータ転送対応の別のGarminケーブルを試してください。
6. それでも認識されない場合は、ケーブルを抜きます。ウォッチで **MENU** を長押しし、**システム** を開いて **USBモード** が **MTP** になっていることを確認します。その後、ウォッチを再接続します。
7. ウォッチを再起動します。**LIGHT**（左側の上ボタン）を長押しし、**電源オフ** を選択します。その後、**LIGHT** を押して電源を入れます。
8. ウォッチに **IQ!** アイコンが表示された場合は、ウォッチからCycloneのファイルを削除し、お使いのモデル用のファイルを再インストールします。
9. 解決しない場合は、[GitHub](https://github.com/steael-tech/Cyclone/issues) から作者に連絡し、ウォッチのモデルをお知らせください。

Garmin公式の説明：[epix (Gen 2) マニュアル](https://www8.garmin.com/manuals/webhelp/GUID-E5C62F3F-DCE3-4197-8CA5-E419B2A55D12/EN-US/epix_(Gen_2)_Series_OM_EN-US.pdf) · [Windowsへの接続](https://support.garmin.com/en-US/?faq=BAoGNOOLURAVh0AatVJiv5) · [安全な取り外し](https://support.garmin.com/en-US/?faq=oboLdLIfkY8cuY6jauRem7)

## 腕に装着したイメージ

<img src="docs/images/wrist-main.jpg" width="420" alt="腕に装着したメイン画面のデモ画像"> <img src="docs/images/wrist-aod.jpg" width="420" alt="腕に装着した常時表示画面のデモ画像">

*デモ用のイメージであり、実際のデバイスの写真ではありません。*

## 画面ガイド

<img src="docs/images/guide-ja.png" width="1000" alt="メイン画面と常時表示画面の番号付きガイド">

### 風

外側のリングにある三角形のマーカーは、**風が吹いてくる方向** を示します。このリングは固定の方位目盛りであり、リアルタイムのコンパスではありません。マーカー、風速の横の点、風速の値は同じ色で表示されます。

| 風速 | 色 |
|---|---|
| 3 m/s未満（約6.7 mph未満） | ターコイズ |
| 3 m/s以上9 m/s未満（約6.7–20.1 mph） | 黄色 |
| 9 m/s以上25 m/s未満（約20.1–55.9 mph） | オレンジ |
| 25 m/s以上（約55.9 mph以上） | 明るい赤 |

色は単位変換前の風速から決まります。9 m/s以上では、風向マーカーに白い縁取りも付きます。

### 気圧とバッテリー

- **気圧：** オレンジは上昇、赤は下降、ターコイズは変化なしを示します。グラフとその下の値は、利用可能な最大6時間の履歴における変化を示します。傾向を判断するのに十分な履歴がない場合、インジケーターはグレーブルーになります。
- **バッテリー：** 0–20%は赤、21–50%はオレンジ、51–100%はオレンジからターコイズへのグラデーションです。
- センサーまたは天気のデータを取得できない場合は、`--` と表示されます。

### 通知

新しい通知が届くと、ハートと心拍数の代わりにオレンジの封筒と通知件数が表示されます。通知を正常に開くと、心拍数の表示に戻ります。通知件数が増えると、封筒が再び表示されます。99件を超えると `99+` と表示されます。

### 操作

ウォッチを起動してメイン画面を表示します。目的の項目を **長押し** し、対応する画面が開くまで指を動かさずに待ち、それから離します。短くタップしてもこれらの画面は開きません。長押しの時間はウォッチのシステムによって決まり、以下のすべての項目で同じです。

| 領域 | 開く画面 |
|---|---|
| 左下の列 | 心拍数、封筒が表示されている場合は通知 |
| 天気と風 | 天気 |
| 気圧 | 気圧 |
| バッテリー | バッテリー |
| 日付 | カレンダー |

常時表示画面では、これらのショートカットは無効です。

## 時刻の上に表示するカスタムテキスト

**好きなテキストを入力できます。**

- **Garmin Connect：** **詳細 → Garminデバイス** を開き、ウォッチを選択して **アクティビティとアプリ** を開きます。ウォッチフェイスのカテゴリーを開き、**Cyclone** を選択して **設定** を開きます。
- **Garmin Express：** ウォッチをパソコンに接続し、デバイスを選択して **IQ Apps** を開きます。**Cyclone** を右クリックし、**設定** を選択します。
- **Connect IQ Store：** **デバイス → マイウォッチフェイス → Cyclone → 設定** を開きます。

**カスタムテキスト** にテキストを入力し、保存してウォッチを同期します。ラテン文字とキリル文字に対応しています。長いテキストは収まるように自動的に縮小されます。入力欄を空にすると **CYCLONE** に戻ります。**テキストを非表示** をオンにするとメイン画面と常時表示画面の両方でテキストが隠れ、オフにすると再び表示されます。

## 言語

ウォッチフェイスは、曜日や方位を含め、ウォッチのシステム言語に自動的に従います。

- English（初期設定およびフォールバック）
- Русский
- Deutsch
- Français
- Español
- Italiano
- Português
- 日本語
- 한국어
- 简体中文

ウォッチが他の言語に設定されている場合、ウォッチフェイスは英語で表示されます。

<img src="docs/images/deu-main.png" width="180" alt="Deutsch"> <img src="docs/images/fre-main.png" width="180" alt="Français"> <img src="docs/images/spa-main.png" width="180" alt="Español"> <img src="docs/images/jpn-main.png" width="180" alt="日本語"> <img src="docs/images/kor-main.png" width="180" alt="한국어"> <img src="docs/images/zhs-main.png" width="180" alt="简体中文"> <img src="docs/images/rus-main.png" width="180" alt="Русский">

## 測定単位

| モード | 気温 | 風速 | 気圧 | 日付 |
|---|---|---|---|---|
| メートル法（km/h、hPa） | °C | km/h | hPa | DD.MM（JA/KO/ZHはMM/DD） |
| メートル法（m/s、hPa） | °C | m/s | hPa | DD.MM（JA/KO/ZHはMM/DD） |
| メートル法（m/s、mmHg） | °C | m/s | mmHg | DD.MM（JA/KO/ZHはMM/DD） |
| 米国 | °F | mph | inHg | MM/DD |
| 英国 | °C | mph | hPa | DD.MM（JA/KO/ZHはMM/DD） |

初期設定では**自動**モードになり、ウォッチの気温と速度の設定を読み取ります。

Garmin Connect IQではウォッチの気圧単位や日付形式の設定を取得できません。距離または速度がヤード・ポンド法の場合、気温が華氏なら米国単位（°F、mph、inHg、MM/DD）、摂氏なら英国単位（°C、mph、hPa）を使用します。メートル法の場合はシステム言語に応じて自動的に選択されます：日本語・韓国語・簡体字中国語は°C・m/s・hPa（日付はMM/DD）、ロシア語は°C・m/s・mmHg、英語およびその他の言語は°C・km/h・hPaです。

固定の単位を選ぶには、Garmin ConnectまたはConnect IQアプリでウォッチフェイスの設定を開き、**測定単位**から選択してください。手動インストール時の設定の可否はGarminアプリに依存します。

気温には度記号が付き、気圧は単位ラベルなし、風速は常に単位付きで表示されます。

<img src="docs/images/eng-main.png" width="240" alt="メートル法"> <img src="docs/images/us-main.png" width="240" alt="米国単位"> <img src="docs/images/uk-main.png" width="240" alt="英国単位">

*左から順に：メートル法（°C、km/h、hPa）、米国、英国。*

## 対応ウォッチ

レイアウトは画面サイズに合わせて調整されます。このウォッチフェイスは以下のモデルに対応しています。ダウンロードリンクは [インストール](#installation) のセクションにあります。

| ウォッチ | 画面 |
| --- | --- |
| Garmin epix (Gen 2) 47 mm | 416 × 416 |
| Garmin epix Pro (Gen 2) 42 mm | 390 × 390 |
| Garmin epix Pro (Gen 2) 47 mm | 416 × 416 |
| Garmin epix Pro (Gen 2) 51 mm | 454 × 454 |

| 390 × 390 | 416 × 416 | 454 × 454 |
|---|---|---|
| <img src="docs/images/epix2pro42mm-main.png" width="240" alt="390 × 390"> | <img src="docs/images/jpn-main.png" width="240" alt="416 × 416"> | <img src="docs/images/epix2pro51mm-main.png" width="240" alt="454 × 454"> |

## 開発者向け：ソースからのビルド

[Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/) と、必要なモデルのデバイスプロファイルをインストールします。自分の開発者用署名キーを作成し、プロジェクトフォルダーに `developer_key.der` として保存します。このキーは絶対に公開しないでください。

- Windows: `powershell -ExecutionPolicy Bypass -File build.ps1 -Device epix2`
- Linux/macOS: `./build.sh epix2`

生成済みのリソースがリポジトリに含まれているため、再生成せずにビルドできます。フォントを再生成するには、PillowとfontToolsをインストールし、`assets/generation.json` に記載されたフォントがあるフォルダーを `CYCLONE_FONT_DIR` に設定して、`python3 scripts/generate_assets.py` を実行します。その後、`python3 scripts/generate_demo.py` を実行してウェブデモを更新します。

## 作者

Roman — [steael-tech](https://github.com/steael-tech)、カザフスタン。

自分だけのウォッチフェイスをご希望ですか？作者は、お好みのデザインと必要な機能を備えた **Garminウォッチフェイスのオーダーメイド** に対応しています。お問い合わせ：[GitHubのsteael-tech](https://github.com/steael-tech)。

## フォント

ビットマップフォントは、SIL Open Font License 1.1で配布されているBarlow Condensed、Barlow Semi Condensed、Roboto Condensed、Montserrat、Noto Sans CJKをもとに作成されています。

[Barlow](third-party/Barlow-OFL.txt) · [Roboto Condensed](third-party/RobotoCondensed-OFL.txt) · [Liberation Sans](third-party/LiberationSans-OFL.txt) · [Montserrat](third-party/Montserrat-OFL.txt) · [Noto Sans CJK](third-party/NotoSansCJK-OFL.txt)
