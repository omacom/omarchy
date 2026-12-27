# 製作你自己的主題

主題是位於 `~/.config/omarchy/themes` 的一個資料夾。它的核心是一個顏色檔案 `colors.toml`，Omarchy 會把它轉成它所套用主題的每個應用程式的相符設定。只要你的主題在那個資料夾裡，它就會出現在主題選擇選單中。

有三種製作方式：

- **使用 agent。** 在 agents 面板中選擇 _Vibe Studios > Theme_，從應用程式啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一種外觀、一種氛圍或一個地方。當你的 agent 處理它時，Theme Studio 會把主題繪製成桌面呈現。點一下桌面，就能看到沒有視窗的桌布，你也可以自己更改任何顏色或桌布，喜歡的話就按下 _套用主題_。
- **手動製作。** 複製一個現有主題作為基礎（去 `/usr/share/omarchy/themes` 找），然後隨心所欲地調整到滿意為止。
- **使用 Aether。** 內附的 Aether 應用程式讓你用一個漂亮的 GUI 來建立新主題，玩轉顏色並搜尋背景。從 `Super + Alt + Space` 的應用程式網格啟動它。

### colors.toml 會套用主題到哪些項目

你必須調整的主要檔案是 `colors.toml`。它定義了用來產生下列項目設定的顏色組：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 和鎖定畫面）和 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 應用程式、應用程式圖示、輸入法和螢幕分享選擇器
- 鍵盤背光
- 數個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你在製作淺色模式主題，請在 `colors.toml` 的最上方設定 `mode = "light"`。這樣它就會自動為所有應用程式配對淺色模式。（在主題的根目錄放一個名為 `light.mode` 的空檔案也可以。）

### 開機與登入畫面

開機時要求輸入磁碟密碼的畫面，以及登入畫面，都會在你主題的 `background` 上以你主題的 `accent` 顏色繪製 Omarchy 標誌，密碼欄位使用 `foreground`，密碼錯誤時則使用 `red`。你不需要為它們額外提供任何東西，主題的 `unlock.png` 或 `preview-unlock.png` 也不會被使用。在搭載 Apple Silicon 的 Mac 上，不論使用哪個主題，磁碟密碼畫面都會維持 Omarchy 的預設外觀。

### 為 Omarchy 沒有涵蓋的應用程式套用主題

如果你使用的應用程式不在上面的清單中，你可以用範本自己教 Omarchy 如何為它套用主題。把一個檔案放進 `~/.config/omarchy/themed/`，以它所產生的設定來命名並加上 `.tpl` 副檔名，然後撰寫設定時使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及調色盤中的其他顏色作為佔位符。每次你切換主題時，該檔案就會以該主題的顏色重新產生。

那個資料夾裡有一個附完整註解的 `alacritty.toml.tpl.sample`，可以複製來用。它列出了所有你可以使用的變數，還有 `_strip` 和 `_rgb` 修飾詞，供需要不帶 `#` 的顏色或需要十進位 RGB 的應用程式使用。你的範本優先於 Omarchy 自己的範本，所以你也可以用這種方式覆寫內建應用程式的套用主題方式。

### 發布你的主題

若要分享你的主題，把它放上公開的 git 伺服器，例如 GitHub。然後人們就能在 Omarchy 選單（`Super + Space`）中使用 _外觀 > 主題 > 安裝_，透過該 URL 來安裝它。

把儲存庫命名為 `omarchy-[themename]-theme`，安裝後主題就會在主題選擇選單中正確地只顯示為 `[themename]`。該 `[themename]` 會成為主題的目錄名稱，因此它有以下規則：

- 它必須以字母、數字或底線開頭。
- 其餘部分可以包含字母、數字、`.`、`_`、`+` 和 `-`。
- 大寫字母會自動為你轉成小寫。
- 其他任何字元，例如空格、引號或非英文字元，都會在安裝時被拒絕。

所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能順利安裝。

你可以向 [omarchy-site 儲存庫](https://github.com/omacom-io/omarchy-site) 送出 pull request，讓你的主題被加進[額外主題頁面](https://omarchy.org/themes/)。

### 已安裝的主題可以包含什麼

安裝別人的主題應該只改變你桌面的外觀，絕對不該改變它會執行什麼。因此 Omarchy 對這兩種主題的處理方式不同：

- **你自己寫的主題**，放在 `~/.config/omarchy/themes` 中，可以包含任何你想要的東西。這是你的機器和你的檔案，Omarchy 會套用它的全部內容。
- **從別人的儲存庫安裝的主題**，使用 `omarchy theme install` 安裝時，會保留所有與顏色有關的內容，並移除少數幾個會在你的機器上執行程式碼的檔案。

已安裝的主題會移除哪些東西，以及為什麼：

| 檔案 | 為什麼會被移除 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的合成器在登入時會執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機要啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

除非主題有 `theme.toml`，否則其他一切仍會完全依照主題作者撰寫的樣子運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和預覽都會保留。只有被移除的部分會在你的機器上從 `colors.toml` 重新產生。所以如果你要發布主題，不要圍繞那些檔案來打造它。把相同的外觀改放進 `theme.toml`，這樣每個安裝它的人都能使用。

Omarchy 區分這兩種主題的方法，是看主題內部是否有它自己的 git 儲存庫，而這正是 `omarchy theme install` 在 clone 時會留下的東西。

## 用一個檔案搞定整個主題

一個 `theme.toml` 可以容納一切：顏色、終端機的透明程度、視窗的版面配置、間距、圓角、陰影與動畫、列、選單與面板、滑鼠游標，以及「關於」中的標誌。接著就只有圖片放在它旁邊，舊檔案則會被忽略。它也可以同時容納主題的淺色和深色版本：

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
