# 瀏覽器

Omarchy 預設隨附 [Google Chrome](https://www.google.com/chrome/) 作為預設瀏覽器。按下 `Super + Shift + Return`（或 `Super + Shift + B`）即可開啟它，按下 `Super + Shift + Alt + B` 則會開啟私密視窗。它的主題會配合系統其他部分的外觀，所有[網頁應用程式](19-web-apps.md)也都在它裡面執行。

![套用 Omarchy 主題的 Google Chrome，顯示 omarchy.org](images/browsers-chrome.webp)

Chrome 開啟後會直接進入瀏覽器視窗：沒有歡迎畫面或登入提示，不會將使用統計資料與當機報告傳送給 Google，廣告隱私提示也已關閉。只要你想要同步，隨時都能從個人資料按鈕登入你的 Google 帳戶。

如果 Chrome 不合你的口味，你也不必被它綁住。在 Omarchy 選單的 _安裝 > 瀏覽器_ 底下，你會找到 [Chromium](https://www.chromium.org/)（Chrome 所源自的純粹開放原始碼版本）、Edge、Brave、Brave Origin、Firefox、[Zen](https://zen-browser.app/) 和 [Ladybird](https://ladybird.org/)（Edge 僅限 x86 機器）。選一個，Omarchy 就會安裝它、以合理的預設值完成設定，並套用你目前的主題。

## 將其中一個設為預設瀏覽器

安裝瀏覽器並不會讓它自動成為預設瀏覽器。若要切換，請前往 _設定 > 預設 > 瀏覽器_ 並選取一個。目前的預設瀏覽器會以勾號標示，如果你選了尚未安裝的瀏覽器，系統會先將它安裝好。

在終端機中，指令是：

```bash
omarchy default browser firefox
```

不帶任何引數執行它，它會告訴你目前的預設瀏覽器。這會設定整個系統的預設值，所以不只是 Omarchy 的快捷鍵會跟著改變。任何會開啟連結的東西，從聊天應用程式到終端機指令，都會前往你選取的瀏覽器。

## Copy URL 與 Download Video

Chromium 系列瀏覽器（Chromium 本身、Chrome、Edge、Brave 和 Brave Origin）隨附三個 Omarchy 擴充功能：兩個能從瀏覽器延伸到系統的其他部分，一個則能整理 WhatsApp。

**Copy URL** 能以 `Alt + Shift + L` 將目前分頁的網址放到你的剪貼簿。這比點進網址列再複製更快，而且因為它走的是系統剪貼簿，而非瀏覽器自己的剪貼簿，你會收到 Omarchy 通知來確認，網址也會立即出現在[剪貼簿歷史記錄](11-unified-clipboard-history.md)和所有其他應用程式中。如果你偏好用點的，工具列上也有按鈕。

**Download Video** 能以 `Alt + Shift + D` 抓取你正在看的頁面上播放的影片。它會將網址交給 [yt-dlp](https://github.com/yt-dlp/yt-dlp)，所以能用的網站遠不只 YouTube，下載的檔案會落在 `~/Videos`。進度會顯示在與音量和亮度相同的螢幕顯示介面上，就地更新，而不會堆積通知。如果你想讓檔案放到其他地方，請設定 `OMARCHY_YTDLP_DIR`。關於環境變數應該放在哪裡，請參閱[常見問題](51-faq.md)。

這兩個擴充功能都透過一個小幫手與 Omarchy 溝通，這個小幫手會隨著瀏覽器一起為你安裝好。正是這個元件，讓網頁上的影片能進到你的家目錄、網址能進到你的剪貼簿歷史記錄，而這是一般擴充功能自己做不到的。

**WhatsApp Slim** 讓 WhatsApp Web 跟隨你的系統主題，並在視窗較窄時收合它的聊天清單。

這些僅限 Chromium 系列。Firefox 和 Zen 沒有這些擴充功能。

## Firefox and Zen

Firefox 和 Zen 屬於不同系列，所以待遇也不同：Omarchy 會以合理的預設值設定它們，並將它們切換到原生 Wayland 模式（Wayland 是 Omarchy 運作所用的顯示系統），這正是你想要的，能獲得分數縮放和平滑的觸控板捲動。

它們沒有上面的 Chromium 擴充功能，也不會由 Omarchy 套用主題，所以那些部分的體驗要由你自己設定。

## Ladybird

Ladybird 是一款從零寫起的瀏覽器，擁有自己的引擎，而非 Chromium 或 Firefox 的引擎。它仍在 alpha 階段，所以要有心理準備，有些網站還不能用，而且 Omarchy 會原封不動地安裝它：沒有擴充功能、沒有主題、沒有政策。它也沒有私密視窗，所以 `Super + Shift + Alt + B` 會以暫時性個人資料開啟它，並在你關閉時刪除該個人資料。[網頁應用程式](19-web-apps.md)會繼續在 Chrome 或 Chromium 中執行。

## 再次移除其中一個

這些瀏覽器中的任何一個，包括 Chrome，都可以在 _移除 > 瀏覽器_ 底下再次移除。如果另一個瀏覽器仍有安裝，連結之後就會前往 Chrome 或 Chromium。
