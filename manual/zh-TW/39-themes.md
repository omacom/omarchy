# 主題

主題會一次設定整個系統的顏色與背景。Omarchy 內建三十套精美主題。你可以透過 Omarchy 選單 (`Super + Space`) 中的 _Appearance > Theme > Choose_ 在其中選擇，或是直接使用 `Super + Ctrl + T` 跳到主題選擇器。

每套主題都會為桌面、終端機、Neovim、Activity Monitor (btop)、你的瀏覽器 (Chrome、Chromium、Edge 或 Brave)，以及整個 Omarchy shell 定義樣式：頂部列、選單、通知、音量與亮度彈出視窗，還有鎖定畫面。至於 Obsidian，你必須在應用程式內透過 _Appearance > Themes_ 手動選擇 Omarchy 主題。

主題都有一組背景圖片，你可以用 `Super + Ctrl + W` 在其中挑選。若要加入你自己的背景，請參閱 [背景](40-backgrounds.md)。

_Vintage Machines_ 是靠近結尾處的一張獨立卡片。按下 `Enter` 將它開啟，然後從 _Omarchy 95_、_Omadore 64_、_Omiga Workbench_、_Omac OS 9_、_Omac OS X_ 與 _Omarchy XP_ 中挑選，它們會把整個桌面變成另一台電腦，連圖示、指標、標題列、列、螢幕保護程式與鎖定畫面都換成自己的。按下 `Escape` 即可返回。

最後一張卡片 _More themes_ 會開啟社群在 [themes.omarchy.org](https://themes.omarchy.org) 上製作的主題。輸入文字即可搜尋，按下 `Enter` 就能安裝你選好的主題並切換過去。_Appearance > Theme > Update_ 會取得它們的最新版本。你也可以[製作你自己的主題](43-making-your-own-theme.md)。

### 滑鼠游標

開啟 _Appearance > Cursors > Choose_，就能以你目前的顏色預覽這些組合。**Kite** 是預設值，有著摺起造型的指標與旋轉的圓環。**Arcade** 搭配階梯狀邊緣與像素沙漏，並與 Arcade 圖示相配。**Monolith** 是沉穩的一款：無尾的楔形、筆直的邊緣與俐落的直角，等待時則是方塊組成的圓環。這三款都會在你更換主題時跟著你的顏色走。選擇 **Adwaita** 即可回到標準游標。

你自己安裝的游標主題，不論是來自套件，或是放進 `~/.local/share/icons`，都會出現在同一個選擇器中，並有自己的預覽。它們會保留自己的顏色。

你也可以執行 `omarchy cursors list`、`omarchy cursors current` 與 `omarchy cursors set Kite`。透過 _Appearance > Cursors > Install_，或是使用 `omarchy cursors install <git-url>`，就能從 Git 儲存庫安裝一組游標。若要移除，請使用 _Appearance > Cursors > Remove_，或是 `omarchy cursors remove <name>`。移除目前使用中的組合後，系統會切回 Kite。

桌面指標會立即變更。如果某個視窗仍然顯示先前的指標，請結束應用程式，再從啟動器重新開啟。Qt、Electron、XWayland 與 Flatpak 應用程式可能會一直沿用啟動時載入的游標。你先前已開啟的終端機，也可能把先前的選擇傳給它的子程序。

### 應用程式圖示

應用程式啟動器與 dock 中的圖示會以你的主題顏色繪製，所以會跟著主題一起改變。它們來自一組圖示集，你可以在 _Appearance > Icons > Choose_ 中，從各組的預覽裡，用和挑選主題相同的方式，獨立於主題之外另外挑選：

- _Papercraft_ 是預設值：所有已安裝的內容都以同一種風格繪製。Chrome、HEY 或 YouTube 這類以標誌為人所知的應用程式，會保留其形狀，並換上主題的顏色。
- _Arcade_ 會把相同的應用程式繪製成 8-bit 像素風，就像老式遊戲主機會呈現的那樣。
- _Cutout_ 會把它們繪製成帶有紙張邊緣、大膽的手工剪紙印刷風格。這是 _Bound_ 附帶的組合。
- _Original_ 會以開發者原本提供的圖示來顯示每個應用程式。

#### 安裝與製作圖示集

你可以用 _Appearance > Icons > Install_ (或 `omarchy icons install <git url>`) 安裝別人製作的圖示集，並在 _Appearance > Icons > Remove_ 中再次移除它。_Appearance > Icons > Update_ 會取得你已安裝之圖示集的最新版本。

若要製作你自己的圖示集，請把圖示放進 `~/.config/omarchy/icons/<name>/`，每個應用程式一個檔案，並以該應用程式 `.desktop` 檔案 (也就是它的啟動器項目) 中的 `Icon=` 行來命名：

- 以 `.svg` 結尾的檔案會原樣顯示。
- 以 `.svg.tpl` 結尾的檔案會以主題的顏色繪製：在需要填入顏色的地方，寫上 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 加入一個 `preview.png`，就能在選擇器中顯示你的圖示集。沒有的話，Omarchy 會從你的圖示繪製預覽。

位於 `/usr/share/omarchy/icons/papercraft/` 的預設組合是很好的出發點。若要更換預設組合中的單一圖示，請把你的版本放進 `~/.config/omarchy/icons/papercraft/`。

### 開機與登入

電腦啟動時要求你輸入磁碟密碼的畫面，以及登入畫面，也會跟著主題走。每次你切換主題時，它們都會採用該主題的背景、文字、強調色與紅色，如果主題有自己的圖片，還會用它來取代 Omarchy 標誌，所以不需要另外挑選一套解鎖畫面的設計。主題也可以為關機畫面提供一張圖片。在 Apple Silicon Mac 上，不論使用哪套主題，磁碟密碼畫面都會保留 Omarchy 的預設外觀。

![三套主題下的磁碟密碼畫面，每套都以該主題的顏色顯示 Omarchy 標誌與密碼欄位](images/themes-login.webp)

### 各款主題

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
