# 打造你自己的主題

主題就是 `~/.config/omarchy/themes` 裡的一個資料夾。它的核心是一個色彩檔案 `colors.toml`，Omarchy 會用它為每個套用主題的應用程式產生相符的設定。只要你的主題放在那個資料夾裡，它就會出現在主題選擇選單中。

有三種製作方式：

- **使用 agent。** 在 agents 面板中選擇 _Vibe Studios > Theme_、從應用程式啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一種外觀、氛圍或地點。Theme Studio 會在 agent 工作的同時，把主題繪製成桌面。點擊桌面可以看到選單和面板，再點一次就只會看到桌布；你可以自己修改任何顏色或桌布，滿意時按下 _Apply theme_。勾選 _A full theme_，就能得到包含主題所有可能內容的完整主題：淺色與深色、視窗圓角、間距與邊框、動畫、半透明終端機、選單、游標和標誌。_In this theme_ 會顯示一個主題擁有什麼，並補上它缺少的部分，所以簡單的主題之後也能繼續擴充。
- **手動製作。** 複製一個現有主題作為基礎（可以在 `/usr/share/omarchy/themes` 中找到），然後隨心所欲地調整。
- **使用 Aether。** 內附的 Aether 應用程式讓你透過美觀的 GUI 來建立新主題、玩轉色彩並搜尋背景。從 `Super + Alt + Space` 的應用程式格狀清單啟動它。

### `colors.toml` 會套用到哪些地方

你需要調整的主要檔案是 `colors.toml`。它定義了用來產生下列設定所用的色彩集：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 和鎖定畫面）以及 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 與其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 應用程式、應用程式圖示、輸入法和螢幕分享選擇器
- 鍵盤背光
- 數個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你要製作淺色模式主題，在你的 `colors.toml` 頂部設定 `mode = "light"`。接著，它就會自動與所有應用程式的淺色模式配對。（在主題根目錄放入一個名為 `light.mode` 的空檔案也可以。）

### 開機與登入畫面

開機時要求輸入磁碟密碼的畫面，以及登入畫面，都會以你主題的 `background` 為背景，將 Omarchy 標誌繪製成主題的 `accent` 顏色，密碼欄位使用 `foreground`，密碼錯誤時使用 `red`。它們不需要額外提供任何東西，但主題可以這樣做：`splash/unlock.png` 會取代標誌的位置，而 `splash/shutdown.png` 會取代關機畫面的圖示。最多 320 x 200 像素的小圖會被視為像素藝術，並以整數倍放大；較大的圖片會以完整解析度平滑渲染（解鎖畫面最高 1920 x 1200，關機畫面最高 960 x 540）。若要讓圖片動起來，在它旁邊加入後續影格，命名為 `unlock-2.png`、`unlock-3.png` 依此類推（或 `shutdown-2.png`），最多可有 16 張相同尺寸的影格：解鎖圖片會在磁碟解鎖期間播放，關機圖片則會播放到機器關機為止。放在 `colors.toml` 旁邊的 `unlock.png` 或 `preview-unlock.png` 不會被使用。在 Apple Silicon Mac 上，無論主題為何，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

### 啟動音效

主題可以在你登入時用聲音向你打招呼。在主題根目錄加入約兩秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；超過兩秒半的部分會被切斷。啟動音效預設為關閉，直到你在 _Appearance > Sounds > Startup_ 中將它開啟為止，那裡也會播放目前主題的音效，讓你先聽聽看。若要再聽一次，執行 `omarchy theme startup sound play`。

### 圖示、游標、螢幕保護程式與字型

主題可以超越色彩，帶來屬於自己的這些東西。它們會在你的主題啟用期間顯示，而使用者先前自己選擇的內容會在切換到下一個主題時恢復：

- `icons/` 存放應用程式圖示，其排列方式如同[一套圖示集](39-themes.md)。若要使用 Omarchy 已經擁有的圖示集，改在 `theme.toml` 中命名它：在 `[icons]` 下設定 `name = "Cutout"`。兩者都有時，你的圖示會覆蓋在那套圖示集之上。
- `cursors/` 存放滑鼠游標，其排列方式如同游標集。
- `screensaver/` 存放會循環播放的 `screensaver.mp4`，或供顯示卡繪製的 `screensaver.frag` 著色器。
- `fonts/` 存放用於列、選單和通知的字型。`family` 是字型名稱，`file` 是它在資料夾中的檔案，用來挑選字型：對於有 `colors.toml` 的主題，放在 `shell.toml` 的 `[font]` 下；對於有 `theme.toml` 的主題，放在 `[shell.font]` 下，`theme.toml` 會保存整個主題並取代 `colors.toml`。終端機會保留使用者選擇的字型，除非 `theme.toml` 在 `[terminal]` 下有 `font` 設定。

