# 打造你自己的主題

主題是 `~/.config/omarchy/themes` 裡的一個資料夾。它的核心是一份顏色檔案 `colors.toml`，Omarchy 會把它轉成它所主題化的每個應用程式都相配的設定。只要你的主題在那個資料夾裡，它就會出現在主題選擇選單中。

有三種做法：

- **透過 agent。** 在 agents 面板中選擇 _Vibe Studios > Theme_、從應用程式啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一個外觀、一種氛圍，或一個地方。你的 agent 動手製作時，Theme Studio 會把主題畫成一個桌面。在視窗、選單與面板，以及只有桌布之間切換檢視，隨意改任何顏色或桌布，喜歡就按下 _Apply theme_。選擇 _Full theme_，就能得到一個包含主題所能承載的一切的主題：淺色與深色、視窗圓角、間距與邊框、動畫、半透明終端機、選單、游標和標誌。_Add to this theme_ 會補上主題缺少的部分，所以簡單的主題之後也能再長大。
- **手動。** 複製一個現有主題當作底稿（去 `/usr/share/omarchy/themes` 裡看），然後隨你高興去調整。
- **透過 Aether。** 內附的 Aether 應用程式讓你用一個討喜的 GUI 來建立新主題，玩弄顏色並搜尋背景。從 `Super + Alt + Space` 的應用程式格狀清單啟動它。

### colors.toml 會主題化哪些東西

你必須調整的主要檔案是 `colors.toml`。它定義了用來產生下列項目設定的顏色組：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 和鎖定畫面）以及 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 應用程式、應用程式圖示、輸入法，以及螢幕分享選擇器
- 鍵盤背光
- 數款 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你在做淺色模式主題，在你的 `colors.toml` 頂端設定 `mode = "light"`。這樣它就會自動為所有應用程式配對淺色模式。（在主題根目錄放一個名叫 `light.mode` 的空檔案也行。）

### 開機與登入畫面

開機時要求輸入磁碟密碼的畫面，以及登入畫面，會在主題的 `background` 上以你的主題的 `accent` 顏色畫出 Omarchy 標誌，密碼欄位用它的 `foreground`，密碼錯誤時用 `red`。你不需要為它們額外提供任何東西，但主題可以：`splash/unlock.png` 會取代標誌的位置，`splash/shutdown.png` 則取代關機畫面的圖示。最多 320 乘 200 像素的小圖會被當作像素圖，以整數倍放大；較大的圖片會以完整解析度平滑呈現（解鎖畫面最高 1920 乘 1200，關機畫面最高 960 乘 540）。要讓它動起來，把接下來的影格放在它旁邊，命名為 `unlock-2.png`、`unlock-3.png`，依此類推（關機則是 `shutdown-2.png`），最多 16 張相同尺寸：解鎖圖片會在磁碟解鎖期間播放，關機圖片則會播放到機器關閉為止。放在 `colors.toml` 旁邊的 `unlock.png` 或 `preview-unlock.png` 不會被使用。在 Apple Silicon Mac 上，無論主題為何，磁碟密碼畫面都維持 Omarchy 的預設外觀。

### 啟動音效

主題可以在你登入時用聲音向你打招呼。在主題根目錄加入一個約兩秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；超過兩秒半的部分會被切掉。啟動音效預設是關閉的，直到你在 _Appearance > Sounds > Startup_ 下開啟它為止，那裡也會播放目前主題的音效讓你聽。要再聽一次，執行 `omarchy theme startup sound play`。

### 圖示、游標、螢幕保護程式與字型

主題可以超越顏色，帶來它自己的每一項。當你的主題啟用時它們就會顯示，人們自己挑選的內容會在下一個主題時回來：

- `icons/` 存放應用程式圖示，版面配置如同[一個圖示集](39-themes.md)。要使用 Omarchy 已有的圖示集，改在 `theme.toml` 裡命名它：在 `[icons]` 下寫 `name = "Cutout"`。兩者都有時，你的圖示會蓋在那組圖示集上。
- `cursors/` 存放滑鼠游標，版面配置如同一個游標集。
- `screensaver/` 存放會循環播放的 `screensaver.mp4`，或供顯示卡繪製的 `screensaver.frag` shader。
- `fonts/` 存放給頂部列、選單與通知用的字型。`family` 是字型的名稱，`file` 是它在資料夾裡的檔案，用來挑選一個字型：對於有 `colors.toml` 的主題，在 `shell.toml` 的 `[font]` 下；對於有 `theme.toml` 的主題，在 `[shell.font]` 下，`theme.toml` 包含整個主題並取代 `colors.toml` 的位置。終端機會保留人們挑選的字型，除非 `theme.toml` 在 `[terminal]` 下有一個 `font`。

