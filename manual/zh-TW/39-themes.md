# 主題

主題會一次設定整個系統的顏色與背景。Omarchy 內建二十九款精美主題。你可以在 Omarchy 選單（`Super + Space`）中透過 _外觀 > 主題 > 選擇_ 來挑選，也可以直接用 `Super + Ctrl + T` 跳到主題選擇器。

每個主題都會為桌面、終端機、Neovim、Activity Monitor (btop)、你的瀏覽器（Chrome、Chromium、Edge 或 Brave），以及整個 Omarchy shell 設定樣式：頂部欄、選單、通知、音量與亮度彈出視窗，還有鎖定畫面。至於 Obsidian，你必須在該應用程式內透過 _外觀 > 主題_ 手動選擇 Omarchy 主題。

每個主題都有一組背景圖片，你可以用 `Super + Ctrl + W` 在其中挑選。若要加入你自己的背景，請參見[背景](40-backgrounds.md)。

_Vintage Machines_ 是靠近末尾的一張獨立卡片。按 `Enter` 開啟它，再從 _Omarchy 95_、_Omadore 64_、_Omiga Workbench_、_Omac OS 9_ 與 _Omac OS X_ 中挑選；它們會把整個桌面變成另一台電腦，連同自己的圖示、指標、標題列、欄、螢幕保護程式與鎖定畫面。按 `Escape` 即可返回。

最後一張卡片 _More themes_ 會開啟社群在 [themes.omarchy.org](https://themes.omarchy.org) 上製作的主題。輸入文字即可搜尋，按 `Enter` 就能安裝你選好的主題並切換到該主題。_外觀 > 主題 > 更新_ 會取得它們的最新版本。你也可以[製作你自己的主題](43-making-your-own-theme.md)。

### 滑鼠游標

開啟 _外觀 > 游標 > 選擇_，即可用你目前的顏色預覽各組游標。**Kite** 是預設款，有著摺疊造型的指標與旋轉的圓環。**Arcade** 搭配階梯狀邊緣與像素沙漏，並與 Arcade 圖示相配。**Monolith** 是較沉穩的一款：無尾的楔形、通體平直的邊緣與硬朗的角落，等待時則是一圈方塊。這三款都會在你切換主題時跟著套用你的顏色。選擇 **Adwaita** 即可回到標準游標。

你自行安裝的游標主題，無論是透過套件安裝，或是放進 `~/.local/share/icons`，都會出現在同一個選擇器中，並帶有自己的預覽。它們會保留自己的顏色。

你也可以執行 `omarchy cursors list`、`omarchy cursors current` 與 `omarchy cursors set Kite`。若要從 Git 儲存庫安裝一組游標，請使用 _外觀 > 游標 > 安裝_，或執行 `omarchy cursors install <git-url>`。若要移除一組，請使用 _外觀 > 游標 > 移除_ 或 `omarchy cursors remove <name>`。移除目前使用中的那一組後，會改回 Kite。

桌面指標會立即變更。如果某個視窗仍顯示先前的指標，請結束該應用程式並從啟動器重新開啟。Qt、Electron、XWayland 與 Flatpak 應用程式可能會保留它們在啟動時載入的游標。已經開啟的終端機也可能把先前的選擇傳給它的子程序。

### 應用程式圖示

應用程式啟動器與 dock 中的圖示會以你主題的顏色繪製，所以會跟著主題一起改變。它們來自圖示集，而圖示集要與主題分開挑選：在 _外觀 > 圖示 > 選擇_ 下，透過每組圖示集的預覽來挑選，就像挑選主題一樣：

- _Papercraft_ 是預設款：所有預先安裝的內容都以同一種風格繪製。以標誌為人所熟知的應用程式，如 Chrome、HEY 或 YouTube，會保留其外形，並換上主題的顏色。
- _Arcade_ 會把相同的應用程式繪製成 8-bit 像素藝術，就像舊式遊戲主機會呈現的那樣。
- _Original_ 會以製作者原本提供的圖示顯示每個應用程式。

#### 安裝與製作圖示集

你可以用 _外觀 > 圖示 > 安裝_（或 `omarchy icons install <git url>`）安裝別人製作的圖示集，也可以在 _外觀 > 圖示 > 移除_ 下再次將它移除。_外觀 > 圖示 > 更新_ 會取得你已安裝圖示集的最新版本。

若要製作你自己的圖示集，請把圖示放在 `~/.config/omarchy/icons/<name>/` 中，每個應用程式一個檔案，並以該應用程式 `.desktop` 檔案（它的啟動器條目）中的 `Icon=` 那一行來命名：

- 結尾為 `.svg` 的檔案會原樣顯示。
- 結尾為 `.svg.tpl` 的檔案會以主題的顏色繪製：在需要填入顏色的位置寫上 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 加上一個 `preview.png`，就能在選擇器中顯示你的圖示集。若沒有，Omarchy 會根據你的圖示繪製預覽。

位於 `/usr/share/omarchy/icons/papercraft/` 的預設圖示集是很好的出發點。若要更換預設圖示集中的單一圖示，請把你的版本放在 `~/.config/omarchy/icons/papercraft/` 中。

### 開機與登入

電腦啟動時要求輸入磁碟密碼的畫面，以及登入畫面，也會跟著套用主題。每次切換主題時，它們都會採用該主題的背景、文字、重點與紅色顏色；如果主題有自己的圖片，也會用它來取代 Omarchy 標誌，因此不需要另外挑選一套解鎖畫面設計。主題也可以為關機畫面提供一張圖片。在 Apple Silicon Mac 上，無論使用哪個主題，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

![三個主題下的磁碟密碼畫面，每個畫面中的 Omarchy 標誌與密碼欄位都是該主題的顏色](images/themes-login.webp)

### 主題一覽

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_

 ![bound](../themes/bound/preview.png)
_Bound_
