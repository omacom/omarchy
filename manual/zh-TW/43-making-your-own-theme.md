# 打造你自己的主題

主題是 `~/.config/omarchy/themes` 裡的一個資料夾。它的核心是一個色彩檔案 `colors.toml`，Omarchy 會用它為每個會套用主題的應用程式產生相應的設定。只要你的主題在那個資料夾裡，它就會出現在主題選取選單中。

有三種製作方式：

- **使用 agent。** 在 agents 面板中選擇 _Vibe Studios > Theme_、從應用程式啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一個外觀、一種氛圍，或一個地方。你的 agent 進行處理時，Theme Studio 會把主題呈現為桌面。點擊桌面可以看到沒有視窗的桌布，你也可以自行更改任何色彩或桌布，滿意後按下 _Apply theme_。
- **手動製作。** 複製一個現有主題作為基礎（請看 `/usr/share/omarchy/themes`），然後隨心所欲地調整。
- **使用 Aether。** 內附的 Aether 應用程式讓你可以用一個賞心悅目的 GUI 來建立新主題，盡情調整色彩並搜尋背景。從 `Super + Alt + Space` 的應用程式格狀檢視中啟動它。

### `colors.toml` 會套用到哪些地方

你主要需要調整的檔案是 `colors.toml`。它定義了用來為下列項目產生設定的色彩集合：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 和鎖定畫面）以及 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 應用程式、應用程式圖示、輸入法和螢幕分享選擇器
- 鍵盤背光
- 數個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你要製作淺色模式主題，請在 `colors.toml` 最上方設定 `mode = "light"`。之後它就會自動為所有應用程式配對淺色模式。（在主題的根目錄放一個名為 `light.mode` 的空檔案也可以。）

### 開機與登入畫面

開機時要求輸入磁碟密碼的畫面，以及登入畫面，會在主題的 `background` 上以主題的 `accent` 色繪製 Omarchy 標誌，密碼欄位使用它的 `foreground`，密碼錯誤時使用 `red`。你不需要為它們額外提供任何東西，主題的 `unlock.png` 或 `preview-unlock.png` 也不會被使用。在 Apple Silicon Mac 上，無論使用哪個主題，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

### 啟動音效

主題可以在你登入時用音效向你打招呼。在主題的根目錄加入一個約兩秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；超過兩秒半的部分會被切掉。啟動音效預設是關閉的，直到你在 _Appearance > Sounds > Startup_ 下開啟它為止，那裡也會播放目前主題的音效，讓你可以聽聽看。若要再聽一次，請執行 `omarchy theme startup sound play`。

### 為 Omarchy 沒涵蓋的應用程式套用主題

如果你使用的應用程式不在上面的清單中，你可以用範本自己教 Omarchy 為它套用主題。在 `~/.config/omarchy/themed/` 中放一個檔案，名稱是它所產生的設定檔名稱加上 `.tpl` 副檔名，並使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及調色盤其餘部分作為佔位符來撰寫設定。每當你切換主題時，該檔案就會以該主題的色彩重新產生。

該資料夾中有一個附有完整註解的 `alacritty.toml.tpl.sample` 可供複製。它列出了所有可用的變數，以及 `_strip` 和 `_rgb` 修飾符，適用於希望色彩不帶 `#` 或以十進位 RGB 表示的應用程式。你的範本會優先於 Omarchy 自己的範本，所以你也可以用它來覆寫內建應用程式的套用主題方式。

### 分享你的主題

若要分享你的主題，請把它放在公開的 git 伺服器上，例如 GitHub。之後其他人就可以在 Omarchy 選單（`Super + Space`）中使用 _Appearance > Theme > Install_，並透過該 URL 來安裝它。

把 repo 命名為 `omarchy-[themename]-theme`，安裝後主題在主題選取選單中就會正確地只顯示為 `[themename]`。該 `[themename]` 會成為主題的目錄名稱，所以它有以下規則：

- 它必須以字母、數字或底線開頭。
- 其餘部分可以包含字母、數字、`.`、`_`、`+` 和 `-`。
- 大寫字母會自動為你轉成小寫。
- 其他任何字元，例如空格、引號或非英文字元，都會在安裝時被拒絕。

所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都可以正常安裝。

你可以向 [omarchy-site repo](https://github.com/omacom-io/omarchy-site) 傳送 pull request，讓你的主題被加入[額外主題頁面](https://omarchy.org/themes/)。

### 已安裝主題可以包含什麼

安裝別人的主題應該只改變你的桌面外觀，絕不應該改變它執行的內容。所以 Omarchy 對這兩種主題採取不同的處理方式：

- **你自己撰寫的主題**，放在 `~/.config/omarchy/themes` 中，可以包含任何你想要的內容。這是你的機器和你的檔案，Omarchy 會套用其中的全部內容。
- **從別人的 repo 安裝的主題**，使用 `omarchy theme install` 安裝，會保留所有與色彩相關的內容，並移除少數會在你的機器上執行程式碼的檔案。

哪些內容會從已安裝主題中被移除，以及原因：

| 檔案 | 為什麼會被移除 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的合成器在登入時會執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

除非主題有 `theme.toml`，否則其他所有內容都會完全按照主題作者撰寫的方式運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和預覽都會被保留。只有被移除的內容會在你的機器上從 `colors.toml` 重新產生。所以如果你要分享主題，不要把主題建立在那些檔案之上。把相同的外觀改放到 `theme.toml` 中，這樣所有安裝它的人都可以使用。

Omarchy 會根據主題內部是否有它自己的 git repo 來區分這兩種主題，而這正是 `omarchy theme install` 在 clone 時會留下的東西。

## 一個檔案搞定整個主題

一個 `theme.toml` 可以包含所有內容：色彩、終端機的透明程度、視窗的版面配置、間隙、圓角、陰影和動畫、列、選單和面板、滑鼠游標，以及「關於」中的標誌。然後只有圖片放在它旁邊，較舊的檔案會被忽略。它也可以同時包含主題的淺色和深色版本：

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

使用 `omarchy theme mode light` 和 `omarchy theme mode dark` 在它們之間切換。[所有設定都列在這裡](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
