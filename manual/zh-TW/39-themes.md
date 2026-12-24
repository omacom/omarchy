# 主題

主題會一次設定整個系統的顏色與背景。Omarchy 內建二十三款美麗的主題。你可以透過 Omarchy 選單 (`Super + Space`) 中的 _Appearance > Theme_ 在它們之間選擇，或使用 `Super + Ctrl + T` 直接跳到主題選擇器。

每個主題都會為桌面、終端機、Neovim、Activity Monitor (btop)、你的瀏覽器 (Chrome、Chromium、Edge 或 Brave)，以及整個 Omarchy shell 套用樣式：頂部列、選單、通知、音量與亮度彈出視窗，還有鎖定畫面。至於 Obsidian，你必須在應用程式內透過 _Appearance > Themes_ 手動選擇 Omarchy 主題。

主題附有一組背景圖片，你可以使用 `Super + Ctrl + W` 在它們之間挑選。如需加入你自己的背景，請參閱[背景](40-backgrounds.md)。

你在[額外主題頁面](https://omarchy.org/themes/)上可以找到更多主題，甚至可以[製作你自己的主題](43-making-your-own-theme.md)。

### 應用程式圖示

應用程式啟動器與 dock 中的圖示會以你主題的顏色繪製，所以會跟著主題一起改變。它們來自圖示集，你可以在 _Appearance > Icons_ 下與主題分開挑選，挑選方式和主題一樣，都是從各圖示集的預覽中選：

- _Papercraft_ 是預設值：所有已安裝的內容，都以同一種風格繪製。像 Chrome、HEY 或 YouTube 這類以標誌為人所知的應用程式，會保留其形狀，並換上主題的顏色。
- _Arcade_ 會把相同的應用程式繪製成 8-bit 像素藝術，就像老式遊戲主機會呈現的那樣。
- _Original_ 會以製作者提供的圖示顯示每個應用程式。

#### 安裝與製作圖示集

你可以使用 _Install > Style > Icons_ (或 `omarchy icons install <git url>`) 安裝別人製作的圖示集，並在 _Remove > Icons_ 下再次將它移除。_Update > Extra Icons_ 會取得你已安裝圖示集的最新版本。

如要製作你自己的圖示集，請把圖示放在 `~/.config/omarchy/icons/<name>/`，每個應用程式一個檔案，檔案名稱需依照該應用程式 `.desktop` 檔案 (其啟動器項目) 的 `Icon=` 行命名：

- 副檔名為 `.svg` 的檔案會原樣顯示。
- 副檔名為 `.svg.tpl` 的檔案會以主題的顏色繪製：在需要填入顏色之處，寫入 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 加入 `preview.png`，即可在挑選器中顯示你的圖示集。若沒有，Omarchy 會從你的圖示繪製預覽。

位於 `/usr/share/omarchy/icons/papercraft/` 的預設圖示集是很好的起點。若要變更預設圖示集中的單一圖示，請把你的版本放在 `~/.config/omarchy/icons/papercraft/`。

### 開機與登入

電腦啟動時要求輸入磁碟密碼的畫面，以及登入畫面，也會跟隨主題。每次你切換主題時，它們都會換上該主題的背景、文字、強調色與紅色，所以不需要另外挑選解鎖畫面設計。在 Apple Silicon Mac 上，無論主題為何，磁碟密碼畫面都會保留 Omarchy 的預設外觀。

![三種主題下的磁碟密碼畫面，每種都以該主題的顏色呈現 Omarchy 標誌與密碼欄位](images/themes-login.webp)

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
