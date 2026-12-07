# 螢幕截圖與錄影

從螢幕上抓取內容的一切功能，都掛在 `Print Screen` 鍵底下。單獨按這顆鍵就能拍一張圖片，加上修飾鍵則可以錄影、取色，或擷取某個區域內的文字。如果你的鍵盤根本沒有 `Print Screen` 鍵，`Super + Ctrl + Alt + C` 可以拍出相同的螢幕截圖，而 `Super + Ctrl + C` 則會以選單形式開啟整組功能。

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | 螢幕截圖 |
| `Super + Ctrl + Alt + C` | 螢幕截圖 |
| `Alt + Print Screen` | 螢幕錄影（或停止正在進行的錄影） |
| `Super + Shift + Ctrl + Alt + C` | 不含音訊的螢幕錄影，跳過選單（再按一次即可停止） |
| `Super + Print Screen` | 取色器 |
| `Super + Ctrl + Print Screen` | 從區域擷取文字 |
| `Super + Ctrl + C` | 擷取選單 |
| `Super + Ctrl + .` | 轉碼圖片或影片 |

## 螢幕截圖

按下 `Print Screen`（或 `Super + Ctrl + Alt + C`），Omasnap，也就是 Omarchy 的螢幕截圖工具，會在覆蓋層出現之前先擷取已聚焦的顯示器，因此你在瞄準時，底下的畫面不會移位。拖曳出任意形狀的區域、點一下視窗來擷取該視窗，或點一下空白處來擷取整個顯示器。在開始拖曳前先按 `S`，即可擷取捲動區域。改變心意了？再按一次相同的按鍵，即可關閉 Omasnap。

選取區域後，Omasnap 會儲存擷取內容、將它複製到剪貼簿，並顯示帶有縮圖的通知，就像已儲存的螢幕錄影一樣。選擇「開啟」，即可在你的圖片檢視器中檢視已儲存的截圖；或選擇「編輯」來為它加上註解。

註解編輯器可以繪製箭頭、線條、形狀、醒目提示、編號標記、文字，以及安全遮蔽。它也可以裁剪或挖去圖片的一部分、擷取其中的文字，並加上背景。在編輯器中，按 `Return` 可複製並儲存完成的 PNG，按 `Ctrl + C` 可只複製而不儲存，或按 `Ctrl + S` 可只儲存而不複製。

已儲存的螢幕截圖預設會落在 `~/Pictures/Screenshots`，名稱例如 `screenshot-2026-08-13_14-22-05-firefox.png`。設定 `OMASNAP_SCREENSHOT_DIR` 環境變數，即可使用其他目錄。關於環境變數該放在哪裡，詳見[常見問題](51-faq.md)。Omasnap 會在儲存第一張截圖時建立該目錄。在 `~/.config/omasnap/omasnap.conf` 中設定 `[output] autosave = false`，即可停用自動儲存；屆時擷取內容只會被複製，並顯示 7 秒的預覽，你可以用它的釘選按鈕或 `Ctrl + P` 讓預覽留在螢幕上。

從終端機執行 `omarchy screenshot` 會開啟相同的覆蓋層，你也可以選擇它的起始模式：`omarchy capture screenshot region`、`windows`、`fullscreen` 或 `scroll`。第二個參數若為 `copy` 或 `save`，會直接把截圖送往該目的地。若要在輸出前先編輯，請使用 `omarchy screenshot --editor=overlay` 開啟全螢幕編輯器，或使用 `omarchy screenshot --editor=window` 在獨立視窗中開啟。

### 用鍵盤操作選擇器

當選擇畫面出現時，你完全不必使用滑鼠：

| Key | Function |
| --- | -------- |
| `S` | 切換捲動區域模式 |
| `Super + Arrow keys` | 在視窗模式中於視窗之間移動 |
| `Return` | 擷取已反白標示的視窗 |
| `Ctrl + A` | 擷取完整的已聚焦顯示器 |
| `R` | 還原本次工作階段中上次拖曳的區域 |
| `Esc` | 關閉 Omasnap |

這些按鍵綁定只在 Omasnap 開啟時存在，因此不會與你自己設定中的任何綁定衝突。

## 螢幕錄影

`Alt + Print Screen` 會開啟 _Trigger > Capture > Screenrecord_，它會詢問你要在音軌中放什麼：無音訊、桌面音訊、桌面加麥克風，或桌面加麥克風加網路攝影機。最後一個選項只有在你確實接上攝影機時才會出現。選好其中一個後，Omarchy 的錄影選擇器會讓你拖曳出一個區域，或點選一個視窗或顯示器。若要跳過選單並立即以無音訊方式開始錄影，按 `Super + Shift + Ctrl + Alt + C`。

結果是一支放在 `~/Videos` 的 MP4，名稱為 `screenrecording-2026-08-13_14-22-05.mp4`。設定 `OMARCHY_SCREENRECORD_DIR` 即可變更位置，但請注意，這個目錄與螢幕截圖目錄不同，它必須事先存在，否則錄影將拒絕開始。

