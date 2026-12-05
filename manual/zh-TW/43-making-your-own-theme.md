# 打造你自己的主題

你可以把自己的主題加入 `~/.config/omarchy/themes`。只要複製一個現有主題當作基礎（去 `/usr/share/omarchy/themes` 看看），然後盡情調整到你滿意為止。只要你的主題放在那個資料夾裡，就會出現在主題選擇選單中。

你主要需要調整的檔案是 `colors.toml`。它定義了整組色彩，之後會用來產生終端機（Foot/Alacritty/Ghostty/Kitty）、btop、Chrome 與其他 Chromium 瀏覽器、Hyprland、Neovim、Helix、VSCode、Obsidian、Qt 應用程式、鍵盤背光、輸入法、螢幕分享選擇器、應用程式圖示、數個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr），以及整個 Omarchy shell（頂部列、選單、通知、OSD 和鎖定畫面）的設定。

你也可以使用隨附的 Aether 應用程式，透過一個賞心悅目的 GUI 介面來建立新主題，玩轉色彩並搜尋背景。只要在 `Super + Alt + Space` 的應用程式格狀清單中啟動它即可。

### 已安裝的主題可以包含什麼

你在 `~/.config/omarchy/themes` 裡自己撰寫的主題，想放什麼都可以——這是你的機器、你的檔案，Omarchy 會全部套用。

你用 `omarchy theme install` 從別人的 repo 安裝來的主題，會保留所有與色彩有關的內容，並捨棄少數幾種會在你的機器上執行程式碼的檔案：任何 `.lua` 檔案、終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`），以及 `vscode.json`。主題的 `hyprland.lua` 是你的 compositor 在登入時執行的 Lua，終端機設定會指定你的終端機要啟動的程式，而 `vscode.json` 會指定要安裝的 VSCode 擴充功能。安裝別人的主題應該只改變你的桌面外觀，絕不該改變它執行的東西。

其餘一切仍會完全按照主題作者撰寫的方式運作——`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和預覽圖都會保留。只有被捨棄的部分，才會在你的機器上從 `colors.toml` 重新產生。

Omarchy 區分這兩者的方法，是看主題內部是否有自己的 git repo，這正是 `omarchy theme install` 在 clone 時留下的東西。所以你自己寫的主題仍歸你所有，而你從網路上拉下來的主題則只管色彩。

### 淺色模式

如果你在做淺色模式主題，請在 `colors.toml` 的最上方設定 `mode = "light"`。然後它就會自動為所有應用程式配對淺色模式。（舊方法——在主題根目錄放一個名為 `light.mode` 的空白檔案——仍然有效。）

### 開機與登入畫面

開機時要求輸入磁碟機密碼的畫面，以及登入畫面，會在你主題的 `background` 上以 `accent` 色繪製 Omarchy logo，密碼欄位則使用 `foreground`，密碼錯誤時使用 `red`。你不需要為它們額外提供任何東西：Omarchy 已不再使用主題的 `unlock.png` 或 `preview-unlock.png`。在 Apple Silicon Mac 上，無論使用什麼主題，磁碟機密碼畫面都會保持 Omarchy 的預設外觀。

### 為 Omarchy 尚未涵蓋的應用程式套用主題

如果你使用的應用程式不在那份清單裡，你可以自己用範本教 Omarchy 如何為它套用主題。在 `~/.config/omarchy/themed/` 放一個檔案，名稱為它所產生的設定檔名加上 `.tpl` 副檔名，並以 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及調色盤的其餘部分作為佔位符來撰寫設定。每當你切換主題時，該檔案就會以該主題的色彩重新產生。

該資料夾中有一個附有完整註解的 `alacritty.toml.tpl.sample` 可供複製——它列出了所有可用的變數，以及 `_strip` 和 `_rgb` 修飾符，供那些希望色彩不帶 `#` 或以十進位 RGB 表示的應用程式使用。你的範本優先於 Omarchy 自己的範本，所以你也可以用這種方式覆寫內建應用程式的主題套用方式。

### 發布你的主題

如果你想發布你的主題讓其他人使用，你需要把它放到公開的 git 伺服器上，例如 GitHub。然後人們就能在 Omarchy 選單中使用 _安裝 > 樣式 > 主題_，以該 URL 安裝它。建議你遵循 `omarchy-[themename]-theme` 的命名慣例，因為安裝後該主題在主題選擇選單中會正確地僅顯示為 `[themename]`。

那個剩下的 `[themename]` 會成為主題的目錄名稱，所以它必須是 Omarchy 能夠安全傳遞的名稱：它必須以字母、數字或底線開頭，其餘部分可以包含字母、數字、`.`、`_`、`+` 以及 `-`。大寫字母會自動為你轉成小寫，但其他任何東西——空格、引號、非英文字元——都會在安裝時被拒絕，而不會被轉成目錄名稱。所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 以及 `omarchy-c++-theme` 都能順利安裝。

請記住，一旦它從 repo 安裝，它隨附的任何 `.lua`、終端機設定或 `vscode.json` 都會被捨棄，所以不要圍繞這些東西來打造主題。

你可以透過向 [omarchy-site repo](https://github.com/omacom-io/omarchy-site) 送出 pull request，把你的主題加入 [額外主題頁面](https://omarchy.org/themes/)。
