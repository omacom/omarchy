# 製作你自己的主題

主題就是 `~/.config/omarchy/themes` 裡的一個資料夾。它的核心是一個色彩檔案 `colors.toml`，Omarchy 會把它轉換成所有由它套用主題的應用程式所用的相符設定。只要你的主題放在那個資料夾裡，它就會出現在主題選擇選單中。

有三種製作方式：

- **使用 agent。** 在 agents 面板中選擇 _Vibe Studios > Theme_，從應用程式啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一個外觀、一種氛圍或一個地點。Theme Studio 會在你的 agent 處理主題時，將主題繪製成桌面。點擊桌面可以看到選單和面板，再次點擊則只顯示桌布，你可以自行更改任何顏色或桌布，滿意時按下 _Apply theme_。勾選 _A full theme_ 可以獲得一個包含主題所能擁有的一切的完整主題：淺色和深色、視窗圓角、間距和邊框、動畫、半透明終端機、選單、游標和標誌。_In this theme_ 會顯示主題擁有的內容，並補上缺少的部分，因此簡單的主題日後也可以擴充。
- **手動製作。** 複製一個現有主題作為基礎（在 `/usr/share/omarchy/themes` 中查看），然後隨心所欲地調整。
- **使用 Aether。** 內附的 Aether 應用程式讓你可以使用一個可愛的 GUI 來建立新主題，玩轉色彩並搜尋背景。從 `Super + Alt + Space` 的應用程式格線中啟動它。

### colors.toml 會為哪些項目套用主題

主要要調整的檔案是 `colors.toml`。它定義了用來產生下列項目設定的色彩集合：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 和鎖定畫面）以及 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 應用程式、應用程式圖示、輸入法和螢幕分享選擇器
- 鍵盤背光
- 數個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你要製作淺色模式主題，請在 `colors.toml` 頂部設定 `mode = "light"`。這樣它就會自動與所有應用程式的淺色模式配對。（在主題根目錄放一個名為 `light.mode` 的空檔案也可以。）

### 開機與登入畫面

開機時要求輸入磁碟密碼的畫面，以及登入畫面，會在主題的 `background` 上以主題的 `accent` 色彩繪製 Omarchy 標誌，密碼欄位使用其 `foreground`，密碼錯誤時使用 `red`。你不需要為它們額外提供任何東西，主題的 `unlock.png` 或 `preview-unlock.png` 也不會被使用。在 Apple Silicon Mac 上，無論使用什麼主題，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

### 啟動音效

主題可以在你登入時以聲音迎接你。在主題根目錄加入一個約兩秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；超過兩秒半的部分會被截斷。啟動音效預設為關閉，直到你在 _Appearance > Sounds > Startup_ 下開啟它為止，該處也會播放目前主題的音效讓你試聽。若要再次聆聽，執行 `omarchy theme startup sound play`。

### 為 Omarchy 未涵蓋的應用程式套用主題

如果你使用的應用程式不在上面的清單中，你可以用範本親自教 Omarchy 如何為它套用主題。在 `~/.config/omarchy/themed/` 中放一個檔案，名稱以它所產生的設定檔命名，再加上 `.tpl` 副檔名，並使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及調色盤的其餘部分作為預留位置來撰寫設定。每當你切換主題時，該檔案就會以該主題的色彩重新產生。

該資料夾中有一個附有完整註解的 `alacritty.toml.tpl.sample` 可供複製。它列出了所有可以使用的變數，以及供想要不含 `#` 的色彩或十進位 RGB 色彩的應用程式使用的 `_strip` 和 `_rgb` 修飾符。你的範本優先於 Omarchy 自己的範本，因此你也可以用它來覆寫內建應用程式的套用主題方式。

### 發布你的主題

若要分享你的主題，請把它放在公開的 git 伺服器上，例如 GitHub。然後其他人就可以在 Omarchy 選單（`Super + Space`）中使用 _Appearance > Theme > Install_，並以該 URL 安裝它。

將儲存庫命名為 `omarchy-[themename]-theme`，安裝後主題在主題選擇選單中就會正確顯示為 `[themename]`。該 `[themename]` 會成為主題的目錄名稱，因此它有以下規則：

- 它必須以字母、數字或底線開頭。
- 其餘部分可以包含字母、數字、`.`、`_`、`+` 和 `-`。
- 大寫字母會自動為你轉換為小寫。
- 其他任何字元，例如空格、引號或非英文字元，都會在安裝時遭到拒絕。

因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都可以順利安裝。

你可以將你的主題加入[額外主題頁面](https://omarchy.org/themes/)，方法為向 [omarchy-site 儲存庫](https://github.com/omacom-io/omarchy-site) 傳送一個 pull request。

### 已安裝主題可以包含什麼

安裝別人的主題應該改變你的桌面外觀，絕不能改變它執行的內容。因此 Omarchy 以不同方式對待這兩種主題：

- **你自己撰寫的主題**，位於 `~/.config/omarchy/themes` 中，可以包含任何你想要的內容。這是你的機器和你的檔案，Omarchy 會套用它的全部內容。
- **從別人的儲存庫安裝的主題**，使用 `omarchy theme install` 安裝，會保留所有與色彩相關的內容，並捨棄少數會在你的機器上執行程式碼的檔案。

哪些內容會從已安裝主題中被捨棄，以及原因：

| 檔案 | 為何被捨棄 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的 compositor 在登入時執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機要啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

除非主題有 `theme.toml`，否則其他所有內容都會完全按照主題作者撰寫的方式運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和預覽都會保留。只有被捨棄的內容會在你的機器上從 `colors.toml` 重新產生。因此，如果你要發布主題，不要圍繞這些檔案來打造它。改為把相同的外觀放在 `theme.toml` 中，這樣所有安裝它的人都能使用。

Omarchy 藉由主題內部是否有自己的 git 儲存庫來區分這兩種主題，而這正是 `omarchy theme install` 在複製時留下的東西。

## 一個檔案涵蓋整個主題

一個 `theme.toml` 可以包含一切：色彩、終端機的透明程度、視窗的版面配置、間距、圓角、陰影和動畫、列、選單和面板、滑鼠游標，以及 About 中的標誌。然後旁邊只會放圖片，較舊的檔案會被忽略。它也可以同時包含主題的淺色和深色版本：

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
