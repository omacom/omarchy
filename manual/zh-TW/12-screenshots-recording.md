# 螢幕截圖與螢幕錄影

所有能從螢幕上擷取的東西，都綁在 Print Screen 鍵上。單獨按這個鍵是拍截圖，加上修飾鍵則是錄影、取色，或擷取區域內的文字。如果你的鍵盤根本沒有 Print Screen 鍵，`Super + Ctrl + Alt + C` 可以拍出相同的截圖，`Super + Ctrl + C` 則會把整套功能以選單開啟。

| 熱鍵 | 功能 |
| ------ | -------- |
| `Print Screen` | 螢幕截圖 |
| `Super + Ctrl + Alt + C` | 螢幕截圖 |
| `Alt + Print Screen` | 螢幕錄影（或停止正在進行的錄影） |
| `Super + Shift + Ctrl + Alt + C` | 不錄音訊的螢幕錄影，略過選單（再按一次即可停止） |
| `Super + Print Screen` | 取色工具 |
| `Super + Ctrl + Print Screen` | 從區域擷取文字 |
| `Super + Ctrl + C` | 擷取選單 |
| `Super + Ctrl + .` | 轉碼圖片或影片 |

## 螢幕截圖

按下 `Print Screen`（或 `Super + Ctrl + Alt + C`），Omasnap 會在覆疊介面出現之前先擷取已聚焦的螢幕，所以你瞄準時，畫面不會在你底下移位。拖曳出自由形狀的區域、點一下視窗來擷取它，或點一下空白處來擷取整個螢幕。繪製前先按 `S`，可以擷取捲動區域。改變主意了？再按一次相同的鍵即可關閉 Omasnap。

選好區域後，Omasnap 會儲存擷取內容、複製到剪貼簿，並顯示帶有縮圖的通知，就像儲存好的螢幕錄影一樣。選擇開啟，就能在圖片檢視器中查看儲存好的截圖；選擇編輯，則可以為它加上註解。

註解編輯器可以繪製箭頭、線條、形狀、醒目提示、編號標記、文字，以及安全的遮蔽處理；裁切或挖除圖片的一部分；以 OCR 擷取其中的文字；還能加上背景。在編輯器中，按 `Enter` 可複製並儲存完成的 PNG，按 `Ctrl + C` 可只複製不儲存，或按 `Ctrl + S` 可只儲存不複製。

儲存的螢幕截圖預設會放在 `~/Pictures/Screenshots`，名稱例如 `screenshot-2026-08-13_14-22-05-firefox.png`。設定 `OMASNAP_SCREENSHOT_DIR` 可以改用其他目錄——工作階段環境變數要放在哪裡，請見[常見問題](46-faq.md)。Omasnap 會在儲存第一張截圖時建立該目錄。在 `~/.config/omasnap/omasnap.conf` 中設定 `[output] autosave = false`，可以停用自動儲存；屆時擷取內容只會被複製，並顯示 7 秒的預覽，你可以用釘選按鈕或 `Ctrl + P` 讓預覽留在畫面上。

從終端機執行 `omarchy screenshot` 會開啟相同的覆疊介面，你也可以選擇它的起始模式：`omarchy capture screenshot region`、`windows`、`fullscreen` 或 `scroll`。第二個參數傳入 `copy` 或 `save`，就會把截圖直接送往該目的地。若要在輸出前先編輯，請使用 `omarchy screenshot --editor=overlay` 開啟全螢幕編輯器，或使用 `omarchy screenshot --editor=window` 開啟獨立視窗。

### 用鍵盤操作選取工具

選取介面開著時，你完全不必使用滑鼠：

| 鍵 | 功能 |
| --- | -------- |
| `S` | 切換捲動區域模式 |
| `Super + Arrow keys` | 在視窗模式中於各視窗之間移動 |
| `Return` | 擷取反白顯示的視窗 |
| `Ctrl + A` | 擷取完整已聚焦的螢幕 |
| `R` | 還原本工作階段中上一次繪製的區域 |
| `Esc` | 關閉 Omasnap |

這些鍵綁定只在 Omasnap 開啟時存在，所以不會與你自己設定中的任何綁定衝突。

## 螢幕錄影

`Alt + Print Screen` 會開啟 _Trigger > 擷取 > 螢幕錄影_，它會詢問你要在音軌中收錄什麼：不錄音訊、桌面音訊、桌面加麥克風，或桌面加麥克風加網路攝影機。最後一個選項只有在你真的接了攝影機時才會出現。選好一項後，Omarchy 的錄影選取工具會讓你拖曳出一個區域，或點一下視窗或螢幕。若要略過選單、立即以不錄音訊的方式開始錄影，請按 `Super + Shift + Ctrl + Alt + C`。

