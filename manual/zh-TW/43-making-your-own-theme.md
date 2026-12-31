# 製作你自己的主題

主題就是 `~/.config/omarchy/themes` 裡的一個資料夾。它的核心是一份定義顏色的檔案 `colors.toml`，Omarchy 會用它為每個可套用主題的應用程式產生相符的設定。只要你的主題放在那個資料夾裡，它就會出現在主題選取選單中。

製作主題有三種方式：

- **使用 agent。** 在 agents 面板中選擇 _Vibe Studios > Theme_、從應用程式啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一種外觀、一種氛圍或一個地點。你的 agent 處理主題時，Theme Studio 會把主題畫成桌面。點一下桌面可查看選單和面板，再點一次就只會看到桌布；你也能自行更改任何顏色或桌布，滿意後按下 _Apply theme_。勾選 _A full theme_，就能得到包含主題所有可能內容的完整主題：淺色與深色、視窗圓角、間距與邊框、動畫、半透明終端機、選單、游標和標誌。_In this theme_ 會顯示主題已有的內容，並補上缺少的部分，所以簡單的主題之後也能繼續擴充。
- **手動製作。** 複製一個現有主題作為基礎（可到 `/usr/share/omarchy/themes` 查看），然後隨心所欲地調整。
- **使用 Aether。** 內附的 Aether 應用程式讓你透過精美的 GUI 來建立新主題，自由調整顏色並搜尋背景。按下 `Super + Alt + Space` 後，從應用程式格狀清單啟動它。

### `colors.toml` 會套用主題的項目

主要要調整的檔案是 `colors.toml`。它定義了用來產生下列項目設定的顏色組：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 和鎖定畫面）以及 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 以及其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 應用程式、應用程式圖示、輸入法，以及螢幕分享選擇器
- 鍵盤背光
- 數個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你要製作淺色模式主題，請在 `colors.toml` 最上方設定 `mode = "light"`。之後它就會自動為所有應用程式配對淺色模式。（在主題的根目錄放一個名為 `light.mode` 的空檔案也同樣有效。）

### 開機與登入畫面

開機時要求輸入磁碟密碼的畫面，以及登入畫面，都會在主題的 `background` 上以主題的 `accent` 顏色繪製 Omarchy 標誌，密碼欄位則使用 `foreground`，密碼錯誤時使用 `red`。它們不需要額外附帶任何檔案，但主題可以提供這些內容：`splash/unlock.png` 會取代標誌的位置，`splash/shutdown.png` 則取代關機畫面的圖示。不超過 320 乘 200 像素的小型圖片會被視為像素圖，並以整數倍放大；較大的圖片則會以完整解析度平滑呈現（unlock 畫面最高 1920 乘 1200，shutdown 畫面最高 960 乘 540）。若要讓它動起來，在旁邊加入它的後續影格，命名為 `unlock-2.png`、`unlock-3.png`，依此類推（或 `shutdown-2.png`），最多可有 16 張相同尺寸的圖片：磁碟解鎖時會播放 unlock 圖片，關機圖片則會一直播放到機器關閉為止。放在 `colors.toml` 旁邊的 `unlock.png` 或 `preview-unlock.png` 不會被使用。在 Apple Silicon Mac 上，無論主題為何，磁碟密碼畫面都會維持 Omarchy 的預設外觀。

### 啟動音效

主題可以在你登入時用聲音向你打招呼。在主題的根目錄加入約兩秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；超過兩秒半的部分會被截斷。啟動音效預設為關閉狀態，請到 _Appearance > Sounds > Startup_ 開啟；該處也會播放目前主題的音效，讓你先聽聽看。若要再聽一次，執行 `omarchy theme startup sound play`。

### 圖示、游標、螢幕保護程式和字型

主題不只可以提供顏色，還可以自帶下列每一項。當你的主題啟用時，它們就會顯示；使用者先前自行挑選的內容，則會在切換到下一個主題時回來：

