# 製作你自己的主題

主題是 `~/.config/omarchy/themes` 裡的一個資料夾。它的核心是一個顏色檔案 `colors.toml`，Omarchy 會把它轉換成所有可套用主題的應用程式相對應的設定。只要你的主題放在那個資料夾裡，它就會出現在主題選擇選單中。

有三種製作方式：

- **使用 agent。** 在 agents 面板中選擇 _Vibe Studios > Theme_、從應用程式啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一個外觀、一種氛圍或一個地方。Theme Studio 會在你的 agent 處理主題時，把主題以桌面形式呈現出來。點擊桌面可以查看選單和面板，再點一次就只看桌布，你也可以自行變更任何顏色或桌布，滿意時就按下 _Apply theme_。勾選 _A full theme_ 可以取得包含主題所能包含的一切：淺色與深色、視窗圓角、間距與邊框、動畫、半透明終端機、選單、游標和標誌。_In this theme_ 會顯示一個主題包含什麼，並補上它缺少的東西，所以簡單的主題之後也能慢慢長大。
- **手動製作。** 複製一個現有主題當作基礎（可以在 `/usr/share/omarchy/themes` 裡找），然後隨心所欲地調整。
- **使用 Aether。** 內附的 Aether 應用程式讓你透過一個討喜的 GUI 來建立新主題，你可以玩轉顏色並搜尋背景。從 `Super + Alt + Space` 的應用程式格狀清單啟動它。

### colors.toml 會為哪些項目套用主題

你主要需要調整的檔案是 `colors.toml`。它定義了用來產生下列項目設定的顏色集：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 和鎖定畫面）以及 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 與其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 應用程式、應用程式圖示、輸入法和螢幕分享選擇器
- 鍵盤背光
- 多個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你要製作淺色模式主題，請在 `colors.toml` 最上方設定 `mode = "light"`。這樣它就會自動為所有應用程式配對淺色模式。（在你的主題根目錄放一個名為 `light.mode` 的空白檔案也可以。）

### 開機與登入畫面

開機時要求輸入磁碟密碼的畫面，以及登入畫面，都會以你主題的 `background` 為背景，用 `accent` 顏色繪製 Omarchy 標誌，密碼欄位使用 `foreground`，密碼錯誤時則使用 `red`。你不需要為它們額外提供任何東西，但主題可以：`splash/unlock.png` 會取代標誌的位置，`splash/shutdown.png` 則取代關機畫面的圖示。請把它們繪製成最多 320 乘 200 像素、16 色的像素圖。更大的圖會縮小到那個尺寸。放在 `colors.toml` 旁邊的 `unlock.png` 或 `preview-unlock.png` 不會被使用。在 Apple Silicon Mac 上，無論主題是什麼，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

### 啟動音效

主題可以在你登入時用聲音向你打招呼。把一個約兩秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav` 加入你的主題根目錄；超過兩秒半的部分會被截斷。啟動音效預設是關閉的，要到 _Appearance > Sounds > Startup_ 底下把它開啟，那裡也會播放目前主題的音效讓你試聽。要再聽一次，請執行 `omarchy theme startup sound play`。

### 圖示、游標、螢幕保護程式與字型

主題可以超越顏色，帶來自己的每一種項目。它們會在你的主題啟用期間顯示，而使用者自己原本挑選的內容會在切換到下一個主題時回來：

- `icons/` 存放應用程式圖示，版面安排就像[一個圖示集](39-themes.md)。
- `cursors/` 存放滑鼠游標，版面安排就像一個游標集。
- `screensaver/` 存放一個會循環播放的 `screensaver.mp4`，或一個由顯示卡繪製的 `screensaver.frag` shader。
- `fonts/` 存放用於列、選單和通知的字型。`family` 是字型的名稱，`file` 是它在資料夾裡的檔案，兩者一起挑選一個字型：對於有 `colors.toml` 的主題，是在 `shell.toml` 的 `[font]` 底下；對於有 `theme.toml` 的主題，則是在 `[shell.font]` 底下，`theme.toml` 包含整個主題並取代 `colors.toml` 的位置。終端機會保留使用者自己挑選的字型，除非 `theme.toml` 在 `[terminal]` 底下有一個 `font`。

### 為 Omarchy 沒有涵蓋的應用程式套用主題

如果你用的應用程式不在上面的清單裡，你可以透過範本自己教 Omarchy 為它套用主題。把一個檔案放到 `~/.config/omarchy/themed/`，名稱以它要產生的設定檔命名再加上 `.tpl` 副檔名，然後用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及調色盤其餘部分作為佔位符來撰寫設定。每當你切換主題時，這個檔案都會用該主題的顏色重新產生。

那個資料夾裡有一個註解完整的 `alacritty.toml.tpl.sample` 可以複製來用。它列出了你能使用的每一個變數，還有 `_strip` 與 `_rgb` 修飾符，供那些希望顏色不帶 `#` 或使用十進位 RGB 的應用程式使用。你的範本優先於 Omarchy 自己的範本，所以你也可以用這種方式覆寫內建應用程式的佈景方式。

