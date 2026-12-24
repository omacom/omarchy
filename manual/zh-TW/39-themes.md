# 主題

主題會一次設定整個系統的顏色和背景。Omarchy 內建二十三個漂亮的主題。你可以透過 Omarchy 選單（`Super + Space`）中的 _外觀 > 主題_ 在其中選擇，或使用 `Super + Ctrl + T` 直接跳到主題選擇器。

每個主題都會為桌面、終端機、Neovim、Activity Monitor (btop)、你的瀏覽器（Chrome、Chromium、Edge 或 Brave），以及整個 Omarchy shell 設定樣式：頂部列、選單、通知、音量和亮度彈出視窗，還有鎖定畫面。至於 Obsidian，你必須在應用程式內透過 _外觀 > 主題_ 手動選擇 Omarchy 主題。

主題有一組背景圖片，你可以用 `Super + Ctrl + W` 在其中挑選。新增你自己的背景請參見 [背景](40-backgrounds.md)。

你可以在 [額外主題頁面](https://omarchy.org/themes/) 找到更多主題，甚至可以 [製作你自己的主題](43-making-your-own-theme.md)。

### 滑鼠游標

開啟 _外觀 > 游標_，就能以你目前的顏色預覽這些游標組。預設的 **Kite** 有一個折疊造型的指標和一個旋轉的圓環。**Arcade** 則把階梯狀邊緣和像素沙漏，搭配 Arcade 圖示。兩者在你切換主題時都會跟著你的顏色走。選擇 **Adwaita** 就能回到標準游標。

你自己安裝的游標主題，不論是從套件安裝，還是放進 `~/.local/share/icons`，都會出現在同一個選擇器中，並有自己的預覽。它們會保留自己的顏色。

你也可以執行 `omarchy cursors list`、`omarchy cursors current` 和 `omarchy cursors set Kite`。從 Git 儲存庫安裝一組游標，請使用 _安裝 > 樣式 > 游標_，或執行 `omarchy cursors install <git-url>`。要移除一組，請使用 _移除 > 游標_，或執行 `omarchy cursors remove <name>`。移除目前使用的那一組後，就會回到 Kite。

桌面指標會立即變更。如果某個視窗仍然顯示之前的指標，請結束該應用程式，再從啟動器重新開啟。Qt、Electron、XWayland 和 Flatpak 應用程式可能會保留它們在啟動時載入的游標。你已經開啟的終端機，可能會把之前的選擇傳給它的子程序。

### 應用程式圖示

應用程式啟動器和 dock 中的圖示，是以你的主題顏色繪製的，所以會跟著主題一起改變。它們來自一個圖示集，而圖示集是在 _外觀 > 圖示_ 下與主題分開挑選的，方式和挑選主題一樣，都是從每一組的預覽中選：

- _Papercraft_ 是預設的圖示集：所有隨附安裝的項目，都以同一種風格繪製。以其標誌為人所知的應用程式，像是 Chrome、HEY 或 YouTube，會保留其形狀，並換上主題的顏色。
- _Arcade_ 把相同的應用程式繪製成 8-bit 像素藝術，就像老式遊戲主機會做的那樣。
- _Original_ 以其製作者提供的圖示顯示每個應用程式。

#### 安裝與製作圖示集

你可以用 _安裝 > 樣式 > 圖示_（或 `omarchy icons install <git url>`）安裝別人製作的圖示集，並在 _移除 > 圖示_ 下再次將它移除。_更新 > 額外圖示_ 會取得你已安裝的那些圖示集的最新版本。

要製作你自己的圖示集，請把你的圖示放在 `~/.config/omarchy/icons/<name>/`，每個應用程式一個檔案，並以該應用程式 `.desktop` 檔案（它的啟動器項目）中 `Icon=` 那一行的內容來命名：

- 以 `.svg` 結尾的檔案會原樣顯示。
- 以 `.svg.tpl` 結尾的檔案會以主題的顏色繪製：在需要填入顏色的地方，寫入 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 新增一個 `preview.png`，讓你的圖示集在選擇器中顯示。沒有這個檔案的話，Omarchy 會從你的圖示繪製一個預覽。

預設圖示集位於 `/usr/share/omarchy/icons/papercraft/`，是很好的起點。要變更預設圖示集中的單一圖示，請把你的版本放在 `~/.config/omarchy/icons/papercraft/`。

### 開機與登入

電腦啟動時要求你輸入磁碟密碼的畫面，以及登入畫面，也會跟著主題走。每次你切換主題時，它們就會換上該主題的背景、文字、強調色和紅色，所以沒有另外的解鎖設計需要挑選。在 Apple Silicon Mac 上，不論使用哪個主題，磁碟密碼畫面都會保留 Omarchy 的預設外觀。

![三種主題下的磁碟密碼畫面，每一種都以該主題的顏色顯示 Omarchy 標誌和密碼欄位](images/themes-login.webp)

### 主題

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
