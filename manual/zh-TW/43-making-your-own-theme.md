# 打造你自己的主題

主題是 `~/.config/omarchy/themes` 中的一個資料夾。它的核心是一個色彩檔案 `colors.toml`，Omarchy 會將它轉換成每一款它所主題化的應用程式的對應設定。只要你的主題放在那個資料夾裡，它就會出現在主題選取選單中。

有三種製作方式：

- **使用 agent。** 在 agents 面板中選擇 _Vibe Studios > Theme_，從應用程式啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一個外觀、一種氛圍，或一個地方。Theme Studio 會在你的 agent 處理它的同時，將主題繪製成桌面。點一下桌面就能看到沒有視窗的桌布，你也可以自行更改任何顏色或桌布，喜歡的時候就按下 _Apply theme_。
- **手動製作。** 複製一個現有主題作為基礎（可以在 `/usr/share/omarchy/themes` 找到），然後盡情調整到你滿意為止。
- **使用 Aether。** 內附的 Aether 應用程式讓你能用一個好用的 GUI 來建立新主題，玩轉色彩並搜尋背景。從應用程式格狀清單以 `Super + Alt + Space` 啟動它。

### colors.toml 會主題化什麼

你必須調整的主要檔案是 `colors.toml`。它定義了用來產生下列設定的一組色彩：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 和鎖定畫面）以及 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 應用程式、應用程式圖示、輸入法，以及螢幕分享選取器
- 鍵盤背光
- 幾款 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你要製作淺色模式主題，請在你的 `colors.toml` 頂部設定 `mode = "light"`。然後它就會自動為所有應用程式配對淺色模式。（在你的主題根目錄放一個名為 `light.mode` 的空檔案也同樣有效。）

### 開機與登入畫面

開機時要求輸入磁碟密碼的畫面，以及登入畫面，會在你的主題的 `background` 上以 `accent` 色繪製 Omarchy 標誌，密碼欄位使用 `foreground`，密碼錯誤時則使用 `red`。你不需要為它們額外提供任何東西，主題的 `unlock.png` 或 `preview-unlock.png` 也不會被使用。在 Apple Silicon Mac 上，無論使用哪個主題，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

### 為 Omarchy 未涵蓋的應用程式套用主題

如果你使用的應用程式不在上面的清單中，你可以用範本自己教 Omarchy 如何為它套用主題。在 `~/.config/omarchy/themed/` 中放一個檔案，名稱是它所產生的設定檔名加上 `.tpl` 副檔名，並使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及調色盤中其餘色彩作為佔位符來撰寫設定。每次你切換主題時，該檔案就會以該主題的色彩重新產生。

那個資料夾中有一個附有完整註解的 `alacritty.toml.tpl.sample` 可供複製參考。它列出了你可以使用的每個變數，還有 `_strip` 和 `_rgb` 修飾符，適用於希望色彩不帶 `#` 或以十進位 RGB 表示的應用程式。你的範本優先於 Omarchy 自己的範本，所以你也可以用這個方式覆寫內建應用程式的主題化方式。

### 發布你的主題

要分享你的主題，請把它放到公開的 git 伺服器上，例如 GitHub。然後其他人就可以在 Omarchy 選單（`Super + Space`）中使用 _Appearance > Theme > Install_，並輸入該 URL 來安裝它。

將 repo 命名為 `omarchy-[themename]-theme`，安裝後主題就會在主題選取選單中正確顯示為 `[themename]`。該 `[themename]` 會成為主題的目錄名稱，所以它有一些規則：

- 它必須以字母、數字或底線開頭。
- 其餘部分可以包含字母、數字、`.`、`_`、`+` 和 `-`。
- 大寫字母會自動為你轉成小寫。
- 其他任何字元，例如空格、引號或非英文字元，都會在安裝時被拒絕。

所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都可以順利安裝。

你可以將你的主題加入[額外主題頁面](https://omarchy.org/themes/)，方法是向 [omarchy-site 儲存庫](https://github.com/omacom-io/omarchy-site) 傳送一個 pull request。

### 已安裝主題可以包含什麼

安裝別人的主題應該改變你桌面的外觀，絕不應該改變它執行的內容。因此 Omarchy 會以不同方式處理這兩種主題：

- **你自己撰寫的主題**，放在 `~/.config/omarchy/themes` 中，可以包含任何你想要的內容。這是你的機器和你的檔案，Omarchy 會套用它的全部內容。
- **從別人的 repo 以 `omarchy theme install` 安裝的主題**會保留所有與色彩相關的內容，並移除少數會在你的機器上執行程式碼的檔案。

哪些東西會從已安裝的主題中被移除，以及原因：

| 檔案 | 為何會被移除 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的合成器在登入時會執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

其他所有東西都仍會完全按照主題作者撰寫的方式運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和預覽都會保留。只有被移除的東西會在你的機器上從 `colors.toml` 重新產生。因此，如果你要發布主題，不要圍繞那些檔案來打造它。

Omarchy 透過主題內部是否有自己的 git repo 來區分這兩種主題，而這正是 `omarchy theme install` 在 clone 時會留下的東西。
