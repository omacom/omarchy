# 主題

主題會一次設定整個系統的顏色與背景。Omarchy 內建二十三款精美主題。你可以在 Omarchy 選單 (`Super + Space`) 中透過 _外觀 > 主題 > 選擇_ 來挑選，也可以直接用 `Super + Ctrl + T` 跳到主題選擇器。

每個主題都會為桌面、終端機、Neovim、活動監視器 (btop)、你的瀏覽器 (Chrome、Chromium、Edge 或 Brave)，以及整個 Omarchy 殼層設定樣式：頂端列、選單、通知、音量與亮度彈出視窗，還有鎖定畫面。至於 Obsidian，你必須在應用程式內透過 _外觀 > 主題_ 手動選擇 Omarchy 主題。

主題附有一組背景圖片，你可以用 `Super + Ctrl + W` 在其中挑選。若要加入你自己的背景，請參閱[背景](40-backgrounds.md)。

最後一張卡片 _更多主題_ 會開啟社群在 [themes.omarchy.org](https://themes.omarchy.org) 上製作的主題。輸入文字即可搜尋，按下 `Enter` 就能安裝你選好的主題並切換過去。_外觀 > 主題 > 更新_ 會取得它們的最新版本。你也可以[製作你自己的主題](43-making-your-own-theme.md)。

### 滑鼠游標

開啟 _外觀 > 游標 > 選擇_，就能以你目前的顏色預覽各組游標。**Kite** 是預設值，有著折疊造型的指標與旋轉圓環。**Arcade** 以階梯狀邊緣和像素沙漏，搭配 Arcade 圖示。**Monolith** 則是沉穩的那一款：無尾的楔形、筆直的邊緣與處處硬朗的轉角，以及一圈方塊組成的等待指示。三者都會在你切換主題時跟著你的顏色走。選 **Adwaita** 就能回到標準游標。

你自行安裝的游標主題，不論是從套件安裝，或是放進 `~/.local/share/icons`，都會出現在同一個選擇器中，並有自己的預覽。它們會保留自己的顏色。

你也可以執行 `omarchy cursors list`、`omarchy cursors current` 與 `omarchy cursors set Kite`。若要從 Git 儲存庫安裝一組游標，請使用 _外觀 > 游標 > 安裝_，或執行 `omarchy cursors install <git-url>`。若要移除，請使用 _外觀 > 游標 > 移除_，或執行 `omarchy cursors remove <name>`。移除目前使用中的那一組後，系統會切回 Kite。

桌面指標會立即變更。如果某個視窗仍然顯示先前的指標，請結束應用程式，再從啟動器重新開啟。Qt、Electron、XWayland 與 Flatpak 應用程式可能會保留它們在啟動時載入的游標。你先前已經開啟的終端機，則可能會把先前的選擇傳給它的子程序。

### 應用程式圖示

應用程式啟動器與停靠列中的圖示，會以你的主題顏色繪製，因此會跟著主題一起改變。它們來自圖示集，而圖示集與主題是分開挑選的：請在 _外觀 > 圖示 > 選擇_ 下，透過每組圖示集的預覽來挑選，方式就和挑選主題一樣：

- _Papercraft_ 是預設值：所有已安裝的項目，都以同一種風格繪製。那些以標誌聞名的應用程式，像是 Chrome、HEY 或 YouTube，會保留其形狀，並換上主題的顏色。
- _Arcade_ 會把相同的應用程式繪製成 8 位元像素風，就像老式遊戲主機會呈現的那樣。
- _Original_ 會以製作者原本提供的圖示來顯示每個應用程式。

#### 安裝與製作圖示集

你可以用 _外觀 > 圖示 > 安裝_ (或 `omarchy icons install <git url>`) 安裝別人製作的圖示集，並在 _外觀 > 圖示 > 移除_ 下再次將它移除。_外觀 > 圖示 > 更新_ 會取得你已安裝圖示集的最新版本。

若要製作你自己的圖示集，請把圖示放在 `~/.config/omarchy/icons/<name>/`，每個應用程式一個檔案，並以該應用程式 `.desktop` 檔案 (也就是它的啟動器項目) 中 `Icon=` 那一行的內容來命名：

- 以 `.svg` 結尾的檔案會原樣顯示。
- 以 `.svg.tpl` 結尾的檔案會以主題的顏色繪製：在需要填入顏色的位置寫上 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 加入一個 `preview.png`，讓你的圖示集能顯示在選擇器中。沒有它的話，Omarchy 會從你的圖示繪製預覽。

位於 `/usr/share/omarchy/icons/papercraft/` 的預設圖示集，是很好的出發點。若要更換預設圖示集中的單一圖示，請把你的版本放在 `~/.config/omarchy/icons/papercraft/`。

### 開機與登入

電腦啟動時向你詢問磁碟密碼的畫面，以及登入畫面，也會跟隨主題。每次你切換主題，它們就會換上該主題的背景、文字、強調與紅色等顏色；如果該主題有自己的圖片，也會用那張圖片取代 Omarchy 標誌，因此不需要另外挑選一套解鎖畫面的設計。主題也可以附有關機畫面用的圖片。在 Apple Silicon Mac 上，不論使用哪個主題，磁碟密碼畫面都會保留 Omarchy 的預設外觀。

![三種主題下的磁碟密碼畫面，每種都以該主題的顏色呈現 Omarchy 標誌與密碼欄位](images/themes-login.webp)

### 主題清單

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
