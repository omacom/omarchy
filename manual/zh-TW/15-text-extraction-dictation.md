# 文字擷取與聽寫

有兩種不用打字就能取得文字的方法：從螢幕上的任何內容擷取出來，或直接用說的。

### 文字擷取

按下 `Super + Ctrl + Print Screen`，選取螢幕上的一塊區域來擷取文字。接著，開源的 OCR（文字辨識）引擎 Tesseract 會迅速將選取內容轉換成文字，並放到剪貼簿中。然後你只要按下 `Super + V` 就能貼上。它也在 Omarchy 選單的 _Trigger > Capture_ 底下，和其他[擷取工具](14-screenshots-recording.md)放在一起。

這對於抓取圖片頁尾的地址，或嵌在網站標題中的電話號碼非常有幫助。

![一則通知，確認已將選取內容的文字複製到剪貼簿](images/text-extraction.webp)

### 聽寫

按住 `Right Alt` 並開口說話，聽寫出的文字就會出現在目前焦點所在的輸入區域。或是按下 `Alt + Space` 開始聽寫，再按一次停止。

目前支援四種聽寫後端（負責轉錄的程式），而且相同的快速鍵適用於每一種。透過 Omarchy 選單中的 _Setup > Defaults > Dictation_ 選擇其中一種。選取某個後端時，若有需要便會安裝它，並將它設為聽寫的預設後端。

| 後端 | 運作方式 | 設定 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 在所有其他語言的全新安裝中為預設值，使用雲端處理，無需下載離線模型 | 它自己的設定視窗，可在其中選擇雲端或本機處理。它會透過 `omarchy update` 保持在最新狀態 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 在阿拉伯語、中文、荷蘭語、英語、法語、德語、希臘語、義大利語、日語、韓語、波蘭語、葡萄牙語、西班牙語和越南語的全新安裝中為預設值，而且它會自行辨識你說的是其中哪一種語言。完全在你的機器上運行，不需要帳戶或背景服務。下載大小為 430MB，在 Intel Panther Lake 上還需約 440MB，因為它會在 NPU 上運行。也會去除 "um" 和開口說錯後重來的內容 | 無需任何設定。你說話時，它會在你每次停頓時輸入文字。當它聆聽時，音樂和影片會暫停，頂部列會顯示一個麥克風圖示，視窗底部則有一道光暈隨著你的聲音移動 |
| [Voxtype](https://voxtype.io/) | 在你的機器上運行。載入一個佔用 150MB 的基礎英語模型 | 使用 `voxtype setup model` 更換模型，其他設定位於 `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | 在你的機器上運行。在設定期間下載其語音模型，並以 `hex.service` 使用者服務的形式運行 | 從頂部列的系統匣圖示開啟它的視窗，或執行 `hex` 來更換模型和其他設定 |

執行 `omarchy default dictation` 查看目前選用的是哪一個。

關於這些按鍵，有幾點需要知道：

- `Right Alt` 與另一個修飾鍵一起使用時也會開始聽寫，所以需要 Alt 的快速鍵請使用 `Left Alt`。
- 在 `Right Alt` 為 AltGr 的鍵盤配置上，包括你切換到這種配置時，單獨按住它一會兒即可聽寫。AltGr 與另一個按鍵一起按下時，仍會輸入其對應字元。
- 選取 Superwhisper 會停用它自己的按住快速鍵，並將它自己的切換鍵設為 `Ctrl + Alt + Space`，使它與 Omarchy 的錄音按鍵分開。Superwhisper 至少需要一個屬於它自己的錄音快速鍵，而且它的取消快速鍵仍可使用。在 `~/.config/hypr/` 中不需要任何 Superwhisper 設定。
- 如果你在 `Alt + Space` 成為預設值之前就設定了聽寫，你可能仍保留 `F9` 用於按住說話，或 `Super + Ctrl + X` 用於切換聽寫。agents 面板也使用 `Super + Ctrl + X`。若要將這些按鍵釋放給應用程式和該面板，請在 _Setup > Keyboard > Keybindings_ 底下移除任何舊版聽寫綁定。

對於你自己的快速鍵和指令稿，請使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所選的後端會處理錄音和轉錄。

### 新增另一個後端

其他後端無需修改 Omarchy 即可整合：

- 在 `PATH` 上提供一個名為 `omarchy-dictation-<backend>` 的可執行檔，它接受 `start`、`stop` 和 `toggle`，並能迅速返回，失敗時返回非零狀態。當提供者閒置或無法使用時，`stop` 必須成功。
- 提供 `omarchy-install-dictation-<backend>` 用於設定；`omarchy default dictation <backend>` 會啟動它。它會設定提供者，並在設定成功後呼叫 `omarchy-dictation-use <backend>`，後者會停止先前的後端並儲存所選項目。
- 後端名稱使用小寫字母、數字和連字號。
- 透過 Omarchy 選單擴充功能新增一個 Defaults 選單項目，來呼叫該選擇器。
- 選用的桌面整合可放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`。
