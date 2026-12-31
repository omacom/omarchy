# 螢幕截圖與錄影

螢幕上任何想抓下來的東西，都掛在 `Print Screen` 鍵上。單獨按這個鍵是拍照，搭配修飾鍵則可以錄影、取色，或擷取某個區域裡的文字。如果你的鍵盤根本沒有 `Print Screen` 鍵，`Super + Ctrl + Alt + C` 可以拍出相同的螢幕截圖，而 `Super + Ctrl + C` 會以選單形式開啟整組功能。

| 快捷鍵 | 功能 |
| ------ | -------- |
| `Print Screen` | 螢幕截圖 |
| `Super + Ctrl + Alt + C` | 螢幕截圖 |
| `Alt + Print Screen` | 螢幕錄影（或停止正在進行的錄影） |
| `Super + Shift + Ctrl + Alt + C` | 螢幕錄影，不錄音訊，跳過選單（再按一次即可停止） |
| `Super + Print Screen` | 取色器 |
| `Super + Ctrl + Print Screen` | 從某個區域擷取文字 |
| `Super + Ctrl + C` | 擷取選單 |
| `Super + Ctrl + .` | 將圖片或影片轉碼 |

## 螢幕截圖

按下 `Print Screen`（或 `Super + Ctrl + Alt + C`），Omasnap，也就是 Omarchy 的螢幕截圖工具，會在它的疊加畫面出現之前就先擷取目前焦點所在的螢幕，所以你在瞄準時，底下的畫面不會移位。拖曳出任意形狀的區域、點一下某個視窗來擷取它，或點擊空白處來擷取整個螢幕。在開始拖曳之前先按 `S`，即可擷取可捲動的區域。改變主意了？再按一次相同的鍵，即可關閉 Omasnap。

選好區域後，Omasnap 會儲存擷取的畫面、複製到剪貼簿，並顯示帶有縮圖的通知，和儲存好的螢幕錄影一樣。選擇 Open 可以在你的圖片檢視器中查看儲存的截圖，或選擇 Edit 來為它加上標註。

標註編輯器可以繪製箭頭、線條、形狀、醒目提示、編號標記、文字，以及安全的遮蔽處理。它也可以裁切或挖除圖片的一部分、擷取其中的文字，並加上背景底襯。在編輯器中，按 `Return` 可以複製並儲存完成的 PNG，按 `Ctrl + C` 可以只複製不儲存，或按 `Ctrl + S` 可以只儲存不複製。

儲存的螢幕截圖預設會落在 `~/Pictures/Screenshots`，名稱例如 `screenshot-2026-08-13_14-22-05-firefox.png`。設定 `OMASNAP_SCREENSHOT_DIR` 環境變數即可改用其他目錄。環境變數該放在哪裡，請參見[常見問題](51-faq.md)。Omasnap 會在儲存第一張截圖時建立該目錄。在 `~/.config/omasnap/omasnap.conf` 中設定 `[output] autosave = false`，即可停用自動儲存；此時擷取的畫面只會被複製，並顯示在一個 7 秒的預覽中，你可以用它的釘選按鈕或 `Ctrl + P` 把預覽留在畫面上。

從終端機執行 `omarchy screenshot` 會開啟相同的疊加畫面，而且你可以選擇它的起始模式：`omarchy capture screenshot region`、`windows`、`fullscreen` 或 `scroll`。加上第二個引數 `copy` 或 `save`，即可把截圖直接送往該目的地。若要在輸出前先編輯，請使用 `omarchy screenshot --editor=overlay` 開啟全螢幕編輯器，或使用 `omarchy screenshot --editor=window` 開啟獨立視窗。

### 用鍵盤操作選取器

當選取畫面開啟時，你完全不必使用滑鼠：

| 按鍵 | 功能 |
| --- | -------- |
| `S` | 切換捲動區域模式 |
| `Super + Arrow keys` | 在視窗模式中於各視窗之間移動 |
| `Return` | 擷取醒目提示的視窗 |
| `Ctrl + A` | 擷取目前焦點所在的完整螢幕 |
| `R` | 還原本工作階段中上次拖曳的區域 |
| `Esc` | 關閉 Omasnap |

這些鍵盤綁定只在 Omasnap 開啟時存在，所以不會與你自己設定中的任何東西衝突。

## 螢幕錄影

`Alt + Print Screen` 會開啟 _Trigger > Capture > Screenrecord_，它會詢問你要在音軌中放入什麼：不錄音訊、桌面音訊、桌面加麥克風，或桌面加麥克風加網路攝影機。最後一個選項只有在你確實有接上攝影機時才會出現。選好其中一個後，Omarchy 的錄影選取器會讓你拖曳出一個區域，或點擊某個視窗或螢幕。若要跳過選單並立即開始不錄音訊的錄影，請按 `Super + Shift + Ctrl + Alt + C`。

錄製結果是一個位於 `~/Videos` 的 MP4，名稱為 `screenrecording-2026-08-13_14-22-05.mp4`。設定 `OMARCHY_SCREENRECORD_DIR` 可以變更這個位置，但請注意，這個目錄不像螢幕截圖目錄，它必須事先就存在，否則錄影會拒絕開始。

錄影是在 gpu-screen-recorder 上執行的，它會在 GPU 上以 60fps 編碼，必要時則退回 CPU。任何大於 4K 的內容都會以 4K 錄製，所以檔案到處都能播放。在它不支援的 GPU 上，例如 Apple Silicon 的 GPU，Omarchy 會改用 wf-recorder 錄製。