錄影是透過 gpu-screen-recorder 進行，它會在 GPU 上以 60fps 編碼，必要時則退回 CPU。任何大於 4K 的內容都會以 4K 錄製，所以檔案到處都能播放。在它不支援的 GPU 上，例如 Apple Silicon，Omarchy 會改用 wf-recorder。成果是放在 `~/Videos` 的 MP4，名稱為 `screenrecording-2026-08-13_14-22-05.mp4`。設定 `OMARCHY_SCREENRECORD_DIR` 可以變更這個位置——但請注意，與螢幕截圖目錄不同，這個目錄必須已經存在，否則錄影會拒絕開始。

錄影期間，工具列上會出現一個小指示圖示。點它即可停止。你也可以再按一次 `Alt + Print Screen` 來停止，或使用 _Trigger > 擷取 > 螢幕錄影_ 下的 _停止螢幕錄影_ 項目，該項目只有在確實有錄影進行中時才會出現。

停止時，系統會先做一點整理再把檔案交給你：第一個畫格會被修剪掉，如果有音訊，會正規化到 -14 LUFS，並把最開頭 PipeWire 擷取的爆音靜音。接著會出現帶有錄影縮圖的通知。選擇 _開啟_ 可以在 Omaview 中播放檔案，或選擇 _剪輯_ 在 Omacut 中修剪它。

### 網路攝影機疊加畫面

當你使用網路攝影機錄影時，攝影機會以釘選、裁切成直式的視窗出現在你正在錄製的任何內容的右下角。如果它正擋在你需要的東西上面，可以即時調整大小：

| 熱鍵 | 功能 |
| ------ | -------- |
| `Super + Alt + [` | 讓網路攝影機疊加畫面變小 |
| `Super + Alt + ]` | 讓網路攝影機疊加畫面變大 |

共有三種大小——小、中、大——熱鍵可以在它們之間逐步切換。中是預設值。它們會與錄影成比例，所以無論你錄的是 1080p 螢幕還是 6K 螢幕，攝影機都會佔據畫面中相同的比例。而且如果你錄的是某個區域而非整個顯示器，疊加畫面會錨定在該區域的角落而非螢幕的角落，所以它會留在畫面內。

你也可以直接用 `omarchy-capture-webcam-resize small` 呼叫它，或使用 `reset` 回到中。

## 文字、QR codes 與顏色

`Super + Ctrl + Print Screen` 會選取一個區域，並以 OCR 將它擷取到剪貼簿。這在[文字擷取與聽寫](11-text-extraction-dictation.md)中有完整的說明。

_Trigger > 擷取 > QR Code_ 對 QR codes 使用相同的手法。選取包含該碼的區域，解碼後的值就會進入剪貼簿。它只尋找 QR codes——否則密集的螢幕內容很容易誤判為條碼。值得知道的是：解碼後的值只會進入剪貼簿，不去其他地方。它不會被印出，不會出現在通知中，並且會被標記為敏感內容，所以不會留在[剪貼簿歷史記錄](08-unified-clipboard-history.md)裡。QR codes 經常帶有秘密——例如 2FA 設定碼背後的 `otpauth://` URI——你不會想讓那種東西留在記錄裡。貼上仍然可以正常運作。

`Super + Print Screen`（或 _Trigger > 擷取 > 顏色_）會把游標變成滴管。點一下畫面上的任何東西，顏色就會進入剪貼簿。再按一次熱鍵可以不取色就退出。

## 分享前先轉碼

4K 螢幕錄影或手機拍的原始 HEIC，常常太大，沒辦法就這樣傳出去。`Super + Ctrl + .`（或 _Trigger > 轉碼_）可以解決這件事。它會在 `~/Pictures` 和 `~/Videos` 上提供模糊搜尋檔案選取器，然後詢問格式和大小。

圖片會轉成 jpg 或 png 的高、中或低，寬度上限分別為 3160、2160 和 1080 像素。影片會轉成 mp4 或動畫 gif 的 4k、1080p 或 720p。轉換後的檔案會寫在原始檔案旁邊，名稱中帶有解析度——`demo-1080p.mp4`——並且路徑會以檔案 URI 的形式複製到剪貼簿，所以你可以直接貼到可接受檔案拖放的應用程式中。

它也可以從終端機運作，如果你已經知道自己想要什麼：`omarchy transcode ~/Videos/demo.mov mp4 1080p`。另外還有 `omarchy transcode ascii`，它會把圖片轉成 ASCII art——那個主要是用於[品牌識別](41-branding.md)。

## 傳送到其他地方

拿到檔案後，`Super + Ctrl + S` 會開啟分享選單，並透過 LocalSend 把它傳送到你網路上的另一台裝置。詳見 [GUIs](22-guis.md)。
