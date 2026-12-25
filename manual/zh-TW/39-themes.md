# 主題

一套主題會一次設定整個系統的顏色與背景。Omarchy 內建二十三套漂亮的主題。你可以透過 Omarchy 選單 (`Super + Space`) 中的 _Appearance > Theme > Choose_ 在其中選取，或是直接使用 `Super + Ctrl + T` 跳到主題選擇器。

每套主題都會為桌面、終端機、Neovim、Activity Monitor (btop)、你的瀏覽器 (Chrome、Chromium、Edge 或 Brave)，以及整個 Omarchy shell 設定樣式：頂部欄、選單、通知、音量與亮度彈出視窗，以及鎖定畫面。至於 Obsidian，你必須在應用程式內透過 _Appearance > Themes_ 手動選取 Omarchy 主題。

主題附有一組背景圖片，你可以使用 `Super + Ctrl + W` 在其中挑選。如需加入你自己的背景，請參閱[背景](40-backgrounds.md)。

你可以在[額外主題頁面](https://omarchy.org/themes/)找到更多主題，甚至可以[製作你自己的主題](43-making-your-own-theme.md)。

### 滑鼠游標

開啟 _Appearance > Cursors > Choose_，即可在你目前的顏色下預覽各組游標。**Kite** 是預設游標，有一個摺疊造型的指標和一個旋轉的圓環。**Arcade** 則將階梯狀邊緣與像素沙漏和 Arcade 圖示搭配在一起。兩者都會在你變更主題時跟隨你的顏色變化。選取 **Adwaita** 即可回到標準游標。

你自行安裝的游標主題，無論是透過套件安裝，還是放進 `~/.local/share/icons`，都會出現在同一個選擇器中，並附有自己的預覽。它們會保留自己的顏色。

你也可以執行 `omarchy cursors list`、`omarchy cursors current` 和 `omarchy cursors set Kite`。若要從 Git 儲存庫安裝一組游標，請使用 _Appearance > Cursors > Install_，或是執行 `omarchy cursors install <git-url>`。若要移除一組游標，請使用 _Appearance > Cursors > Remove_，或是執行 `omarchy cursors remove <name>`。移除目前使用中的游標組會換回 Kite。

桌面指標會立即變更。如果某個視窗仍然顯示之前的指標，請退出該應用程式，再從啟動器重新開啟。Qt、Electron、XWayland 與 Flatpak 應用程式可能會保留它們在啟動時載入的游標。你已經開啟的終端機也可能將先前的選擇傳遞給它的子程序。

### 應用程式圖示

應用程式啟動器與 Dock 中的圖示都會以你主題的顏色繪製，所以會跟著主題一起變化。它們來自一套圖示集，你可以在 _Appearance > Icons > Choose_ 下與主題分開挑選，從每套圖示集的預覽中選取，方式就和挑選主題一樣：

- _Papercraft_ 是預設圖示集：所有隨系統安裝的內容都以同一種風格繪製。像 Chrome、HEY 或 YouTube 這類以標誌為人所知的應用程式，會保留其形狀，並套用主題的顏色。
- _Arcade_ 會將同樣的應用程式繪製成 8 位元像素藝術，就像舊式遊戲主機那樣。
- _Original_ 會以每個應用程式開發者原本提供的圖示來顯示它。

#### 安裝與製作圖示集

你可以透過 _Appearance > Icons > Install_（或 `omarchy icons install <git url>`）安裝別人製作的圖示集，並在 _Appearance > Icons > Remove_ 下再次移除它。_Appearance > Icons > Update_ 會取得你已安裝圖示集的最新版本。

若要製作你自己的圖示集，請將圖示放在 `~/.config/omarchy/icons/<name>/` 中，每個應用程式一個檔案，並依照該應用程式的 `.desktop` 檔案（也就是它的啟動器項目）中 `Icon=` 那一行來命名：

- 以 `.svg` 結尾的檔案會原樣顯示。
- 以 `.svg.tpl` 結尾的檔案會以主題的顏色繪製：在要放顏色之處寫上 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 加入一個 `preview.png`，讓你的圖示集顯示在選擇器中。沒有它的話，Omarchy 會從你的圖示繪製一份預覽。

位於 `/usr/share/omarchy/icons/papercraft/` 的預設圖示集是一個很好的起點。若要變更預設圖示集中的單一圖示，請將你的版本放在 `~/.config/omarchy/icons/papercraft/` 中。

### 開機與登入

電腦啟動時要求你輸入磁碟密碼的畫面，以及登入畫面，也會跟隨主題。每次你切換主題時，它們都會採用該主題的背景、文字、強調色與紅色，所以不需要另外挑選解鎖畫面設計。在 Apple Silicon Mac 上，無論使用哪套主題，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

![三種主題下的磁碟密碼畫面，每一種都以該主題的顏色呈現 Omarchy 標誌與密碼欄位](images/themes-login.webp)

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