- `icons/` 存放應用程式圖示，版面配置方式如同[一組圖示集](39-themes.md)。若要使用 Omarchy 已有的圖示集，改在 `theme.toml` 中指定名稱：在 `[icons]` 下寫入 `name = "Cutout"`。
- `cursors/` 存放滑鼠游標，版面配置方式如同一組游標集。
- `screensaver/` 存放會循環播放的 `screensaver.mp4`，或供顯示卡繪製的 `screensaver.frag` shader。
- `fonts/` 存放用於列、選單和通知的字型。`family`（字型的名稱）和 `file`（其在資料夾中的檔案）可用來挑選字型：對於有 `colors.toml` 的主題，寫在 `shell.toml` 的 `[font]` 底下；對於有 `theme.toml` 的主題，則寫在 `[shell.font]` 底下；`theme.toml` 包含整個主題，並取代 `colors.toml` 的位置。終端機會保留使用者挑選的字型，除非 `theme.toml` 的 `[terminal]` 底下設有 `font`。

### 為 Omarchy 未涵蓋的應用程式套用主題

如果你使用的應用程式不在上列清單中，你可以透過範本自行教 Omarchy 為它套用主題。將檔案放入 `~/.config/omarchy/themed/`，檔名以它所產生的設定檔命名，並加上 `.tpl` 副檔名，然後使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及調色盤的其餘部分作為佔位符來撰寫設定。每當你切換主題時，該檔案就會以該主題的顏色重新產生。

該資料夾中有一個附有完整註解的 `alacritty.toml.tpl.sample`，可供複製作為起點。它列出所有可用的變數，以及 `_strip` 和 `_rgb` 修飾符，供需要不帶 `#` 的顏色或十進位 RGB 顏色的應用程式使用。你的範本優先於 Omarchy 自帶的範本，所以你也可以用它來覆寫內建應用程式的套用主題方式。

### 發布你的主題

若要分享你的主題，請把它放在公開的 git 伺服器上，例如 GitHub。之後，別人就可以透過 Omarchy 選單（`Super + Space`）的 _Appearance > Theme > Install_，使用該 URL 安裝它。

將儲存庫命名為 `omarchy-[themename]-theme`，安裝後，主題就會在主題選取選單中正確顯示為 `[themename]`。該 `[themename]` 會成為主題的目錄名稱，因此有以下規則：

- 它必須以字母、數字或底線開頭。
- 其餘部分可包含字母、數字、`.`、`_`、`+` 以及 `-`。
- 大寫字母會自動轉為小寫。
- 其他任何字元，例如空格、引號或非英文字元，都會在安裝時遭到拒絕。

因此，`omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能順利安裝。

只要向 [omarchy-site 儲存庫](https://github.com/omacom-io/omarchy-site) 送出 pull request，就可以讓你的主題加入[額外主題頁面](https://omarchy.org/themes/)。

### 已安裝主題可以包含什麼

安裝別人的主題應該只改變桌面的外觀，絕不能改變它執行的內容。因此，Omarchy 會以不同的方式處理這兩種主題：

- **你自己撰寫的主題**，放在 `~/.config/omarchy/themes`，可以包含任何你想要的內容。這是你的機器和你的檔案，Omarchy 會套用其中的一切。
- **從別人儲存庫安裝的主題**，透過 `omarchy theme install` 安裝，會保留所有與顏色有關的內容，並移除少數會在你的機器上執行程式碼的檔案。

以下說明已安裝主題會移除哪些項目，以及原因：

| 檔案 | 移除原因 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的合成器在登入時會執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機要啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

除非主題有 `theme.toml`，否則其他所有內容都會完全依照主題作者所寫的方式運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、預覽，以及任何圖示、游標、螢幕保護程式和字型都會保留。只有被移除的項目，才會在你的機器上從 `colors.toml` 重新產生。因此，如果你要發布主題，不要圍繞這些檔案來打造它。改把相同外觀放入 `theme.toml`，它就能為每一位安裝者正常運作。

Omarchy 用主題內部是否有自己的 git 儲存庫來區分這兩種類型，而這正是 `omarchy theme install` 在 clone 時會留下的東西。

## 以單一檔案包含整個主題

`theme.toml` 可以包含一切：顏色、終端機的透明程度、視窗版面配置、間距、圓角、陰影、動畫、標題列和圖片框、列、選單和面板、滑鼠游標，以及 About 中的標誌。它也可以安排列、dock 和桌面上的圖示，而當你切換到其他主題時，你原先的配置就會回來。屆時，它旁邊只需要放圖片，舊檔案則會被忽略。它也可以同時包含主題的淺色與深色版本：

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
