# 打造你自己的主題

主題是 `~/.config/omarchy/themes` 裡的一個資料夾。它的核心是一個顏色檔案 `colors.toml`，Omarchy 會把它轉換成相符的設定，套用到它負責主題化的每一個 app。只要你的主題在該資料夾裡，它就會出現在主題選擇選單中。

製作主題有三種方式：

- **使用 agent。** 在 agents 面板中選擇 _Vibe Studios > Theme_，從 app 啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一種外觀、一種氛圍，或一個地方。Theme Studio 會在你的 agent 處理主題時，把主題繪製成桌面。按一下桌面可以查看選單和面板，再按一下則只會看到桌布，你可以自行變更任何顏色或桌布，喜歡時就按下 _Apply theme_。勾選 _A full theme_，就能得到一個包含主題所能容納的一切的主題：淺色和深色、視窗圓角、間隙和邊框、動畫、半透明終端機、選單、游標和標誌。_In this theme_ 會顯示一個主題擁有什麼，並補上它缺少的東西，因此簡單的主題日後也能成長擴充。
- **手動製作。** 複製一個現有主題作為基礎（請查看 `/usr/share/omarchy/themes`），然後盡情調整到你滿意為止。
- **使用 Aether。** 內附的 Aether 應用程式能讓你使用精美的 GUI 來建立新主題，玩轉顏色並搜尋背景。從 `Super + Alt + Space` 的 apps 格線啟動它。

### colors.toml 會為哪些項目套用主題

你必須調整的主要檔案是 `colors.toml`。它定義了用來產生下列項目設定的顏色集：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 和鎖定畫面）以及 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 和 Obsidian
- Qt apps、app 圖示、輸入法和螢幕分享選擇器
- 鍵盤背光
- 數個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你要製作淺色模式主題，請在 `colors.toml` 頂部設定 `mode = "light"`。然後它會自動為所有 apps 配對淺色模式。（在你的主題根目錄放一個名為 `light.mode` 的空檔案也可以。）

### 開機和登入畫面

開機時要求輸入磁碟機密碼的畫面，以及登入畫面，會在你的主題的 `background` 上以 `accent` 顏色繪製 Omarchy 標誌，密碼欄位使用 `foreground`，密碼錯誤時則使用 `red`。它們不需要額外附帶任何東西，但主題可以提供：`splash/unlock.png` 會取代標誌的位置，`splash/shutdown.png` 則取代關機畫面的圖示。請將它們繪製為最多 320 乘 200 像素、16 種顏色的像素藝術。更大的圖片會縮小到該尺寸。放在 `colors.toml` 旁邊的 `unlock.png` 或 `preview-unlock.png` 不會被使用。在 Apple Silicon Mac 上，無論主題為何，磁碟機密碼畫面都會保持 Omarchy 的預設外觀。

### 啟動音效

主題可以在你登入時以聲音向你打招呼。在你的主題根目錄加入一個約兩秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；超過兩秒半的任何部分都會被切掉。啟動音效預設為關閉，直到你在 _Appearance > Sounds > Startup_ 底下將它開啟為止，該處也會播放目前主題的音效，讓你聽聽看。若要再次聆聽，請執行 `omarchy theme startup sound play`。

### 圖示、游標、螢幕保護程式和字型

主題可以超越顏色，為每一項帶來自己的版本。它們會在你的主題啟用時顯示，而使用者先前自己挑選的內容會隨著下一個主題恢復：

- `icons/` 存放 app 圖示，其排列方式就像 [icon set](39-themes.md)。
- `cursors/` 存放滑鼠游標，其排列方式就像 cursor set。
- `screensaver/` 存放會循環播放的 `screensaver.mp4`，或供顯示卡繪製的 `screensaver.frag` shader。
- `fonts/` 存放供列、選單和通知使用的字型。`family` 是字型的名稱，`file` 是它在資料夾中的檔案，兩者用來挑選一款字型：對於帶有 `colors.toml` 的主題，寫在 `shell.toml` 的 `[font]` 底下；對於帶有 `theme.toml` 的主題，則寫在 `[shell.font]` 底下，而 `theme.toml` 容納整個主題，並取代 `colors.toml`。終端機會保留使用者自己挑選的字型。

### 為 Omarchy 沒有涵蓋的 apps 套用主題

如果你使用的 app 不在上面的清單中，你可以使用範本，親自教 Omarchy 如何為它套用主題。在 `~/.config/omarchy/themed/` 放一個檔案，名稱為它所產生的設定檔名加上 `.tpl` 副檔名，然後以 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及調色盤的其餘部分作為佔位符來撰寫設定。每次你切換主題時，該檔案都會以該主題的顏色重新產生。

該資料夾中有一個附完整註解的 `alacritty.toml.tpl.sample` 可供複製。它列出了你可以使用的每一個變數，還有 `_strip` 和 `_rgb` 修飾符，供那些希望顏色不帶 `#` 或以十進位 RGB 表示的 apps 使用。你的範本優先於 Omarchy 自己的範本，因此你也可以用它來覆寫內建 app 的主題化方式。

### 發佈你的主題

若要分享你的主題，請把它放在公開的 git 伺服器上，例如 GitHub。然後使用者就能在 Omarchy 選單（`Super + Space`）中使用該 URL，透過 _Appearance > Theme > Install_ 來安裝它。

將 repo 命名為 `omarchy-[themename]-theme`，安裝後主題在主題選擇選單中就會正確顯示為 `[themename]`。該 `[themename]` 會成為主題的目錄名稱，因此它有以下規則：

- 它必須以字母、數字或底線開頭。
- 其餘部分可以包含字母、數字、`.`、`_`、`+` 和 `-`。
- 大寫字母會為你轉換為小寫。
- 任何其他字元，例如空格、引號或非英文字元，都會在安裝時被拒絕。

因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能順利安裝。

你可以向 [omarchy-site repo](https://github.com/omacom-io/omarchy-site) 傳送 pull request，讓你的主題加入 [extra themes 頁面](https://omarchy.org/themes/)。

### 已安裝的主題可以包含什麼

安裝別人的主題應該改變你桌面的外觀，絕不應該改變它執行的內容。因此 Omarchy 對這兩種主題的處理方式不同：

- **你自己撰寫的主題**放在 `~/.config/omarchy/themes`，可以包含任何你想要的東西。這是你的機器和你的檔案，Omarchy 會套用它的全部內容。
- **從別人的 repo 安裝的主題**使用 `omarchy theme install`，會保留所有與顏色有關的內容，並捨棄少數會在你的機器上執行程式碼的檔案。

已安裝的主題會捨棄哪些東西，以及原因：

| 檔案 | 為何會被捨棄 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的 compositor 在登入時執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

除非主題有 `theme.toml`，否則其他一切都仍會完全按照主題作者撰寫的方式運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、預覽，以及任何圖示、游標、螢幕保護程式和字型都會保留。只有被捨棄的東西會在你的機器上從 `colors.toml` 重新產生。因此，如果你要發佈主題，不要圍繞那些檔案來打造它。請改把相同的外觀放進 `theme.toml`，這樣它對每一位安裝者都能運作。

Omarchy 透過主題內部是否有自己的 git repo 來區分這兩種主題，這正是 `omarchy theme install` 在 clone 時留下的東西。

## 用一個檔案容納整個主題

`theme.toml` 可以容納一切：顏色、終端機的透明程度、視窗的版面配置、間隙、圓角、陰影和動畫、列、選單和面板、滑鼠游標，以及 About 中的標誌。然後只有圖片放在它旁邊，較舊的檔案會被忽略。它也可以容納主題的淺色和深色版本：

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
