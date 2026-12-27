# 製作你自己的主題

主題是 `~/.config/omarchy/themes` 裡的一個資料夾。它的核心是一份色彩檔案 `colors.toml`，Omarchy 會把它轉成它所主題化的每個 app 的相符設定。只要你的主題在那個資料夾裡，它就會出現在主題選擇選單中。

有三種製作方式：

- **使用 agent。** 在 agents 面板中選擇 _Vibe Studios > Theme_，從 app 啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一種外觀、一種氛圍，或一個地方。Theme Studio 會在你的 agent 處理時，把主題繪製成一個桌面。點擊桌面可查看選單和面板，再點擊一次則只看桌布，你可以自行更改任何顏色或桌布，滿意時按下 _Apply theme_。勾選 _A full theme_，就能得到一個包含一個主題所能擁有的一切的完整主題：淺色和深色、視窗圓角、間隙和邊框、動畫、半透明終端機、選單、游標和標誌。_In this theme_ 會顯示一個主題擁有什麼，並補上它缺少的部分，所以簡單的主題日後也能成長。
- **手動製作。** 以現有的一個主題為基礎複製一份（在 `/usr/share/omarchy/themes` 裡找），然後隨心所欲地調整。
- **使用 Aether。** 內附的 Aether 應用程式讓你用一個可愛的 GUI 來建立新主題，玩轉色彩並搜尋背景。從 apps grid 以 `Super + Alt + Space` 啟動它。

### colors.toml 會主題化什麼

你必須調整的主要檔案是 `colors.toml`。它定義了用來產生下列項目設定的色彩集合：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 和鎖定畫面）和 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 和 Obsidian
- Qt apps、app 圖示、輸入法和螢幕分享選擇器
- 鍵盤背光
- 幾個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你在製作淺色模式主題，請在 `colors.toml` 頂部設定 `mode = "light"`。這樣它就會自動為所有 apps 配對淺色模式。（在你的主題根目錄放一個名為 `light.mode` 的空檔案也行。）

### 開機和登入畫面

開機時要求輸入磁碟密碼的畫面，以及登入畫面，會在你的主題的 `background` 上以其 `accent` 色繪製 Omarchy 標誌，密碼欄位使用其 `foreground`，密碼錯誤時則使用 `red`。你不需要為它們額外提供任何東西，主題的 `unlock.png` 或 `preview-unlock.png` 也不會被使用。在 Apple Silicon Mac 上，無論主題為何，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

### 啟動音效

主題可以在你登入時用聲音向你打招呼。將一個約兩秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav` 加入你的主題根目錄；超過兩秒半的部分會被切掉。啟動音效預設是關閉的，直到你在 _Appearance > Sounds > Startup_ 下開啟它為止，那裡也會播放目前主題的音效讓你試聽。若要再聽一次，執行 `omarchy theme startup sound play`。

### 圖示、游標、螢幕保護程式和字型

主題可以超越色彩，帶來它自己專屬的每一項。它們會在你的主題啟用期間顯示，人們自己挑選的內容則會隨著下一個主題回來：

- `icons/` 存放 app 圖示，排列方式如同[一個圖示集](39-themes.md)。
- `cursors/` 存放滑鼠游標，排列方式如同一個游標集。
- `screensaver/` 存放一個會循環播放的 `screensaver.mp4`，或一個供顯示卡繪製的 `screensaver.frag` shader。
- `fonts/` 存放列、選單和通知用的字型。`family`（字型的名稱）和 `file`（它在資料夾中的檔案）用來挑選一個字型：對於有 `colors.toml` 的主題，是在 `shell.toml` 的 `[font]` 之下；對於有 `theme.toml` 的主題，則是在 `[shell.font]` 之下，`theme.toml` 涵蓋整個主題並取代 `colors.toml`。終端機會保留人們挑選的字型。

### 為 Omarchy 未涵蓋的 apps 設定主題

如果你使用的 app 不在上面的清單中，你可以用範本自己教會 Omarchy 為它設定主題。在 `~/.config/omarchy/themed/` 放一個檔案，名稱以它所產生的設定為名，再加上 `.tpl` 副檔名，並使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及調色盤的其餘部分作為預留位置來撰寫該設定。每次你切換主題時，該檔案都會以該主題的色彩重新產生。

該資料夾中有一個附完整註解的 `alacritty.toml.tpl.sample` 可供複製。它列出了你可以使用的每個變數，以及供想要不帶 `#` 的色彩或十進位 RGB 色彩的 apps 使用的 `_strip` 和 `_rgb` 修飾詞。你的範本優先於 Omarchy 自己的範本，所以你也可以用這個方法來覆寫內建 app 的主題化方式。

### 分享你的主題

若要分享你的主題，請把它放到公開的 git 伺服器上，例如 GitHub。然後人們就可以在 Omarchy 選單（`Super + Space`）中使用 _Appearance > Theme > Install_，並以該 URL 來安裝它。

將 repo 命名為 `omarchy-[themename]-theme`，安裝後主題在主題選擇選單中就會正確地只顯示為 `[themename]`。該 `[themename]` 會成為主題的目錄名稱，所以它有一些規則：

- 它必須以字母、數字或底線開頭。
- 其餘部分可以包含字母、數字、`.`、`_`、`+` 和 `-`。
- 大寫字母會為你轉換為小寫。
- 其他任何東西，例如空格、引號或非英文字元，都會在安裝時被拒絕。

所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能順利安裝。

你可以透過向 [omarchy-site repo](https://github.com/omacom-io/omarchy-site) 送出 pull request，將你的主題加入[額外主題頁面](https://omarchy.org/themes/)。

### 已安裝的主題可以包含什麼

安裝別人的主題應該改變你的桌面外觀，絕不改變它執行的東西。所以 Omarchy 對這兩種主題的處理方式不同：

- **你自己撰寫的主題**，位於 `~/.config/omarchy/themes`，可以包含任何你想要的東西。這是你的機器和你的檔案，Omarchy 會套用它的全部內容。
- **從別人的 repo 安裝的主題**，使用 `omarchy theme install`，會保留所有與色彩有關的內容，並捨棄少數會在你的機器上執行程式碼的檔案。

已安裝主題中會被捨棄的檔案，以及原因：

| 檔案 | 為何會被捨棄 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的 compositor 在登入時執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

除非主題有 `theme.toml`，否則其他一切仍會完全按照主題作者撰寫的方式運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、預覽，以及任何圖示、游標、螢幕保護程式和字型都會保留。只有被捨棄的部分會在你的機器上從 `colors.toml` 重新產生。所以如果你要分享一個主題，不要圍繞那些檔案來打造它。改將相同的外觀放入 `theme.toml`，它們就能為每一位安裝它的人運作。

Omarchy 透過主題內部是否有它自己的 git repo 來區分這兩種主題，那正是 `omarchy theme install` 在 clone 時所留下的東西。

## 用一個檔案涵蓋整個主題

一個 `theme.toml` 可以涵蓋一切：色彩、終端機的半透明程度、視窗的版面配置、間隙、圓角、陰影和動畫、列、選單和面板、滑鼠游標，以及 About 中的標誌。然後只有圖片會放在它旁邊，較舊的檔案會被忽略。它也可以涵蓋主題的淺色和深色版本：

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
