# 主題

主題會一次設定整個系統的顏色和背景。Omarchy 內建三十個漂亮的主題。你可以透過 Omarchy 選單（`Super + Space`）中的 _外觀 > 主題 > 選擇_ 在它們之間選擇，或使用 `Super + Ctrl + T` 直接跳到主題選擇器。

每個主題都會為桌面、終端機、Neovim、Activity Monitor (btop)、你的瀏覽器（Chrome、Chromium、Edge 或 Brave），以及整個 Omarchy shell 套用樣式：頂部列、選單、通知、音量和亮度彈出視窗，還有鎖定畫面。至於 Obsidian，你必須在應用程式內透過 _外觀 > 主題_ 手動選擇 Omarchy 主題。

主題都有一組背景圖片，你可以使用 `Super + Ctrl + W` 在它們之間挑選。如要加入你自己的背景，請參閱[背景](40-backgrounds.md)。

_Vintage Machines_ 是靠近結尾處的一張獨立卡片。按下 `Enter` 將其開啟，然後從 _Omarchy 95_、_Omadore 64_、_Omiga Workbench_、_Omac OS 9_ 和 _Omac OS X_ 中選擇，它們會把整個桌面變成另一台電腦，擁有各自的圖示、指標、標題列、列、螢幕保護程式和鎖定畫面。`Escape` 會返回。

最後一張卡片 _更多主題_ 會開啟社群在 [themes.omarchy.org](https://themes.omarchy.org) 上製作的主題。輸入文字來搜尋，然後按下 `Enter` 安裝你選好的主題並切換到它。_外觀 > 主題 > 更新_ 會取得它們的最新版本。你也可以[製作你自己的主題](43-making-your-own-theme.md)。

### 滑鼠游標

開啟 _外觀 > 游標 > 選擇_，以你目前的顏色預覽這些組合。**Kite** 是預設值，有著摺疊造型的指標和旋轉的圓環。**Arcade** 將階梯狀邊緣和像素沙漏與 Arcade 圖示搭配在一起。**Monolith** 是沉穩的一款：無尾的楔形、筆直的邊緣和俐落的硬朗轉角，還有由方塊組成的等待圓環。這三款都會在你切換主題時跟著你的顏色走。選擇 **Adwaita** 即可回到標準游標。

你自行安裝的游標主題，無論是從套件安裝，或是放進 `~/.local/share/icons`，都會出現在同一個選擇器中，並有自己的預覽。它們會保留自己的顏色。

你也可以執行 `omarchy cursors list`、`omarchy cursors current` 和 `omarchy cursors set Kite`。透過 _外觀 > 游標 > 安裝_ 或使用 `omarchy cursors install <git-url>`，從 Git 儲存庫安裝一組游標。若要移除一組，請使用 _外觀 > 游標 > 移除_ 或 `omarchy cursors remove <name>`。移除使用中的組合後，系統會回到 Kite。

桌面指標會立即變更。如果某個視窗仍顯示先前的指標，請退出應用程式，再從啟動器重新開啟。Qt、Electron、XWayland 和 Flatpak 應用程式可能會保留它們在啟動時載入的游標。你已經開啟的終端機，可能會把先前的選擇傳給它的子程序。

### 應用程式圖示

應用程式啟動器和 dock 中的圖示會以你主題的顏色繪製，所以會跟著主題一起改變。它們來自一組圖示集，你可以在 _外觀 > 圖示 > 選擇_ 下，從每一組的預覽中個別挑選，方式就和挑選主題一樣：

- _Papercraft_ 是預設值：所有隨附安裝的項目，都以同一種風格繪製。以標誌聞名的應用程式，如 Chrome、HEY 或 YouTube，會保留其形狀，並染上主題的顏色。
- _Arcade_ 把相同的應用程式繪製成 8-bit 像素藝術，就像老式遊戲主機會呈現的那樣。
- _Cutout_ 把它們繪製成帶有紙張邊緣、大膽的手工剪裁印刷品。這是 _Bound_ 隨附的圖示集。
- _Original_ 會以製作者原本給予的圖示顯示每個應用程式。

#### 安裝與製作圖示集

你可以使用 _外觀 > 圖示 > 安裝_（或 `omarchy icons install <git url>`）安裝別人製作的圖示集，並在 _外觀 > 圖示 > 移除_ 下再次將它移除。_外觀 > 圖示 > 更新_ 會抓取你已安裝圖示集的最新版本。

若要製作你自己的圖示集，請把圖示放在 `~/.config/omarchy/icons/<name>/`，每個應用程式一個檔案，並依照該應用程式 `.desktop` 檔案（它的啟動器項目）中的 `Icon=` 行來命名：

- 副檔名為 `.svg` 的檔案會原樣顯示。
- 副檔名為 `.svg.tpl` 的檔案會以主題的顏色繪製：在需要填入顏色之處寫入 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 加入一個 `preview.png`，讓你的圖示集顯示在選擇器中。如果沒有，Omarchy 會從你的圖示繪製預覽。

預設圖示集位於 `/usr/share/omarchy/icons/papercraft/`，是個很好的起點。若要變更預設圖示集中的單一圖示，請把你的版本放在 `~/.config/omarchy/icons/papercraft/`。

### 開機與登入

當電腦啟動時要求你輸入磁碟密碼的畫面，以及登入畫面，也會跟著主題走。每次你切換主題時，它們就會採用該主題的背景、文字、強調色和紅色，以及其專屬圖片（如果有的話）來取代 Omarchy 標誌，所以不需要另外挑選一套解鎖畫面設計。主題也可以為關機畫面提供一張圖片。在 Apple Silicon Mac 上，無論使用哪個主題，磁碟密碼畫面都會保留 Omarchy 的預設外觀。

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
