# 螢幕截圖與錄影

你能從螢幕上擷取的一切，都繫於 `Print Screen` 鍵。單按這個鍵就是螢幕截圖，加上修飾鍵則可以錄影、取色，或擷取某個區域內的文字。如果你的鍵盤根本沒有 `Print Screen` 鍵，`Super + Ctrl + Alt + C` 可以拍出相同的螢幕截圖，而 `Super + Ctrl + C` 則會以選單形式開啟整組功能。

| 快捷鍵 | 功能 |
| ------ | -------- |
| `Print Screen` | 螢幕截圖 |
| `Super + Ctrl + Alt + C` | 螢幕截圖 |
| `Alt + Print Screen` | 螢幕錄影（或停止正在進行的錄影） |
| `Super + Shift + Ctrl + Alt + C` | 無音訊螢幕錄影，略過選單（再按一次即可停止） |
| `Super + Print Screen` | 選色器 |
| `Super + Ctrl + Print Screen` | 從區域擷取文字 |
| `Super + Ctrl + C` | 擷取選單 |
| `Super + Ctrl + .` | 轉碼圖片或影片 |

## 螢幕截圖

按下 `Print Screen`（或 `Super + Ctrl + Alt + C`），Omarchy 的螢幕截圖工具 Omasnap 會在它的疊加層出現之前先擷取焦點所在的顯示器，所以你瞄準時畫面不會在你底下移位。拖曳出任意形狀的區域、點按視窗來擷取該視窗，或點按空白處來擷取整個顯示器。在開始拖曳前先按 `S`，即可擷取捲動區域。改變主意了？再按一次相同的鍵即可關閉 Omasnap。

選好區域後，Omasnap 會儲存擷取結果、將它複製到剪貼簿，並顯示帶有縮圖的通知，就像已儲存的螢幕錄影一樣。選擇 Open 可在圖片檢視器中查看已儲存的截圖，或選擇 Edit 為它加上標註。

標註編輯器可以繪製箭頭、線條、形狀、醒目提示、編號標記和文字，以及安全的遮蔽塗黑。它也能裁切或挖除部分影像、擷取其中的文字，並加上背景襯底。在編輯器中，按 `Return` 可複製並儲存完成的 PNG，按 `Ctrl + C` 可只複製而不儲存，或按 `Ctrl + S` 可只儲存而不複製。

已儲存的螢幕截圖預設會放在 `~/Pictures/Screenshots`，名稱例如 `screenshot-2026-08-13_14-22-05-firefox.png`。設定 `OMASNAP_SCREENSHOT_DIR` 環境變數即可使用其他目錄。關於環境變數該放在哪裡，請參閱[常見問題](51-faq.md)。Omasnap 會在儲存第一張截圖時建立該目錄。在 `~/.config/omasnap/omasnap.conf` 中設定 `[output] autosave = false` 即可停用自動儲存；這時擷取結果只會被複製，並顯示在一個 7 秒的預覽中，你可以用它的釘選按鈕或 `Ctrl + P` 讓預覽留在螢幕上。

在終端機中，`omarchy screenshot` 會開啟相同的疊加層，而且你可以选择它的起始模式：`omarchy capture screenshot region`、`windows`、`fullscreen` 或 `scroll`。再加上第二個參數 `copy` 或 `save`，就會把截圖直接送往該目的地。若要在輸出前先編輯，請使用 `omarchy screenshot --editor=overlay` 開啟全螢幕編輯器，或使用 `omarchy screenshot --editor=window` 在獨立視窗中開啟。

### 用鍵盤操作選取器

選取畫面開啟時，你完全不必使用滑鼠：

| 按鍵 | 功能 |
| --- | -------- |
| `S` | 切換捲動區域模式 |
| `Super + Arrow keys` | 在 Window 模式中於視窗之間移動 |
| `Return` | 擷取反白顯示的視窗 |
| `Ctrl + A` | 擷取焦點所在的完整顯示器 |
| `R` | 還原本工作階段中上次拖曳的區域 |
| `Esc` | 關閉 Omasnap |

這些鍵盤綁定只在 Omasnap 開啟時存在，所以不會與你自己的設定中的任何綁定衝突。

## 螢幕錄影

`Alt + Print Screen` 會開啟 _Trigger > Capture > Screenrecord_，它會詢問你希望音軌收錄什麼：無音訊、桌面音訊、桌面加麥克風，或桌面加麥克風加網路攝影機。最後一個選項只有在你確實有接上攝影機時才會出現。選好之後，Omarchy 的錄影選取器會讓你拖曳出一個區域，或點按視窗或顯示器。若要略過選單並立即以無音訊開始錄影，請按 `Super + Shift + Ctrl + Alt + C`。

錄影結果是位於 `~/Videos` 的 MP4，名稱為 `screenrecording-2026-08-13_14-22-05.mp4`。設定 `OMARCHY_SCREENRECORD_DIR` 即可變更該目錄，但請注意，這個目錄與螢幕截圖目錄不同，它必須事先存在，否則錄影會拒絕開始。

錄影由 gpu-screen-recorder 執行，它以 60fps 在 GPU 上編碼，必要時會退回到 CPU。任何大於 4K 的畫面都會以 4K 錄製，所以檔案到處都能播放。在它不支援的 GPU 上，例如 Apple Silicon 的 GPU，Omarchy 會改用 wf-recorder 錄影。

錄影期間，頂部列會出現一個小小的指示器。點按它即可停止。你也可以再次按 `Alt + Print Screen` 停止，或使用 _Trigger > Capture > Screenrecord_ 下的 _Stop Screenrecording_ 項目，該項目只會在確實有錄影進行時出現。

