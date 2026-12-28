# 製作你自己的主題

主題是位於 `~/.config/omarchy/themes` 中的一個資料夾。它的核心是一個顏色檔案 `colors.toml`，Omarchy 會將它轉換成所有受其主題化之應用程式的相符設定。只要你的主題位於該資料夾內，它就會出現在主題選取選單中。

製作主題有三種方式：

- **使用 agent。** 在 agents 面板中選擇 _Vibe Studios > Theme_，從應用程式啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一個外觀、一種氛圍，或一個地方。Theme Studio 會在你的 agent 處理主題時，將主題繪製成桌面。點擊桌面可查看選單與面板，再點一次就只看桌布，你可以自行更改任何顏色或桌布，滿意時按下 _Apply theme_。勾選 _A full theme_，就能取得包含主題所能具備的一切的完整主題：淺色與深色、視窗圓角、間距與邊框、動畫、半透明終端機、選單、游標與標誌。_In this theme_ 會顯示一個主題已具備什麼，並補上它缺少的部分，因此簡單的主題日後也能逐步擴充。
- **手動製作。** 從現有主題複製一份作為基礎（請查看 `/usr/share/omarchy/themes`），然後隨心所欲地調整。
- **使用 Aether。** 內附的 Aether 應用程式讓你能透過賞心悅目的 GUI 來玩轉色彩並搜尋背景，從而建立新主題。從應用程式格狀選單以 `Super + Alt + Space` 啟動它。

### colors.toml 主題化了什麼

你必須調整的主要檔案是 `colors.toml`。它定義了用來產生下列設定之用的顏色集：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 與鎖定畫面）以及 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）與 btop
- Chrome 與其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 與 Obsidian
- Qt 應用程式、應用程式圖示、輸入法與螢幕分享選擇器
- 鍵盤背光
- 數個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你要製作淺色模式主題，請在 `colors.toml` 的最上方設定 `mode = "light"`。然後它就會自動為所有應用程式配對淺色模式。（在主題的根目錄放入一個名為 `light.mode` 的空檔案也可以。）

### 開機與登入畫面

開機時要求輸入磁碟密碼的畫面，以及登入畫面，會以你主題的 `background` 為底色，用 `accent` 顏色繪製 Omarchy 標誌，密碼欄位則使用 `foreground`，密碼錯誤時使用 `red`。你不需要為它們額外提供任何東西，但主題可以提供：`splash/unlock.png` 會取代標誌的位置，`splash/shutdown.png` 則會取代關機畫面的圖示。請將它們繪製成像素圖，最大為 320 乘 200 像素、16 種顏色。更大的圖會縮小到該尺寸。放在 `colors.toml` 旁邊的 `unlock.png` 或 `preview-unlock.png` 不會被使用。在 Apple Silicon Mac 上，無論使用哪個主題，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

### 啟動音效

主題可以在你登入時用音效向你問候。在主題的根目錄加入一個約兩秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；超過兩秒半的任何內容都會被切掉。啟動音效預設為關閉，直到你在 _Appearance > Sounds > Startup_ 下開啟它為止，該處也會播放目前主題的音效，讓你能聽到它。若要再聽一次，請執行 `omarchy theme startup sound play`。

### 圖示、游標、螢幕保護程式與字型

主題可以不只帶來顏色，還能帶上各自的這些項目。它們會在你的主題啟用時顯示，而使用者原本自行挑選的設定會在切換到下一個主題時恢復：

- `icons/` 存放應用程式圖示，其版面配置如同[圖示集](39-themes.md)。
- `cursors/` 存放滑鼠游標，其版面配置如同游標集。
- `screensaver/` 存放會循環播放的 `screensaver.mp4`，或供顯示卡繪製的 `screensaver.frag` 著色器。
- `fonts/` 存放供狀態列、選單與通知使用的字型。`family`（字型的名稱）與 `file`（它在資料夾中的檔案）用來挑選字型：對於具有 `colors.toml` 的主題，設定位於 `shell.toml` 的 `[font]` 之下；對於具有 `theme.toml` 的主題，則位於 `[shell.font]` 之下，而 `theme.toml` 涵蓋整個主題並取代 `colors.toml`。終端機會保留使用者自行挑選的字型，除非 `theme.toml` 在 `[terminal]` 之下有 `font` 設定。

