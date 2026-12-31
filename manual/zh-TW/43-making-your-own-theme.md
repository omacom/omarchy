# 製作你自己的主題

主題就是 `~/.config/omarchy/themes` 裡的一個資料夾。它的核心是一個色彩檔案 `colors.toml`，Omarchy 會把它轉成它所佈景的每個應用程式都能搭配的設定。只要你的主題放在那個資料夾裡，它就會出現在主題選單中。

有三種製作方式：

- **用 agent。** 在 agents 面板中選擇 _Vibe Studios > Theme_、從應用程式啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一個外觀、一種氛圍，或一個地方。你的 agent 處理主題時，Theme Studio 會把主題畫成桌面。按一下桌面可以查看選單和面板，再按一下就只會看到桌布，你可以自己更改任何顏色或桌布，喜歡時就按下 _Apply theme_。勾選 _A full theme_，就能得到一個包含主題所能容納一切的完整主題：淺色和深色、視窗圓角、間距和邊框、動畫、半透明終端機、選單、游標和標誌。_In this theme_ 會顯示一個主題擁有什麼，並補上它缺少的東西，所以簡單的主題之後也能再擴充。
- **手動製作。** 複製一個現有主題作為基礎（可以在 `/usr/share/omarchy/themes` 裡找），然後盡情調整到你滿意為止。
- **用 Aether。** 內附的 Aether 應用程式讓你透過一個美觀的 GUI 來建立新主題，玩轉色彩並搜尋背景。按下 `Super + Alt + Space`，從應用程式格狀檢視中啟動它。

### colors.toml 會佈景什麼

你主要要調整的檔案是 `colors.toml`。它定義了用來產生下列設定的一整組顏色：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 和鎖定畫面）和 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 應用程式、應用程式圖示、輸入法和螢幕分享選擇器
- 鍵盤背光
- 數個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你要做淺色模式主題，請在 `colors.toml` 頂部設定 `mode = "light"`。接著它就會自動為所有應用程式配對淺色模式。（在主題根目錄放一個名為 `light.mode` 的空白檔案也可以。）

### 開機和登入畫面

開機時要求輸入磁碟密碼的畫面，以及登入畫面，會在主題的 `background` 上以主題的 `accent` 色繪製 Omarchy 標誌，密碼欄位使用 `foreground`，密碼錯誤時則使用 `red`。你不需要為它們額外附上任何東西，但主題可以這樣做：`splash/unlock.png` 會取代標誌的位置，而 `splash/shutdown.png` 會取代關機畫面的圖示。最大 320 x 200 像素的小圖會被視為像素圖，並以整數倍放大；較大的圖片則會以完整解析度平滑呈現（解鎖畫面最高 1920 x 1200，關機畫面最高 960 x 540）。若要讓圖片動起來，就在它旁邊加上後續影格，命名為 `unlock-2.png`、`unlock-3.png`，依此類推（或 `shutdown-2.png`），相同大小的圖片最多 16 張：解鎖圖片會在磁碟解鎖期間播放，關機圖片則會一直播放到機器關閉為止。放在 `colors.toml` 旁邊的 `unlock.png` 或 `preview-unlock.png` 不會被使用。在 Apple Silicon Mac 上，無論使用什麼主題，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

### 啟動音效

主題可以在你登入時用聲音向你打招呼。在主題根目錄加入一個約兩秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；任何超過兩秒半的部分都會被切掉。啟動音效預設是關閉的，直到你在 _Appearance > Sounds > Startup_ 下開啟為止，那裡也會播放目前主題的音效讓你試聽。若要再聽一次，請執行 `omarchy theme startup sound play`。

### 圖示、游標、螢幕保護程式和字型

主題可以超越色彩，帶上它自己的每一樣東西。使用你的主題時它們就會顯示出來，而下一個主題啟用時，人們自己挑選的內容就會回來：

