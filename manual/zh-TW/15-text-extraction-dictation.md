# 文字擷取與聽寫

不用打字就能取得文字的兩種方法：從螢幕上的任何內容把它擷取出來，或直接用說的。

### 文字擷取

按下 `Super + Ctrl + Print Screen`，在螢幕上選取一個區域來擷取文字。Tesseract 這個開放原始碼的 OCR（文字辨識）引擎會迅速將選取範圍轉換成文字，並放到剪貼簿上。接著只要按下 `Super + V` 就能貼上。它也在 Omarchy 選單的 _Trigger > Capture_ 下，和其他[擷取工具](14-screenshots-recording.md)放在一起。

這對從圖片頁尾抓取地址，或從網站標題中擷取嵌入的電話號碼非常有幫助。

![一則通知，確認已將選取範圍的文字複製到剪貼簿](images/text-extraction.webp)

### 聽寫

按住 `Right Alt` 並說話，聽寫出的文字就會出現在已聚焦的輸入區域。或按下 `Alt + Space` 開始聽寫，再按一次停止。

支援三種聽寫後端（負責轉錄的程式），而且相同的快捷鍵在每個後端上都能使用。透過 Omarchy 選單的 _Setup > Dictation > Engine_ 選擇一個。選擇後端時，如有需要會安裝它，並將它設為聽寫的預設後端。

| Backend | How it works | Settings |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 在其他所有語言的全新安裝中為預設後端，第一次按下 `Alt + Space` 時會安裝它（65MB 下載）。使用雲端處理，不需下載離線模型 | 它自己的設定視窗，可在其中選擇雲端或本機處理。它會由 `omarchy update` 保持在最新狀態 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 在阿拉伯語、中文、荷蘭語、英語、法語、德語、希臘語、義大利語、日語、韓語、波蘭語、葡萄牙語、西班牙語和越南語的全新安裝中為預設後端，而且它會自行聽出你說的是其中哪一種語言。完全在你的機器上運行，不需要帳戶或背景服務。430MB 下載，另外在 Intel Panther Lake 上約需 440MB，它在那裡使用 NPU 運行。也會去掉「嗯」之類的語助詞和說錯重說的開頭 | 無需設定。當你停止時，它會一次全部輸入；或透過 _Setup > Dictation > Live_，在你說話時同步輸入。你聽寫所在的視窗中的名稱會正確呈現，因為它會在你說話時讀取該視窗，且不會儲存或傳送任何內容。把其他它會聽錯的名稱和詞彙列在 _Setup > Dictation > Words_ 下，一行一個。當它聆聽時，音樂和影片會暫停，頂部列會顯示麥克風圖示，視窗底部會有一道光暈跟隨你的聲音 |
| [Hex](https://anoma.ly/hex/) | 在你的機器上運行。設定期間會下載它的語音模型，並以 `hex.service` 使用者服務的形式運行 | 從頂部列的系統匣圖示開啟它的視窗，或執行 `hex` 來變更模型和其他設定 |

執行 `omarchy default dictation` 來查看目前選的是哪一個。

關於這些按鍵，有幾件事要知道：

- `Right Alt` 與另一個修飾鍵一起使用時也會開始聽寫，因此需要 Alt 的快捷鍵請使用 `Left Alt`。
- 在 `Right Alt` 為 AltGr 的鍵盤配置上，包括你切換到這種配置時，單獨按住它片刻即可聽寫。AltGr 與另一個按鍵一起按下時，仍會輸入其字元。
- 選擇 Superwhisper 會停用它自己的按住快捷鍵，並將它自己的切換鍵設為 `Ctrl + Alt + Space`，使其與 Omarchy 的錄音按鍵分開。Superwhisper 要求至少保留一個它自己的錄音快捷鍵，其取消快捷鍵仍可使用。`~/.config/hypr/` 中不需要任何 Superwhisper 設定。
- 如果你在 `Alt + Space` 成為預設值之前就設定了聽寫，你可能仍保留 `F9` 用於按住說話，或 `Super + Ctrl + X` 用於切換聽寫。agents 面板也使用 `Super + Ctrl + X`。若要把這些按鍵釋放給應用程式和該面板，請在 _Setup > Keyboard > Keybindings_ 下移除任何舊版聽寫綁定。

若要用於你自己的快捷鍵和腳本，請使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。選定的後端會處理錄音和轉錄。

### 新增另一個後端

其他後端無需變更 Omarchy 即可整合：

- 在 `PATH` 上提供一個名為 `omarchy-dictation-<backend>` 的可執行檔，它接受 `start`、`stop` 和 `toggle`，並立即返回，失敗時返回非零狀態。提供者閒置或無法使用時，`stop` 必須成功。
- 提供 `omarchy-install-dictation-<backend>` 來進行設定；`omarchy default dictation <backend>` 會啟動它。它會設定提供者，並在設定成功後呼叫 `omarchy-dictation-use <backend>`，這會停止先前的後端並儲存所選後端。
- 後端名稱使用小寫字母、數字和連字號。
- 透過 Omarchy 選單擴充功能，在 `setup.dictation.engine` 下新增一個選單項目來呼叫該選擇器。
- 選用的桌面整合可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`。
