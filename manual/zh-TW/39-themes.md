# 主題

主題會一次設定整個系統的顏色和背景。Omarchy 內建二十三套精美主題。你可以透過 Omarchy 選單 (`Super + Space`) 裡的 _外觀 > 主題_ 來選擇它們，或是使用 `Super + Ctrl + T` 直接跳到主題選擇器。

每個主題都會為桌面、終端機、Neovim、Activity Monitor (btop)、你的瀏覽器 (Chrome、Chromium、Edge 或 Brave)，以及整個 Omarchy shell 設定樣式：頂部列、選單、通知、音量和亮度彈出視窗，還有鎖定畫面。對於 Obsidian，你必須在應用程式內透過 _外觀 > 主題_ 手動選擇 Omarchy 主題。

主題有一組背景圖片，你可以使用 `Super + Ctrl + W` 在它們之間挑選。關於加入你自己的背景，請參閱 [背景](40-backgrounds.md)。

你可以在 [額外主題頁面](https://omarchy.org/themes/) 找到更多主題，甚至可以 [製作你自己的主題](43-making-your-own-theme.md)。

### 滑鼠游標

開啟 _外觀 > 游標_，以你目前的顏色預覽這些游標組。**Kite** 有一個摺疊狀的指標和一個旋轉的圓環。**Arcade** 將階梯狀邊緣和像素沙漏與 Arcade 圖示搭配在一起。兩者在你切換主題時都會跟著你的顏色改變。選擇 **Adwaita** 即可回到標準游標。

你自行安裝的游標主題，不論是來自套件，或是放入 `~/.local/share/icons`，都會出現在同一個選擇器中，並帶有自己的預覽。它們會保留自己的顏色。

你也可以執行 `omarchy cursors list`、`omarchy cursors current` 和 `omarchy cursors set Kite`。你可以透過 _安裝 > 樣式 > 游標_ 從 Git 儲存庫安裝一組游標，或使用 `omarchy cursors install <git-url>`。若要移除游標組，請使用 _移除 > 游標_ 或 `omarchy cursors remove <name>`。移除目前使用中的游標組會換回 Adwaita。

桌面指標會立即改變。如果某個視窗仍然顯示先前的指標，請結束該應用程式，並從啟動器重新開啟它。Qt、Electron、XWayland 和 Flatpak 應用程式可能會保留它們在啟動時載入的游標。你已經開啟的終端機可能會將先前的選擇傳給它的子行程。

### 應用程式圖示

應用程式啟動器和 Dock 中的圖示會以你主題的顏色繪製，所以它們會隨著主題一起改變。它們來自圖示集，而你可以在 _外觀 > 圖示_ 下，從每個圖示集的預覽中，獨立於主題之外挑選圖示集，就像挑選主題一樣：

- _Papercraft_ 是預設的：所有已安裝的圖示都以同一種風格繪製。像 Chrome、HEY 或 YouTube 這類以標誌為人所知的應用程式，會保留它的形狀，並套用主題的顏色。
- _Arcade_ 會將相同的應用程式繪製成 8 位元像素風圖案，就像老式遊戲主機會呈現的那樣。
- _Original_ 會為每個應用程式顯示其製作者為它提供的圖示。

#### 安裝與製作圖示集

你可以透過 _安裝 > 樣式 > 圖示_ (或 `omarchy icons install <git url>`) 安裝別人製作的圖示集，並在 _移除 > 圖示_ 下再次將它移除。_更新 > 額外圖示_ 會取得你已安裝圖示集的最新版本。

若要製作你自己的圖示集，請將你的圖示放在 `~/.config/omarchy/icons/<name>/` 中，每個應用程式一個檔案，並以該應用程式的 `.desktop` 檔案 (也就是它的啟動器項目) 中的 `Icon=` 行來命名：

- 以 `.svg` 結尾的檔案會原樣顯示。
- 以 `.svg.tpl` 結尾的檔案會以主題的顏色繪製：在需要放顏色的位置，寫入 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 加入一個 `preview.png`，讓你的圖示集顯示在選擇器中。沒有它的話，Omarchy 會從你的圖示繪製預覽圖。

位於 `/usr/share/omarchy/icons/papercraft/` 的預設圖示集是你很好的起點。若要更換預設圖示集中的單一圖示，請將你的版本放在 `~/.config/omarchy/icons/papercraft/` 中。

### 開機與登入

在電腦啟動時要求你輸入磁碟密碼的畫面，以及登入畫面，也會跟隨主題。每次你切換主題時，它們都會套用該主題的背景、文字、強調色和紅色，所以不需要另外挑選一套解鎖設計。在 Apple Silicon Mac 上，無論使用哪一種主題，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

![三種主題下的磁碟密碼畫面，每個畫面都有該主題顏色的 Omarchy 標誌和密碼欄位](images/themes-login.webp)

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
