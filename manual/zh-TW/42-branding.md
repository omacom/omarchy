# 品牌形象

螢幕保護程式與「關於」畫面都會顯示以文字字元繪製的 Omarchy 標誌。你可以將它換成你公司的標誌、你自己的作品，或幾個字。兩者都可以在 Omarchy 選單（`Super + Space`）的 _外觀 > 品牌形象_ 下變更。

### 螢幕保護程式

在 _外觀 > 品牌形象 > 螢幕保護程式_ 下變更螢幕保護程式的標誌。它是 ASCII 標誌，所以你可以直接編輯文字，不過你也可以交給它 png 或 svg 圖片，Omarchy 會將其轉換為 ASCII。看起來非常酷。

![螢幕保護程式以文字字元動畫呈現 Omarchy 標誌](images/branding-screensaver.webp)

該選單中有三個項目：

- **編輯文字**會在你的編輯器中開啟 `~/.config/omarchy/branding/screensaver.txt`。輸入或貼上任何你喜歡的內容：ASCII 藝術、你的名字、一個粗魯的字。儲存並退出，螢幕保護程式便會立即啟動，讓你查看效果。
- **從圖片設定**會開啟檔案選擇器，讓你選取 png 或 svg，將其轉換為 ASCII，並顯示結果。輪廓清晰的標誌效果遠比照片好。
- **還原預設值**會將 Omarchy 標誌放回原處。

### 「關於」畫面

相同的三個選項位於 _外觀 > 品牌形象 > 關於_ 下，對應你從 Omarchy 選單取得的 _關於_ 畫面，運作方式完全相同。檔案是 `~/.config/omarchy/branding/about.txt`，每次變更後「關於」視窗都會彈出。「關於」的圖案會轉換成比螢幕保護程式更小的尺寸，因為它必須塞進一個視窗，而不是填滿整個顯示器。

視窗開啟時，每隔幾秒就會有一道明亮的白光橫掃過圖案。只要你自己的圖案中每個字元都只有一欄寬，也會有這個效果，而 _從圖片設定_ 產生的任何內容都是如此。由 emoji 或雙寬字元組成的圖案會保持靜止，如果你保留自己 fastfetch 設定，畫面同樣會保持靜止。這是刻意設計的，不是 bug。

![「關於」畫面，Omarchy 標誌旁邊是硬體與軟體詳細資訊](images/branding-about.webp)

### 自行轉換圖片

兩個 _從圖片設定_ 選項其實只是在呼叫 `omarchy transcode ascii`，如果你想要掌控轉換過程，也可以直接執行它：

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

它接受以終端欄與列為單位的 `--width` 與 `--height`，`--mode` 可為 `braille`（預設值，而且細緻得多）或 `block`，`--threshold` 百分比用來決定哪些像素算是標誌的一部分，`--invert` 則用於你的標誌在深色背景上為淺色的情況。如果轉換出來的結果是一團糊，閾值通常就是該調整的那個旋鈕。

### 用文字取代標誌

`omarchy ascii` 會以 Delta Corps Priest 1 繪製文字，這正是繪製 Omarchy 文字標誌本身的 FIGlet 字型，所以螢幕保護程式可以說點什麼，而不是顯示圖片：

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

它將文字作為引數接收，若未提供引數，則從管道讀取。該字型只有字母與空格，沒有數字或標點符號，所以其他任何內容都會被省略，而且該命令會告訴你它捨棄了哪些字元。
