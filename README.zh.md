[English](README.md) | [Français](README.fr.md) | [Deutsch](README.de.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.ja.md) | [한국어](README.ko.md) | **简体中文**

# Cyclone

适用于圆形 AMOLED 屏幕 Garmin 手表的深色海洋主题表盘。显示时间、日期、风况、天气、气压、心率、电池电量和通知。

Cyclone 专为钓鱼爱好者、船员、划船爱好者、游客，以及所有长时间在户外并关注风况和气压的人设计。也适合希望在同一屏幕上查看时间、天气、心率和通知的人。

**[打开交互式演示](https://steael-tech.github.io/Cyclone/demo/)** · **[前往安装](#installation)**

| 主屏幕 | 常亮屏幕 |
|---|---|
| <img src="docs/images/eng-main.png" width="320" alt="主屏幕"> | <img src="docs/images/eng-aod.png" width="320" alt="常亮屏幕"> |

常亮模式使用黑色背景和柔和的颜色，显示大号文字（默认为 CYCLONE）、不含秒数的时间，以及一行日期、心率和气压。显示元素会轻微移动，以帮助防止 AMOLED 屏幕烧屏。

*表盘图片是使用与表盘相同的图形和字体，以及示例数据生成的预览图。*

<a id="installation"></a>
## 安装

您需要一台电脑和一根支持数据传输的 Garmin USB 充电线。下载一个适用于您手表的现成文件即可，无需解压。

![Cyclone 安装示意图](docs/images/install-zh.png)

*此图为安装示意图，并非电脑截图。*

### 1. 确认手表型号

1. 在手机上打开 **Garmin Connect** 应用。
2. 点击右下角的 **更多**，然后打开 **Garmin 设备**。
3. 选择您的手表并查看其名称。
4. 查看手表包装盒或购买凭证，确认准确的型号和表壳尺寸。注意是否有 **Pro** 字样，以及尺寸是 **42、47 还是 51 mm**。
5. 如果仍不确定型号，请长按手表上的 **MENU**（左侧中间按钮），然后选择 **系统 → 关于**。其中的信息可帮助 Garmin 客服确认您的型号。

### 2. 下载适用于您手表的文件

点击您的型号旁边的一个链接：

| 您的手表 | 下载 |
|---|---|
| Garmin epix (Gen 2) 47 mm | [下载：Cyclone-epix2.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2.prg) |
| Garmin epix Pro (Gen 2) 42 mm | [下载：Cyclone-epix2pro42mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro42mm.prg) |
| Garmin epix Pro (Gen 2) 47 mm | [下载：Cyclone-epix2pro47mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro47mm.prg) |
| Garmin epix Pro (Gen 2) 51 mm | [下载：Cyclone-epix2pro51mm.prg](https://github.com/steael-tech/Cyclone/releases/latest/download/Cyclone-epix2pro51mm.prg) |

文件会保存到您的电脑上，通常位于 **下载** 文件夹中。文件名以 **.prg** 结尾。

### 3. 将文件复制到手表

将 Garmin 数据线的一端连接到手表背面的触点，另一端连接到电脑的 USB 接口。手表触点必须保持干燥。

#### Windows

1. 打开 **文件资源管理器**：点击任务栏上的文件夹图标，或按 **Windows + E**。
2. 选择左侧的 **此电脑**。
3. 打开以您的 Garmin 手表命名的设备。
4. 如果看到 **Internal Storage** 或 **Primary**，请将其打开。然后打开 **GARMIN → APPS**。
5. 在 **下载** 文件夹中，右键点击 Cyclone 文件并选择 **复制**。
6. 返回 **GARMIN/APPS**，右键点击空白区域并选择 **粘贴**。
7. 如果看不到文件扩展名，在 Windows 11 的文件资源管理器中选择 **查看 → 显示 → 文件扩展名**。在 Windows 10 中，打开 **查看** 选项卡并启用 **文件扩展名**。

#### Mac

1. 打开 **访达（Finder）**。如果手表显示在其中，请打开手表，并将下载的文件拖入 **GARMIN → APPS**。
2. 如果手表没有显示，请按照 Garmin 的建议使用 Windows 电脑：macOS 对这些手表的文件传输支持有限。
3. 该表盘上架后，您也可以通过手机上的 **Connect IQ Store** 应用安装 Cyclone。

### 4. 安全断开手表

1. **Windows：** 点击屏幕右下角显示隐藏图标的箭头。右键点击“安全删除硬件”图标，选择 **弹出 GARMIN** 或弹出您的设备。等待出现可以安全移除硬件的提示。
2. Garmin 手表可能没有弹出选项。这种情况下，请在复制完全结束后再拔下数据线。
3. **Mac：** 如果手表显示在访达中，请点击其旁边的推出图标。如果没有显示，请在复制完成后拔下数据线。
4. 拔下数据线，等待几秒钟，让手表安装表盘。

### 5. 在手表上选择 Cyclone

1. 让手表显示当前时间。
2. 长按左侧中间按钮 **MENU**。
3. 选择 **表盘**。
4. 使用 **UP** 和 **DOWN** 找到 **Cyclone**。
5. 按下 **START**（右侧上方按钮）。
6. 选择 **应用**。

### 如何更新表盘

1. 使用上面的链接下载同一型号的新文件。
2. 连接手表并打开 **GARMIN/APPS**。
3. 将新文件复制到此文件夹。如果电脑询问，请选择 **替换文件**。
4. 如果浏览器保存新文件时添加了 **(1)** 等后缀，请仅从手表中删除之前的 Cyclone 文件，然后复制新文件。
5. 安全断开手表并选择 **Cyclone**。

如果此表盘以前使用旧名称安装过，请先在电脑上备份旧的 **EpixOcean.prg** 文件，然后从 **GARMIN/APPS** 中删除 **EpixOcean.prg**，以避免出现两个副本。

### 如何删除表盘

1. 在手表上选择其他表盘：长按 **MENU**，打开 **表盘**，然后选择另一个表盘。
2. 将手表连接到电脑并打开 **GARMIN/APPS**。
3. 仅删除您复制到此处的 Cyclone 文件。请勿删除其他文件。
4. 安全断开手表。

### 如果 Cyclone 没有出现

1. 检查文件是否位于 **GARMIN/APPS** 中，而不是直接位于 **GARMIN** 或其他文件夹中。
2. 检查下载的文件是否适用于您的型号。如果文件不正确，请从手表中删除该文件，并复制正确的文件。
3. 检查文件名是否以 **.prg** 结尾，后面没有 **.zip** 或 **.txt**。您可以通过直接链接重新下载文件。
4. 确保手表上只有一个 Cyclone 文件，并且没有此表盘的旧版本。
5. 如果电脑无法识别手表，请重新连接数据线、尝试其他 USB 接口，或使用另一根支持数据传输的 Garmin 数据线。
6. 如果电脑仍然无法识别手表，请拔下数据线。在手表上长按 **MENU**，打开 **系统**，检查 **USB 模式** 是否设置为 **MTP**。然后重新连接手表。
7. 重启手表：长按 **LIGHT**（左侧上方按钮）并选择 **关机**。然后按 **LIGHT** 重新开机。
8. 如果手表显示 **IQ!** 图标，请从手表中删除 Cyclone 文件，并重新安装适用于您型号的文件。
9. 如果问题仍未解决，请通过 [GitHub](https://github.com/steael-tech/Cyclone/issues) 联系作者，并注明您的手表型号。

Garmin 官方说明：[epix (Gen 2) 手册](https://www8.garmin.com/manuals/webhelp/GUID-E5C62F3F-DCE3-4197-8CA5-E419B2A55D12/EN-US/epix_(Gen_2)_Series_OM_EN-US.pdf) · [连接 Windows](https://support.garmin.com/en-US/?faq=BAoGNOOLURAVh0AatVJiv5) · [安全断开连接](https://support.garmin.com/en-US/?faq=oboLdLIfkY8cuY6jauRem7)

## 佩戴效果

<img src="docs/images/wrist-main.jpg" width="420" alt="手腕上主屏幕的演示效果"> <img src="docs/images/wrist-aod.jpg" width="420" alt="手腕上常亮屏幕的演示效果">

*演示效果图，并非实际设备的照片。*

## 屏幕指南

<img src="docs/images/guide-zh.png" width="1000" alt="带编号的主屏幕和常亮屏幕指南">

### 风

外圈上的三角形标记显示 **风吹来的方向**。此圆环是固定的方位刻度，不是实时指南针。该标记、风速旁边的圆点以及风速数值使用相同的颜色：

| 风速 | 颜色 |
|---|---|
| 低于 3 m/s（约低于 6.7 mph） | 青绿色 |
| 3 m/s 至低于 9 m/s（约 6.7–20.1 mph） | 黄色 |
| 9 m/s 至低于 25 m/s（约 20.1–55.9 mph） | 橙色 |
| 25 m/s 及以上（约 55.9 mph 及以上） | 亮红色 |

颜色根据单位换算前的原始风速确定。风速达到 9 m/s 时，风向标记还会带有白色轮廓。

### 气压和电池

- **气压：** 橙色表示上升，红色表示下降，青绿色表示不变。图表及其下方的数值显示最长 6 小时可用历史记录中的变化。如果历史记录不足以判断趋势，指示器会显示为灰蓝色。
- **电池：** 0–20% 为红色，21–50% 为橙色，51–100% 为从橙色到青绿色的渐变。
- 传感器或天气数据不可用时，显示为 `--`。

### 通知

收到新通知时，橙色信封和通知数量会取代心形图标和心率。成功打开通知后，会恢复显示心率。通知数量增加时，信封会再次出现。数量超过 99 时显示为 `99+`。

### 操作

唤醒手表，使主屏幕处于活动状态。**长按**所需区域，手指保持不动，直到打开相应页面后再松开。短按不会打开这些页面。长按所需的时长由手表系统决定，下表中的所有区域时长相同。

| 区域 | 打开的页面 |
|---|---|
| 左下栏 | 心率；显示信封时打开通知 |
| 天气和风 | 天气 |
| 气压 | 气压 |
| 电池 | 电池 |
| 日期 | 日历 |

常亮屏幕上会禁用这些快捷功能。

## 时间上方的自定义文字

**您可以输入任意自定义文字。**

- **Garmin Connect：** 打开 **更多 → Garmin 设备**，选择您的手表，然后打开 **活动和应用程序**。打开表盘类别，选择 **Cyclone**，然后打开 **设置**。
- **Garmin Express：** 将手表连接到电脑，选择设备，然后打开 **IQ Apps**。右键点击 **Cyclone** 并选择 **设置**。
- **Connect IQ Store：** 打开 **设备 → 我的表盘 → Cyclone → 设置**。

在 **自定义文字** 中输入文字，保存并同步手表。支持拉丁字母和西里尔字母。较长的文字会自动缩小以适应屏幕。清空此字段即可恢复 **CYCLONE**。开启 **隐藏文字** 可在主屏幕和常亮屏幕上隐藏文字；关闭后会重新显示文字。

## 语言

表盘会自动跟随手表的系统语言，包括星期和方位：

- English（默认语言和备用语言）
- Русский
- Deutsch
- Français
- Español
- Italiano
- Português
- 日本語
- 한국어
- 简体中文

如果手表使用其他语言，表盘将显示英语。

<img src="docs/images/deu-main.png" width="180" alt="Deutsch"> <img src="docs/images/fre-main.png" width="180" alt="Français"> <img src="docs/images/spa-main.png" width="180" alt="Español"> <img src="docs/images/jpn-main.png" width="180" alt="日本語"> <img src="docs/images/kor-main.png" width="180" alt="한국어"> <img src="docs/images/zhs-main.png" width="180" alt="简体中文"> <img src="docs/images/rus-main.png" width="180" alt="Русский">

## 计量单位

| 模式 | 温度 | 风速 | 气压 | 日期 |
|---|---|---|---|---|
| 公制（km/h、hPa） | °C | km/h | hPa | DD.MM（JA/KO/ZH 为 MM/DD） |
| 公制（m/s、hPa） | °C | m/s | hPa | DD.MM（JA/KO/ZH 为 MM/DD） |
| 公制（m/s、mmHg） | °C | m/s | mmHg | DD.MM（JA/KO/ZH 为 MM/DD） |
| 美国 | °F | mph | inHg | MM/DD |
| 英国 | °C | mph | hPa | DD.MM（JA/KO/ZH 为 MM/DD） |

默认情况下，表盘使用**自动**模式并读取手表的温度和速度设置。

Garmin Connect IQ 不提供手表的气压单位或日期格式设置。如果距离或速度设为英制单位，温度为华氏时使用美国单位（°F、mph、inHg、MM/DD），为摄氏时使用英国单位（°C、mph、hPa）。在公制手表设置下，将根据系统语言自动选择：简体中文、日语和韩语为 °C、m/s、hPa（日期为 MM/DD）；俄语为 °C、m/s、mmHg；英语及其他所有语言为 °C、km/h、hPa。

如需固定单位，请在 Garmin Connect 或 Connect IQ 应用中打开表盘设置并选择**计量单位**。手动安装表盘时是否支持设置取决于 Garmin 应用。

温度带有度数符号，气压不显示单位标签，风速始终带有单位。

<img src="docs/images/eng-main.png" width="240" alt="公制单位"> <img src="docs/images/us-main.png" width="240" alt="美国单位"> <img src="docs/images/uk-main.png" width="240" alt="英国单位">

*从左到右：公制（°C、km/h、hPa）、美国、英国。*

## 支持的手表

布局会根据屏幕尺寸缩放。此表盘支持以下型号。下载链接位于 [安装](#installation) 部分。

| 手表 | 屏幕 |
| --- | --- |
| Garmin epix (Gen 2) 47 mm | 416 × 416 |
| Garmin epix Pro (Gen 2) 42 mm | 390 × 390 |
| Garmin epix Pro (Gen 2) 47 mm | 416 × 416 |
| Garmin epix Pro (Gen 2) 51 mm | 454 × 454 |

| 390 × 390 | 416 × 416 | 454 × 454 |
|---|---|---|
| <img src="docs/images/epix2pro42mm-main.png" width="240" alt="390 × 390"> | <img src="docs/images/zhs-main.png" width="240" alt="416 × 416"> | <img src="docs/images/epix2pro51mm-main.png" width="240" alt="454 × 454"> |

## 开发者：从源代码构建

安装 [Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/) 和所需型号的设备配置文件。创建您自己的开发者签名密钥，并以 `developer_key.der` 为名保存在项目目录中。切勿公开此密钥。

- Windows: `powershell -ExecutionPolicy Bypass -File build.ps1 -Device epix2`
- Linux/macOS: `./build.sh epix2`

仓库中已包含生成的资源，因此无需重新生成即可构建。如需重新生成字体，请安装 Pillow 和 fontTools，将 `CYCLONE_FONT_DIR` 设置为包含 `assets/generation.json` 中所列字体的目录，然后运行 `python3 scripts/generate_assets.py`。之后运行 `python3 scripts/generate_demo.py` 以更新网页演示。

## 作者

Roman — [steael-tech](https://github.com/steael-tech)，哈萨克斯坦。

想要专属于您的表盘吗？作者提供 **Garmin 表盘定制**，可采用您想要的任何设计并添加所需功能。联系方式：[GitHub 上的 steael-tech](https://github.com/steael-tech)。

## 字体

位图字体基于 Barlow Condensed、Barlow Semi Condensed、Roboto Condensed、Montserrat 和 Noto Sans CJK 制作，这些字体依据 SIL Open Font License 1.1 发布。

[Barlow](third-party/Barlow-OFL.txt) · [Roboto Condensed](third-party/RobotoCondensed-OFL.txt) · [Liberation Sans](third-party/LiberationSans-OFL.txt) · [Montserrat](third-party/Montserrat-OFL.txt) · [Noto Sans CJK](third-party/NotoSansCJK-OFL.txt)
