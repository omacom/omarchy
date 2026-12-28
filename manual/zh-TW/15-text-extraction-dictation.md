# 文字擷取與聽寫

有兩種方式不用打字就能取得文字：從畫面上的任何內容擷取出來，或直接用說的。

### 文字擷取

按下 `Super + Ctrl + Print Screen`，在畫面上選取一個區域進行文字擷取。Tesseract 是一款開源的 OCR（文字辨識）引擎，會迅速將該選取範圍轉換為文字並放入剪貼簿。接著只要按下 `Super + V` 就能貼上。它也位於 Omarchy 選單的 _觸發 > 擷取_ 下，與其他[擷取工具](14-screenshots-recording.md)放在一起。

這對於從圖片頁尾抓取地址，或從網站標題中擷取嵌在裡面的電話號碼非常有用。

![一則通知，確認已將選取範圍的文字複製到剪貼簿](images/text-extraction.webp)

### 聽寫

按住 `Right Alt` 並開口說話，放開後，聽寫出的文字就會出現在目前焦點所在的輸入區域。或者按下 `Alt + Space` 開始聽寫，再按一次停止。

系統支援四種聽寫後端（負責轉錄的程式），且同一組快捷鍵適用於每一個後端。請透過 Omarchy 選單的 _設定 > 預設 > 聽寫_ 選用其中一個。選取後端時，如有需要會自動安裝，並將其設為聽寫的預設後端。

| 後端 | 運作方式 | 設定 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 全新安裝時的預設後端，使用雲端處理，不需下載離線模型 | 它有自己的設定視窗，可在其中選擇雲端或本機處理。會由 `omarchy update` 保持在最新狀態 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 完全在你的電腦上執行，不需要帳戶，也不需要背景服務。下載大小為 430MB；在 Intel Panther Lake 上還需約 440MB，並會在 NPU 上執行。也會移除「嗯」之類的語氣詞與說一半重來的句子 | 無需設定。聆聽期間，音樂和影片會暫停，頂部列會顯示麥克風圖示，視窗底部會有一道光暈隨著你的聲音移動 |
| [Voxtype](https://voxtype.io/) | 在你的電腦上執行。載入一個佔用 150MB 的基礎英文模型 | 使用 `voxtype setup model` 變更模型，其他設定位於 `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | 在你的電腦上執行。設定期間會下載其語音模型，並以 `hex.service` 使用者服務執行 | 從頂部列的系統匣圖示開啟它的視窗，或執行 `hex`，即可變更模型與其他設定 |

執行 `omarchy default dictation` 即可查看目前選用的是哪一個。

關於這些按鍵，有幾點需要留意：

- `Right Alt` 與另一個修飾鍵一起使用時也會開始聽寫，因此需要 Alt 的快捷鍵請改用 `Left Alt`。
- 在 `Right Alt` 是 AltGr 的鍵盤配置上，包括你切換過去後使用這類配置的情況，只要單獨按住它片刻就能開始聽寫。AltGr 與另一個按鍵一起按下時，仍會輸入其對應字元。
- 選用 Superwhisper 後，系統會停用它自己的按住錄音快捷鍵，並將它自己的切換鍵設為 `Ctrl + Alt + Space`，與 Omarchy 的錄音按鍵分開。Superwhisper 要求至少保留一個它自己的錄音快捷鍵，其取消快捷鍵則仍可使用。`~/.config/hypr/` 中不需要任何 Superwhisper 設定。
- 如果你在 `Alt + Space` 成為預設值之前就已設定聽寫，你可能仍保留 `F9` 作為按住說話鍵，或以 `Super + Ctrl + X` 切換聽寫。代理面板同樣使用 `Super + Ctrl + X`。若要將這些按鍵釋放給應用程式與該面板使用，請到 _設定 > 鍵盤 > 按鍵綁定_ 下移除所有舊版聽寫綁定。

若要設定你自己的快捷鍵與腳本，請使用 `omarchy dictation start`、`omarchy dictation stop` 與 `omarchy dictation toggle`。所選後端會負責錄音與轉錄。

### 新增其他後端

其他後端無需修改 Omarchy 即可整合：

- 在 `PATH` 上提供一個名為 `omarchy-dictation-<backend>` 的可執行檔，接受 `start`、`stop` 與 `toggle`，並立即返回，失敗時返回非零狀態。提供者處於閒置或無法使用時，`stop` 必須成功。
- 提供 `omarchy-install-dictation-<backend>` 供設定使用；`omarchy default dictation <backend>` 會啟動它。它會設定提供者，並在設定成功後呼叫 `omarchy-dictation-use <backend>`，該指令會停止先前的後端並儲存所選項目。
- 後端名稱使用小寫字母、數字與連字號。
- 透過 Omarchy 選單擴充功能新增一個「預設」選單項目，以呼叫該選擇器。
- 選用的桌面整合可放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`。