### 發布你的主題

要分享你的主題，請把它放到公開的 git 伺服器上，像是 GitHub。然後人們就能透過 Omarchy 選單（`Super + Space`）中的 _Appearance > Theme > Install_，用那個 URL 安裝它。

把儲存庫命名為 `omarchy-[themename]-theme`，安裝後主題在主題選擇選單中就會正確地只顯示為 `[themename]`。那個 `[themename]` 會成為主題的目錄名稱，所以它有一些規則：

- 它必須以英文字母、數字或底線開頭。
- 其餘部分可以包含英文字母、數字、`.`、`_`、`+` 和 `-`。
- 大寫字母會自動為你轉成小寫。
- 其他任何東西，像是空格、引號或非英文字元，在安裝時都會被拒絕。

因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能順利安裝。

你可以透過向 [omarchy-site 儲存庫](https://github.com/omacom-io/omarchy-site) 提出 pull request，把你的主題加入[額外主題頁面](https://omarchy.org/themes/)。

### 已安裝主題可以包含什麼

安裝別人的主題應該改變的是你的桌面外觀，絕不是它執行的東西。因此 Omarchy 對這兩種主題的處理方式不同：

- **你自己撰寫的主題**放在 `~/.config/omarchy/themes`，可以包含任何你想要的東西。這是你的機器和你的檔案，Omarchy 會全數套用。
- **從別人的儲存庫安裝的主題**，透過 `omarchy theme install` 安裝的，會保留所有與顏色有關的東西，並移除少數會在你的機器上執行程式碼的檔案。

哪些東西會從已安裝主題中移除，以及原因：

| 檔案 | 為什麼會被移除 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的合成器在登入時執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機要啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

除非主題有一個 `theme.toml`，否則其他所有東西都還會完全照主題作者撰寫的方式運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、預覽圖，以及任何圖示、游標、螢幕保護程式和字型都會保留。只有被移除的東西會在你的機器上從 `colors.toml` 重新產生。所以如果你在發布主題，不要圍繞那些檔案來建構它。把同樣的外觀放到 `theme.toml` 裡，這樣每個安裝它的人都能使用。

Omarchy 區分這兩種主題的方式，是看主題內部是否有自己的 git 儲存庫，這正是 `omarchy theme install` 在 clone 時留下的東西。

## 用一個檔案包含整個主題

一個 `theme.toml` 可以包含一切：顏色、終端機的半透明程度、視窗版面、間距、圓角、陰影、動畫、標題列和相框、列、選單和面板、滑鼠游標，以及 About 裡的標誌。它還可以安排桌面上的列、dock 和圖示，而當你切換到另一個主題時，你自己的就會回來。之後就只有圖片放在它旁邊，而較舊的檔案會被忽略。它也可以包含一個主題的淺色版和深色版：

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

用 `omarchy theme mode light` 和 `omarchy theme mode dark` 在它們之間切換。[所有設定都列在這裡](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
