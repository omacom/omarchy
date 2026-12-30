# 文字擷取與語音聽寫

有兩種不用打字就能取得文字的方法：從螢幕上的任何內容把它擷取出來，或直接用說的。

### 文字擷取

按下 `Super + Ctrl + Print Screen` 選取螢幕上的一個區域來擷取文字。Tesseract 這個開源的 OCR（文字辨識）引擎會迅速將選取範圍轉換成文字，並放到剪貼簿上。接著只要按下 `Super + V` 就能貼上。它也在 Omarchy 選單的 _Trigger > Capture_ 底下，和其他[擷取工具](14-screenshots-recording.md)放在一起。

這在抓取圖片頁尾裡的地址，或網站標題中嵌入的電話號碼時非常好用。

![一則通知，確認選取範圍的文字已複製到剪貼簿](images/text-extraction.webp)

### 語音聽寫

按住 `Right Alt` 說話，聽寫出的文字就會出現在目前聚焦的輸入區域。或按下 `Alt + Space` 開始聽寫，再按一次停止。

目前支援四種聽寫後端（負責轉錄的程式），而且相同的快速鍵適用於每一種。透過 Omarchy 選單的 _Setup > Dictation > Engine_ 選擇一種。選取某個後端時，如有需要會安裝它，並將它設為聽寫的預設後端。

| 後端 | 運作方式 | 設定 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 在其他所有語言的全新安裝中為預設值，使用雲端處理，不需下載離線模型 | 它自己的設定視窗，可在其中選擇雲端或本機處理。它會由 `omarchy update` 保持在最新版本 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 在阿拉伯語、中文、荷蘭語、英語、法語、德語、希臘語、義大利語、日語、韓語、波蘭語、葡萄牙語、西班牙語和越南語的全新安裝中為預設值，而且它會自行聽出你說的是其中哪一種語言。完全在你的機器上執行，不需要帳號或背景服務。下載大小為 430MB，在 Intel Panther Lake 上還會多約 440MB，因為在該平台上它會在 NPU 上執行。也會去掉「um」之類的語氣詞和講錯重開的開頭 | 不需要任何設定。當你停止時，它會一次把文字全部輸入，或透過 _Setup > Dictation > Live_ 在你說話的同時輸入。把它常聽錯的人名和詞彙列在 _Setup > Dictation > Words_ 底下，一行一個。它聆聽時，音樂和影片會暫停，頂部列會顯示麥克風圖示，視窗底部還會有一道光暈跟隨你的聲音 |
| [Voxtype](https://voxtype.io/) | 在你的機器上執行。載入一個基礎英文模型，占用 150MB | 用 `voxtype setup model` 更換模型，其他設定則在 `~/.config/voxtype/config.toml` 中 |
| [Hex](https://anoma.ly/hex/) | 在你的機器上執行。在設定期間下載它的語音模型，並以 `hex.service` 使用者服務的形式執行 | 從頂部列的系統匣圖示開啟它的視窗，或執行 `hex` 來更換模型和其他設定 |

執行 `omarchy default dictation` 就能查看目前選的是哪一個。

關於這些按鍵，有幾件事要知道：

- `Right Alt` 和另一個修飾鍵一起使用時也會啟動聽寫，所以需要 Alt 的快速鍵請改用 `Left Alt`。
- 在 `Right Alt` 為 AltGr 的鍵盤配置上，包括你切換到這種配置時，單獨按住它一會兒就能聽寫。AltGr 和另一個按鍵一起按下時，仍會輸入它對應的字元。
- 選取 Superwhisper 會停用它自己的按住式快速鍵，並將它自己的切換鍵設為 `Ctrl + Alt + Space`，讓它和 Omarchy 的錄音按鍵分開。Superwhisper 至少需要一個屬於它自己的錄音快速鍵，而它的取消快速鍵仍可使用。不需要在 `~/.config/hypr/` 中做任何 Superwhisper 設定。
- 如果你在 `Alt + Space` 成為預設值之前就設定了聽寫，你可能仍保留 `F9` 作為按住說話鍵，或 `Super + Ctrl + X` 作為聽寫切換鍵。代理面板也會使用 `Super + Ctrl + X`。若要把這些按鍵釋放給應用程式和該面板使用，請移除 _Setup > Keyboard > Keybindings_ 底下任何舊版的聽寫綁定。

若要供你自己的快速鍵和指令碼使用，請使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。選定的後端會負責錄音和轉錄。

### 新增另一個後端

其他後端無需變更 Omarchy 就能整合進來：

- 在 `PATH` 上提供一個名為 `omarchy-dictation-<backend>` 的可執行檔，它接受 `start`、`stop` 和 `toggle`，且會迅速返回，失敗時返回非零狀態。提供者處於閒置或無法使用時，`stop` 必須成功。
- 提供 `omarchy-install-dictation-<backend>` 來進行設定；`omarchy default dictation <backend>` 會啟動它。它會設定提供者，並在設定成功後呼叫 `omarchy-dictation-use <backend>`，該指令會停止先前的後端並儲存所選項目。
- 後端名稱使用小寫字母、數字和連字號。
- 透過 Omarchy 選單擴充功能，在 `setup.dictation.engine` 底下新增一個選單項目來呼叫該選取器。
- 選用的桌面整合可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` 中。
