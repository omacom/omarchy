# 文字擷取與聽寫

有兩種不用打字就能取得文字的方法：從螢幕上的任何內容把它擷取出來，或是直接說出來。

### 文字擷取

按下 `Super + Ctrl + Print Screen` 來選取螢幕上的一個區域進行文字擷取。Tesseract，一款開源的 OCR（文字辨識）引擎，接著會快速將該選取內容轉換成文字，並放到剪貼簿中。然後你只要按下 `Super + V` 就能貼上。它也在 Omarchy 選單的 _Trigger > Capture_ 裡，與其他[擷取工具](14-screenshots-recording.md)放在一起。

這在擷取圖片頁尾中的地址，或是網站標題裡嵌入的電話號碼時非常好用。

![一則通知，確認已將選取內容中的文字複製到剪貼簿](images/text-extraction.webp)

### 聽寫

按住 `Right Alt` 說話，放開後，聽寫出的文字就會出現在目前聚焦的輸入區域裡。或是按下 `Alt + Space` 開始聽寫，再按一次停止。

系統支援四種聽寫後端（負責轉錄的程式），而且相同的快速鍵適用於每一種。透過 Omarchy 選單中的 _Setup > Defaults > Dictation_ 選擇一種。選取某個後端後，如有需要會安裝它，並將它設為聽寫的預設後端。

| 後端 | 運作方式 | 設定 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 全新安裝時的預設後端，使用雲端處理，無需下載離線模型 | 它有自己的設定視窗，可在其中選擇雲端或本機處理。它會透過 `omarchy update` 保持在最新狀態 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 完全在你的機器上運行，無需帳號，也沒有背景服務。需下載 420MB。也會移除「um」之類的贅字和講錯重說的部分，僅限英文 | 無需設定。聆聽時，頂部列會顯示一個麥克風圖示，視窗底部則有一道光暈隨著你的聲音移動 |
| [Voxtype](https://voxtype.io/) | 在你的機器上運行。會載入一個佔用 150MB 的基礎英文模型 | 使用 `voxtype setup model` 變更模型，其他設定位於 `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | 在你的機器上運行。會在設定過程中下載其語音模型，並以 `hex.service` 使用者服務的形式運行 | 從頂部列的系統匣圖示開啟它的視窗，或執行 `hex`，即可變更模型和其他設定 |

執行 `omarchy default dictation` 來查看目前選取的是哪一個。

關於這些按鍵，有幾件事要知道：

- `Right Alt` 與其他修飾鍵一起使用時，也會啟動聽寫，因此需要 Alt 的快速鍵，請改用 `Left Alt`。
- 在 `Right Alt` 是 AltGr 的鍵盤配置上，包括你切換到這類配置的情況，請單獨按住它片刻來進行聽寫。AltGr 與其他按鍵一起按下時，仍會輸入其字元。
- 選取 Superwhisper 會停用它自己的按住式快速鍵，並將它自己的切換鍵設為 `Ctrl + Alt + Space`，讓它與 Omarchy 的錄音按鍵分開。Superwhisper 需要至少一個它自己的錄音快速鍵，而它的取消快速鍵仍保持可用。`~/.config/hypr/` 裡無需任何 Superwhisper 設定。
- 如果你在 `Alt + Space` 成為預設之前就已設定聽寫，你可能仍保留 `F9` 作為按住說話鍵，或以 `Super + Ctrl + X` 切換聽寫。agents 面板也會使用 `Super + Ctrl + X`。要將這些按鍵釋放給應用程式和該面板使用，請在 _Setup > Keyboard > Keybindings_ 下移除任何舊的聽寫綁定。

若是自訂快速鍵和腳本，請使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所選的後端會負責錄音和轉錄。

### 新增其他後端

其他後端可以整合進來，無需變更 Omarchy：

- 在 `PATH` 上提供一個名為 `omarchy-dictation-<backend>` 的可執行檔，接受 `start`、`stop` 和 `toggle`，並迅速返回，失敗時返回非零狀態碼。當供應者處於閒置狀態或無法使用時，`stop` 必須成功。
- 提供 `omarchy-install-dictation-<backend>` 用於設定；`omarchy default dictation <backend>` 會啟動它。它會設定供應者，並在設定成功後呼叫 `omarchy-dictation-use <backend>`，此指令會停止先前的後端並儲存選取結果。
- 後端名稱使用小寫字母、數字和連字號。
- 透過 Omarchy 選單擴充功能新增一個 Defaults 選單項目來呼叫該選擇器。
- 選用的桌面整合可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` 裡。
