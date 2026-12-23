# 主題

主題會一次設定整個系統的顏色與背景。Omarchy 內建二十三個美麗的主題。你可以透過 Omarchy 選單（`Super + Space`）中的 _外觀 > 主題_ 在其中選擇，或使用 `Super + Ctrl + T` 直接跳到主題選擇器。

每個主題都會為桌面、終端機、Neovim、Activity Monitor (btop)、你的瀏覽器（Chrome、Chromium、Edge 或 Brave），以及整個 Omarchy shell 設定樣式：頂部列、選單、通知、音量與亮度彈出視窗，還有鎖定畫面。至於 Obsidian，你必須在應用程式內透過 _外觀 > 主題_ 手動選擇 Omarchy 主題。

每個主題都有一組背景圖片，你可以用 `Super + Ctrl + W` 在其中挑選。若要加入你自己的背景，請參閱[背景](40-backgrounds.md)。

你可以在[額外主題頁面](https://omarchy.org/themes/)找到更多主題，甚至[製作你自己的主題](43-making-your-own-theme.md)。

### 應用程式圖示

應用程式啟動器與 dock 中的圖示會以你的主題顏色繪製，因此會隨著主題一起改變。它們來自一套圖示集，你可以在 _外觀 > 圖示_ 下與主題分開挑選，透過每個圖示集的預覽來選，方式就和挑選主題一樣：

- _Papercraft_ 是預設值：所有已安裝的內容，都以同一種風格繪製。Chrome、HEY 或 YouTube 這類以其標誌為人所知的應用程式，會保留其形狀，並換上主題的顏色。
- _Arcade_ 會把相同的應用程式繪製成 8 位元像素風，就像老式遊戲主機會呈現的那樣。
- _Original_ 會以每個應用程式的製作者原本提供的圖示來顯示它。

#### 安裝與製作圖示集

你可以透過 _安裝 > 樣式 > 圖示_（或 `omarchy icons install <git url>`）安裝別人製作的圖示集，並在 _移除 > 圖示_ 下再次將它移除。_更新 > 額外圖示_ 會取得你已安裝的圖示集的最新版本。

若要製作你自己的圖示集，請把圖示放在 `~/.config/omarchy/icons/<name>/`，每個應用程式一個檔案，並以該應用程式的 `.desktop` 檔案（即其啟動器項目）中的 `Icon=` 那一行來命名：

- 以 `.svg` 結尾的檔案會原樣顯示。
- 以 `.svg.tpl` 結尾的檔案會以主題的顏色繪製：在需要填入顏色之處，寫入 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 加入一個 `preview.png`，讓你的圖示集顯示在選擇器中。沒有的話，Omarchy 會用你的圖示繪製預覽。

`/usr/share/omarchy/icons/papercraft/` 中的預設圖示集是很適合的出發點。若要更換預設圖示集中的單一圖示，請把你的版本放在 `~/.config/omarchy/icons/papercraft/`。

### 開機與登入

電腦啟動時要求你輸入磁碟密碼的畫面，以及登入畫面，也會跟隨主題。每次切換主題時，它們都會套用該主題的背景、文字、強調色與紅色，因此沒有另外需要挑選的解鎖設計。在 Apple Silicon Mac 上，無論使用哪個主題，磁碟密碼畫面都會保持 Omarchy 的預設外觀。

![三個主題下的磁碟密碼畫面，每個畫面中的 Omarchy 標誌與密碼欄位都使用該主題的顏色](images/themes-login.webp)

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
