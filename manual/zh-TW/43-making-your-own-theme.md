# 製作你自己的主題

主題是放在 `~/.config/omarchy/themes` 裡的一個資料夾。它的核心是一個色彩檔案 `colors.toml`，Omarchy 會把它轉成所有受其主題化應用程式的相符設定。只要你的主題放在那個資料夾裡，它就會出現在主題選擇選單中。

製作主題有三種方式：

- **使用 agent。** 在 agents 面板中選擇 _Vibe Studios > Theme_、從應用程式啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一個外觀、一種氛圍，或一個地方。agent 處理主題時，Theme Studio 會把主題繪製成桌面。點一下桌面可查看選單和面板，再點一下則只顯示桌布，你可以自行變更任何色彩或桌布，滿意時按下 _套用主題_。勾選 _完整主題_，就能取得包含主題所能涵蓋的一切的主題：淺色與深色、視窗圓角、間距與邊框、動畫、半透明終端機、選單、游標和標誌。_此主題的內容_ 會顯示主題已有甚麼，並補上缺少的部分，因此簡單的主題日後也能再擴充。
- **手動製作。** 複製一個現有主題作為基礎（請查看 `/usr/share/omarchy/themes`），然後隨心所欲地調整。
- **使用 Aether。** 內附的 Aether 應用程式讓你透過美觀的 GUI 建立新主題，自由調整色彩並搜尋背景。從應用程式格狀清單以 `Super + Alt + Space` 啟動它。

### colors.toml 會套用到哪些地方

你主要需要調整的檔案是 `colors.toml`。它定義的色彩集會用來產生下列項目的設定：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 與鎖定畫面）和 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）與 btop
- Chrome 與其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 與 Obsidian
- Qt 應用程式、應用程式圖示、輸入法與螢幕分享選擇器
- 鍵盤背光
- 數個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

若你要製作淺色模式主題，請在 `colors.toml` 頂端設定 `mode = "light"`。接著，它就會自動與所有應用程式的淺色模式配對。（在主題根目錄放入一個名為 `light.mode` 的空白檔案也可以。）

### 開機與登入畫面

開機時要求輸入磁碟密碼的畫面，以及登入畫面，會在主題的 `background` 上以主題的 `accent` 色彩繪製 Omarchy 標誌，密碼欄位使用 `foreground`，密碼錯誤時則使用 `red`。它們不需要額外附帶任何東西，但主題可以提供：`splash/unlock.png` 可取代標誌，`splash/shutdown.png` 則可取代關機畫面的圖示。寬高不超過 320 x 200 像素的小圖會被視為像素藝術，並以整數倍放大；較大的圖片會以完整解析度平滑呈現（解鎖畫面最高 1920 x 1200，關機畫面最高 960 x 540）。放在 `colors.toml` 旁邊的 `unlock.png` 或 `preview-unlock.png` 不會被使用。在 Apple Silicon Mac 上，無論使用甚麼主題，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

### 啟動音效

主題可以在你登入時以音效向你打招呼。在主題根目錄加入約兩秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；超過兩秒半的部分會被截斷。啟動音效預設為關閉，直到你在 _外觀 > 音效 > 啟動音效_ 下開啟為止；該處也會播放目前主題的音效，讓你先聽聽看。若要再聽一次，請執行 `omarchy theme startup sound play`。

### 圖示、游標、螢幕保護程式與字型

主題不只能自帶色彩，還能各自帶上這些東西。它們會在你的主題啟用期間顯示，而使用者原本自行選擇的項目，會在切換到下一個主題時恢復：

- `icons/` 存放應用程式圖示，排列方式如同[圖示集](39-themes.md)。
- `cursors/` 存放滑鼠游標，排列方式如同游標集。
- `screensaver/` 存放會循環播放的 `screensaver.mp4`，或供顯示卡繪製的 `screensaver.frag` 著色器。
- `fonts/` 存放用於列、選單與通知的字型。`family` 是字型的名稱，`file` 是它在資料夾中的檔案，兩者用來挑選字型：對於具有 `colors.toml` 的主題，放在 `shell.toml` 的 `[font]` 底下；對於具有 `theme.toml` 的主題，則放在 `[shell.font]` 底下，而 `theme.toml` 會保存整個主題並取代 `colors.toml`。終端機會保留使用者自行選擇的字型，除非 `theme.toml` 在 `[terminal]` 底下有 `font`。

