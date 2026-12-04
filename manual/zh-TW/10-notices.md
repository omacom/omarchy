# 通知

通知會出現在目前聚焦顯示器的右上角。你也可以使用快速鍵通知，快速查看日期和時間、電池狀態以及目前天氣。

## 通知

來自同一個應用程式或網站的通知會堆疊成一疊，因此很吵的 Slack 頻道不會把你的建置失敗通知擠出畫面。將滑鼠懸停在一疊通知上即可將其展開；你閱讀時，不會有新通知滑到你的指標下方。點選卡片即可跳到它的來源處，用右鍵點選、中鍵點選，或點 ✕ 即可將它關閉。

卡片會提供它所攜帶的內容：驗證碼的 _複製代碼_（不會保留在[剪貼簿歷史記錄](08-unified-clipboard-history.md)中，並會在一分鐘後清除），以及應用程式提供的任何按鈕。通知文字中的連結在點選時會開啟。

`Super + ,` 會關閉最新通知，或在它提供該操作時開啟它指向的內容，`Super + Alt + ,` 只會關閉最後一則通知，`Super + Shift + ,` 會關閉全部通知，而 `Super + Shift + Alt + ,` 會開啟歷史記錄。若要不使用滑鼠操作它們，請按 `Super + Ctrl + ,`。最新通知會被選取，且其按鈕會編號：按數字即可使用其中一個，按 `Enter` 即可點選通知，按 `↑` 和 `↓` 可在通知之間移動，按 `Delete` 可關閉一則通知，而按 `Esc` 可將鍵盤交還。它也會在閒置幾秒後自行釋放。

將通知靜音會先擋下它們，但 Omarchy 自己的確認、緊急警示和驗證碼除外，而驗證碼是你剛剛才要求取得的。無論是否被擋下，都可以用 `Super + Shift + Alt + ,` 將最近幾則重新放到畫面上。歷史記錄會保留一天。

## 快速鍵通知

### 日期與時間

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### 天氣

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

地點是從你的 IP 地址偵測而來，通常夠接近，但並非總是如此。你可以用 `omarchy weather location --set Malibu` 將它固定下來，或加入座標來精確指定：`omarchy weather location --set Malibu 34.0259,-118.7798`。單獨執行 `omarchy weather location` 可查看它認為你所在的位置，而 `--clear` 可回到自動偵測。

當已儲存固定地點時，單位會遵循該地點的國家，而選擇搜尋建議會為你儲存它的國家。從 CLI，傳入兩個字母的代碼：`omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` 即使 wttr.in 無法使用，也能讓 Melbourne 在 `en_US` 工作階段中保持使用 °C。未儲存國家時，單位會先遵循 wttr.in 回報的國家，再遵循工作階段的地區設定。

### 電池

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
