# 文字擷取與聽寫

不用打字就能取得文字的兩種方法：從螢幕上的任何東西擷取出來，或直接說出來。

### 文字擷取

按下 `Super + Ctrl + Print Screen`，選取螢幕上的一個區域來擷取文字。Tesseract 這個開源 OCR（文字辨識）引擎接著會快速把選取範圍轉換成文字，並放到剪貼簿。然後你只要按下 `Super + V` 就能貼上。它也在 Omarchy 選單的 _Trigger > Capture_ 之下，和其餘的[擷取工具](14-screenshots-recording.md)放在一起。

這對抓取圖片頁尾裡的地址，或網站標題裡嵌入的電話號碼非常有幫助。

![一則通知，確認已將選取範圍的文字複製到剪貼簿](images/text-extraction.webp)

### 聽寫

按住 `Right Alt` 說話，聽寫出的文字就會出現在目前焦點所在的輸入區域。或按下 `Alt + Space` 開始聽寫，再按一次停止。

支援四種聽寫後端（負責轉錄的程式），而且同一組快捷鍵適用於每一種。透過 Omarchy 選單的 _Setup > Dictation > Engine_ 選擇一種。選取後端時，如有需要會安裝它，並將它設為聽寫的預設後端。

| 後端 | 如何運作 | 設定 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 在其他所有語言的全新安裝中為預設，使用雲端處理，無需下載離線模型 | 它自己的設定視窗，可在其中選擇雲端或本機處理。它會由 `omarchy update` 保持更新 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 在阿拉伯語、中文、荷蘭語、英語、法語、德語、希臘語、義大利語、日語、韓語、波蘭語、葡萄牙語、西班牙語和越南語的全新安裝中為預設，而且它會自行聽出你說的是其中哪一種。完全在你的機器上運行，無需帳號或背景服務。下載大小為 430MB，在 Intel Panther Lake 上還需約 440MB，在該平台上它會在 NPU 上運行。也會移除「嗯」之類的語助詞和說錯重說的開頭 | 無需設定。當你停止時，它會一次全部輸入；使用 _Setup > Dictation > Live_ 時，則會在你說話時同步輸入。你聽寫輸入的那個視窗裡出現的名稱會正確呈現，因為它會在你說話時讀取該視窗，且不會儲存或傳送任何內容。把其他它容易弄錯的名稱和用語列在 _Setup > Dictation > Words_ 之下，一行一個。它聆聽時，音樂和影片會暫停，頂部列會顯示麥克風圖示，視窗底部還會有一道光暈跟隨你的聲音 |
| [Voxtype](https://voxtype.io/) | 在你的機器上運行。載入一個基礎英語模型，佔用 150MB | 使用 `voxtype setup model` 變更模型，其他設定則在 `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | 在你的機器上運行。設定期間會下載其語音模型，並以 `hex.service` 使用者服務的形式運行 | 從頂部列的系統匣圖示開啟它的視窗，或執行 `hex`，以變更模型和其他設定 |

執行 `omarchy default dictation` 查看目前選用的是哪一個。

關於這些按鍵，有幾件事要知道：

- `Right Alt` 與另一個修飾鍵一起使用時也會開始聽寫，所以需要 Alt 的快捷鍵請改用 `Left Alt`。
- 在 `Right Alt` 作為 AltGr 的鍵盤配置上，包括你切換過去的這類配置，單獨按住它一會兒即可聽寫。AltGr 與另一個按鍵一起按下時，仍會輸入其字元。
- 選用 Superwhisper 會停用它自己的按住快捷鍵，並把它的切換鍵設為 `Ctrl + Alt + Space`，讓它與 Omarchy 的錄音按鍵分開。Superwhisper 至少需要一個屬於它自己的錄音快捷鍵，而它的取消快捷鍵仍可使用。在 `~/.config/hypr/` 裡不需要任何 Superwhisper 設定。
- 如果你在 `Alt + Space` 成為預設之前就已設定聽寫，你可能仍以 `F9` 作為按住說話，或以 `Super + Ctrl + X` 切換聽寫。agents 面板也使用 `Super + Ctrl + X`。要把這些按鍵騰出來給應用程式和該面板使用，請在 _Setup > Keyboard > Keybindings_ 之下移除任何舊版聽寫綁定。

自訂快捷鍵和指令碼方面，請使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。選用的後端會處理錄音和轉錄。

### 新增其他後端

其他後端無需變更 Omarchy 即可整合：

- 在 `PATH` 上提供一個名為 `omarchy-dictation-<backend>` 的可執行檔，它接受 `start`、`stop` 和 `toggle`，並會迅速返回，失敗時返回非零狀態碼。當提供者閒置或無法使用時，`stop` 必須成功。
- 提供 `omarchy-install-dictation-<backend>` 進行設定；`omarchy default dictation <backend>` 會啟動它。它會設定提供者，並在設定成功後呼叫 `omarchy-dictation-use <backend>`，後者會停止先前的後端並儲存選取結果。
- 後端名稱使用小寫字母、數字和連字號。
- 透過 Omarchy 選單擴充功能，在 `setup.dictation.engine` 之下新增一個選單項目來呼叫該選擇器。
- 可選的桌面整合可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`。
