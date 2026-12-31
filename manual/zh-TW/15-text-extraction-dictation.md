# 文字擷取與聽寫

不打字也能取得文字的兩種方式：從螢幕上的任何內容擷取出來，或用說的。

### 文字擷取

按下 `Super + Ctrl + Print Screen` 選取螢幕上的一個區域進行文字擷取。接著，開源 OCR（文字辨識）引擎 Tesseract 會迅速把該選取範圍轉換成文字，並放到剪貼簿。然後你只要按下 `Super + V` 就能貼上。它也在 Omarchy 選單的 _觸發 > 擷取_ 底下，與其餘的 [擷取工具](14-screenshots-recording.md) 放在一起。

這對於從圖片頁尾抓取地址，或從網站標題中擷取嵌入的電話號碼非常有幫助。

![通知，確認已將選取範圍的文字複製到剪貼簿](images/text-extraction.webp)

### 聽寫

按住 `Right Alt` 說話，聽寫出的文字就會出現在目前聚焦的輸入區域。或是按下 `Alt + Space` 開始聽寫，再按一次停止。

支援兩種聽寫後端（負責轉錄的程式），相同的熱鍵在兩種後端上都能使用。透過 Omarchy 選單的 _設定 > 聽寫 > 引擎_ 選擇其中一種。選擇後端後，如有需要會安裝它，並將它設為聽寫的預設值。

| 後端 | 運作方式 | 設定 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 在所有其他語言的全新安裝中為預設值，首次按下 `Alt + Space` 時會安裝它（下載大小 65MB）。使用雲端處理，無需下載離線模型 | 它自己的設定視窗，可在其中選擇雲端或本機處理。由 `omarchy update` 保持最新狀態 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 在阿拉伯語、中文、荷蘭語、英語、法語、德語、希臘語、義大利語、日語、韓語、波蘭語、葡萄牙語、西班牙語和越南語的全新安裝中為預設值，而且它會自行辨識你說的是其中哪一種語言。完全在你的機器上運行，不需要帳號，也沒有背景服務。下載大小 430MB，在 Intel Panther Lake 上還要加上約 440MB，它在該平台上會在 NPU 上運行。也會去除「嗯」之類的語氣詞和說錯重說的開頭 | 不需要任何設定。當你停止時，它會一次全部輸入；使用 _設定 > 聽寫 > 即時_ 時，則會在你說話時同步輸入。你聽寫所在的視窗中的名稱會正確呈現，因為它會在你說話時讀取該視窗，而且不會儲存或傳送任何內容。把其他它會弄錯的名稱和詞彙列在 _設定 > 聽寫 > 詞彙_ 底下，一行一個。當它聆聽時，音樂和影片會暫停，頂部欄會顯示麥克風圖示，視窗底部會有一道光暈隨著你的聲音移動 |

執行 `omarchy default dictation` 查看目前選的是哪一個。

關於這些按鍵，有幾件事要知道：

- `Right Alt` 在與另一個修飾鍵一起使用時也會開始聽寫，所以需要 Alt 的熱鍵請使用 `Left Alt`。
- 在 `Right Alt` 為 AltGr 的鍵盤配置上，包括你切換過去的這類配置，只要單獨按住它一會兒即可聽寫。AltGr 與另一個按鍵一起按下時，仍會輸入它的字元。
- 選擇 Superwhisper 後，會停用它自己的按住熱鍵，並把它的切換鍵設為 `Ctrl + Alt + Space`，使其與 Omarchy 的錄音鍵分開。Superwhisper 需要至少一個它自己的錄音熱鍵，而且它的取消熱鍵仍可使用。`~/.config/hypr/` 中不需要任何 Superwhisper 設定。
- 在 `Alt + Space` 成為預設值之前就已設定聽寫的話，你可能還保留 `F9` 做為按住說話鍵，或以 `Super + Ctrl + X` 切換聽寫。agents 面板也使用 `Super + Ctrl + X`。若要把這些按鍵釋放給應用程式和該面板使用，請在 _設定 > 鍵盤 > 按鍵綁定_ 底下移除任何舊版聽寫綁定。

若要自訂熱鍵和腳本，請使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所選的後端會處理錄音和轉錄。

### 新增其他後端

其他後端可以在不更改 Omarchy 的情況下整合進來：

- 在 `PATH` 上提供一個名為 `omarchy-dictation-<backend>` 的可執行檔，接受 `start`、`stop` 和 `toggle`，並迅速返回，失敗時返回非零狀態。當提供者閒置或無法使用時，`stop` 必須成功。
- 提供 `omarchy-install-dictation-<backend>` 用於設定；`omarchy default dictation <backend>` 會啟動它。它會設定提供者，並在設定成功後呼叫 `omarchy-dictation-use <backend>`，該命令會停止先前的後端並儲存所做的選擇。
- 後端名稱使用小寫字母、數字和連字號。
- 透過 Omarchy 選單擴充功能，在 `setup.dictation.engine` 底下新增一個選單項目來呼叫該選擇器。
- 選用的桌面整合可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`。
