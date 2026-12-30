# 主題

一套主題會一次設定整個系統的顏色與背景。Omarchy 內建二十八套漂亮的主題。你可以透過 Omarchy 選單（`Super + Space`）中的 _Appearance > Theme > Choose_ 來選取主題，或使用 `Super + Ctrl + T` 直接跳到主題選擇器。

每套主題都會為桌面、終端機、Neovim、Activity Monitor (btop)、你的瀏覽器（Chrome、Chromium、Edge 或 Brave），以及整個 Omarchy shell 定義樣式：頂部列、選單、通知、音量與亮度彈出視窗，還有鎖定畫面。至於 Obsidian，你必須在應用程式內透過 _Appearance > Themes_ 手動選擇 Omarchy 主題。

主題都有一組背景圖片，你可以用 `Super + Ctrl + W` 在其中挑選。新增你自己的背景請參閱[背景](40-backgrounds.md)。

_Vintage Machines_ 是靠近結尾處一張獨立的卡片。按下 `Enter` 將它開啟，再從 _Omarchy 95_、_Omadore 64_、_Omiga Workbench_、_Omac OS 9_ 與 _Omac OS X_ 中挑選，它們會把整個桌面變成另一台電腦，連自己的圖示、指標、標題列、頂部列、螢幕保護程式與鎖定畫面都一併換上。按 `Escape` 返回。

最後一張卡片 _More themes_ 會開啟社群在 [themes.omarchy.org](https://themes.omarchy.org) 上製作的主題。輸入文字即可搜尋，按下 `Enter` 就會安裝你選好的主題並切換過去。_Appearance > Theme > Update_ 會取得它們的最新版本。你也可以[製作你自己的主題](43-making-your-own-theme.md)。

### 滑鼠游標

開啟 _Appearance > Cursors > Choose_，就能以你目前的顏色預覽這些游標組。**Kite** 是預設游標，有一個摺起的指標和一個旋轉的圓環。**Arcade** 搭配階梯狀邊緣與像素沙漏，並和 Arcade 圖示相襯。**Monolith** 是沉穩的一款：無尾的楔形、通體筆直的邊緣與俐落的硬角，等待時則是一圈方塊。這三款都會在你切換主題時跟著你的顏色走。選取 **Adwaita** 即可回到標準游標。

你自行安裝的游標主題，無論是從套件安裝，還是放進 `~/.local/share/icons`，都會出現在同一個選擇器中，並有自己的預覽。它們會保留自己的顏色。

你也可以執行 `omarchy cursors list`、`omarchy cursors current` 與 `omarchy cursors set Kite`。透過 _Appearance > Cursors > Install_，或使用 `omarchy cursors install <git-url>`，就能從 Git 儲存庫安裝一組游標。若要移除，請使用 _Appearance > Cursors > Remove_ 或 `omarchy cursors remove <name>`。移除目前使用中的游標組後，系統會切回 Kite。

桌面指標會立即變更。如果某個視窗仍然顯示先前的指標，請結束該應用程式，再從啟動器重新開啟。Qt、Electron、XWayland 與 Flatpak 應用程式可能會保留它們在啟動時載入的游標。你先前就已開啟的終端機，也可能把先前的選擇傳給它的子程序。

### 應用程式圖示

應用程式啟動器與 dock 中的圖示會以你的主題顏色繪製，所以它們會跟著主題一起改變。它們來自一套圖示集，而圖示集要和主題分開選取，方式就跟挑主題一樣：在 _Appearance > Icons > Choose_ 下，從每一組的預覽中挑選：

- _Papercraft_ 是預設圖示集：所有已安裝的項目都以同一種風格繪製。像 Chrome、HEY 或 YouTube 這類以標誌為人所知的應用程式，會保留其標誌的形狀，並套上主題的顏色。
- _Arcade_ 會把相同的應用程式繪成 8-bit 像素藝術，就像老式遊戲主機會呈現的那樣。
- _Original_ 會以每個應用程式的製作者所提供的圖示來顯示它。

#### 安裝與製作圖示集

你可以用 _Appearance > Icons > Install_（或 `omarchy icons install <git url>`）安裝別人製作的圖示集，再到 _Appearance > Icons > Remove_ 下將它移除。_Appearance > Icons > Update_ 會取得你已安裝之圖示集的最新版本。

若要製作你自己的圖示集，請把圖示放在 `~/.config/omarchy/icons/<name>/`，每個應用程式一個檔案，檔名取自該應用程式 `.desktop` 檔案（也就是它的啟動器項目）中的 `Icon=` 那一行：

- 副檔名為 `.svg` 的檔案會原樣顯示。
- 副檔名為 `.svg.tpl` 的檔案會以主題的顏色繪製：在要放顏色的位置寫上 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 加上一張 `preview.png`，讓你的圖示集能顯示在選擇器中。沒有的話，Omarchy 會從你的圖示繪製一張預覽圖。

位於 `/usr/share/omarchy/icons/papercraft/` 的預設圖示集是個很好的出發點。若要變更預設圖示集中的單一圖示，請把你的版本放在 `~/.config/omarchy/icons/papercraft/`。

### 開機與登入

電腦啟動時要求你輸入磁碟密碼的畫面，以及登入畫面，也會跟著主題走。每次你切換主題時，它們就會套用該主題的背景、文字、強調色與紅色；如果主題有自己的圖片，還會用它取代 Omarchy 標誌，所以不需要另外挑一套解鎖畫面的設計。主題也可以為關機畫面提供一張圖片。在 Apple Silicon Mac 上，無論使用哪套主題，磁碟密碼畫面都會保留 Omarchy 的預設外觀。

![三套主題下的磁碟密碼畫面，每一套的 Omarchy 標誌與密碼欄位都使用該主題的顏色](images/themes-login.webp)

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
