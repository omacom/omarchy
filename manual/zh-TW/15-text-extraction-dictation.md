# 文字擷取與聽寫

有兩種不用打字就能取得文字的方法：從螢幕上的任何內容把它擷取出來，或直接用說的。

### 文字擷取

按下 `Super + Ctrl + Print Screen`，在螢幕上選取要擷取文字的區域。Tesseract 是一個開源的 OCR（文字辨識）引擎，會迅速將選取範圍轉換為文字並放進剪貼簿。接著只要按下 `Super + V` 就能貼上。它也位於 Omarchy 選單的 _Trigger > Capture_ 底下，與其他的[擷取工具](14-screenshots-recording.md)放在一起。

這對從圖片頁尾抓出地址，或擷取嵌入在網站標題中的電話號碼非常有幫助。

![通知，確認選取範圍的文字已複製到剪貼簿](images/text-extraction.webp)

### 聽寫

按住 `Right Alt` 並說話，放開時，聽寫的文字就會出現在目前聚焦的輸入區域。或按下 `Alt + Space` 開始聽寫，再按一次停止。

支援三種聽寫後端（負責進行轉錄的程式），且每一种都使用相同的快捷鍵。透過 Omarchy 選單中的 _Setup > Defaults > Dictation_ 選擇其一。選擇後端時，如有需要會安裝它，並將其設為聽寫的預設值。

| 後端 | 運作方式 | 設定 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 全新安裝時的預設值，使用雲端處理，不需下載離線模型 | 它自己的設定視窗，可在其中選擇雲端或本機處理。它會由 `omarchy update` 保持在最新狀態 |
| [Voxtype](https://voxtype.io/) | 在你的機器上執行。載入一個佔用 150MB 的基礎英文模型 | 使用 `voxtype setup model` 更換模型，其他設定位於 `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | 在你的機器上執行。在設定期間下載其語音模型，並以 `hex.service` 使用者服務的形式執行 | 從頂部列的系統匣圖示開啟其視窗，或執行 `hex` 來更改模型與其他設定 |

執行 `omarchy default dictation` 即可查看目前選的是哪一個。

關於這些按鍵，有幾點要知道：

- `Right Alt` 與另一個修飾鍵一起使用時也會開始聽寫，因此需要 Alt 的快捷鍵請改用 `Left Alt`。
- 在 `Right Alt` 為 AltGr 的鍵盤配置上，包括你切換到這類配置時，單獨按住它一會兒即可聽寫。AltGr 與另一個按鍵一起按下時，仍會輸入其字元。
- 選擇 Superwhisper 會停用它自己的按住快捷鍵，並將其切換快捷鍵設為 `Ctrl + Alt + Space`，使其與 Omarchy 的錄音按鍵分開。Superwhisper 要求至少保留一個它自己的錄音快捷鍵，且其取消快捷鍵仍可使用。`~/.config/hypr/` 中不需要任何 Superwhisper 設定。
- 如果你在 `Alt + Space` 成為預設值之前就已設定聽寫，你可能仍保留 `F9` 用於按住說話，或保留 `Super + Ctrl + X` 用於切換聽寫。agents 面板也使用 `Super + Ctrl + X`。若要將這些按鍵釋放給應用程式與該面板使用，請在 _Setup > Keyboard > Keybindings_ 底下移除任何舊版聽寫綁定。

針對你自己的快捷鍵與腳本，使用 `omarchy dictation start`、`omarchy dictation stop` 與 `omarchy dictation toggle`。所選的後端會處理錄音與轉錄。

### 新增另一個後端

其他後端無需更改 Omarchy 即可整合：

- 提供一個名為 `omarchy-dictation-<backend>` 的可執行檔，放在 `PATH` 上，接受 `start`、`stop` 與 `toggle`，並立即返回，失敗時返回非零狀態。當提供者閒置或無法使用時，`stop` 必須成功。
- 提供 `omarchy-install-dictation-<backend>` 用於設定；`omarchy default dictation <backend>` 會啟動它。它會設定提供者，並在設定成功後呼叫 `omarchy-dictation-use <backend>`，後者會停止先前的後端並儲存所選項目。
- 後端名稱使用小寫字母、數字與連字號。
- 透過 Omarchy 選單擴充功能新增一個 Defaults 選單項目，以呼叫該選擇器。
- 選用的桌面整合可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`。
