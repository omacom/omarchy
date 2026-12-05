# 通知

通知會出現在焦點所在顯示器的右上角。你也可以使用快捷鍵通知，快速查看日期與時間、電池狀態和目前天氣。

## 通知

來自同一個應用程式或網站的通知會堆疊成一疊卡片，因此吵鬧的 Slack 頻道不會把你的建置失敗通知擠出畫面。將滑鼠懸停在一疊卡片上即可將其展開；當你正在閱讀時，不會有新通知滑到你的指標底下。點按卡片即可跳轉到它的來源，用右鍵、滑鼠中鍵點按，或按下 ✕ 即可將其關閉。

卡片會提供它們所攜帶的操作：驗證碼的 _Copy code_（不會保留在[剪貼簿歷史](08-unified-clipboard-history.md)中，並會在一分鐘後清除），以及應用程式提供的任何按鈕。點按通知文字中的連結即可開啟。

`Super + ,` 會關閉最新的一則通知，或在通知提供該操作時開啟它所指向的內容，`Super + Alt + ,` 只會關閉最後一則，`Super + Shift + ,` 會關閉全部，而 `Super + Shift + Alt + ,` 則會開啟歷史記錄。若要不用滑鼠操作它們，請按 `Super + Ctrl + ,`。此時最新的一則通知會被選取，其按鈕也會編號：按數字即可使用其中一個按鈕，按 `Enter` 即可點按該通知，按 `↑` 與 `↓` 可在通知之間移動，按 `Delete` 可關閉一則，按 `Esc` 則將鍵盤控制權交還。它也會在閒置幾秒後自行放開。

將通知靜音會將它們擋下，但 Omarchy 自己的確認、緊急警示和你剛剛要求的驗證碼除外。當某個視窗在該顯示器上全螢幕顯示時，通知同樣會被擋下，因此遊戲或影片不會被打斷。無論通知是否被擋下，都可以用 `Super + Shift + Alt + ,` 將最近幾則重新顯示到畫面上。歷史記錄會保留一天。

## 快捷鍵通知

### 日期與時間

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### 天氣

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

位置是從你的 IP 位址偵測得出的，通常已經夠接近了，但不總是如此。你可以用 `omarchy weather location --set Malibu` 將它固定下來，或加入座標來精確指定：`omarchy weather location --set Malibu 34.0259,-118.7798`。單獨執行 `omarchy weather location` 即可查看它認為你所在的位置，而 `--clear` 則會回到自動偵測。

當有已儲存的地點時，單位會依所固定地點的國家而定，而選取搜尋建議時也會為你儲存其國家。從 CLI 傳入雙字母代碼：`omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` 會讓 Melbourne 在 `en_US` 工作階段中保持使用 °C，即使 wttr.in 無法使用時也是如此。若沒有已儲存的國家，單位會依 wttr.in 回報的國家而定，再依工作階段的地區設定而定。

### 電池

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
