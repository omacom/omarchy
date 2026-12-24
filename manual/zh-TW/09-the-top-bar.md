# 頂部列

螢幕頂端的那條橫列就是頂部列。它會顯示你的工作區、時鐘，以及聲音、網路、電池等各項狀態，而且上面的每個圖示都會打開一個面板，讓你在那裡調整這些設定。它是桌面上唯一永遠顯示在螢幕上的部分，所以很值得搞清楚這些小圖示到底是做什麼的。

頂部列是 Omarchy shell 的一部分，這是同一個程式，負責繪製選單、通知、音量與亮度彈出視窗，還有鎖定畫面。這就是為什麼它的主題能跟其他一切完美搭配，也為什麼面板能立即打開，而不用再啟動一個新的應用程式。

## 預設上面有什麼

頂部列分為三個區塊：

- **左側：** Omarchy 標誌（會打開 Omarchy 選單）和工作區指示器。
- **中央：** 狀態[指示器](#indicators)、時鐘、Elsewhen（世界時鐘）、天氣，以及 Omarchy 更新徽章。
- **右側：** 系統匣（來自正在執行應用程式的圖示）、鍵盤配置、agents、bluetooth、音訊、網路、顯示和電源。

![頂部列左側：Omarchy 標誌和工作區編號](images/top-bar-left.webp)
![頂部列中央：狀態指示器、時鐘、世界時鐘和天氣](images/top-bar-center.webp)

![頂部列右側：系統匣，接著是 agents、bluetooth、音訊、顯示、網路和電源](images/top-bar-right.webp)

其中有幾個只有在有話要說時才會出現：

- 只有在你設定了多個配置或輸入法時，鍵盤配置才會出現。
- 只有在有 Omarchy 更新等著你時，更新徽章才會出現。
- 當你的網路攝影機正在使用時，右側會出現攝影機小工具，帶有 gamma、對比度和飽和度供你調整畫面。
- 當 Shure MV7+ 麥克風接上時，右側會出現它的專屬小工具。

## 到處點一點

幾乎每個小工具在左鍵、右鍵和中鍵點擊時都有作用，有幾個還對捲動有反應。這是大家最容易錯過的部分：很多好東西都藏在右鍵和中鍵裡。

| 小工具 | 左鍵 | 右鍵 | 中鍵 / 捲動 |
| --- | --- | --- | --- |
| 選單 | Omarchy 選單 | 新終端機 | — |
| 工作區 | 將該工作區聚焦到這台螢幕 | — | 捲動：下一個/上一個工作區 |
| 時鐘 | 日曆彈出視窗 | 切換標籤格式 | 中鍵：時區選擇器 |
| 世界時鐘 | 世界時鐘面板 | 重新整理 | 中鍵：重新整理 |
| 天氣 | 天氣預報彈出視窗 | 以通知顯示完整天氣 | 中鍵：重新整理 |
| 音訊 | 音訊面板 | 靜音 | 中鍵：面板 · 捲動：音量 |
| 麥克風 | 將麥克風靜音 | — | 中鍵：音訊面板 · 捲動：輸入音量 |
| 網路 | 網路面板 | — | — |
| Bluetooth | Bluetooth 面板 | 切換無線電開關 | — |
| 顯示 | 顯示面板 | — | 捲動：亮度 |
| 電源 | 電源面板 | 切換電池百分比顯示 | — |
| 媒體 | 播放/暫停 | 封面圖彈出視窗 | 中鍵：下一首 · 捲動：上一首/下一首 |
| Agents | Agents 面板 | 啟動你的 agent | 中鍵：重新整理用量 |
| 系統匣 | 懸停以展開抽屜 | 在 chevron 上按右鍵來管理 | — |
| Omarchy 更新 | 執行更新 | — | — |

不是表格裡的所有東西在你的頂部列上開箱即有。媒體小工具（目前正在播放的內容，帶有捲動的曲目和演出者）和麥克風小工具都是內建的，但預設關閉。想要的話就把它們加進來，方法如[重新排列頂部列](#rearranging-the-bar)所述。

## 面板

在頂部列上點擊一個圖示會打開一個面板，這是一個像樣的彈出視窗，帶有滑桿、列表和鍵盤導覽，而不是一個工具提示。每個面板也有一個快捷鍵，所以你永遠不用瞄準一個 16 像素的小圖示：

| 快捷鍵 | 面板 |
| --- | --- |
| `Super + Ctrl + A` | 音訊 |
| `Super + Ctrl + N` | 網路 |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | 顯示 |
| `Super + Ctrl + P` | 電源 |
| `Super + Ctrl + Alt + D` | 日曆 |
| `Super + Ctrl + Alt + E` | 世界時鐘 |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | 切換右側區塊中的第 n 個面板 |

這些面板不是只讀的顯示。它們是你真正動手做事的地方：

- **音訊**有一個主音量滑桿、一個輸出裝置選擇器，以及一個逐應用程式混音器，所以你可以調低那個瀏覽器分頁，而不用動到其他所有東西。
- **網路**會掃描 Wi-Fi、顯示訊號強度、連線，並讓你選擇 DNS 提供者。
- **Bluetooth**會列出你的裝置，帶有連線/中斷連線和電池電量。配對新裝置在[聲音與 Bluetooth](#sound-and-bluetooth)有說明。
- **電源**會顯示你電池的電量、大小和健康度，以及上次睡眠用了多少電池。它會圖表化過去 24 小時的電池電量和接電源時間（將滑鼠懸停在某個小時上可看它用了什麼），同時還有你的螢幕開啟時間。它也能限制充電以保護電池（並提供一次性充到 100% 供你旅行時使用），還能切換電源設定檔（它會分別記住電池和 AC 的選擇）。
- **顯示**一次顯示一個顯示器，帶有它的亮度、文字大小、縮放、解析度和重新整理率。當有多個螢幕時，下方的地圖會以相對大小顯示它們全部：拖曳一個到另一個旁邊來排列它們，在一個上面按右鍵來旋轉它，或將整個設定在 Extend 和 Mirror 之間切換。詳見[螢幕](34-monitors.md)。
- **時鐘**會打開一個帶有 ISO 週數和月份步進的月曆格。
- **世界時鐘**為每個城市保留一行，帶有它的天氣和它那一天的進展。搜尋能找到城鎮和時區，所以 Fort Lauderdale 就是 Fort Lauderdale，而不是 New York。如果頂部的那行寫錯了城市，點它並告訴它你在哪裡。選擇另一個時區的地方，系統時鐘也會移到那裡，旅行時很方便。將滑鼠懸停在一個城市上並點擊人物按鈕，告訴它誰住在那裡：純名字，或 `@` GitHub 帳號，讓他們的頭像也一起帶進來。

每個面板都同時支援鍵盤和滑鼠：方向鍵移動、`Return` 啟用、`Tab` 跳到相鄰的面板，而 `Esc` 關閉。

`Super + Ctrl + 1-9` 從左到右計算右側區塊中的面板，跳過系統匣，因為它沒有自己的面板。所以數字會對應到你會指著的那個圖示。

### Tailscale 與 Dropbox

再多兩個小工具只有在你從 _Install > Service_ 安裝了對應的服務後，才會出現在頂部列上，而且兩者都不只是報告狀態而已。服務本身詳見[商業應用程式與服務](22-commercial-apps-services.md)。

**Tailscale** 面板可連線和中斷你的 tailnet（Tailscale 用你的機器組成的私人網路）、在帳號之間切換，並選擇一個 exit node，也就是你的網際網路流量離開時所經過的機器（你自己的機器和 Mullvad 區域都會出現在那個列表中）。

它也能瀏覽你的機器。選定一台後，`s` 會透過 Taildrop（Tailscale 的檔案傳輸）傳送檔案給它，這是將檔案移到你的手機或另一台筆電最快的方法。`c` 複製機器的 IP，`n` 複製其名稱，而 `d` 複製其完整的 DNS 名稱。每台機器的那一行也有一個傳送按鈕，如果你比較想用點的。從終端機做同樣的事是 `omarchy tailscale send <machine> [file...]`。詳見[網路](36-networking.md)。

**Dropbox** 面板處理登入、顯示你已用了多少儲存空間，並列出最近同步的檔案。

移除任何一個服務都會將它的小工具從頂部列上拿掉。

## 聲音與 Bluetooth

兩個面板涵蓋了你聽到的和聽到你的所有事情：音訊在 `Super + Ctrl + A`，Bluetooth 在 `Super + Ctrl + B`。兩者也能從頂部列上的圖示打開。

### 連接 Bluetooth 耳機、喇叭、滑鼠和鍵盤

1. 讓裝置進入配對模式。通常是長按它的電源或 Bluetooth 按鈕，直到燈號閃爍。
2. 用 `Super + Ctrl + B` 打開 Bluetooth 面板。它一打開就開始掃描。如果 Bluetooth 是關閉的，先在面板中打開它。
3. 在 _AVAILABLE_ 下找到裝置，然後按 _Pair_。

就這樣。裝置會移到 _CONNECTED_，從那之後只要它在附近打開，就會自己重新連線。它不在時會留在面板的 _PAIRED_ 下，在那裡你可以手動 _Connect_ 它、_Disconnect_ 它，或 _Forget_ 它以重新開始。

如果耳機連線後聲音還是從筆電出來，在音訊面板中選擇它們作為輸出。

### 選擇聲音從哪裡出來、從哪裡進去

音訊面板有三個部分：

- _OUTPUT_ 有音量，以及聲音可以去的每個地方：筆電喇叭、耳機、透過 HDMI 的螢幕、Bluetooth 喇叭。點一個就能把所有東西送到那裡，包括已經在播放的東西。
- _INPUT_ 對麥克風做同樣的事。
- _SOURCES_ 列出每個正在發出聲音的應用程式，各自帶有自己的音量，所以你可以調低一個瀏覽器分頁或一個遊戲，而不用動到其餘部分。它只在有東西正在播放時才會出現。

在鍵盤上，音量和靜音鍵如你所期望的那樣運作，而 `Alt` 加音量增減則以更細的步進移動。`Shift + Mute` 跳到下一個輸出，這是快速在喇叭和耳機之間切換的方法。麥克風靜音鍵會將麥克風靜音。

### 從終端機

| 命令 | 它做什麼 |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth 是否開啟，以及連接了什麼 |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth 無線電，跨重開機記住 |
| `omarchy bluetooth scan` | 尋找附近的裝置 |
| `omarchy bluetooth pair "AirPods Pro"` | 透過名稱或位址配對、信任並連接一個裝置 |
| `omarchy bluetooth connect`, `disconnect`, `forget` | 與面板的按鈕相同 |
| `omarchy audio output switch` | 跳到下一個輸出 |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | 音量，或 `+1` 和 `-1` 進行細步進 |
| `omarchy audio input mute` | 將麥克風靜音或取消靜音 |

如果聲音或 Bluetooth 完全停止運作，詳見[疑難排解](50-troubleshooting.md)。

## 指示器

中央那小團東西就是指示器小工具。這些是你已開啟模式的狀態圖示：勿擾、夜間模式、排隊中的[提醒](13-reminders.md)、進行中的螢幕錄影，和保持喚醒，外加當無密碼 sudo 或[無密碼登入](49-security.md#passwordless-login)開啟時的紅色警告。它們在模式啟動時亮起，不然就閃在一邊。只要把滑鼠懸停在它們旁邊，也就是未啟用的那些本來會待的位置，那些就會以變暗的方式淡入，所以你不用知道它的快捷鍵就能點一個把它打開。點一個啟動中的就會把它關回去。還有一個只是狀態而已：當有人透過 gliff 連接到這台機器時，遠端工作階段會亮起紅燈。這些模式本身在[開關](16-toggles-idle-screensaver.md)有說明。

如果你寧願它們一直可見，將[設定檔](#the-config-file)中 `omarchy.indicators` 條目上的 `alwaysShow` 設為 `true`。而如果你只關心其中幾個，將你想要的列在 `items` 中：`["Dnd", "Reminder", "NightLight"]`。你可以有多個指示器小工具，所以不同的區塊可以顯示不同的子集。

## 重新排列頂部列

你不用打開設定檔來移動東西。你用滑鼠就能做：

- **移動頂部列。** 抓住中央周圍一塊空白的頂部列，將它拖向另一個螢幕邊緣，頂部列就會移到那裡。左、右、上或下都可以，而且每個小工具都會適應（垂直列會退回到緊湊的僅圖示形式）。按住不放也會開始同樣的拖曳。
- **改變它的背景。** 在同一塊空白處雙擊左鍵，可將頂部列背景從透明循環到玻璃質感到不透明。
- **移動一個小工具。** 拖曳任何小工具來重新排序它，或把它丟進另一個區塊。其他小工具會滑開來騰出它將落下的位置。

頂部列的中央是一個方框：裡面的任何東西都作為一個群組保持置中，而它兩側的小工具則掛在它的邊緣。當你拖曳一個小工具時，方框會顯示為輪廓，或在它是空的時候顯示為一條橫過頂部列的線，而你可以丟進它裡面或它旁邊。當丟下的位置會落在方框中時，方框會長大把小工具收進去。

一個你想要隨時備著但不想一直看見的小工具可以放進系統匣的抽屜：把它拖到系統匣上，抽屜就會打開來接收它。它會坐在那裡，排在應用程式圖示之後，只要抽屜出現它就會出現，並在它自己的面板打開時保持抽屜開啟。把它拖回頂部列上就能放回去。

如果你寧願從選單中選擇，_Appearance > Menu Bar_ 有位置，而 _Background_ 可選擇頂部列的繪製方式：_Opaque_、_Glassy_（透明，後面的東西被模糊），或 _Clear_。

同樣的事情也有命令，這正是你為 [dotfiles](44-dotfiles.md) 設定時想要的：

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

要完全新增或移除一個小工具，使用 plugin 命令。`omarchy plugin list` 會印出 shell 知道的每個小工具連同它的 id，然後：

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## 隱藏頂部列

`Super + Shift + Space` 將頂部列關閉再打開。面板和快捷鍵繼續運作，你只是把像素拿回來。它也在選單的 _Appearance > Menu Bar > Hide_ 底下。

## 設定檔

所有東西都儲存在 `~/.config/omarchy/shell.json`，在 `bar` 鍵底下。這是一個修剪過的版本：

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

每個小工具都是五個 layout 陣列之一中的一個條目，而它的設定就直接寫在那個條目上。沒有分開的設定檔，也沒有 `config` 子物件。時鐘的 `format`、`formatAlt`（右鍵循環到的東西）和 `verticalFormat` 都直接住在 `{ "id": "omarchy.clock" }` 上。

`center` 是頂部列中央的方框：裡面的所有東西都作為一個群組在螢幕上置中。`centerBegin` 和 `centerEnd` 掛在方框的任一側，這就是為什麼即使天氣和更新徽章來來去去，時鐘還能保持正中央。在 `center` 中放多個小工具，它們會一起置中；讓它保持空白，則 `centerBegin` 和 `centerEnd` 會在頂部列中央相遇。

有一條規則值得內化：**一旦你有了自己的 `shell.json`，就是它說了算**。在你自訂任何東西之前，shell 會讀取 Omarchy 的預設檔案。你拖曳一個小工具、執行 `omarchy bar`，或自己編輯檔案的那一刻，你就擁有它了。Omarchy 不會將它的預設合併到你的檔案中，所以未來 Omarchy 版本中的新預設小工具不會自動出現在你的頂部列上。`omarchy bar defaults` 每當你想要一個乾淨的起點時，就能把出貨的版面放回去。

同一個檔案也在頂層保存了你的 idle 計時，在 `bar` 鍵之外。詳見[閒置](16-toggles-idle-screensaver.md#idle)。
