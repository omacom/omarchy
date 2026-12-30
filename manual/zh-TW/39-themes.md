# 主題

主題會一次設定整個系統的顏色與背景。Omarchy 內建三十套精美主題。你可以透過 Omarchy 選單（`Super + Space`）中的 _外觀 > 主題 > 選擇_ 來挑選，或使用 `Super + Ctrl + T` 直接跳到主題選擇器。

每套主題都會為桌面、終端機、Neovim、Activity Monitor (btop)、你的瀏覽器（Chrome、Chromium、Edge 或 Brave），以及整個 Omarchy shell 設定樣式：頂部列、選單、通知、音量與亮度彈出視窗，還有鎖定畫面。至於 Obsidian，你必須在應用程式內透過 _外觀 > 主題_ 手動選擇 Omarchy 主題。

每套主題都有一組背景圖片，你可以用 `Super + Ctrl + W` 在其中挑選。想加入自己的背景，請參閱[背景](40-backgrounds.md)。

_Vintage Machines_ 是靠近結尾處的一張獨立卡片。按 `Enter` 開啟它，再從 _Omarchy 95_、_Omadore 64_、_Omiga Workbench_、_Omac OS 9_ 與 _Omac OS X_ 中挑選；它們會把整個桌面變成另一台電腦，連圖示、指標、標題列、列、螢幕保護程式與鎖定畫面都一併換掉。按 `Escape` 即可返回。

最後一張卡片 _More themes_ 會開啟社群在 [themes.omarchy.org](https://themes.omarchy.org) 上製作的主題。輸入文字即可搜尋，按 `Enter` 就會安裝你選好的主題並切換過去。_外觀 > 主題 > 更新_ 會取得它們的最新版本。你也可以[製作自己的主題](43-making-your-own-theme.md)。

### 滑鼠游標

開啟 _外觀 > 游標 > 選擇_，就能以你目前的顏色預覽各組游標。**Kite** 是預設款，有著摺疊造型的指標和旋轉的圓環。**Arcade** 將階梯狀邊緣與像素沙漏，搭配 Arcade 圖示一起呈現。**Monolith** 則是沉穩的那一款：無尾的楔形、筆直的邊緣與處處俐落的硬角，等待時則是一圈方塊。三者都會在你切換主題時跟著你的顏色走。選 **Adwaita** 即可回到標準游標。

你自行安裝的游標主題，無論是透過套件安裝，或放進 `~/.local/share/icons`，都會出現在同一個選擇器裡，並帶有自己的預覽。它們會保留自己的顏色。

你也可以執行 `omarchy cursors list`、`omarchy cursors current` 與 `omarchy cursors set Kite`。透過 _外觀 > 游標 > 安裝_，或使用 `omarchy cursors install <git-url>`，就能從 Git 儲存庫安裝一組游標。要移除某組游標，請使用 _外觀 > 游標 > 移除_，或 `omarchy cursors remove <name>`。移除使用中的那組游標後，系統會切回 Kite。

桌面上的指標會立即變更。如果某個視窗仍然顯示先前的指標，請從啟動器退出並重新開啟該應用程式。Qt、Electron、XWayland 與 Flatpak 應用程式可能會一直保留它們在啟動時載入的游標。你先前已經開啟的終端機，也可能把先前的選擇傳給它的子行程。

### 應用程式圖示

應用程式啟動器與 dock 中的圖示，都是以你主題的顏色繪製的，所以會跟著主題一起改變。它們來自圖示集，而圖示集與主題是分開挑選的，位置在 _外觀 > 圖示 > 選擇_；你可以從每一組的預覽中挑選，方式就跟挑主題一樣：

- _Papercraft_ 是預設款：所有隨系統安裝的內容，都以同一種風格繪製。Chrome、HEY 或 YouTube 這類以標誌聞名的應用程式，會保留原來的形狀，並換上主題的顏色。
- _Arcade_ 會把相同的應用程式繪製成 8-bit 像素藝術，就像舊式遊戲主機會呈現的那樣。
- _Original_ 會以製作者原本提供的圖示來顯示每個應用程式。

#### 安裝與製作圖示集

你可以用 _外觀 > 圖示 > 安裝_（或 `omarchy icons install <git url>`）安裝別人製作的圖示集，並在 _外觀 > 圖示 > 移除_ 中再次將它移除。_外觀 > 圖示 > 更新_ 會取得你已安裝圖示集的最新版本。

想自己製作，就把圖示放進 `~/.config/omarchy/icons/<name>/`，一個應用程式對應一個檔案，並以該應用程式 `.desktop` 檔案（也就是它的啟動器項目）中的 `Icon=` 那一行來命名：

- 副檔名為 `.svg` 的檔案會原樣顯示。
- 副檔名為 `.svg.tpl` 的檔案會以主題的顏色繪製：在需要放顏色的地方，寫上 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 加入 `preview.png`，就能在選擇器中展示你的圖示集。沒有它的話，Omarchy 會用你的圖示繪製預覽。

預設圖示集位於 `/usr/share/omarchy/icons/papercraft/`，是很好的起點。想變更預設圖示集中的單一圖示，就把你的版本放進 `~/.config/omarchy/icons/papercraft/`。

### 開機與登入

電腦啟動時要求你輸入磁碟密碼的畫面，以及登入畫面，也會跟著主題走。每次你切換主題，它們就會套用該主題的背景、文字、強調色與紅色，以及該主題自己的圖片（如果有的話）來取代 Omarchy 標誌，所以不需要另外挑選一套解鎖設計。主題也可以為關機畫面提供一張圖片。在 Apple Silicon Mac 上，無論使用哪套主題，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

![三種主題下的磁碟密碼畫面，每一套都以該主題的顏色呈現 Omarchy 標誌與密碼欄位](images/themes-login.webp)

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

 ![giants](../themes/giants/preview.png)
_Giants_
