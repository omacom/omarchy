# 文字擷取與聽寫

不用打字就能取得文字的兩種方法：從螢幕上的任何內容擷取出來，或直接說出來。

### 文字擷取

按下 `Super + Ctrl + Print Screen`，在螢幕上選取一個區域來擷取文字。接著，開源的 OCR（文字辨識）引擎 Tesseract 會迅速將選取範圍轉換成文字，並放到剪貼簿。然後你只要按下 `Super + V` 就能貼上。它也在 Omarchy 選單的 _觸發 > 擷取_ 底下，和其他[擷取工具](14-screenshots-recording.md)放在一起。

這對抓取圖片頁尾的地址，或嵌在網站標題裡的電話號碼非常有幫助。

![通知，確認已將選取範圍的文字複製到剪貼簿](images/text-extraction.webp)

### 聽寫

按住 `Right Alt` 說話，放開後，聽寫出的文字就會出現在目前聚焦的輸入區域。或是按下 `Alt + Space` 開始聽寫，再按一次停止。

目前支援四種聽寫後端（負責轉錄的程式），而且每種後端都使用相同的快速鍵。透過 Omarchy 選單的 _設定 > 預設 > 聽寫_ 選擇一種。選擇後端時，若有需要會安裝它，並將它設為聽寫的預設後端。

| 後端 | 運作方式 | 設定 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 全新安裝時的預設，使用雲端處理，不需下載離線模型 | 它自己的設定視窗，可在其中選擇雲端或本機處理。它會由 `omarchy update` 保持在最新狀態 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 完全在你的機器上執行，不需帳號，也沒有背景服務。下載大小為 430MB，在 Intel Panther Lake 上還要再加約 440MB，在該平台上它會在 NPU 上執行。也會拿掉「um」和說錯的開頭 | 不需任何設定。聆聽時，頂端列會顯示麥克風圖示，視窗底部也會有一道光暈跟隨你的聲音 |
| [Voxtype](https://voxtype.io/) | 在你的機器上執行。會載入一個佔用 150MB 的基礎英文模型 | 使用 `voxtype setup model` 更換模型，其他設定則位於 `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | 在你的機器上執行。設定期間會下載它的語音模型，並以 `hex.service` 使用者服務的形式執行 | 從頂端列的系統匣圖示開啟它的視窗，或執行 `hex`，來更換模型和其他設定 |

執行 `omarchy default dictation` 就能查看目前選的是哪一種。

關於這些按鍵，有幾點要知道：

- `Right Alt` 與另一個修飾鍵一起使用時也會啟動聽寫，所以需要 Alt 的快速鍵請改用 `Left Alt`。
- 在 `Right Alt` 是 AltGr 的鍵盤配置上，包括你切換到這種配置時，單獨按住它片刻就能聽寫。AltGr 與另一個按鍵一起按下時，仍會輸入它對應的字元。
- 選擇 Superwhisper 會停用它自己的按住快速鍵，並將它自己的切換鍵設為 `Ctrl + Alt + Space`，讓它與 Omarchy 的錄音按鍵分開。Superwhisper 需要至少一個屬於它自己的錄音快速鍵，而且它的取消快速鍵仍可使用。不需要在 `~/.config/hypr/` 中做任何 Superwhisper 設定。
- 如果你在 `Alt + Space` 成為預設之前就已設定聽寫，你可能仍有 `F9` 用於按住說話，或 `Super + Ctrl + X` 用於切換聽寫。agents 面板也使用 `Super + Ctrl + X`。若要將這些按鍵釋放給應用程式和該面板，請在 _設定 > 鍵盤 > 按鍵綁定_ 底下移除任何舊的聽寫綁定。

至於你自己的快速鍵和指令碼，請使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所選的後端會負責錄音和轉錄。

### 新增其他後端

其他後端無需變更 Omarchy 就能整合：

- 在 `PATH` 上提供一個名為 `omarchy-dictation-<backend>` 的可執行檔，它接受 `start`、`stop` 和 `toggle`，並迅速返回，失敗時傳回非零狀態碼。當提供者閒置或無法使用時，`stop` 必須成功。
- 提供 `omarchy-install-dictation-<backend>` 供設定使用；`omarchy default dictation <backend>` 會啟動它。它會設定提供者，並在設定成功後呼叫 `omarchy-dictation-use <backend>`，後者會停止先前的後端並儲存所選項目。
- 後端名稱使用小寫字母、數字和連字號。
- 透過 Omarchy 選單擴充功能，新增一個「預設」選單項目來呼叫該選擇器。
- 選用的桌面整合可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`。
