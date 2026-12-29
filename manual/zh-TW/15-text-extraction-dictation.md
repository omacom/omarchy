# 文字擷取與聽寫

不用打字也能取得文字的兩種方法：把它從螢幕上的任何內容擷取出來，或用說的。

### 文字擷取

按下 `Super + Ctrl + Print Screen`，在螢幕上選取一個區域來擷取文字。Tesseract 是一款開源的 OCR（文字辨識）引擎，它會快速將選取內容轉換成文字，並放上剪貼簿。接著你只要按下 `Super + V` 就能貼上。它也位於 Omarchy 選單的 _Trigger > Capture_ 底下，和其他[擷取工具](14-screenshots-recording.md)放在一起。

這對抓取圖片頁尾的地址，或嵌入網站標題中的電話號碼，非常有幫助。

![一則通知，確認選取內容中的文字已複製到剪貼簿](images/text-extraction.webp)

### 聽寫

按住 `Right Alt` 說話，放開時，聽寫出的文字就會出現在焦點所在的輸入區域。或按下 `Alt + Space` 開始聽寫，再按一次停止。

支援四種聽寫後端（負責轉錄的程式），而且相同的快捷鍵在每一種後端上都能使用。透過 Omarchy 選單的 _Setup > Defaults > Dictation_ 選擇其一。選取某個後端後，如有需要就會安裝它，並將它設為聽寫的預設後端。

| 後端 | 運作方式 | 設定 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 在全新安裝時，是其他所有語言的預設選項，使用雲端處理，不需下載離線模型 | 它自己的設定視窗，你可以在其中選擇雲端或本機處理。它會透過 `omarchy update` 保持更新 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 在全新安裝時，是阿拉伯文、中文、荷蘭文、英文、法文、德文、希臘文、義大利文、日文、韓文、波蘭文、葡萄牙文、西班牙文和越南文的預設選項，而且它會自行聽出你說的是其中哪一種語言。它完全在你的機器上運作，不需要帳號，也不需要背景服務。下載檔案為 430MB，在 Intel Panther Lake 上還要另外加上約 440MB，它在該平台上會於 NPU 上運作。它也會去除「um」這類語助詞和口誤的重說 | 不需要任何設定。當它聆聽時，音樂和影片會暫停，頂部列會顯示麥克風圖示，視窗底部會有一道光暈跟隨你的聲音 |
| [Voxtype](https://voxtype.io/) | 在你的機器上運作。會載入一個佔用 150MB 的基礎英文模型 | 使用 `voxtype setup model` 更換模型，其他設定則位於 `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | 在你的機器上運作。會在設定過程中下載它的語音模型，並以 `hex.service` 使用者服務的形式運作 | 從頂部列的系統匣圖示開啟它的視窗，或執行 `hex`，即可更改模型和其他設定 |

執行 `omarchy default dictation` 就能查看目前選的是哪一個。

關於這些按鍵，有幾件事要知道：

- `Right Alt` 和另一個修飾鍵一起使用時，也會開始聽寫，所以需要 Alt 的快捷鍵請改用 `Left Alt`。
- 在 `Right Alt` 是 AltGr 的鍵盤配置上，包括你切換到這類配置的情況，單獨按住它片刻就能聽寫。AltGr 和另一個按鍵一起按下時，仍會輸入它所對應的字元。
- 選取 Superwhisper 會停用它自己的按住式快捷鍵，並將它自己的切換鍵設為 `Ctrl + Alt + Space`，讓它與 Omarchy 的錄音按鍵分開。Superwhisper 至少需要一個它自己的錄音快捷鍵，而它的取消快捷鍵仍然可用。`~/.config/hypr/` 中不需要任何 Superwhisper 設定。
- 如果你在 `Alt + Space` 成為預設值之前就已設定聽寫，你可能仍保留著用 `F9` 按住說話，或用 `Super + Ctrl + X` 切換聽寫。agents 面板也使用 `Super + Ctrl + X`。若要把這些按鍵釋放給應用程式和該面板使用，請在 _Setup > Keyboard > Keybindings_ 底下移除任何舊版的聽寫綁定。

你自己的快捷鍵和 script 可以使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。錄音和轉錄會由所選的後端處理。

### 新增其他後端

其他後端無須更改 Omarchy 就能整合進來：

- 在 `PATH` 上提供一個名為 `omarchy-dictation-<backend>` 的執行檔，它接受 `start`、`stop` 和 `toggle`，並能迅速返回，失敗時回傳非零狀態。當 provider 處於閒置或無法使用的狀態時，`stop` 必須成功。
- 提供 `omarchy-install-dictation-<backend>` 供設定使用；`omarchy default dictation <backend>` 會啟動它。它會設定該 provider，並在設定成功後呼叫 `omarchy-dictation-use <backend>`，後者會停止先前的後端並儲存這次選擇。
- 後端名稱使用小寫字母、數字和連字號。
- 透過 Omarchy 選單擴充功能新增一個 Defaults 選單條目，來呼叫該選擇器。
- 選用的桌面整合可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`。
