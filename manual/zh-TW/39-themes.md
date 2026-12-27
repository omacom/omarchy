# 主題

主題會一次設定整個系統的顏色和背景。Omarchy 內建二十三個漂亮的主題。你可以透過 Omarchy 選單（`Super + Space`）中的 _外觀 > 主題 > 選擇_ 在它們之間切換，或使用 `Super + Ctrl + T` 直接跳到主題選擇器。

每個主題都會為桌面、終端機、Neovim、Activity Monitor (btop)、你的瀏覽器（Chrome、Chromium、Edge 或 Brave），以及整個 Omarchy shell 設定樣式：頂部列、選單、通知、音量和亮度彈出視窗，以及鎖定畫面。至於 Obsidian，你必須在應用程式內透過 _外觀 > 主題_ 手動選擇 Omarchy 主題。

主題有一組背景圖片，你可以使用 `Super + Ctrl + W` 在它們之間挑選。如要加入你自己的背景，請參閱[背景](40-backgrounds.md)。

你可以在[額外主題頁面](https://omarchy.org/themes/)找到更多主題，甚至可以[打造你自己的主題](43-making-your-own-theme.md)。

### 滑鼠游標

開啟 _外觀 > 游標 > 選擇_，以你目前的顏色預覽這些游標組。**Kite** 是預設游標，有一個折起來的指標和一個旋轉的圓環。**Arcade** 將階梯狀邊緣和像素沙漏與 Arcade 圖示搭配在一起。**Monolith** 則是嚴肅的那一款：沒有尾巴的楔形、筆直的邊緣和俐落的尖角，等待時則是一圈方塊。這三款都會在你切換主題時跟著你的顏色走。選擇 **Adwaita** 即可回到標準游標。

你自己安裝的游標主題，無論是從套件安裝，還是放進 `~/.local/share/icons`，都會出現在同一個選擇器中，並有自己的預覽。它們會保留自己的顏色。

你也可以執行 `omarchy cursors list`、`omarchy cursors current` 和 `omarchy cursors set Kite`。在 _外觀 > 游標 > 安裝_ 下從 Git 儲存庫安裝一組游標，或使用 `omarchy cursors install <git-url>`。如要移除一組游標，請使用 _外觀 > 游標 > 移除_，或 `omarchy cursors remove <name>`。移除目前使用中的游標組會讓系統改回 Kite。

桌面指標會立即變更。如果某個視窗仍顯示先前的指標，請結束應用程式，再從啟動器重新開啟。Qt、Electron、XWayland 和 Flatpak 應用程式可能會保留它們在啟動時載入的游標。你已經開啟的終端機也可能把先前的選擇傳給它的子程序。

### 應用程式圖示

應用程式啟動器和 dock 中的圖示會以你的主題顏色繪製，因此它們會跟著主題一起改變。它們來自一組圖示集，而圖示集是在 _外觀 > 圖示 > 選擇_ 下與主題分開挑選的，挑選方式和挑選主題一樣，都是從各組的預覽中選：

- _Papercraft_ 是預設圖示集：所有隨附安裝的內容都以同一種風格繪製。以標誌聞名的應用程式，如 Chrome、HEY 或 YouTube，會保留其形狀，並換上主題的顏色。
- _Arcade_ 將同樣的應用程式繪製成 8-bit 像素藝術，就像老式遊戲主機會呈現的那樣。
- _Original_ 會以每個應用程式作者原本提供的圖示顯示它。

#### 安裝和製作圖示集

你可以使用 _外觀 > 圖示 > 安裝_（或 `omarchy icons install <git url>`）安裝別人製作的圖示集，並在 _外觀 > 圖示 > 移除_ 下再次將它移除。_外觀 > 圖示 > 更新_ 會取得你已安裝圖示集的最新版本。

如要製作你自己的圖示集，請把你的圖示放在 `~/.config/omarchy/icons/<name>/`，每個應用程式一個檔案，並以該應用程式 `.desktop` 檔案（它的啟動器項目）中的 `Icon=` 那一行來命名：

- 以 `.svg` 結尾的檔案會原樣顯示。
- 以 `.svg.tpl` 結尾的檔案會以主題的顏色繪製：在需要放顏色的地方寫上 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 加入一個 `preview.png`，讓你的圖示集顯示在選擇器中。沒有它的話，Omarchy 會從你的圖示繪製預覽。

位於 `/usr/share/omarchy/icons/papercraft/` 的預設圖示集是很好的起點。如要變更預設圖示集中的單一圖示，請把你的版本放在 `~/.config/omarchy/icons/papercraft/`。

### 開機與登入

電腦啟動時要求你輸入磁碟密碼的畫面，以及登入畫面，也會跟隨主題。每次你切換主題時，它們都會採用該主題的背景、文字、強調色和紅色，因此不需要另外挑選一套解鎖畫面設計。在 Apple Silicon Mac 上，無論使用哪個主題，磁碟密碼畫面都會保留 Omarchy 的預設外觀。

![三種主題下的磁碟密碼畫面，每種都以該主題的顏色呈現 Omarchy 標誌和密碼欄位](images/themes-login.webp)

### 這些主題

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
