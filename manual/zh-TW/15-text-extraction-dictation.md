# 文字擷取與聽寫

有兩種方法不用打字就能取得文字：從螢幕上的任何內容擷取出來，或是直接說出來。

### 文字擷取

按下 `Super + Ctrl + Print Screen` 選取螢幕上的一個區域進行文字擷取。Tesseract，一款開源的 OCR（文字辨識）引擎，接著會迅速將該選取範圍轉換成文字並放到剪貼簿上。然後你只要按下 `Super + V` 就能貼上。它也位於 Omarchy 選單的 _觸發 > 擷取_ 下，與其他[擷取工具](14-screenshots-recording.md)放在一起。

這對於抓取圖片頁尾中的地址，或是嵌在網站標題裡的電話號碼，特別好用。

![一則通知，確認已將選取範圍的文字複製到剪貼簿](images/text-extraction.webp)

### 聽寫

按住 `Right Alt` 並開口說話，聽寫出的文字就會出現在目前聚焦的輸入區域。或是按下 `Alt + Space` 開始聽寫，再按一次停止。

目前支援四種聽寫後端（實際負責轉錄的程式），而且每一種都使用相同的快捷鍵。透過 Omarchy 選單中的 _設定 > 聽寫 > 引擎_ 選擇其中一種。選取後端時，如有需要會自動安裝，並將其設為聽寫的預設後端。

| 後端 | 運作方式 | 設定 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 在其他所有語言的全新安裝中為預設值，首次按下 `Alt + Space` 時會安裝它（65MB 下載）。使用雲端處理，不需下載離線模型 | 它自己的設定視窗，可在其中選擇雲端或本機處理。由 `omarchy update` 保持更新 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 在阿拉伯語、中文、荷蘭語、英語、法語、德語、希臘語、義大利語、日語、韓語、波蘭語、葡萄牙語、西班牙語和越南語的全新安裝中為預設值，而且它會自行聽出你說的是其中哪一種。完全在你的機器上運行，不需要帳戶，也沒有背景服務。下載大小為 430MB，在 Intel Panther Lake 上還要再加約 440MB，在該平台上它會在 NPU 上運行。也會移除「嗯」之類的贅詞和說錯重開的開頭 | 不需要任何設定。它會在你停止時一次全部輸入，或是啟用 _設定 > 聽寫 > 即時_ 後在你說話時同步輸入。你聽寫所輸入視窗中的名稱會正確呈現，因為它會在你說話時讀取該視窗，而且不會儲存或傳送任何內容。把其他它聽錯的名稱和詞彙列在 _設定 > 聽寫 > 詞彙_ 下，一行一個。它聆聽時，音樂和影片會暫停，頂部列會顯示麥克風圖示，視窗底部還會有一道光暈跟隨你的聲音 |
| [Voxtype](https://voxtype.io/) | 在你的機器上運行。載入一個基礎英語模型，佔用 150MB | 使用 `voxtype setup model` 更換模型，其他設定則位於 `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | 在你的機器上運行。設定期間會下載其語音模型，並以 `hex.service` 使用者服務的形式運行 | 從頂部列的系統匣圖示開啟它的視窗，或執行 `hex`，即可更改模型和其他設定 |

執行 `omarchy default dictation` 查看目前選用的是哪一個。

關於這些按鍵，有幾點需要知道：

- `Right Alt` 與另一個修飾鍵一起使用時也會開始聽寫，所以需要 Alt 的快捷鍵請改用 `Left Alt`。
- 在 `Right Alt` 為 AltGr 的鍵盤配置下，包括你切換到這類配置時，單獨按住它片刻即可聽寫。AltGr 與另一個按鍵一起按下時，仍會輸入其對應字元。
- 選取 Superwhisper 會停用它自己的按住快捷鍵，並將它自己的切換鍵設為 `Ctrl + Alt + Space`，使其與 Omarchy 的錄音按鍵分開。Superwhisper 需要至少一個屬於它自己的錄音快捷鍵，而且它的取消快捷鍵仍可使用。不需要在 `~/.config/hypr/` 中進行任何 Superwhisper 設定。
- 如果你在 `Alt + Space` 成為預設值之前就設定了聽寫，你可能仍保留 `F9` 作為按住說話鍵，或 `Super + Ctrl + X` 作為切換聽寫鍵。代理面板同樣使用 `Super + Ctrl + X`。若要把這些按鍵釋放給應用程式和該面板使用，請在 _設定 > 鍵盤 > 按鍵綁定_ 下移除任何舊版聽寫綁定。

對於你自己的快捷鍵和腳本，請使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所選的後端會負責錄音和轉錄。

### 新增其他後端

其他後端無需修改 Omarchy 即可整合：

- 在 `PATH` 上提供一個名為 `omarchy-dictation-<backend>` 的可執行檔，它接受 `start`、`stop` 和 `toggle`，並會迅速返回，失敗時傳回非零狀態碼。當提供者處於閒置或無法使用狀態時，`stop` 必須成功。
- 提供 `omarchy-install-dictation-<backend>` 用於設定；`omarchy default dictation <backend>` 會啟動它。它會設定提供者，並在設定成功後呼叫 `omarchy-dictation-use <backend>`，後者會停止先前的後端並儲存所選項目。
- 後端名稱使用小寫字母、數字和連字號。
- 透過 Omarchy 選單擴充功能，在 `setup.dictation.engine` 下新增一個選單項目來呼叫該選擇器。
- 選用的桌面整合可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` 中。