停止錄影後，系統會先做一點收尾整理才把檔案交給你：第一個影格會被修剪掉，如果有音訊，它的響度會被均勻化（至 -14 LUFS），最開頭的爆音也會被消音。接著會出現帶有錄影縮圖的通知。選擇 _Open_ 可在 Omaview 中播放檔案，或選擇 _Cut_ 在 Omacut 中修剪它。

### 顯示快捷鍵

要製作螢幕錄影教學嗎？開啟 _Trigger > Toggle > Visible Hotkeys On_（或執行 `omarchy toggle visible-hotkeys`），你按下的每個快捷鍵都會以一排按鍵的形式顯示在螢幕上。只有包含 `Super`、`Ctrl` 或 `Alt` 的組合會被顯示，你實際輸入的內容永遠不會出現，所以密碼不會跑進錄影裡。同一個地方的 _Visible Hotkeys Off_ 可以再次將它關閉。

### 網路攝影機疊加層

當你使用網路攝影機錄影時，攝影機畫面會以釘選、裁切過的直式視窗出現在你所錄製畫面的右下角。如果它正好擋住你需要的東西，可以即時調整它的大小：

| 快捷鍵 | 功能 |
| ------ | -------- |
| `Super + Alt + [` | 讓網路攝影機疊加層變小 |
| `Super + Alt + ]` | 讓網路攝影機疊加層變大 |

大小共有三種（小、中、大），快捷鍵會在它們之間逐步切換。中是預設值。它們會與錄影畫面成比例，所以無論你錄製的是 1080p 顯示器還是 6K 顯示器，攝影機都會佔據畫面中相同的比例。而且如果你錄製的是某個區域而非整個顯示畫面，疊加層會錨定在該區域的角落而非顯示器的角落，所以它會留在畫面之內。

你也可以直接用 `omarchy capture webcam resize small` 呼叫它，或用 `reset` 回到中。

## 在通話中分享螢幕

當你在視訊通話中按下分享按鈕時，無論那是在瀏覽器或 Web 應用程式中的 Google Meet、Zoom、Teams 還是 Slack，Omarchy 都會開啟它自己的選取器，詢問對方應該看到什麼。它會跟隨你的主題，並顯示每個選項的預覽。

1. 從通話中開始分享，就像你在任何其他系統上會做的那樣。
2. 選擇要分享的內容：你的一個螢幕（這是選取器開啟時所在的索引標籤）、單一視窗，或你拖曳出的一個區域。
3. 點按預覽。點一次就夠了。

從通話本身停止分享。

任何其他要求擷取你螢幕的應用程式，也會跳出相同的選取器。

## 文字、QR 碼與色彩

`Super + Ctrl + Print Screen` 會選取一個區域，並將其中的文字放到剪貼簿。這部分在[文字擷取](15-text-extraction-dictation.md#text-extraction)中有說明。

_Trigger > Capture > QR Code_ 對 QR 碼使出相同的招數。選取包含該碼的區域，解碼後的值就會進入剪貼簿。它只會尋找 QR 碼，不會尋找其他條碼。

解碼後的值只會進入剪貼簿，不會去其他任何地方。它不會被印出、不會出現在通知中，也不會留在[剪貼簿歷史](11-unified-clipboard-history.md#clipboard-history)裡。QR 碼經常攜帶秘密，例如雙因素驗證的設定碼，而你不會希望那種東西出現在記錄裡。貼上仍然可以正常運作。

`Super + Print Screen`（或 _Trigger > Capture > Color_）會將游標變成滴管。點按螢幕上的任何東西，該色彩就會進入剪貼簿。再按一次快捷鍵即可在不選色的情況下退出。

## 分享前先轉碼

4K 螢幕錄影或手機拍的原始 HEIC 通常太大，沒辦法直接傳送。`Super + Ctrl + .`（或 _Trigger > Transcode_）可以解決這個問題。它會在 `~/Pictures` 和 `~/Videos` 上提供一個模糊搜尋檔案選取器，然後詢問你想要的格式和大小。

圖片會轉成 jpg 或 png，品質分為高、中或低，寬度上限分別為 3160、2160 和 1080 像素。影片會轉成 mp4 或動畫 gif，解析度為 4k、1080p 或 720p。轉換後的檔案會寫在原始檔案旁邊，名稱中帶有解析度（`demo-1080p.mp4`），而其路徑會以檔案 URI 的形式複製到剪貼簿，所以你可以直接將它貼到接受檔案拖放的應用程式中。

如果你已經知道自己想要什麼，它也可以在終端機中運作：`omarchy transcode ~/Videos/demo.mov mp4 1080p`。還有 `omarchy transcode ascii`，它會將圖片轉成 ASCII 文字符號圖。那個功能主要是為了[品牌打造](42-branding.md)。

### 放大與轉錄

另外兩個指令使用[本機模型](32-ai.md#local-models)，所以任何東西都不會離開你的機器：

- `omarchy media upscale photo.png --5k` 會將圖片放大，並將它儲存在原始檔案旁邊。先用 `omarchy models use best upscale` 設定好模型。
- `omarchy media transcribe meeting.m4a` 會印出錄音或影片中所說的內容，而 `omarchy media transcribe talk.mp4 -o talk.srt` 會製作字幕。先用 `omarchy models use best voice` 設定好模型。

## 傳送到其他地方

一旦你有了檔案，`Super + Ctrl + S` 會開啟 Share 選單，並透過 LocalSend 將它傳送到你網路上的另一台裝置。相關說明請參閱 [LocalSend](20-guis.md#localsend)。
