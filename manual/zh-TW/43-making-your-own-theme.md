# 製作你自己的主題

主題是 `~/.config/omarchy/themes` 裡的一個資料夾。它的核心是一個色彩檔案 `colors.toml`，Omarchy 會把它轉換成所有受其主題化應用程式的對應設定。只要你的主題放在那個資料夾裡，它就會出現在主題選擇選單中。

有三種製作方式：

- **使用 agent。** 在 agents 面板中選擇 _Vibe Studios > Theme_，從應用程式啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一種外觀、一種氛圍，或一個地方。Theme Studio 會在你的 agent 處理時，將主題繪製成桌面模樣。點一下桌面可查看選單與面板，再點一下則只顯示桌布，你可以自行更改任何顏色或桌布，滿意時按下 _Apply theme_。勾選 _A full theme_，就能取得包含主題所能包含一切的完整主題：淺色與深色、視窗圓角、間距與邊框、動畫、半透明終端機、選單、游標與標誌。_In this theme_ 會顯示主題已有什麼，並補上缺少的部分，讓簡單的主題日後也能逐步擴充。
- **手動製作。** 複製一個現有主題作為基礎（可查看 `/usr/share/omarchy/themes`），然後盡情調整到你滿意為止。
- **使用 Aether。** 內附的 Aether 應用程式讓你透過美觀的 GUI 建立新主題，自由玩轉色彩並搜尋背景。按下 `Super + Alt + Space` 從應用程式格狀選單啟動它。

### `colors.toml` 會套用到哪些地方

你必須調整的主要檔案是 `colors.toml`。它定義了用來產生下列設定的一整組色彩：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 與鎖定畫面）以及 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）與 btop
- Chrome 與其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 與 Obsidian
- Qt 應用程式、應用程式圖示、輸入法與螢幕分享選擇器
- 鍵盤背光
- 數個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你要製作淺色模式主題，請在 `colors.toml` 頂端設定 `mode = "light"`。之後它就會自動為所有應用程式配對淺色模式。（在主題根目錄放一個名為 `light.mode` 的空檔案也同樣有效。）

### 開機與登入畫面

開機時要求輸入磁碟密碼的畫面，以及登入畫面，會在主題的 `background` 上以主題的 `accent` 色繪製 Omarchy 標誌，密碼欄位使用 `foreground`，密碼錯誤時使用 `red`。你不需要為它們額外提供任何東西，但主題可以選擇提供：`splash/unlock.png` 會取代標誌的位置，`splash/shutdown.png` 則會取代關機畫面的圖示。請將它們繪製成像素圖，尺寸上限為 320 乘 200 像素，最多 16 種顏色。更大的圖會被縮小到該尺寸。放在 `colors.toml` 旁邊的 `unlock.png` 或 `preview-unlock.png` 不會被使用。在 Apple Silicon Mac 上，無論使用哪個主題，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

### 啟動音效