### 為 Omarchy 沒有涵蓋的應用程式套用主題

如果你使用的應用程式不在上列清單中，你可以用範本自己教 Omarchy 如何為它套用主題。在 `~/.config/omarchy/themed/` 中放一個檔案，名稱為它所產生的設定檔名加上 `.tpl` 副檔名，然後使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及調色盤的其餘部分作為佔位符來撰寫設定。每次你切換主題時，該檔案都會用該主題的顏色重新產生。

該資料夾中有一個附完整註解的 `alacritty.toml.tpl.sample` 可供複製。它列出了所有可用的變數，以及供想要不帶 `#` 的顏色或十進位 RGB 色彩的應用程式使用的 `_strip` 和 `_rgb` 修飾符。你的範本優先於 Omarchy 自己的範本，所以你也可以用這種方式覆寫內建應用程式的套用主題方式。

### 分享你的主題

若要分享你的主題，把它放到公開的 git 伺服器上，例如 GitHub。接著，其他人就可以在 Omarchy 選單（`Super + Space`）中使用 _Appearance > Theme > Install_，透過該 URL 安裝它。

將儲存庫命名為 `omarchy-[themename]-theme`，安裝後主題就會在主題選擇選單中正確顯示為單純的 `[themename]`。該 `[themename]` 會成為主題的目錄名稱，因此它有以下規則：

- 必須以字母、數字或底線開頭。
- 其餘部分可以包含字母、數字、`.`、`_`、`+` 和 `-`。
- 大寫字母會自動為你轉換為小寫。
- 任何其他字元，例如空格、引號或非英文字元，都會在安裝時被拒絕。

因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能順利安裝。

你可以透過向 [omarchy-site 儲存庫](https://github.com/omacom-io/omarchy-site) 傳送 pull request，讓你的主題加入[額外主題頁面](https://omarchy.org/themes/)。

### 已安裝主題可以包含什麼

安裝別人的主題應該只改變你的桌面外觀，絕不改變它執行什麼。因此 Omarchy 對這兩種主題的處理方式不同：

- **你自己撰寫的主題**放在 `~/.config/omarchy/themes` 中，可以包含任何你想要的東西。這是你的機器和你的檔案，Omarchy 會套用它的全部內容。
- **從別人儲存庫安裝的主題**，使用 `omarchy theme install` 安裝，會保留所有與色彩相關的內容，並移除少數會在你的機器上執行程式碼的檔案。

已安裝主題中會被移除的檔案及其原因：

| 檔案 | 被移除的原因 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的合成器會在登入時執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機要啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

除非主題有 `theme.toml`，否則其他所有內容都會完全按照主題作者撰寫的方式運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、預覽，以及任何圖示、游標、螢幕保護程式和字型都會保留。只有被移除的部分會在你的機器上從 `colors.toml` 重新產生。因此，如果你要分享主題，不要圍繞這些檔案來打造它。改將相同的外觀放入 `theme.toml`，這樣每個安裝它的人都能使用。

Omarchy 透過主題內部是否有自己的 git 儲存庫來區分這兩種主題，這正是 `omarchy theme install` 在 clone 時留下的東西。

## 用一個檔案涵蓋整個主題

一個 `theme.toml` 可以包含所有內容：色彩、終端機的透明程度、視窗的版面配置、間距、圓角、陰影、動畫、標題列和圖片框、列、選單和面板、滑鼠游標，以及「關於」中的標誌。它也可以安排桌面上的列、dock 和圖示，而當你切換到另一個主題時，你原先的安排就會恢復。屆時只有圖片放在它旁邊，較舊的檔案會被忽略。它也可以包含主題的淺色和深色版本：

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

使用 `omarchy theme mode light` 和 `omarchy theme mode dark` 在它們之間切換。[每個設定都列在這裡](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