### 為 Omarchy 沒涵蓋的應用程式套用主題

如果你用的應用程式不在上面的清單裡，你可以自己教 Omarchy 為它套用主題，只要用一個範本。把一個檔案放在 `~/.config/omarchy/themed/`，命名為它所產生的設定檔名加上 `.tpl` 副檔名，然後用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及調色盤的其餘部分作為佔位符來寫設定。每次你切換主題，該檔案都會用該主題的顏色重新產生。

那個資料夾裡有一個註解完整的 `alacritty.toml.tpl.sample` 可供複製。它列出了你可以用的每個變數，還有給那些想讓顏色不帶 `#` 或以十進位 RGB 表示的應用程式用的 `_strip` 與 `_rgb` 修飾符。你的範本優先於 Omarchy 自己的範本，所以你也可以用這個方法覆寫內建應用程式的主題化方式。

### 發布你的主題

要分享你的主題，把它放到公開的 git 伺服器上，像是 GitHub。然後人們就能用那個 URL，透過 Omarchy 選單（`Super + Space`）中的 _Appearance > Theme > Install_ 來安裝它。

把 repo 命名為 `omarchy-[themename]-theme`，安裝後主題在主題選擇選單中就會正確顯示為只有 `[themename]`。那個 `[themename]` 會成為主題的目錄名稱，所以它有規則：

- 它必須以字母、數字或底線開頭。
- 其餘部分可以包含字母、數字、`.`、`_`、`+` 和 `-`。
- 大寫字母會替你轉成小寫。
- 其他任何東西，像是空格、引號或非英文字符，都會在安裝時被拒絕。

所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能順利安裝。

你可以把你的主題加入[額外主題頁面](https://omarchy.org/themes/)，方法是向 [omarchy-site repo](https://github.com/omacom-io/omarchy-site) 送出 pull request。

### 已安裝的主題可以包含什麼

安裝別人的主題應該改變你桌面的外觀，永遠不該改變它執行的東西。所以 Omarchy 對待這兩種主題的方式不同：

- **你自己寫的主題**，放在 `~/.config/omarchy/themes`，可以包含任何你喜歡的東西。這是你的機器和你的檔案，Omarchy 會套用它的全部。
- **從別人 repo 安裝的主題**，用 `omarchy theme install` 安裝，會保留所有屬於顏色的東西，並捨棄少數會在你的機器上執行程式碼的檔案。

從已安裝主題中捨棄了什麼，以及為什麼：

| 檔案 | 為何被捨棄 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的 compositor 在登入時執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會命名你的終端機啟動的程式 |
| `vscode.json` | 它會命名一個要安裝的 VSCode 擴充套件 |

除非主題有 `theme.toml`，否則其他一切都仍完全依照主題作者寫的那樣運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、預覽，以及任何圖示、游標、螢幕保護程式與字型都會保留。只有被捨棄的部分會在你的機器上從 `colors.toml` 重新產生。所以如果你在發布主題，不要圍繞那些檔案來建構它。改把同樣的外觀放進 `theme.toml`，它就對每個安裝它的人都有效。

Omarchy 判斷這兩種的方式，是看主題內部是否有自己的 git repo，那正是 `omarchy theme install` 在 clone 時留下的東西。

## 用一個檔案容納整個主題

一個 `theme.toml` 可以容納一切：顏色、終端機的透明程度、視窗的版面配置、間距、圓角、陰影、動畫、標題列與相框、頂部列、選單與面板、滑鼠游標，以及 About 裡的標誌。它也可以安排頂部列、dock 和桌面上的圖示，而切換到另一個主題時，你自己的就會回來。屆時只有圖片放在它旁邊，較舊的檔案會被忽略。它也可以容納主題的淺色與深色版本：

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

用 `omarchy theme mode light` 和 `omarchy theme mode dark` 在兩者之間切換。[每個設定都列在這裡](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
