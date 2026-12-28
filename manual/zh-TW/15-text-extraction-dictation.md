# 文字萃取與聽寫

有兩種不用打字就能取得文字的方法：把螢幕上任何東西裡的文字抽出來，或是直接說出來。

### 文字萃取

按下 `Super + Ctrl + Print Screen` 來選取螢幕上的一個區域進行文字萃取。Tesseract 是一個開源的 OCR（文字辨識）引擎，它會迅速將該選取範圍轉換成文字，並放到剪貼簿中。接著你只要按下 `Super + V` 就能貼上。它也位於 Omarchy 選單的 _Trigger > Capture_ 之下，與其他[擷取工具](14-screenshots-recording.md)放在一起。

這對於從圖片頁尾抓出地址，或是從網站標題中嵌入的電話號碼抓出來，都非常有幫助。

![一則通知，確認已將選取範圍中的文字複製到剪貼簿](images/text-extraction.webp)

### 聽寫

按住 `Right Alt` 說話，當你放開時，聽寫出的文字就會出現在目前焦點所在的輸入區域。或是按下 `Alt + Space` 開始聽寫，再按一次停止。

目前支援四種聽寫後端（也就是負責轉錄的程式），而且相同的快捷鍵適用於每一個後端。透過 Omarchy 選單中的 _Setup > Defaults > Dictation_ 來選擇一個。選擇某個後端時，系統會在需要時安裝它，並將它設為聽寫的預設後端。

| 後端 | 運作方式 | 設定 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 全新安裝時的預設值，使用雲端處理，無需下載離線模型 | 它自己的設定視窗，你可以在其中選擇雲端或本機處理。它會透過 `omarchy update` 保持在最新狀態 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 完全在你的機器上運行，無需帳號，也沒有背景服務。下載大小為 420MB。另外還會去掉「um」這類贅詞和說錯重說的開頭，僅限英文 | 沒有任何東西需要設定。聆聽時，頂部列會顯示一個麥克風圖示 |
| [Voxtype](https://voxtype.io/) | 在你的機器上運行。會載入一個基礎英文模型，佔用 150MB | 用 `voxtype setup model` 更換模型，其他設定則在 `~/.config/voxtype/config.toml` 中 |
| [Hex](https://anoma.ly/hex/) | 在你的機器上運行。會在設定過程中下載它的語音模型，並以 `hex.service` 使用者服務的形式運行 | 從頂部列的系統匣圖示開啟它的視窗，或執行 `hex`，即可變更模型和其他設定 |

執行 `omarchy default dictation` 可以查看目前選用的是哪一個。

關於這些按鍵，有幾件事要知道：

- `Right Alt` 與另一個修飾鍵一起使用時，也會啟動聽寫，所以需要 Alt 的快捷鍵請改用 `Left Alt`。
- 在 `Right Alt` 是 AltGr 的鍵盤配置上，包括你切換到這類配置的時候，單獨按住它一會兒即可進行聽寫。AltGr 與另一個按鍵一起按下時，仍會輸入它對應的字元。
- 選擇 Superwhisper 會停用它自己的按住式快捷鍵，並將它自己的切換鍵設為 `Ctrl + Alt + Space`，讓它與 Omarchy 的錄音按鍵分開。Superwhisper 至少需要一個屬於它自己的錄音快捷鍵，而它的取消快捷鍵仍可使用。`~/.config/hypr/` 中不需要任何 Superwhisper 設定。
- 如果你在 `Alt + Space` 成為預設值之前就已經設定好聽寫，你可能仍然保留著用 `F9` 按住說話，或用 `Super + Ctrl + X` 切換聽寫。代理面板也使用 `Super + Ctrl + X`。若要把這些按鍵讓給應用程式和該面板使用，請在 _Setup > Keyboard > Keybindings_ 之下移除任何舊版的聽寫綁定。

至於你自己的快捷鍵和指令稿，請使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所選的後端會負責錄音和轉錄。

### 新增其他後端

其他後端無需修改 Omarchy 就能整合進來：

- 在 `PATH` 上提供一個名為 `omarchy-dictation-<backend>` 的可執行檔，它接受 `start`、`stop` 和 `toggle`，並能迅速返回，失敗時返回非零狀態。提供者處於閒置或無法使用的狀態時，`stop` 必須成功。
- 提供 `omarchy-install-dictation-<backend>` 來進行設定；`omarchy default dictation <backend>` 會啟動它。它會設定好提供者，並在設定成功後呼叫 `omarchy-dictation-use <backend>`，後者會停止先前的後端並保存所選項目。
- 後端名稱使用小寫字母、數字和連字號。
- 透過 Omarchy 選單擴充功能新增一個 Defaults 選單項目，來呼叫那個選擇器。
- 選用的桌面整合可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`。