### 為 Omarchy 未涵蓋的應用程式套用主題

如果你使用的應用程式不在上列清單中，你可以用範本自行教會 Omarchy 為它套用主題。在 `~/.config/omarchy/themed/` 中放入一個檔案，名稱以它所產生的設定檔為名，再加上 `.tpl` 副檔名，然後使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及調色盤其餘部分作為佔位符來撰寫設定。每當你切換主題時，該檔案就會以該主題的顏色重新產生。

該資料夾中有一個附完整註解的 `alacritty.toml.tpl.sample` 可供複製。它列出了你可使用的每個變數，以及 `_strip` 與 `_rgb` 修飾符，供想要不帶 `#` 的顏色或十進位 RGB 顏色的應用程式使用。你的範本優先於 Omarchy 自己的範本，因此你也可以用這種方式覆寫內建應用程式的主題化方式。

### 分享你的主題

若要分享你的主題，請將它放在公開的 git 伺服器上，例如 GitHub。然後其他人就可以在 Omarchy 選單（`Super + Space`）中使用該 URL，透過 _Appearance > Theme > Install_ 來安裝它。

將 repo 命名為 `omarchy-[themename]-theme`，安裝後主題在主題選取選單中就會正確地只顯示為 `[themename]`。該 `[themename]` 會成為主題的目錄名稱，因此它有以下規則：

- 它必須以字母、數字或底線開頭。
- 其餘部分可以包含字母、數字、`.`、`_`、`+` 與 `-`。
- 大寫字母會為你轉換成小寫。
- 其他任何字元，例如空格、引號或非英文字元，都會在安裝時被拒絕。

因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 與 `omarchy-c++-theme` 都能順利安裝。

你可以透過向 [omarchy-site repo](https://github.com/omacom-io/omarchy-site) 送出 pull request，讓你的主題加入[額外主題頁面](https://omarchy.org/themes/)。

### 已安裝主題可以包含什麼

安裝別人的主題應該只改變你的桌面外觀，絕不改變它執行的內容。因此 Omarchy 對這兩種主題的處理方式不同：

- **你自己撰寫的主題**，位於 `~/.config/omarchy/themes` 中，可以包含任何你想要的東西。這是你的機器和你的檔案，Omarchy 會套用其中的一切。
- **從別人的 repo 安裝的主題**，透過 `omarchy theme install` 安裝，會保留所有與顏色有關的內容，並移除少數會在你的機器上執行程式碼的檔案。

已安裝主題中會被移除的檔案及其原因：

| 檔案 | 移除原因 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的合成器在登入時執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機要啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

除非主題具有 `theme.toml`，否則其他一切仍會完全按照主題作者撰寫的方式運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、預覽，以及任何圖示、游標、螢幕保護程式與字型都會保留。只有被移除的部分會在你的機器上從 `colors.toml` 重新產生。因此，如果你要分享主題，不要圍繞那些檔案來打造它。改將相同的外觀放入 `theme.toml` 中，它們就能為每個安裝它的人正常運作。

Omarchy 透過主題內部是否具有它自己的 git repo 來區分這兩種主題，這正是 `omarchy theme install` 在 clone 時留下的東西。

## 用一個檔案涵蓋整個主題

`theme.toml` 可以涵蓋一切：顏色、終端機的透明程度、視窗的版面配置、間距、圓角、陰影、動畫、標題列與相框、狀態列、選單與面板、滑鼠游標，以及 About 中的標誌。然後只有圖片會放在它旁邊，較舊的檔案會被忽略。它也可以同時包含主題的淺色與深色版本：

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
