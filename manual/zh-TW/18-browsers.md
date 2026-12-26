# 瀏覽器

Omarchy 預設隨附 [Google Chrome](https://www.google.com/chrome/) 作為預設瀏覽器。按 `Super + Shift + Return`（或 `Super + Shift + B`）即可開啟它，按 `Super + Shift + Alt + B` 則會開啟無痕視窗。它的主題與系統其他部分保持一致，所有 [網頁應用程式](19-web-apps.md) 也都在它裡面執行。

![Google Chrome in the Omarchy theme showing omarchy.org](images/browsers-chrome.webp)

Chrome 一開啟就是瀏覽器視窗：沒有歡迎畫面，也不會跳出登入提示；使用情況統計與當機報告不會傳送給 Google，廣告隱私權提示也已經關閉。如果你想同步，隨時可以透過個人資料按鈕登入 Google 帳戶。

如果 Chrome 不合你的口味，你也不必被它綁住。在 Omarchy 選單的 _安裝 > 瀏覽器_ 底下，你可以找到 [Chromium](https://www.chromium.org/)（Chrome 所源自的純粹開源版本）、Edge、Brave、Brave Origin、Firefox、[Zen](https://zen-browser.app/) 以及 [Ladybird](https://ladybird.org/)（Edge 僅限 x86 電腦）。選一個，Omarchy 就會安裝它、以合理的預設值設定好，並套用你目前的主題。

## 設定為預設瀏覽器

安裝瀏覽器並不會讓它自動變成預設瀏覽器。要切換，請到 _設定 > 預設值 > 瀏覽器_ 選擇。目前的預設瀏覽器會以勾號標示；如果你選了尚未安裝的瀏覽器，系統會先把它裝好。

在終端機裡是這樣：

```bash
omarchy default browser firefox
```

不帶任何參數執行，它就會告訴你目前的預設瀏覽器。這會設定整個系統的預設值，所以不只是 Omarchy 的快捷鍵會跟著走。任何會開啟連結的程式——從聊天應用程式到終端機指令——都會使用你選的瀏覽器。

## 複製 URL 與下載影片

Chromium 家族的瀏覽器（Chromium 本身、Chrome、Edge、Brave 和 Brave Origin）隨附三個 Omarchy 擴充功能：其中兩個把觸角從瀏覽器伸到系統的其他部分，另一個則負責整理 WhatsApp。

**Copy URL** 會用 `Alt + Shift + L` 把目前分頁的網址放到剪貼簿。這比點進網址列再複製更快；而且因為它走的是系統剪貼簿而不是瀏覽器自己的剪貼簿，你會收到 Omarchy 的確認通知，URL 也會立即出現在 [剪貼簿歷史記錄](11-unified-clipboard-history.md) 和其他每個應用程式裡。如果你比較喜歡用點的，工具列也有按鈕。

**Download Video** 會用 `Alt + Shift + D` 抓取你正在看的頁面上播放的影片。它會把 URL 交給 [yt-dlp](https://github.com/yt-dlp/yt-dlp)，所以能用的網站遠不只 YouTube，下載的檔案會落在 `~/Videos`。下載過程中會有通知跟著顯示檔名與大小，最後點一下通知還能播放影片。如果下載失敗，它會說明原因，並提供再試一次的選項。如果你想讓檔案放到別的地方，可以設定 `OMARCHY_YTDLP_DIR`。環境變數該放哪裡，請看 [FAQ](51-faq.md)。

這兩個擴充功能都是透過一個小幫手與 Omarchy 溝通，這個幫手會在安裝瀏覽器時一併裝好。就是靠它，網頁上的影片才能進到你的主目錄，URL 才能進到剪貼簿歷史記錄——這是一般擴充功能自己辦不到的。

**WhatsApp Slim** 會讓 WhatsApp Web 跟隨你的系統主題，並在視窗變窄時收合聊天清單。

這些僅限 Chromium 家族。Firefox 和 Zen 沒有。

## Firefox 與 Zen

Firefox 和 Zen 屬於不同家族，所以待遇也不一樣：Omarchy 會以合理的預設值把它們設定好，並切換成原生 Wayland 模式（Wayland 是 Omarchy 所執行的顯示系統）；分數縮放和流暢的觸控板捲動都需要它。

它們沒有上面那些 Chromium 擴充功能，Omarchy 也不會為它們套用主題，所以這部分體驗得由你自己設定。

## Ladybird

Ladybird 是一套從零寫起的瀏覽器，用的是自己的引擎，不是 Chromium 的也不是 Firefox 的。它還在 alpha 階段，所以有些網站還不能用要有心理準備；Omarchy 也就照原樣安裝：沒有擴充功能、沒有主題、沒有政策。它也沒有無痕視窗，所以按 `Super + Shift + Alt + B` 開啟時，會使用一個暫時設定檔，關閉時就刪除。[網頁應用程式](19-web-apps.md) 會繼續在 Chrome 或 Chromium 裡執行。

## 再次移除瀏覽器

上面任何一款瀏覽器——包括 Chrome——都可以從 _移除 > 瀏覽器_ 移除。移除之後，連結會改走 Chrome 或 Chromium，前提是另一款仍然安裝著。
