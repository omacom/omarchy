# 主題

主題會一次設定整個系統的顏色與背景。Omarchy 內建二十八款精美主題。你可以透過 Omarchy 選單（`Super + Space`）中的 _Appearance > Theme > Choose_ 在它們之間選擇，或使用 `Super + Ctrl + T` 直接跳到主題選擇器。

每個主題都會為桌面、終端機、Neovim、Activity Monitor (btop)、你的瀏覽器（Chrome、Chromium、Edge 或 Brave），以及整個 Omarchy shell 套用樣式：頂端列、選單、通知、音量與亮度彈出視窗，還有鎖定畫面。至於 Obsidian，你必須在應用程式內透過 _Appearance > Themes_ 手動選擇 Omarchy 主題。

主題附有一組背景圖片，你可以使用 `Super + Ctrl + W` 在它們之間挑選。如要加入自己的背景，請參閱[背景](40-backgrounds.md)。

_Vintage Machines_ 是靠近結尾處一張獨立的卡片。按下 `Enter` 將它開啟，並從 _Omarchy 95_、_Omadore 64_、_Omiga Workbench_、_Omac OS 9_ 與 _Omac OS X_ 之中挑選；它們會把整個桌面變成另一台電腦，連同它們自己的圖示、指標、標題列、列與螢幕保護程式。`Escape` 會返回。

最後一張卡片 _More themes_ 會開啟社群在 [themes.omarchy.org](https://themes.omarchy.org) 上製作的主題。輸入文字即可搜尋，並按下 `Enter` 安裝你選好的主題並切換到該主題。_Appearance > Theme > Update_ 會取得它們的新最新版本。你也可以[製作自己的主題](43-making-your-own-theme.md)。

### 滑鼠游標

開啟 _Appearance > Cursors > Choose_，以你目前的顏色預覽這些組合。**Kite** 是預設款，有著折起的指標與旋轉的圓環。**Arcade** 將階梯狀邊緣與像素沙漏，搭配 Arcade 圖示。**Monolith** 是沉穩的那一款：無尾的楔形，通體都是筆直邊緣與硬朗轉角，等候時則是一圈方塊。三者都會在你更換主題時跟著你的顏色走。選擇 **Adwaita** 即可回到標準游標。

你自行安裝的游標主題，不論是從套件安裝，或是裝進 `~/.local/share/icons`，都會出現在同一個選擇器中，並有自己的預覽。它們會保留自己的顏色。

你也可以執行 `omarchy cursors list`、`omarchy cursors current` 與 `omarchy cursors set Kite`。在 _Appearance > Cursors > Install_ 底下，或以 `omarchy cursors install <git-url>` 從 Git 儲存庫安裝一組。如要移除一組，請使用 _Appearance > Cursors > Remove_ 或 `omarchy cursors remove <name>`。移除目前啟用的組合會恢復為 Kite。

桌面指標會立即變更。如果某個視窗仍顯示先前的指標，請退出應用程式，並從啟動器重新開啟。Qt、Electron、XWayland 與 Flatpak 應用程式可能會保留它們在啟動時載入的游標。你先前已開啟的終端機，也可能把先前的選擇傳給它的子程序。

### 應用程式圖示

應用程式啟動器與 dock 中的圖示會以你的主題顏色繪製，因此會隨著主題一起變更。它們來自一組圖示集，你可以在 _Appearance > Icons > Choose_ 底下，從各組的預覽中分別於主題之外挑選，方式就和挑選主題一樣：

- _Papercraft_ 是預設款：所有隨附安裝的內容，都以同一種風格繪製。像 Chrome、HEY 或 YouTube 這類以標誌為人所知的應用程式，會保留其形狀，並換上主題的顏色。
- _Arcade_ 將同樣的應用程式繪製成 8-bit 像素藝術，就像老式遊戲主機會呈現的那樣。
- _Original_ 則以其製作者給它的圖示顯示每個應用程式。

#### 安裝與製作圖示集

你可以使用 _Appearance > Icons > Install_（或 `omarchy icons install <git url>`）安裝別人製作的圖示集，並在 _Appearance > Icons > Remove_ 底下再次將它移除。_Appearance > Icons > Update_ 會擷取你已安裝的圖示集的最新版本。

若要製作自己的圖示集，請把你的圖示放在 `~/.config/omarchy/icons/<name>/`，每個應用程式一個檔案，並依照該應用程式 `.desktop` 檔案（其啟動器項目）的 `Icon=` 行來命名：

- 以 `.svg` 結尾的檔案會原樣顯示。
- 以 `.svg.tpl` 結尾的檔案會以主題的顏色繪製：在需要放顏色的地方，寫入 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 加入一個 `preview.png`，讓你的圖示集顯示在選擇器中。沒有的話，Omarchy 會從你的圖示繪製預覽。

位於 `/usr/share/omarchy/icons/papercraft/` 的預設圖示集是個很好的起點。若要更換預設圖示集中的單一圖示，請把你的版本放進 `~/.config/omarchy/icons/papercraft/`。

### 開機與登入

電腦啟動時詢問你磁碟密碼的畫面，以及登入畫面，也會跟隨主題。每次你切換主題時，它們都會採用該主題的背景、文字、強調色與紅色；如果主題有自己的圖片，也會以該圖片取代 Omarchy 標誌，因此不需要另外挑選一套解鎖設計。主題也可以附有供關機畫面使用的圖片。在 Apple Silicon Mac 上，不論主題為何，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

![三款主題中的磁碟密碼畫面，每款都以該主題的顏色呈現 Omarchy 標誌與密碼欄位](images/themes-login.webp)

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
