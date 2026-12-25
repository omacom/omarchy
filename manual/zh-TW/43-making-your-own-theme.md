# 製作你自己的主題

主題是 `~/.config/omarchy/themes` 裡的一個資料夾。它的核心是一個色彩檔案 `colors.toml`，Omarchy 會把它轉成它所佈景的每個應用程式的對應設定。只要你的主題放在那個資料夾裡，它就會出現在主題選取選單中。

有三種製作方式：

- **透過 agent。** 在 agents 面板中選擇 _Make something cool > Theme_，從應用程式啟動器開啟 Theme Studio，或執行 `omarchy studio theme`，然後描述一個外觀、一種氛圍，或一個地方。Theme Studio 會在你的 agent 處理它的同時，把這個主題繪製成桌面。點一下桌面就能看到沒有視窗的桌布，你也可以自己更改任何顏色或桌布，喜歡時就按下 _Apply theme_。
- **手動製作。** 複製一個現有主題作為基礎（去 `/usr/share/omarchy/themes` 看看），然後盡情調整到你滿意為止。
- **透過 Aether。** 內附的 Aether 應用程式讓你能用一個好用的 GUI 來建立新主題，玩轉色彩並搜尋背景。從 `Super + Alt + Space` 的應用程式格狀檢視啟動它。

### `colors.toml` 會佈景什麼

主要要調整的檔案是 `colors.toml`。它定義了用來產生下列設定的色彩集合：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 和鎖定畫面）以及 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 應用程式、應用程式圖示、輸入法和螢幕分享選擇器
- 鍵盤背光
- 數個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你在製作淺色模式主題，請在 `colors.toml` 頂部設定 `mode = "light"`。然後它就會自動為所有應用程式配對淺色模式。（在你的主題根目錄放一個名為 `light.mode` 的空檔案也同樣有效。）

### 開機與登入畫面

開機時要求輸入磁碟密碼的畫面，以及登入畫面，會在主題的 `background` 上以主題的 `accent` 色彩繪製 Omarchy 標誌，密碼欄位使用 `foreground`，密碼錯誤時則使用 `red`。你不需要為它們額外提供任何東西，主題的 `unlock.png` 或 `preview-unlock.png` 也不會被使用。在 Apple Silicon Mac 上，無論主題是什麼，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

### 為 Omarchy 未涵蓋的應用程式佈景

如果你使用的應用程式不在上面的清單中，你可以用範本自己教 Omarchy 為它佈景。在 `~/.config/omarchy/themed/` 放一個檔案，名稱是它所產生的設定檔名加上 `.tpl` 副檔名，並使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及調色盤中其餘色彩作為佔位符來撰寫設定。每當你切換主題時，這個檔案就會用該主題的色彩重新產生。

那個資料夾裡有一個註解完整的 `alacritty.toml.tpl.sample` 可以複製來用。它列出你能使用的每個變數，還有 `_strip` 和 `_rgb` 修飾符，給那些想要不帶 `#` 的色彩或十進位 RGB 色彩的應用程式使用。你的範本優先於 Omarchy 自己的範本，所以你也可以用這個方法來覆寫內建應用程式的佈景方式。

### 發布你的主題

若要分享你的主題，把它放到公開的 git 伺服器上，例如 GitHub。然後其他人就能用那個 URL，透過 Omarchy 選單（`Super + Space`）中的 _Appearance > Theme > Install_ 來安裝它。

把 repo 命名為 `omarchy-[themename]-theme`，安裝後這個主題在主題選取選單中就會正確顯示為單純的 `[themename]`。那個 `[themename]` 會成為主題的目錄名稱，所以它有一些規則：

- 它必須以字母、數字或底線開頭。
- 其餘部分可以包含字母、數字、`.`、`_`、`+` 和 `-`。
- 大寫字母會自動為你轉成小寫。
- 其他任何字元，例如空格、引號或非英文字元，都會在安裝時被拒絕。

所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能順利安裝。

你可以讓你的主題加入[額外主題頁面](https://omarchy.org/themes/)，方法是向 [omarchy-site repo](https://github.com/omacom-io/omarchy-site) 送出 pull request。

### 已安裝主題可以包含什麼

安裝別人的主題應該只改變你的桌面外觀，絕不改變它執行什麼。所以 Omarchy 會以不同方式對待這兩種主題：

- **你自己撰寫的主題**，放在 `~/.config/omarchy/themes` 裡，可以包含任何你想要的東西。這是你的機器和你的檔案，Omarchy 會套用全部內容。
- **從別人 repo 安裝的主題**，透過 `omarchy theme install` 安裝，會保留所有與色彩有關的內容，並捨棄少數會在你的機器上執行程式碼的檔案。

已安裝主題會捨棄什麼，以及為什麼：

| 檔案 | 為什麼會被捨棄 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的 compositor 在登入時會執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

其他所有東西都仍會完全按照主題作者撰寫的方式運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和預覽都會保留。只有被捨棄的部分會在你的機器上從 `colors.toml` 重新產生。所以如果你要發布主題，不要圍繞那些檔案來打造它。

Omarchy 區分這兩種主題的方式，是看主題內部是否有自己的 git repo，而這正是 `omarchy theme install` 在 clone 時留下的東西。
