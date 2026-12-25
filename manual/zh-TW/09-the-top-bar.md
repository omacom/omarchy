# 頂部列

螢幕頂端的那條橫列就是頂部列。它顯示你的工作區、時鐘，以及聲音、網路、電池和其他狀態，而它上面的每一個圖示都會打開一個面板，讓你變更那些設定。它是桌面上唯一始終顯示在螢幕上的部分，所以值得了解一下這些小圖示到底能做什麼。

頂部列是 Omarchy shell 的一部分，這個單一程式也負責繪製選單、通知、音量與亮度彈出視窗，以及鎖定畫面。這就是為什麼它能與其他所有東西完美搭配主題，也為什麼面板能立即打開，而不是再啟動一個新的 app。

## 預設上面有什麼

頂部列有三個區段：

- **左側：** Omarchy 標誌（會打開 Omarchy 選單）和工作區指示器。
- **中央：** 狀態[指示器](#indicators)、時鐘、Elsewhen（世界時鐘）、天氣，以及 Omarchy 更新徽章。
- **右側：** 系統匣（來自執行中 app 的圖示）、鍵盤配置、agents、藍牙、音訊、網路、顯示和電源。

![頂部列左側：Omarchy 標誌和工作區數字](images/top-bar-left.webp)
![頂部列中央：狀態指示器、時鐘、世界時鐘和天氣](images/top-bar-center.webp)

![頂部列右側：系統匣，接著是 agents、藍牙、音訊、顯示、網路和電源](images/top-bar-right.webp)

其中有幾個只有在有話要說時才會出現：

- 鍵盤配置只有在你設定了多種配置或輸入法時才會出現。
- 更新徽章只有在有 Omarchy 更新等待安裝時才會出現。
- 網路攝影機使用期間，右側會出現攝影機小工具，帶有 gamma、contrast 和 saturation，可調整它的畫面。
- 該麥克風插上時，右側會出現 Shure MV7+ 小工具。

## 四處點擊

幾乎每個小工具在左鍵、右鍵和中鍵點擊時都有作用，有幾個還會回應捲動。這是大家容易錯過的部分：很多好東西都藏在右鍵和中鍵裡。

| 小工具 | 左鍵 | 右鍵 | 中鍵 / 捲動 |
| --- | --- | --- | --- |
| 選單 | Omarchy 選單 | 新的終端機 | — |
| 工作區 | 將該工作區聚焦到這個螢幕 | — | 捲動：下一個／上一個工作區 |
| 時鐘 | 日曆彈出視窗 | 循環切換標籤格式 | 中鍵：時區選擇器 |
| 世界時鐘 | 世界時鐘面板 | 重新整理 | 中鍵：重新整理 |
| 天氣 | 天氣預報彈出視窗 | 以通知顯示完整天氣 | 中鍵：重新整理 |
| 音訊 | 音訊面板 | 靜音 | 中鍵：面板 · 捲動：音量 |
| 麥克風 | 將麥克風靜音 | — | 中鍵：音訊面板 · 捲動：輸入音量 |
| 網路 | 網路面板 | — | — |
| 藍牙 | 藍牙面板 | 切換無線電開關 | — |
| 顯示 | 顯示面板 | — | 捲動：亮度 |
| 電源 | 電源面板 | 切換電池百分比顯示 | — |
| 媒體 | 播放／暫停 | 封面圖彈出視窗 | 中鍵：下一首 · 捲動：上一首／下一首 |
| Agents | Agents 面板 | 啟動你的 agent | 中鍵：重新整理用量 |
| 系統匣 | 懸停以展開抽屜 | 在 chevron 上按右鍵以管理 | — |
| Omarchy 更新 | 執行更新 | — | — |

該表格中並非所有東西都開箱即用地出現在你的頂部列上。媒體小工具（目前播放的內容，帶有捲動的曲目與演出者）和麥克風小工具都是內建的，但預設為關閉。如果你想要它們，可以依照[重新排列頂部列](#rearranging-the-bar)下所述的方法將它們加入。

## 面板

點擊頂部列上的圖示會打開一個面板，這是一個正規的彈出視窗，帶有滑桿、清單和鍵盤導覽，而不是工具提示。每一個面板也都有快捷鍵，所以你永遠不必瞄準 16 像素的小圖示：

| 快捷鍵 | 面板 |
| --- | --- |
| `Super + Ctrl + A` | 音訊 |
| `Super + Ctrl + N` | 網路 |
| `Super + Ctrl + B` | 藍牙 |
| `Super + Ctrl + D` | 顯示 |
| `Super + Ctrl + P` | 電源 |
| `Super + Ctrl + Alt + D` | 日曆 |
| `Super + Ctrl + Alt + E` | 世界時鐘 |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | 切換右側區段中的第 n 個面板 |

Bluetooth、Audio、Display 和 Power 也在 Omarchy 選單的 _Setup > Hardware_ 下，Wi-Fi 則在 _Setup > Network_ 下，只要它們的圖示還在頂部列上，每個都如此。

面板不是只讀的顯示。它們是讓你真正做事的地方：

- **音訊** 有主音量滑桿、輸出裝置選擇器，以及每個 app 各自的混音器，所以你可以把那一個瀏覽器分頁調小聲，而不影響其他所有東西。
- **網路** 會掃描 Wi-Fi、顯示訊號強度、進行連線，並讓你選擇 DNS 供應商。
- **藍牙** 以連線／中斷連線和電池電量列出你的裝置。配對新裝置的方法在[聲音與藍牙](#sound-and-bluetooth)下有說明。
- **電源** 顯示你電池的電量、容量與健康度，以及上次睡眠用了多少電池。它會繪製過去 24 小時的電池電量圖表和接電時間（將滑鼠懸停在某個小時上，就能看到該小時用了什麼），同時還有你的螢幕開啟時間。它還能限制充電以保護電池（並提供一次性充到 100% 的補電，供旅行時使用），並切換電源設定檔（它會分別記住電池和 AC 時的選擇）。
- **顯示** 一次顯示一個顯示器，帶有它的亮度、文字大小、縮放、解析度和重新整理率。螢幕不只一個時，下方的地圖會以相對大小顯示所有螢幕：將一個拖到另一個旁邊以排列它們，右鍵點擊一個以旋轉它，或在 Extend 和 Mirror 之間切換整個設定。更多內容請參見 [顯示器](34-monitors.md)。
- **時鐘** 會打開帶有 ISO 週數和月份切換的月份格線。
- **世界時鐘** 為每個城市保留一列，帶有它的天氣和它那一天的進展。搜尋可以找到城鎮以及時區，所以 Fort Lauderdale 就是 Fort Lauderdale，而不是 New York。如果頂部的那一行寫錯了城市，點擊它並告訴它你在哪裡。選一個另一個時區的地方，系統時鐘也會跟著移到那裡，旅行時很方便。將滑鼠懸停在一個城市上並點擊人物按鈕，說誰住在那裡：純名字，或 `@` GitHub 帳號，把他們的臉也一起帶來。

每個面板都同時接受鍵盤和滑鼠：方向鍵可以移動，`Return` 可以啟用，`Tab` 可以跳到相鄰的面板，`Esc` 可以關閉。

`Super + Ctrl + 1-9` 會從左到右計算右側區段的面板，並跳過系統匣，因為它本身沒有面板。所以這個數字與你會指到的圖示相符。

### Tailscale 和 Dropbox

另外兩個小工具只有在你從 _Install > Service_ 安裝對應的服務後，才會出現在頂部列上，而且兩者的功能都不只回報狀態。服務本身請參見 [商業 app 與服務](22-commercial-apps-services.md)。

**Tailscale** 面板可以連線和中斷你的 tailnet（Tailscale 用你的機器組成的私人網路），在帳號之間切換，並選擇一個 exit node，讓你的網際網路流量從該機器出去（你自己的機器和 Mullvad 地區都會出現在那個清單裡）。

它也能瀏覽你的機器。選取一台後，按 `s` 就能透過 Taildrop 將檔案傳送給它，Taildrop 是 Tailscale 的檔案傳輸功能，這是將檔案移到你的手機或另一台筆記型電腦最快的方法。`c` 會複製該機器的 IP，`n` 會複製它的名稱，`d` 則會複製它完整的 DNS 名稱。每台機器的那一列上也有一個傳送按鈕，如果你比較想用點擊的話。從終端機執行同樣的事情是 `omarchy tailscale send <machine> [file...]`。更多內容請參見 [網路](36-networking.md)。

**Dropbox** 面板負責登入、顯示你用了多少儲存空間，並列出最近同步的檔案。

移除任一服務都會讓它的小工具從頂部列上消失。

## 聲音與藍牙

兩個面板涵蓋了你聽到的和聽到你的所有事情：透過 `Super + Ctrl + A` 的 Audio 和透過 `Super + Ctrl + B` 的 Bluetooth。兩者也能從它們在頂部列上的圖示打開。

### 連接藍牙耳機、揚聲器、滑鼠和鍵盤

1. 將裝置設為配對模式。通常是長按它的電源或 Bluetooth 按鈕，直到燈號閃爍。
2. 以 `Super + Ctrl + B` 打開 Bluetooth 面板。它一打開就會掃描。如果 Bluetooth 關閉，先在面板裡打開它。
3. 在 _AVAILABLE_ 下找到裝置並按 _Pair_。

就這樣。裝置會移到 _CONNECTED_ 之上，從那時起，只要它在附近打開，它就會自行重新連線。當它不在附近時，它會留在面板的 _PAIRED_ 之下，在那裡你可以手動 _Connect_ 它、_Disconnect_ 它，或 _Forget_ 它以重新開始。

如果耳機連線後聲音還是從筆記型電腦出來，就在音訊面板裡選它們作為輸出。

### 選擇聲音從哪裡出來、哪裡進去

音訊面板有三個部分：

- _OUTPUT_ 有音量，以及每個聲音可以去的地方：筆記型電腦揚聲器、耳機、透過 HDMI 的螢幕、Bluetooth 揚聲器。點擊一個，就能把一切都送到那裡，包括已經在播放的內容。
- _INPUT_ 對麥克風做同樣的事情。
- _SOURCES_ 會列出每個目前正在發出聲音的 app，並有它自己的音量，所以你能把一個瀏覽器分頁或一個遊戲調小聲，而不影響其他部分。它只有在有東西播放時才會顯示。

在鍵盤上，音量和靜音鍵就是做你預期的事情，而 `Alt` 加上音量提高或降低會以更細的步進移動。`Shift + Mute` 會跳到下一個輸出，這是快速在揚聲器和耳機之間翻轉的方法。麥克風靜音鍵會將麥克風靜音。

### 從終端機

| 指令 | 它做什麼 |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth 是否開啟，以及有什麼已連線 |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth 無線電，會在重新開機之間記住 |
| `omarchy bluetooth scan` | 尋找附近的裝置 |
| `omarchy bluetooth pair "AirPods Pro"` | 依名稱或位址配對、信任並連接一個裝置 |
| `omarchy bluetooth connect`, `disconnect`, `forget` | 與面板按鈕相同 |
| `omarchy audio output switch` | 跳到下一個輸出 |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | 音量，或使用 `+1` 和 `-1` 進行細步進 |
| `omarchy audio input mute` | 將麥克風靜音或取消靜音 |

如果聲音或 Bluetooth 完全停止運作，請參見 [疑難排解](50-troubleshooting.md)。

## 指示器

中央的小集群就是指示器小工具。這些是狀態圖示，用來表示你已開啟的模式：請勿打擾、夜間模式、排隊中的[提醒](13-reminders.md)、進行中的螢幕錄影，以及保持喚醒，外加當無密碼 sudo 或[無密碼登入](49-security.md#passwordless-login)開啟時的紅色警告。當模式處於啟用狀態時它們會亮起，否則就會乖乖待在一旁。只要將滑鼠懸停在它們旁邊、未啟用的那些會待的位置，那些就會以暗淡的方式淡入，所以你可以點擊其中一個將它開啟，而不需要知道它的快捷鍵。點擊已啟用的那個，會將它關閉回去。還有一個只是狀態：當有人透過 gliff 連接到這台機器時，遠端工作階段會亮起紅色。模式本身在[開關](16-toggles-idle-screensaver.md)中有說明。

如果你寧願它們一直看得見，就把[設定檔](#the-config-file)中 `omarchy.indicators` 條目上的 `alwaysShow` 設為 `true`。如果你只在意其中幾個，就把你想要的列在 `items` 裡：`["Dnd", "Reminder", "NightLight"]`。你可以有一個以上的指示器小工具，所以不同區段可以顯示不同的子集。

## 重新排列頂部列

你不必打開設定檔就能移動東西。你用滑鼠就能做：

- **移動頂部列。** 抓取頂部列中央附近的一塊空白處，將它拖向另一個螢幕邊緣，頂部列就會移到那裡。左、右、上或下都可以，每個小工具都會適應（垂直欄會退回成緊湊的僅圖示形式）。按住不放也能開始同樣的拖曳。
- **變更它的背景。** 在同一塊空白處雙擊左鍵，可循環切換頂部列背景，從透明到玻璃質感到不透明。
- **移動小工具。** 拖曳任何小工具以重新排序它，或把它丟到另一個區段。其他小工具會滑開，為它即將落下的位置讓出空間。

頂部列的中間是一個盒子：裡面的任何東西都會作為一個群組保持居中，而它兩側的小工具就掛在其邊緣上。當你拖曳小工具時，該盒子會以輪廓顯示，空的時候則是橫跨頂部列的一條線，你可以把它放進去或放在旁邊。當放下的位置會落在盒子裡時，該盒子會擴大以容納小工具。

你想保留但不想總是看到的小工具可以放進系統匣的抽屜裡：將它拖到系統匣上，抽屜就會打開來接收它。它會坐在 app 圖示後面，抽屜出現時它也會現身，並且在其面板開啟時保持抽屜開啟。將它拖回頂部列上就能放回去。

如果你寧願從選單中選擇，_Appearance > Menu Bar_ 有位置，而 _Background_ 則選擇頂部列的繪製方式：_Opaque_、_Glassy_（透明，後面的東西會模糊）或 _Clear_。

同樣的事情也有指令，這正是你用於 [dotfiles](44-dotfiles.md) 設定時想要的：

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

要完全加入或移除小工具，請使用 plugin 指令。`omarchy plugin list` 會列印 shell 知道的每個小工具及其 id，然後：

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## 隱藏頂部列

`Super + Shift + Space` 可以切換頂部列的開與關。面板和快捷鍵會繼續運作，你只是拿回了那些像素。它也在選單的 _Appearance > Menu Bar > Hide_ 下。

## 設定檔

全部都儲存在 `~/.config/omarchy/shell.json` 中，位於 `bar` 鍵之下。這是修剪過的版本：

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

每個小工具都是五個 layout 陣列之一中的一個條目，其設定就直接寫在該條目上。沒有單獨的設定檔，也沒有 `config` 子物件。時鐘的 `format`、`formatAlt`（右鍵會循環切換到的東西）和 `verticalFormat` 都直接位於 `{ "id": "omarchy.clock" }` 上。

`center` 是頂部列中間的盒子：裡面的一切都作為一個群組在螢幕上居中。`centerBegin` 和 `centerEnd` 掛在盒子兩側，這就是為什麼天氣和更新徽章來來去去時，時鐘還能保持正中央。將一個以上的小工具放進 `center`，它們就會一起居中；將它留空，`centerBegin` 和 `centerEnd` 就會在頂部列中央會合。

有一條值得內化的規則：**一旦你有了自己的 `shell.json`，算數的就是它**。在你自訂任何東西之前，shell 會讀取 Omarchy 的預設檔案。你拖曳小工具、執行 `omarchy bar` 或自己編輯檔案的那一刻，你就擁有它了。Omarchy 不會把它的預設合併到你的檔案中，所以 Omarchy 未來版本中的新預設小工具不會自動出現在你的頂部列上。`omarchy bar defaults` 隨時都能把出貨時的配置放回來，讓你有一個乾淨的起點。

同一個檔案還在頂層存放了你的閒置計時，位於 `bar` 鍵之外。請參見 [閒置](16-toggles-idle-screensaver.md#idle)。
