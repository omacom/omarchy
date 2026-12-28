# 主題

主題會一次設定整個系統的顏色與背景。Omarchy 內建二十三款精美主題。你可以在 Omarchy 選單（`Super + Space`）裡透過 _Appearance > Theme > Choose_ 選取，也可以直接用 `Super + Ctrl + T` 跳到主題選擇器。

每個主題都會為桌面、終端機、Neovim、Activity Monitor（btop）、你的瀏覽器（Chrome、Chromium、Edge 或 Brave），以及整個 Omarchy shell 設定樣式：頂部列、選單、通知、音量與亮度彈出視窗，還有鎖定畫面。至於 Obsidian，你必須在應用程式內透過 _Appearance > Themes_ 手動選取 Omarchy 主題。

主題附有一組背景圖片，你可以用 `Super + Ctrl + W` 在其中挑選。新增你自己的背景請見[背景](40-backgrounds.md)。

你可以在[額外主題頁面](https://omarchy.org/themes/)找到更多主題，甚至[製作你自己的主題](43-making-your-own-theme.md)。

### 滑鼠游標

開啟 _Appearance > Cursors > Choose_，就能以你目前的顏色預覽各組游標。**Kite** 是預設游標，有一支摺起的指標和一個旋轉的圓環。**Arcade** 搭配階梯狀邊緣與像素沙漏，並與 Arcade 圖示相配。**Monolith** 是沉穩的一款：無尾的楔形、筆直的邊緣與俐落的硬角貫穿全組，等待時則是一圈方塊。三組都會在你切換主題時跟著你的顏色走。選 **Adwaita** 就能回到標準游標。

你自己安裝的游標主題，無論是從套件安裝，還是放進 `~/.local/share/icons`，都會出現在同一個選擇器裡，並有自己的預覽。它們會保留自己的顏色。

你也可以執行 `omarchy cursors list`、`omarchy cursors current` 和 `omarchy cursors set Kite`。在 _Appearance > Cursors > Install_ 之下，或用 `omarchy cursors install <git-url>`，就能從 Git 儲存庫安裝一組游標。要移除一組，請用 _Appearance > Cursors > Remove_ 或 `omarchy cursors remove <name>`。移除使用中的那一組會切回 Kite。

桌面指標會立即變更。如果某個視窗仍然顯示先前的指標，請結束該應用程式，再從啟動器重新開啟。Qt、Electron、XWayland 與 Flatpak 應用程式可能會保留它們在啟動時載入的游標。你已經開啟的終端機，則可能把先前的選擇傳給它的子程序。

### 應用程式圖示

應用程式啟動器與 Dock 裡的圖示會以你的主題顏色繪製，所以會跟著主題一起改變。它們來自圖示集，而圖示集與主題分開選取，同樣在 _Appearance > Icons > Choose_ 之下，從每一組的預覽中挑選，跟挑選主題的方式一樣：

- _Papercraft_ 是預設的一組：所有已安裝的項目，都以同一種風格繪製。以標誌聞名的應用程式，像是 Chrome、HEY 或 YouTube，會保留其形狀，並換上主題的顏色。
- _Arcade_ 會把相同的應用程式繪製成 8-bit 像素藝術，就像老式遊戲主機會呈現的那樣。
- _Original_ 會以製作者賦予的圖示顯示每一個應用程式。

#### 安裝與製作圖示集

你可以用 _Appearance > Icons > Install_（或 `omarchy icons install <git url>`）安裝別人製作的圖示集，再在 _Appearance > Icons > Remove_ 之下移除它。_Appearance > Icons > Update_ 會取得你已安裝圖示集的最新版本。

要製作你自己的圖示集，把圖示放進 `~/.config/omarchy/icons/<name>/`，每個應用程式一個檔案，並以該應用程式 `.desktop` 檔案（它的啟動器項目）中的 `Icon=` 那一行來命名：

- 以 `.svg` 結尾的檔案會原樣顯示。
- 以 `.svg.tpl` 結尾的檔案會以主題的顏色繪製：在需要填入顏色的位置寫 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 加上一個 `preview.png`，讓你的圖示集出現在選擇器裡。沒有它的話，Omarchy 會從你的圖示繪製預覽。

位於 `/usr/share/omarchy/icons/papercraft/` 的預設圖示集是很好的出發點。要變更預設圖示集中的單一圖示，把你的版本放進 `~/.config/omarchy/icons/papercraft/`。

### 開機與登入

電腦啟動時要求你輸入磁碟密碼的畫面，以及登入畫面，也會跟隨主題。每次你切換主題，它們就會套用該主題的背景、文字、強調色與紅色，如果該主題有自己的圖片，也會用它取代 Omarchy 標誌，所以沒有另一套要挑選的解鎖設計。主題也可以有一張關機畫面用的圖片。在 Apple Silicon Mac 上，無論使用哪個主題，磁碟密碼畫面都會保留 Omarchy 的預設外觀。

![三個主題下的磁碟密碼畫面，每一個的 Omarchy 標誌與密碼欄位都是該主題的顏色](images/themes-login.webp)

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