錄影是以 gpu-screen-recorder 執行，它會在 GPU 上以 60fps 編碼，必要時則退回 CPU。任何大於 4K 的內容都會以 4K 錄製，因此檔案到處都能播放。在它不支援的 GPU 上，例如 Apple Silicon，Omarchy 會改用 wf-recorder 錄影。

錄影期間，上方列會出現一個小指示圖示。點一下即可停止。你也可以再次按 `Alt + Print Screen` 來停止，或使用 _Trigger > Capture > Screenrecord_ 底下的 _Stop Screenrecording_ 項目，該項目只有在確實有內容正在錄影時才會出現。

停止時，它會先做一點整理再把檔案交給你：第一個影格會被修剪掉，如果有音訊，它的響度會被均勻化（至 -14 LUFS），而最開頭的爆音會被靜音。接著會出現一則通知，附上錄影的縮圖。選擇 _Open_ 即可在 Omaview 中播放檔案，或選擇 _Cut_ 在 Omacut 中修剪它。

### 網路攝影機覆蓋層

當你使用網路攝影機錄影時，攝影機會以釘選、已裁剪的直式視窗出現在你所錄製畫面的右下角。如果它正好擋住你需要的東西，可以即時調整它的大小：

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | 讓網路攝影機覆蓋層變小 |
| `Super + Alt + ]` | 讓網路攝影機覆蓋層變大 |

共有三種大小（小、中、大），快速鍵會在它們之間逐步切換。中是預設值。它們會依錄影比例縮放，因此無論你錄的是 1080p 顯示器還是 6K 顯示器，攝影機都會佔據畫面相同的比例。而且，如果你錄的是某個區域而非整個顯示畫面，覆蓋層會錨定在該區域的角落而非顯示器的角落，因此它會留在畫面內。

你也可以用 `omarchy capture webcam resize small` 直接呼叫它，或用 `reset` 回到中。

## 在通話中分享你的螢幕

當你按下視訊通話中的分享按鈕時，無論是在瀏覽器或 Web 應用程式中的 Google Meet、Zoom、Teams 還是 Slack，Omarchy 都會開啟自己的選擇器，並詢問對方應該看到什麼。它會跟隨你的主題，並顯示每個選項的預覽。

1. 從通話中開始分享，方式與在任何其他系統上一樣。
2. 選擇要分享的內容：你其中一個螢幕（選擇器會開啟在這個分頁）、單一視窗，或你拖曳出的一個區域。
3. 點一下預覽。點一次就夠了。

從通話本身停止分享。

同一個選擇器也會為任何其他要求擷取你螢幕的應用程式跳出來。

## 文字、QR 碼與色彩

`Super + Ctrl + Print Screen` 會選取一個區域，並將其中的文字放到剪貼簿。這部分在[文字擷取](15-text-extraction-dictation.md#text-extraction)中有說明。

_Trigger > Capture > QR Code_ 會對 QR 碼使出相同的招數。選取包含該碼的區域，解碼後的值就會進入剪貼簿。它只會尋找 QR 碼，不會尋找其他條碼。

解碼後的值只會進入剪貼簿，不會去其他任何地方。它不會被印出、不會出現在通知中，也不會留在[剪貼簿歷史記錄](11-unified-clipboard-history.md#clipboard-history)裡。QR 碼經常攜帶秘密，例如雙重驗證的設定碼，你不會想讓它出現在記錄裡。貼上仍然運作良好。

`Super + Print Screen`（或 _Trigger > Capture > Color_）會將游標變成滴管。在螢幕上點任何東西，該色彩就會落在剪貼簿中。再次按快速鍵，即可不取色就退出。

## 分享前先轉碼

4K 螢幕錄影或手機拍的原始 HEIC 照片，常常大到無法直接傳送。`Super + Ctrl + .`（或 _Trigger > Transcode_）可以解決這個問題。它會在 `~/Pictures` 與 `~/Videos` 上提供一個模糊檔案選擇器，然後詢問你想要的格式與大小。

圖片會轉為 jpg 或 png，可選高、中或低，它們會將寬度上限分別設為 3160、2160 與 1080 像素。影片會轉為 mp4 或動畫 gif，可選 4k、1080p 或 720p。轉換後的檔案會寫在原始檔案旁邊，名稱中帶有解析度（`demo-1080p.mp4`），而路徑會以檔案 URI 的形式複製到剪貼簿，因此你可以直接將它貼到可接受檔案拖放的應用程式中。

它也能從終端機使用，如果你已經知道自己想要什麼的話：`omarchy transcode ~/Videos/demo.mov mp4 1080p`。還有 `omarchy transcode ascii`，它會將圖片變成 ASCII 藝術。那個主要是為了[品牌識別](42-branding.md)而存在的。

## 將它傳送到某個地方

取得檔案後，`Super + Ctrl + S` 會開啟 Share 選單，並透過 LocalSend 將它傳送到你網路上的另一台裝置。詳見 [LocalSend](20-guis.md#localsend)。
