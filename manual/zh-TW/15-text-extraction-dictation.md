# 文字擷取與聽寫

不用打字就能取得文字的兩種方法：從螢幕上的任何內容擷取出來，或直接用說的。

### 文字擷取

按下 `Super + Ctrl + Print Screen` 選取螢幕上的一個區域進行文字擷取。接著，開源 OCR（文字辨識）引擎 Tesseract 會迅速將選取範圍轉換成文字，並放到剪貼簿。然後你只要按下 `Super + V` 就能貼上。它也在 Omarchy 選單的 _Trigger > Capture_ 底下，與其餘的[擷取工具](14-screenshots-recording.md)放在一起。

這對抓取圖片頁尾中的地址，或嵌在網站標題裡的電話號碼非常有幫助。

![一則通知，確認已將選取範圍的文字複製到剪貼簿](images/text-extraction.webp)

### 聽寫

按住 `Right Alt` 講話，聽寫出的文字就會出現在目前聚焦的輸入區域。或是按下 `Alt + Space` 開始聽寫，再按一次停止。

支援四種聽寫後端（負責轉錄的程式），而且相同的快速鍵適用於每一種。透過 Omarchy 選單中的 _Setup > Defaults > Dictation_ 選擇其中一種。選取某個後端時，如有需要會安裝它，並將它設為聽寫的預設後端。

| 後端 | 運作方式 | 設定 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 在其他所有語言的全新安裝中為預設值，使用雲端處理，不需下載離線模型 | 它自己的設定視窗，可在其中選擇雲端或本機處理。由 `omarchy update` 保持在最新狀態 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 在阿拉伯文、中文、荷蘭文、英文、法文、德文、希臘文、義大利文、日文、韓文、波蘭文、葡萄牙文、西班牙文和越南文的全新安裝中為預設值，而且它會自行聽出你說的是其中哪一種語言。完全在你的機器上運行，不需要帳號，也沒有背景服務。下載大小為 430MB，在 Intel Panther Lake 上另加約 440MB，在該平台上它會在 NPU 上運行。也會去除「um」和說錯的開頭 | 不需要任何設定。當你停止時它會一次全部輸入，或使用 `omarchy dictation live on` 時邊說邊輸入。當它聆聽時，音樂和影片會暫停，頂部列會顯示麥克風圖示，視窗底部會有一道光暈隨著你的聲音移動 |
| [Voxtype](https://voxtype.io/) | 在你的機器上運行。載入一個佔用 150MB 的基礎英文模型 | 使用 `voxtype setup model` 更換模型，其他設定在 `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | 在你的機器上運行。在設定期間下載其語音模型，並以 `hex.service` 使用者服務的形式運行 | 從頂部列的系統匣圖示開啟它的視窗，或執行 `hex` 來更換模型和其他設定 |

執行 `omarchy default dictation` 查看目前選的是哪一個。

關於這些按鍵，有幾點要知道：

- `Right Alt` 與另一個修飾鍵一起使用時也會開始聽寫，所以需要 Alt 的快速鍵請改用 `Left Alt`。
- 在 `Right Alt` 是 AltGr 的鍵盤配置上，包括你切換過去後使用這類配置時，單獨按住它片刻即可聽寫。AltGr 與另一個按鍵一起按下時，仍會輸入其對應字元。
- 選取 Superwhisper 會停用它自己的按住快速鍵，並將它自己的切換鍵設為 `Ctrl + Alt + Space`，使其與 Omarchy 的錄音按鍵分開。Superwhisper 要求至少保留一個它自己的錄音快速鍵，而且它的取消快速鍵仍可使用。不需要在 `~/.config/hypr/` 中做任何 Superwhisper 設定。
- 如果你在 `Alt + Space` 成為預設之前就已設定聽寫，你可能仍保留 `F9` 作為按住說話鍵，或 `Super + Ctrl + X` 作為切換聽寫鍵。agents 面板也使用 `Super + Ctrl + X`。若要將這些按鍵釋放給應用程式和該面板使用，請在 _Setup > Keyboard > Keybindings_ 底下移除任何舊版聽寫綁定。

針對你自己的快速鍵和腳本，請使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所選的後端會處理錄音和轉錄。

### 新增另一個後端

其他後端無需修改 Omarchy 即可整合：

- 在 `PATH` 上提供一個名為 `omarchy-dictation-<backend>` 的可執行檔，它接受 `start`、`stop` 和 `toggle`，並迅速返回，失敗時返回非零狀態。當提供者閒置或無法使用時，`stop` 必須成功。
- 提供 `omarchy-install-dictation-<backend>` 供設定使用；`omarchy default dictation <backend>` 會啟動它。它會設定提供者，並在設定成功後呼叫 `omarchy-dictation-use <backend>`，後者會停止先前的後端並儲存所選項目。
- 後端名稱使用小寫字母、數字和連字號。
- 透過 Omarchy 選單擴充功能新增一個 Defaults 選單項目，來呼叫該選擇器。
- 選用的桌面整合可放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`。