主題可以在你登入時用音效迎接你。將一個約兩秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav` 加入主題根目錄；超過兩秒半的部分會被切掉。啟動音效預設為關閉，直到你在 _Appearance > Sounds > Startup_ 下將它開啟為止；該處也會播放目前主題的音效，讓你可以試聽。若要再次試聽，請執行 `omarchy theme startup sound play`。

### 圖示、游標、螢幕保護程式與字型

主題可以超越色彩，為每一項都帶來自己的版本。它們會在你的主題啟用時顯示，而使用者原本自行挑選的設定會在下一個主題時恢復：

- `icons/` 存放應用程式圖示，版面配置如同[圖示集](39-themes.md)。
- `cursors/` 存放滑鼠游標，版面配置如同游標集。
- `screensaver/` 存放會循環播放的 `screensaver.mp4`，或供顯示卡繪製的 `screensaver.frag` 著色器。
- `fonts/` 存放供狀態列、選單與通知使用的字型。用 `family`（字型的名稱）與 `file`（它在資料夾中的檔案）來挑選一款：對於有 `colors.toml` 的主題，寫在 `shell.toml` 的 `[font]` 底下；對於有 `theme.toml` 的主題，則寫在 `[shell.font]` 底下；`theme.toml` 涵蓋整個主題，並取代 `colors.toml`。終端機則會保留使用者自行挑選的字型。

### 為 Omarchy 未涵蓋的應用程式套用主題

如果你使用的應用程式不在上面的清單中，你可以用範本自行教會 Omarchy 為它套用主題。將一個檔案放入 `~/.config/omarchy/themed/`，檔名取自它所產生的設定檔，再加上 `.tpl` 副檔名，並使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及調色盤其餘部分作為佔位符來撰寫設定。每當你切換主題時，該檔案就會以該主題的色彩重新產生。

該資料夾中有一個附有完整註解的 `alacritty.toml.tpl.sample` 可供複製參考。它列出了所有可使用的變數，還有 `_strip` 與 `_rgb` 修飾符，供那些希望色彩不帶 `#` 或以十進位 RGB 表示的應用程式使用。你的範本優先於 Omarchy 自己的範本，所以你也可以用這種方式覆寫內建應用程式的主題化方式。

### 發布你的主題

若要分享你的主題，請將它放在公開的 git 伺服器上，例如 GitHub。之後人們就能使用該 URL，透過 Omarchy 選單（`Super + Space`）中的 _Appearance > Theme > Install_ 來安裝它。

將儲存庫命名為 `omarchy-[themename]-theme`，安裝後主題在主題選擇選單中就能正確顯示為 `[themename]`。該 `[themename]` 會成為主題的目錄名稱，因此它有一些規則：

- 它必須以字母、數字或底線開頭。
- 其餘部分可包含字母、數字、`.`、`_`、`+` 與 `-`。
- 大寫字母會自動為你轉成小寫。
- 其他任何字元，例如空格、引號或非英文字元，都會在安裝時遭到拒絕。

因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 與 `omarchy-c++-theme` 都能順利安裝。

你可以向 [omarchy-site 儲存庫](https://github.com/omacom-io/omarchy-site) 送出 pull request，將你的主題加入[額外主題頁面](https://omarchy.org/themes/)。

### 已安裝主題可以包含哪些內容

安裝別人的主題應該改變的是你的桌面外觀，絕不是它會執行什麼。因此 Omarchy 會以不同方式對待這兩種主題：

- **你自己撰寫的主題**放在 `~/.config/omarchy/themes` 中，可以包含任何你想要的內容。這是你的機器和你的檔案，Omarchy 會套用其中的一切。
- **從別人的儲存庫安裝的主題**，使用 `omarchy theme install` 安裝時，會保留所有與色彩相關的內容，並捨棄少數會在你的機器上執行程式碼的檔案。

已安裝主題會捨棄哪些檔案，以及原因：

| 檔案 | 為何會被捨棄 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的合成器在登入時會執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機要啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

除非主題有 `theme.toml`，否則其他一切仍會完全按照主題作者撰寫的方式運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、預覽，以及任何圖示、游標、螢幕保護程式與字型都會保留。只有被捨棄的部分會在你的機器上從 `colors.toml` 重新產生。因此，如果你要發布主題，不要圍繞那些檔案來打造它。改將相同的外觀放入 `theme.toml`，這樣每個安裝它的人都能使用。

Omarchy 判斷這兩種主題的方式，是看主題內部是否有自己的 git 儲存庫，也就是 `omarchy theme install` 在複製時留下的東西。

## 一個檔案涵蓋整個主題

`theme.toml` 可以涵蓋一切：色彩、終端機的半透明程度、視窗版面配置、間距、圓角、陰影、動畫、標題列與相框、狀態列、選單與面板、滑鼠游標，以及「About」中的標誌。之後只有圖片放在它旁邊，較舊的檔案會被忽略。它也可以同時包含主題的淺色與深色版本：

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