當你正在錄影時，頂部列會出現一個小小的指示器。點擊它即可停止。你也可以再按一次 `Alt + Print Screen` 來停止，或使用 _Trigger > Capture > Screenrecord_ 底下的 _Stop Screenrecording_ 項目，該項目只會在確實有東西正在錄製時出現。

停止時，它會在把檔案交給你之前先做一點整理：第一個影格會被裁掉，如果有音訊，它的響度會被均勻化（至 -14 LUFS），且最開頭的爆音會被消音。接著會出現一則通知，帶有從錄影中取得的縮圖。選擇 _Open_ 可以在 Omaview 中播放檔案，或選擇 _Cut_ 可以在 Omacut 中修剪它。

### 顯示快捷鍵

正在製作螢幕錄影教學嗎？開啟 _Trigger > Toggle > Visible Hotkeys On_（或執行 `omarchy toggle visible-hotkeys`），你按下的每個快捷鍵都會以一列按鍵的形式顯示在畫面上。只有與 `Super`、`Ctrl` 或 `Alt` 的組合會被顯示，絕不會顯示你輸入的內容，所以密碼不會跑進錄影裡。同一個地方的 _Visible Hotkeys Off_ 會再次將它關閉。

### 網路攝影機疊加畫面

當你搭配網路攝影機錄影時，攝影機畫面會以釘選、裁切過的人像視窗形式，出現在你所錄製內容的右下角。如果它正擋住你需要的東西，可以即時調整它的大小：

| 快捷鍵 | 功能 |
| ------ | -------- |
| `Super + Alt + [` | 讓網路攝影機疊加畫面變小 |
| `Super + Alt + ]` | 讓網路攝影機疊加畫面變大 |

共有三種大小（小、中、大），快捷鍵會在它們之間逐步切換。中是預設值。它們會與錄影成比例，所以無論你錄製的是 1080p 螢幕還是 6K 螢幕，攝影機都會佔據畫面中相同的比例。而且如果你錄製的是某個區域而不是整個顯示器，疊加畫面會錨定在該區域的角落，而不是螢幕的角落，所以它會留在畫面之內。

你也可以直接用 `omarchy capture webcam resize small` 來呼叫它，或用 `reset` 回到中。

## 在通話中分享螢幕

當你在視訊通話中按下分享按鈕時，無論那是在瀏覽器或網頁應用程式中的 Google Meet、Zoom、Teams 還是 Slack，Omarchy 都會開啟它自己的選取器，並詢問對方應該看到什麼。它會跟隨你的主題，並顯示每個選項的預覽。

1. 從通話中開始分享，方式和你在任何其他系統上所做的相同。
2. 選擇要分享的內容：你的其中一個螢幕（這是選取器開啟時所在的標籤頁）、單一視窗，或你拖曳出的一個區域。
3. 點擊預覽。點一次就夠了。

從通話本身停止分享。

同一個選取器也會在任何其他要求擷取你螢幕的應用程式中出現。

## 文字、QR 碼與色彩

`Super + Ctrl + Print Screen` 會選取一個區域，並將其中的文字放到剪貼簿上。這在[文字擷取](15-text-extraction-dictation.md#text-extraction)中有說明。

_Trigger > Capture > QR Code_ 會為 QR 碼使出相同的招數。選取包含該碼的區域，解碼後的值就會進入剪貼簿。它只會尋找 QR 碼，不會尋找其他條碼。

解碼後的值只會進入剪貼簿，不會去其他地方。它不會被印出來，不會出現在通知中，也不會留在[剪貼簿歷史](11-unified-clipboard-history.md#clipboard-history)裡。QR 碼經常攜帶秘密，例如雙因素驗證的設定碼，而你不會希望那樣的東西出現在記錄中。貼上仍然可以正常運作。

`Super + Print Screen`（或 _Trigger > Capture > Color_）會將游標變成滴管。在畫面上點擊任何東西，色彩就會落在剪貼簿上。再按一次快捷鍵，即可在不取色的情況下退出。

## 分享前先轉碼

一段 4K 螢幕錄影，或來自你手機的原始 HEIC，往往太大，大到不能直接傳送。`Super + Ctrl + .`（或 _Trigger > Transcode_）可以解決這個問題。它會在 `~/Pictures` 和 `~/Videos` 上提供一個模糊搜尋的檔案選取器，然後詢問你要的格式和大小。

圖片會轉成 jpg 或 png，品質為高、中或低，它們會將寬度上限分別設為 3160、2160 和 1080 像素。影片會轉成 mp4 或動畫 gif，解析度為 4k、1080p 或 720p。轉換後的檔案會寫在原始檔案旁邊，名稱中帶有解析度（`demo-1080p.mp4`），且路徑會以檔案 URI 的形式複製到剪貼簿，所以你可以直接將它貼到接受檔案拖放的應用程式中。

如果你已經知道自己想要什麼，它也可以從終端機運作：`omarchy transcode ~/Videos/demo.mov mp4 1080p`。還有 `omarchy transcode ascii`，它會將圖片變成 ASCII 藝術。那一個主要是為了[品牌打造](42-branding.md)。

## 傳送到其他地方

一旦你有了檔案，`Super + Ctrl + S` 會開啟 Share 選單，並透過 LocalSend 將它傳送到你網路上的另一台裝置。相關說明請參見 [LocalSend](20-guis.md#localsend)。