### 為 Omarchy 未涵蓋的應用程式套用主題

若你使用的應用程式不在上列清單中，你可以透過範本自行教 Omarchy 為它套用主題。將檔案放入 `~/.config/omarchy/themed/`，檔名取自它所產生的設定檔，再加上 `.tpl` 副檔名，並使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及調色盤其餘色彩作為佔位符來編寫設定。每次切換主題時，該檔案都會以該主題的色彩重新產生。

該資料夾中有一個附完整註解的 `alacritty.toml.tpl.sample` 可供複製參考。它列出了所有可使用的變數，還有 `_strip` 與 `_rgb` 修飾符，供需要不帶 `#` 的色彩或十進位 RGB 色彩的應用程式使用。你的範本優先於 Omarchy 自己的範本，因此你也可以用它來覆寫內建應用程式的主題化方式。

### 發布你的主題

若要分享你的主題，請把它放到公開的 git 伺服器上，例如 GitHub。接著，其他人就能在 Omarchy 選單（`Super + Space`）的 _外觀 > 主題 > 安裝_ 中使用該 URL 安裝它。

將儲存庫命名為 `omarchy-[themename]-theme`，安裝後主題在主題選擇選單中就會正確顯示為 `[themename]`。該 `[themename]` 會成為主題的目錄名稱，因此它有以下規則：

- 開頭必須是字母、數字或底線。
- 其餘部分可包含字母、數字、`.`、`_`、`+` 與 `-`。
- 大寫字母會自動轉換為小寫。
- 其他任何字元，例如空格、引號或非英文字元，都會在安裝時被拒絕。

因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 與 `omarchy-c++-theme` 都能順利安裝。

你可以向 [omarchy-site 儲存庫](https://github.com/omacom-io/omarchy-site) 傳送 pull request，讓你的主題加入[額外主題頁面](https://omarchy.org/themes/)。

### 已安裝主題可包含的內容

安裝別人的主題應該只改變桌面的外觀，絕不能改變它執行的程式。因此 Omarchy 會以不同方式處理這兩類主題：

- **你自行撰寫的主題**放在 `~/.config/omarchy/themes` 中，可以包含任何你喜歡的東西。這是你的機器和你的檔案，Omarchy 會套用其中的一切。
- **從別人的儲存庫安裝的主題**若使用 `omarchy theme install` 安裝，會保留所有色彩相關內容，並捨棄少數會在你的機器上執行程式碼的檔案。

已安裝主題會捨棄哪些檔案，以及原因如下：

| 檔案 | 捨棄原因 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的合成器在登入時執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機要啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

除非主題具有 `theme.toml`，否則其他所有內容仍會完全按照主題作者撰寫的方式運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、預覽，以及所有圖示、游標、螢幕保護程式與字型都會保留。只有被捨棄的部分會在你的機器上從 `colors.toml` 重新產生。因此，若你要發布主題，不要圍繞這些檔案來打造它。改將相同的外觀放入 `theme.toml`，這樣所有安裝它的人都能使用。

Omarchy 區分這兩類主題的方式，是看主題內部是否有自己的 git 儲存庫，也就是 `omarchy theme install` 在複製時留下的東西。

## 用一個檔案涵蓋整個主題

`theme.toml` 可以涵蓋一切：色彩、終端機的透明程度、視窗版面配置、間距、圓角、陰影、動畫、標題列與相框、列、選單與面板、滑鼠游標，以及 About 中的標誌。它也可以安排桌面上的列、Dock 與圖示，而切換到其他主題時，你原來的安排就會恢復。屆時，旁邊只會放圖片，較舊的檔案會被忽略。它還可以同時包含主題的淺色與深色版本：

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

使用 `omarchy theme mode light` 與 `omarchy theme mode dark` 在它們之間切換。[所有設定都列在這裡](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