- `icons/` 存放應用程式圖示，其排列方式如同[一個圖示集](39-themes.md)。
- `cursors/` 存放滑鼠游標，其排列方式如同一個游標集。
- `screensaver/` 存放一個會循環播放的 `screensaver.mp4`，或一個由顯示卡繪製的 `screensaver.frag` shader。
- `fonts/` 存放用於列、選單和通知的字型。`family`（字型名稱）和 `file`（它在資料夾中的檔案）可用來挑選字型：對於有 `colors.toml` 的主題，放在 `shell.toml` 的 `[font]` 下；對於有 `theme.toml` 的主題，則放在 `[shell.font]` 下，`theme.toml` 包含整個主題，並取代 `colors.toml` 的位置。終端機會保留人們挑選的字型，除非 `theme.toml` 在 `[terminal]` 下有一個 `font`。

### 為 Omarchy 沒有涵蓋的應用程式佈景

如果你使用的應用程式不在上面的清單中，你可以用範本自己教 Omarchy 為它佈景。在 `~/.config/omarchy/themed/` 中放一個檔案，名稱以它所產生的設定檔命名，再加上 `.tpl` 副檔名，然後使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及調色盤的其餘部分作為佔位符來撰寫設定。每當你切換主題時，該檔案就會以該主題的顏色重新產生。

該資料夾中有一個附有完整註解的 `alacritty.toml.tpl.sample` 可以複製來用。它列出了你可以使用的每個變數，還有 `_strip` 和 `_rgb` 修飾符，適用於希望顏色不要有 `#`，或希望以十進位 RGB 表示的應用程式。你的範本優先於 Omarchy 自己的範本，所以你也可以用這種方式覆寫內建應用程式的佈景方式。

### 發布你的主題

若要分享你的主題，請把它放在公開的 git 伺服器上，像是 GitHub。接著，人們就可以在 Omarchy 選單（`Super + Space`）中使用該 URL，透過 _Appearance > Theme > Install_ 來安裝它。

將儲存庫命名為 `omarchy-[themename]-theme`，安裝後主題在主題選單中就會正確地只顯示為 `[themename]`。該 `[themename]` 會成為主題的目錄名稱，所以它有以下規則：

- 它必須以字母、數字或底線開頭。
- 其餘部分可以包含字母、數字、`.`、`_`、`+` 和 `-`。
- 大寫字母會自動為你轉成小寫。
- 其他任何字元，像是空格、引號或非英文字元，都會在安裝時被拒絕。

所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都可以順利安裝。

你可以將你的主題加入[額外主題頁面](https://omarchy.org/themes/)，做法是向 [omarchy-site 儲存庫](https://github.com/omacom-io/omarchy-site) 送出 pull request。

### 已安裝的主題可以包含什麼

安裝別人的主題應該只改變你桌面的外觀，永遠不該改變它執行什麼。所以 Omarchy 會以不同的方式對待這兩種主題：

- **你自己寫的主題**，放在 `~/.config/omarchy/themes` 裡，可以包含任何你想要的東西。這是你的機器和你的檔案，Omarchy 會套用其中的一切。
- **從別人儲存庫安裝的主題**，使用 `omarchy theme install` 安裝，會保留所有與顏色有關的內容，並捨棄少數幾個會在你的機器上執行程式碼的檔案。

已安裝主題中會被捨棄的檔案及其原因：

| 檔案 | 為何會被捨棄 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的 compositor 在登入時會執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機要啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

除非主題有 `theme.toml`，否則其他一切都仍然完全按照主題作者撰寫的方式運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、預覽，以及任何圖示、游標、螢幕保護程式和字型都會保留。只有被捨棄的部分會在你的機器上從 `colors.toml` 重新產生。所以，如果你要發布主題，不要圍繞那些檔案來建構它。改把相同的外觀放進 `theme.toml` 裡，這樣每個安裝它的人都能使用。

Omarchy 區分這兩種主題的方式，是看主題內部是否有自己的 git 儲存庫，而這正是 `omarchy theme install` 在 clone 時會留下的東西。

## 用一個檔案容納整個主題

一個 `theme.toml` 可以容納一切：顏色、終端機的透明程度、視窗的版面配置、間距、圓角、陰影、動畫、標題列和相框、列、選單和面板、滑鼠游標，以及「關於」中的標誌。它也可以安排列、dock 和桌面上的圖示，當你切換到另一個主題時，你自己的安排就會回來。接著只有圖片會放在它旁邊，而較舊的檔案會被忽略。它也可以同時容納主題的淺色和深色版本：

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
