# 文字擷取與聽寫

有兩種不用打字就能取得文字的方法：從畫面上的任何內容把它擷取出來，或直接用說的。

### 文字擷取

按下 `Super + Ctrl + Print Screen`，在畫面上選取一個區域來擷取文字。Tesseract 這套開源 OCR（文字辨識）引擎接著會迅速把選取範圍轉換成文字，並放到剪貼簿上。然後你只要按下 `Super + V` 就能貼上。它也位於 Omarchy 選單的 _Trigger > Capture_ 底下，與其餘的[擷取工具](14-screenshots-recording.md)放在一起。

這在抓取圖片頁尾中的地址，或嵌在網站標題裡的電話號碼時非常好用。

![一則通知，確認選取範圍的文字已複製到剪貼簿](images/text-extraction.webp)

### 聽寫

按住 `Right Alt` 開口說話，聽寫出的文字就會出現在已聚焦的輸入區域。或是按下 `Alt + Space` 開始聽寫，再按一次停止。

系統支援四種聽寫後端（負責轉錄的程式），而且每一種都使用相同的快速鍵。透過 Omarchy 選單的 _Setup > Defaults > Dictation_ 選擇其中一種。選取某個後端時，如有需要會安裝它，並將它設為聽寫的預設後端。

| 後端 | 運作方式 | 設定 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 在全新安裝時，是其他所有語言的預設後端，使用雲端處理，無需下載離線模型 | 它自己的設定視窗，可在其中選擇雲端或本機處理。它會由 `omarchy update` 保持在最新狀態 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 在全新安裝時，是阿拉伯語、中文、荷蘭語、英語、法語、德語、希臘語、義大利語、日語、韓語、波蘭語、葡萄牙語、西班牙語和越南語的預設後端，而且它會自行聽出你說的是其中哪一種語言。完全在你的機器上運行，無需帳戶或背景服務。下載大小為 430MB，在 Intel Panther Lake 上還需約 440MB，因為在該平台上它會在 NPU 上運行。也會去除「um」這類贅字和講錯的開頭 | 沒有任何需要設定。它會在你說話時同步輸入，或在你以 `omarchy dictation live off` 停止時一次全部輸入。它聆聽期間，音樂和影片會暫停，頂部列會顯示麥克風圖示，視窗底部則會有一道光暈跟隨你的聲音移動 |
| [Voxtype](https://voxtype.io/) | 在你的機器上運行。載入一個佔用 150MB 的基礎英語模型 | 以 `voxtype setup model` 變更模型，其他設定則位於 `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | 在你的機器上運行。在設定期間下載其語音模型，並以 `hex.service` 使用者服務的形式運行 | 從頂部列的系統匣圖示開啟它的視窗，或執行 `hex`，即可變更模型和其他設定 |

執行 `omarchy default dictation` 就能查看目前選的是哪一個。

關於這些按鍵，有幾點需要知道：

- `Right Alt` 與另一個修飾鍵一起使用時也會開始聽寫，所以需要 Alt 的快速鍵請改用 `Left Alt`。
- 在 `Right Alt` 為 AltGr 的鍵盤配置上，包括你切換過去後正在使用的這類配置，單獨按住它片刻即可聽寫。AltGr 與另一個按鍵一起按下時，仍會輸入其對應字元。
- 選取 Superwhisper 會停用它自己的按住快速鍵，並將它自己的切換鍵設為 `Ctrl + Alt + Space`，讓它與 Omarchy 的錄音按鍵分開。Superwhisper 要求至少保留一個它自己的錄音快速鍵，而它的取消快速鍵仍可使用。`~/.config/hypr/` 中不需要任何 Superwhisper 設定。
- 如果你在 `Alt + Space` 成為預設值之前就設定了聽寫，你可能仍保留 `F9` 用於按住說話，或保留 `Super + Ctrl + X` 來切換聽寫。agents 面板也使用 `Super + Ctrl + X`。若要把這些按鍵釋放給應用程式和該面板，請在 _Setup > Keyboard > Keybindings_ 底下移除任何舊版聽寫綁定。

若是為了你自己的快速鍵和腳本，請使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所選後端會處理錄音和轉錄。

### 新增另一個後端

其他後端無需變更 Omarchy 即可整合進來：

- 在 `PATH` 上提供一個名為 `omarchy-dictation-<backend>` 的可執行檔，它接受 `start`、`stop` 和 `toggle`，且會迅速返回，失敗時傳回非零狀態。提供者處於閒置或無法使用狀態時，`stop` 必須成功。
- 提供 `omarchy-install-dictation-<backend>` 來進行設定；`omarchy default dictation <backend>` 會啟動它。它會設定提供者，並在設定成功後呼叫 `omarchy-dictation-use <backend>`，後者會停止先前的後端並儲存所選項目。
- 後端名稱使用小寫字母、數字和連字號。
- 透過 Omarchy 選單擴充功能新增一個 Defaults 選單項目，來呼叫該選擇器。
- 選用的桌面整合可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` 中。
