# 製作你自己的主題

主題是 `~/.config/omarchy/themes` 中的一個資料夾。它的核心是一個色彩檔案 `colors.toml`，Omarchy 會將它轉換成與之搭配的設定，供每個由它套用主題的應用程式使用。只要你的主題在該資料夾內，就會出現在主題選擇選單中。

製作方式有兩種：

- **手動製作。** 複製一個現有主題作為基礎（請看 `/usr/share/omarchy/themes`），然後隨心所欲地調整。
- **使用 Aether。** 內附的 Aether 應用程式讓你能用一個好用的 GUI 來建立新主題，玩轉色彩並搜尋背景。從 `Super + Alt + Space` 的應用程式格狀檢視中啟動它。

### colors.toml 會套用主題到哪些項目

你必須調整的主要檔案是 `colors.toml`。它定義了一組色彩，用來產生下列項目的設定：

- 整個 Omarchy shell（頂部列、選單、通知、OSD 和鎖定畫面）以及 Hyprland
- 終端機（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 瀏覽器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 應用程式、應用程式圖示、輸入法以及螢幕分享選擇器
- 鍵盤背光
- 數個 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 淺色模式

如果你正在製作淺色模式主題，請在 `colors.toml` 的最上方設定 `mode = "light"`。接著它就會自動為所有應用程式配對淺色模式。（在你的主題根目錄放一個名為 `light.mode` 的空檔案也同樣可行。）

### 開機與登入畫面

開機時詢問磁碟機密碼的畫面，以及登入畫面，會在你的主題的 `background` 上以其 `accent` 色繪製 Omarchy 標誌，密碼欄位使用其 `foreground`，密碼錯誤時使用 `red`。它們不需要額外附帶任何東西，而且主題的 `unlock.png` 或 `preview-unlock.png` 不會被使用。在 Apple Silicon Mac 上，無論主題為何，磁碟機密碼畫面都會保持 Omarchy 的預設外觀。

### 為 Omarchy 未涵蓋的應用程式套用主題

如果你使用的應用程式不在上面的清單中，你可以用範本自己教 Omarchy 如何為它套用主題。在 `~/.config/omarchy/themed/` 中放一個檔案，名稱以它產生的設定檔命名再加上 `.tpl` 副檔名，並以 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及調色盤中其餘色彩作為佔位符來撰寫設定。每當你切換主題時，該檔案就會以該主題的色彩重新產生。

該資料夾中有一個附完整註解的 `alacritty.toml.tpl.sample` 可供複製。它列出了所有你能使用的變數，還有 `_strip` 和 `_rgb` 修飾符，適用於希望色彩不帶 `#` 或使用十進位 RGB 的應用程式。你的範本優先於 Omarchy 自己的範本，所以你也可以用這種方式覆寫內建應用程式的佈景方式。

### 發佈你的主題

要分享你的主題，請把它放在公開的 git 伺服器上，例如 GitHub。然後其他人就可以用該 URL，透過 Omarchy 選單（`Super + Space`）中的 _Install > Style > Theme_ 來安裝它。

將儲存庫命名為 `omarchy-[themename]-theme`，安裝後主題在主題選擇選單中就會正確顯示為單純的 `[themename]`。該 `[themename]` 會成為主題的目錄名稱，因此有以下規則：

- 它必須以字母、數字或底線開頭。
- 其餘部分可以包含字母、數字、`.`、`_`、`+` 和 `-`。
- 大寫字母會自動為你轉換為小寫。
- 其他任何東西，例如空格、引號或非英文字元，在安裝時都會被拒絕。

因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能順利安裝。

你可以將你的主題加入[額外主題頁面](https://omarchy.org/themes/)，方法是向 [omarchy-site 儲存庫](https://github.com/omacom-io/omarchy-site) 送出 pull request。

### 已安裝主題可以包含哪些內容

安裝別人的主題應該改變你的桌面外觀，絕不能改變它執行什麼。因此 Omarchy 會以不同的方式對待這兩種主題：

- **你自己撰寫的主題**，放在 `~/.config/omarchy/themes` 中，可以包含你想要的任何東西。這是你的機器和你的檔案，Omarchy 會全部套用。
- **從別人的儲存庫安裝的主題**，透過 `omarchy theme install` 安裝，會保留所有與色彩相關的內容，並捨棄少數幾個會在你的機器上執行程式碼的檔案。

已安裝主題會捨棄哪些項目，以及原因：

| 檔案 | 為何會被捨棄 |
| --- | --- |
| 任何 `.lua` 檔案 | 主題的 `hyprland.lua` 是你的合成器在登入時會執行的 Lua |
| 終端機設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 終端機設定會指定你的終端機要啟動的程式 |
| `vscode.json` | 它會指定要安裝的 VSCode 擴充功能 |

其他所有內容仍然完全按照主題作者所寫的方式運作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和預覽圖都會被保留。只有被捨棄的部分會在你的機器上從 `colors.toml` 重新產生。因此，如果你要發佈主題，不要圍繞這些檔案來打造它。

Omarchy 以主題內部是否有自己的 git 儲存庫來區分這兩種主題，這正是 `omarchy theme install` 在 clone 時所留下的東西。
