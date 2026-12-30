# 頂欄

螢幕頂端的那條橫列就是頂欄。它會顯示你的工作區、時鐘，以及聲音、網路、電池等狀態，而且它上面的每個圖示都會開啟一個面板，讓你在裡面更改這些設定。它是桌面上唯一永遠顯示在螢幕上的部分，所以很值得搞清楚那些小圖示到底能做什麼。

頂欄是 Omarchy shell 的一部分，這個單一程式也負責繪製選單、通知、音量與亮度彈出視窗，以及鎖定畫面。這就是為什麼它能和其它所有東西完美搭配主題，也是為什麼面板會立即開啟，而不是啟動一個新的應用程式。

## 預設上面有什麼

頂欄有三個區段：

- **左側：** Omarchy 標誌（開啟 Omarchy 選單）和工作區指示器。
- **中央：** 狀態[指示器](#indicators)、時鐘、Elsewhen（世界時鐘）、天氣，以及 Omarchy 更新徽章。
- **右側：** 系統匣（來自執行中應用程式的圖示）、鍵盤配置、agents、bluetooth、audio、network、display 和 power。

![頂欄左側：Omarchy 標誌和工作區數字](images/top-bar-left.webp)
![頂欄中央：狀態指示器、時鐘、世界時鐘和天氣](images/top-bar-center.webp)

![頂欄右側：系統匣，接著是 agents、bluetooth、audio、display、network 和 power](images/top-bar-right.webp)

其中有幾個只有在有話要說時才會出現：

- 只有當你設定了不只一種配置或輸入法時，鍵盤配置才會出現。
- 只有當有 Omarchy 更新在等候時，更新徽章才會出現。
- 當你的網路攝影機正在使用時，右側會出現一個攝影機小工具，帶有其畫面的 gamma、contrast 和 saturation。
- 當那支 Shure MV7+ 麥克風插上時，右側會出現一個 Shure MV7+ 小工具。

## 隨意點按

幾乎每個小工具在左鍵、右鍵和中鍵點擊時都會做些事情，而且有幾個還會回應捲動。這是大家容易錯過的部分：右鍵和中鍵按鈕藏着很多好東西。

| 小工具 | 左鍵 | 右鍵 | 中鍵 / 捲動 |
| --- | --- | --- | --- |
| 選單 | Omarchy 選單 | 新增終端機 | — |
| 工作區 | 在此顯示器上聚焦該工作區 | — | 捲動：下一個／上一個工作區 |
| 時鐘 | 行事曆彈出視窗 | 循環切換標籤格式 | 中鍵：時區選擇器 |
| 世界時鐘 | 世界時鐘面板 | 重新整理 | 中鍵：重新整理 |
| 天氣 | 天氣預報彈出視窗 | 以通知顯示完整天氣 | 中鍵：重新整理 |
| 音訊 | 音訊面板 | 靜音 | 中鍵：面板 · 捲動：音量 |
| 麥克風 | 將麥克風靜音 | — | 中鍵：音訊面板 · 捲動：輸入音量 |
| 網路 | 網路面版 | — | — |
| Bluetooth | Bluetooth 面板 | 切換 Bluetooth 無線開關 | — |
| 顯示器 | 顯示器面板 | — | 捲動：亮度 |
| 電源 | 電源面板 | 切換電池百分比顯示 | — |
| 媒體 | 播放／暫停 | 封面圖彈出視窗 | 中鍵：下一首 · 捲動：上一首／下一首 |
| Agents | Agents 面板 | 啟動你的 agent | 中鍵：重新整理用量 |
| 系統匣 | 懸停以顯示抽屜 | 在 V 形圖示上按右鍵進行管理 | — |
| Omarchy 更新 | 執行更新 | — | — |

那張表裡的東西不是全部都開箱即用地在你的頂欄上。媒體小工具（目前正在播放的內容，帶有捲動的曲目和藝人）和麥克風小工具都是內建的，但預設為關閉。如果你想要它們，就照[重新排列頂欄](#rearranging-the-bar)裡說的把它們加上去。

## 面板

點擊頂欄上的一個圖示會開啟一個面板，它是一個正經的彈出視窗，帶有滑桿、清單和鍵盤導覽，而不是一個工具提示。每個面板也有一個快速鍵，所以你永遠不必瞄準一個 16 像素的小圖示：

| 快速鍵 | 面板 |
| --- | --- |
| `Super + Ctrl + A` | 音訊 |
| `Super + Ctrl + N` | 網路 |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | 顯示器 |
| `Super + Ctrl + P` | 電源 |
| `Super + Ctrl + Alt + D` | 行事曆 |
| `Super + Ctrl + Alt + E` | 世界時鐘 |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | 切換右側區段中的第 n 個面板 |

只要 Bluetooth、Audio、Display 和 Power 的圖示在頂欄上，它們也都在 Omarchy 選單的 _Setup > Hardware_ 裡面，而 Wi-Fi 則在 _Setup > Network_ 裡面。

這些面板不是只能看的讀數。它們是你真正動手做事的地方：

- **音訊**有一個主音量滑桿、一個輸出裝置選擇器，以及一個各應用程式獨立的混音器，所以你可以把那一個瀏覽器分頁調小聲，而不影響其它所有東西。
- **網路**會掃描 Wi-Fi、顯示訊號強度、進行連線，並讓你挑選一個 DNS 供應商。
- **Bluetooth**會列出你的裝置，帶有連線／中斷連線和電池電量。配對新裝置在[聲音與 Bluetooth](#sound-and-bluetooth)裡有說明。
- **電源**會顯示你的電池電量、大小和健康度，以及上次睡眠用了多少電池。它會圖表化過去 24 小時的電池電量和接電時間（將滑鼠懸停在某個小時上就能看它用了什麼），以及你的螢幕開啟時間。它也會限制充電以保護電池（並帶有一次性的充到 100% 選項，供你出門旅行時用），並切換電源設定檔（它會分別記住電池和 AC 時的選擇）。
- **顯示器**一次顯示一個顯示器，帶有它的亮度、文字大小、縮放、解析度和重新整理率。當有不只一個螢幕時，下方的一張地圖會以相對大小顯示它們全部：把一個拖到另一個旁邊來排列它們，在一個上面按右鍵來旋轉它，或把整個設定在 Extend 和 Mirror 之間切換。詳見[顯示器](34-monitors.md)。
- **時鐘**會開啟一個帶有 ISO 週數和月份步進的月份格子。
- **世界時鐘**每個城市保留一列，帶有它的天氣和它那一天的進展。搜尋能找到城鎮，也能找到時區，所以 Fort Lauderdale 就是 Fort Lauderdale，而不是 New York。如果頂端那一行寫錯了城市，點它並告訴它你在哪裡。挑一個在另一個時區的地方，系統時鐘也會跟着移到那裡，這在你旅行時很方便。將滑鼠懸停在一個城市上，點擊人物按鈕來告訴它誰住在那裡：純粹的名字，或 `@` GitHub 帳號，好把他們的臉孔一併帶進來。

每個面板都接受鍵盤和滑鼠：方向鍵移動，`Return` 啟動，`Tab` 步進到鄰近的面板，`Esc` 關閉。

`Super + Ctrl + 1-9` 會從左到右計算右側區段中的面板，跳過系統匣，因為它本身沒有面板。所以那個數字會跟你會指着的那個圖示對上。

### Tailscale 和 Dropbox

另外兩個小工具只有當你從 _Install > Service_ 安裝了相符的服務後，才會出現在頂欄上，而且兩者都不只是報告狀態。服務本身詳見[商業應用與服務](22-commercial-apps-services.md)。

**Tailscale** 面板會連線和中斷你的 tailnet（Tailscale 用你的機器組成的私人網路）、在帳號之間切換，並挑選一個 exit node，也就是你的網際網路流量離開時所經過的機器（你自己的機器和 Mullvad 地區都會出現在那份清單裡）。

它也能瀏覽你的機器。選中一台後，`s` 會透過 Taildrop（Tailscale 的檔案傳輸）把檔案傳給它，這是把檔案移到你的手機或另一台筆記型電腦最快的方法。`c` 複製那台機器的 IP，`n` 複製它的名字，`d` 複製它的完整 DNS 名稱。每台機器的列上也有一個傳送按鈕，如果你比較想用點的。從終端機做同樣的事是 `omarchy tailscale send <machine> [file...]`。詳見[網路](36-networking.md)。

**Dropbox** 面板處理登入、顯示你用了多少儲存空間，並列出最近同步的檔案。

移除任何一個服務，都會把它的的小工具從頂欄上拿掉。

## 聲音與 Bluetooth

兩個面板涵蓋了所有關於你聽到什麼、以及什麼聽到你的事情：`Super + Ctrl + A` 上的 Audio 和 `Super + Ctrl + B` 上的 Bluetooth。兩者也都能從它們在頂欄上的圖示開啟。

### 連接 Bluetooth 耳機、喇叭、滑鼠和鍵盤

1. 把裝置放進配對模式。通常是長按它的電源或 Bluetooth 按鈕，直到有一盞燈閃爍。
2. 用 `Super + Ctrl + B` 開啟 Bluetooth 面板。它一開啟就會掃描。如果 Bluetooth 是關的，先在面板裡把它打開。
3. 在 _AVAILABLE_ 下面找到那個裝置，然後按下 _Pair_。

就是這樣。那個裝置會移到 _CONNECTED_，從那時起，只要它在附近開機，就會自己重新連線。當它不在附近時，它會留在面板的 _PAIRED_ 下面，在那裡你可以手動 _Connect_ 它、_Disconnect_ 它，或 _Forget_ 它來重新來過。

如果耳機連上後聲音還是從筆記型電腦出來，就在音訊面板裡挑它們作為輸出。

### 挑選聲音從哪裡出來、從哪裡進去

音訊面板有三個部分：

- _OUTPUT_ 有音量，以及聲音能去的每個地方：筆記型電腦喇叭、耳機、透過 HDMI 連接的顯示器、Bluetooth 喇叭。點擊一個，就把所有東西都送到那裡去，包括已經在播放的東西。帶有降噪功能的 AirPods 也會在這裡顯示它們的電池和三種聆聽模式：_Noiseless_ 隔絕世界，_Adaptive_ 適應世界，而 _Transparent_ 讓世界進來。
- _INPUT_ 對麥克風做同樣的事。
- _SOURCES_ 列出每個此刻正在發出聲音的應用程式，各有自己的音量，所以你可以把一個瀏覽器分頁或一款遊戲調小聲，而不影響其它東西。它只在有東西播放時才會出現。

在鍵盤上，音量和靜音鍵會做你預期的事，而 `Alt` 加上音量增加或減少會以更細的步階移動。`Shift + Mute` 會跳到下一個輸出，這是在喇叭和耳機之間翻轉的快速方法。麥克風靜音鍵會把麥克風靜音。

### 從終端機

| 指令 | 用途 |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth 是否開啟，以及已連接什麼 |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth 無線開關，會在重新開機後記住 |
| `omarchy bluetooth scan` | 尋找附近的裝置 |
| `omarchy bluetooth pair "AirPods Pro"` | 依名稱或位址配對、信任並連接一個裝置 |
| `omarchy bluetooth connect`, `disconnect`, `forget` | 和面板的按鈕一樣 |
| `omarchy audio output switch` | 跳到下一個輸出 |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | 音量，或用 `+1` 和 `-1` 做細步階 |
| `omarchy audio input mute` | 將麥克風靜音或取消靜音 |

如果聲音或 Bluetooth 完全停止運作，詳見[疑難排解](50-troubleshooting.md)。

## 指示器

中央的那一小簇就是指示器小工具。這些是你已開啟模式的狀態圖示：勿擾、夜間模式、一個排隊中的[提醒](13-reminders.md)、進行中的螢幕錄影，和保持喚醒，外加當免密碼 sudo 或[免密碼登入](49-security.md#passwordless-login)開啟時的警告，在大多數主題裡是紅色的。它們在模式啟用時亮起，否則就待在一旁不礙事。把滑鼠懸停在它們旁邊，也就是未啟用的那些會待的地方，那些就會變暗地淡入，所以你可以點擊一個來開啟它，而不必知道它的快速鍵。點擊一個已啟用的就會把它關回去。還有一個只是狀態：當有人透過 gliff 連接到這台機器時，一個遠端工作階段會亮起紅色。這些模式本身在[切換功能](16-toggles-idle-screensaver.md)裡有說明。

當 [Omarchy Dictation](15-text-extraction-dictation.md) 正在聆聽時，一支麥克風會出現在頂欄裡。點它來停止錄音並貼上文字。

如果你寧願它們永遠可見，就在[設定檔](#the-config-file)裡的 `omarchy.indicators` 條目上，把 `alwaysShow` 設成 `true`。而如果你只關心其中幾個，就把你想要的列在 `items` 裡：`["Dnd", "Reminder", "NightLight"]`。你可以擁有不只一個指示器小工具，所以不同區段可以顯示不同的子集。

## 重新排列頂欄

你不必為了移動東西而開啟一個設定檔。你用滑鼠就能做：

- **移動頂欄。** 抓着頂欄中央附近的一塊空白處，把它拖向另一個螢幕邊緣，頂欄就移到那裡。左、右、上或下都可以，而且每個小工具都會適應（垂直欄會退回成緊湊的純圖示形式）。按住不放也能開始同樣的拖曳。
- **更改它的背景。** 在同一塊空白處按兩下左鍵，來把頂欄背景從透明到玻璃質感到不透明循環切換。
- **移動一個小工具。** 拖曳任何小工具來重新排列它，或把它扔進另一個區段。其它小工具會滑開，在它將落下的地方騰出空間。

頂欄的中間是一個盒子：裡面的任何東西都會作為一個群組保持置中，而它兩側的小工具就掛在它的邊緣上。當你拖曳一個小工具時，那個盒子會以輪廓顯示，或在它是空的時候在頂欄上顯示一條線，你可以把它 dropped 進去或放在旁邊。當一個放置會落在盒子裡時，那個盒子會變大來容納那個小工具。

一個你想留在身邊但不想總是看到的小工具可以放進系統匣的抽屜裡：把它拖到系統匣上，抽屜就會打開來接它。它會待在那裡，排在應用程式圖示之後，只要抽屜出現它就會出現，而且當它的面板開啟時會保持抽屜開啟。把它拖回頂欄上，就能把它放回去。

如果你寧願從選單裡挑，_Appearance > Menu Bar_ 裡有位置，而 _Background_ 挑選頂欄的繪製方式：_Opaque_、_Glassy_（透明的，背後的東西會被模糊），或 _Clear_。

同樣的事情也有指令，這正是你為 [dotfiles](44-dotfiles.md) 設定想要的：

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

若要完全新增或移除一個小工具，就使用 plugin 指令。`omarchy plugin list` 會列出 shell 知道的每個小工具及其 id，然後：

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### 工作列或選單列

另外三個小工具是內建的，預設為關閉，適合一個運作方式像你以前那台電腦上的那種頂欄。它們會顯示在沿着頂端或底部的頂欄上。

| 小工具 | 是什麼 | 開啟方式 |
| --- | --- | --- |
| 視窗清單 | 以圖示和標題顯示工作區的視窗。點擊一個來聚焦它，或把你正在用的那個最小化；中鍵點擊會關閉它 | `omarchy plugin enable omarchy.window-list` |
| 選單列 | 你正在使用的應用程式及其視窗的選單，以及當 Omarchy 選單不在頂欄上時的一個系統選單 | `omarchy plugin enable omarchy.menu-bar` |
| 螢幕標題 | Omarchy 版本和剩餘的可用記憶體 | `omarchy plugin enable omarchy.screen-title` |

視窗清單和選單列也會把最小化的視窗帶回來。兩者都沒有時，一個已關閉的 dock 會在有視窗被最小化時跑出來。

Omarchy 選單可以在它的標誌旁邊帶一個字詞，例如 Start：

```bash
omarchy bar set omarchy.menu label Start
```

選單會在螢幕中央開啟。若要讓它像開始選單那樣貼着它的按鈕開啟：

```bash
omarchy bar set omarchy.menu attached true --json
```

## 隱藏頂欄

`Super + Shift + Space` 會把頂欄關掉再開啟回來。面板和快速鍵繼續運作，你只是把像素拿回來。它也在選單的 _Appearance > Menu Bar > Hide_ 裡面。

## 設定檔

所有這些都存在 `~/.config/omarchy/shell.json` 裡，在 `bar` 鍵下面。這是精簡過的版本：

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

每個小工具都是五個 layout 陣列之一裡面的一個條目，而它的設定就直接寫在那個條目上。沒有分開的設定檔，也沒有 `config` 子物件。時鐘的 `format`、`formatAlt`（右鍵會循環切換到的那個）和 `verticalFormat` 全部都直接住在 `{ "id": "omarchy.clock" }` 上。

`center` 是頂欄中間的那個盒子：裡面的所有東西都會作為一個群組在螢幕上置中。`centerBegin` 和 `centerEnd` 掛在盒子的兩側，這就是時鐘如何即使天氣和更新徽章來來去去也能保持正中央。把不只一個小工具放進 `center`，它們就會一起置中；把它留空，`centerBegin` 和 `centerEnd` 就會在頂欄中央會合。

有一個規則值得記在心裡：**一旦你有了自己的 `shell.json`，算數的就是它**。在你自訂任何東西之前，shell 會讀取 Omarchy 的預設檔。在你拖曳一個小工具、執行 `omarchy bar`，或自己編輯那個檔案的那一刻，它就是你的了。Omarchy 不會把它的預設合併進你的檔案，所以未來 Omarchy 版本裡的新的預設小工具不會自動出現在你的頂欄上。`omarchy bar defaults` 會在你想要一個乾淨的起點時，把出貨的配置放回去。

同一個檔案也在頂層、`bar` 鍵之外保存了你的閒置計時。詳見[閒置](16-toggles-idle-screensaver.md#idle)。
