# 頂部欄

螢幕最上方那條就是頂部欄。它會顯示你的工作區、時鐘，以及聲音、網路、電池等狀態，而且上面的每個圖示都會開啟一個面板，讓你調整這些項目。這是桌面上唯一永遠顯示在螢幕上的部分，所以值得搞清楚這些小圖示各自有什麼作用。

頂部欄是 Omarchy shell 的一部分，這個單一程式同時也負責繪製選單、通知、音量與亮度彈出視窗，以及鎖定畫面。這就是為什麼它能跟其他所有部分完美搭配主題，也為什麼面板會立即開啟，而不是再啟動一個新應用程式。

## 預設顯示的內容

頂部欄分為三個區塊：

- **左側：** Omarchy 標誌（會開啟 Omarchy 選單）和工作區指示器。
- **中央：** 狀態[指示器](#indicators)、時鐘、Elsewhen（世界時鐘）、天氣，以及 Omarchy 更新徽章。
- **右側：** 系統匣（執行中應用程式的圖示）、鍵盤配置、Agents、Bluetooth、音訊、網路、顯示器與電源。

![頂部欄左側：Omarchy 標誌和工作區編號](images/top-bar-left.webp)
![頂部欄中央：狀態指示器、時鐘、世界時鐘和天氣](images/top-bar-center.webp)

![頂部欄右側：系統匣，接著是 Agents、Bluetooth、音訊、顯示器、網路與電源](images/top-bar-right.webp)

其中有幾項只會在有事情要告訴你時才出現：

- 鍵盤配置只會在你設定了多個配置或輸入法時出現。
- 更新徽章只會在有 Omarchy 更新等著安裝時出現。
- 你的網路攝影機使用期間，右側會出現一個攝影機元件，帶有伽瑪、對比度和飽和度設定可調整其畫面。
- Shure MV7+ 麥克風插著的時候，右側會出現一個 Shure MV7+ 元件。

## 四處點擊

幾乎每個元件在左鍵、右鍵和中鍵點擊時都會做些事情，有幾個還會回應滾輪捲動。這是大家最容易錯過的部分：很多好用的功能就藏在右鍵和中鍵裡。

| 元件 | 左鍵 | 右鍵 | 中鍵 / 滾輪 |
| --- | --- | --- | --- |
| 選單 | Omarchy 選單 | 新終端機 | — |
| 工作區 | 在這個螢幕上聚焦該工作區 | — | 滾輪：下一個／上一個工作區 |
| 時鐘 | 行事曆彈出視窗 | 切換標籤格式 | 中鍵：時區選擇器 |
| 世界時鐘 | 世界時鐘面板 | 重新整理 | 中鍵：重新整理 |
| 天氣 | 天氣預報彈出視窗 | 以通知顯示完整天氣 | 中鍵：重新整理 |
| 音訊 | 音訊面板 | 靜音 | 中鍵：面板 · 滾輪：音量 |
| 麥克風 | 將麥克風靜音 | — | 中鍵：音訊面板 · 滾輪：輸入音量 |
| 網路 | 網路面版 | — | — |
| Bluetooth | Bluetooth 面板 | 切換無線電開關 | — |
| 顯示器 | 顯示器面板 | — | 滾輪：亮度 |
| 電源 | 電源面板 | 切換電池百分比顯示 | — |
| 媒體 | 播放／暫停 | 封面圖片彈出視窗 | 中鍵：下一首 · 滾輪：上一首／下一首 |
| Agents | Agents 面板 | 啟動你的 agent | 中鍵：重新整理使用量 |
| 系統匣 | 懸停以展開抽屜 | 在展開箭頭上按右鍵進行管理 | — |
| Omarchy 更新 | 執行更新 | — | — |

上表裡的東西不是全部都預設就在你的頂部欄上。媒體元件（目前正在播放的內容，帶有可捲動的曲目與演出者）和麥克風元件都是內建的，但預設為關閉。想要的話你可以把他們加上去，做法在[重新排列頂部欄](#rearranging-the-bar)裡有說明。

## 面板

點擊頂部欄上的圖示會開啟一個面板，那是一個正經的彈出視窗，裡面有滑桿、清單和鍵盤操作，而不是一個工具提示。每個面板也都有快捷鍵，所以你永遠不用去瞄準一個 16 像素的小圖示：

| 快捷鍵 | 面板 |
| --- | --- |
| `Super + Ctrl + A` | 音訊 |
| `Super + Ctrl + N` | 網路 |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | 顯示器 |
| `Super + Ctrl + P` | 電源 |
| `Super + Ctrl + Alt + D` | 行事曆 |
| `Super + Ctrl + Alt + E` | 世界時鐘 |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | 切換右側區塊中的第 n 個面板 |

Bluetooth、音訊、顯示器和電源也都在 Omarchy 選單的 _Setup > Hardware_ 裡，Wi-Fi 則在 _Setup > Network_ 裡，不過前提都是它們的圖示還在頂部欄上。

這些面板不是只能看的顯示器。它們就是你實際動手做事情的地方：

- **音訊**有一個主音量滑桿、一個輸出裝置選擇器和一個個別應用程式混音器，所以你可以只調小那一個瀏覽器分頁，不必動到其他所有東西。
- **網路**會掃描 Wi-Fi、顯示訊號強度、連線，並讓你挑選 DNS 供應商。
- **Bluetooth**會列出你的裝置，帶有連線／斷線和電池電量。配對新裝置的做法在[音效與 Bluetooth](#sound-and-bluetooth)裡有說明。
- **電源**會顯示電池的電量、容量和健康度，以及上次睡眠用掉多少電。它會繪出過去 24 小時的電池電量與接電時間圖表（把游標停在某個小時上就能看它用了多少），還有你的螢幕開啟時間。它也能限制充電以保護電池（還能一次性充到 100%，方便你出門旅行時用），並切換電源設定檔（它會分別記住電池和 AC 的不同選擇）。
- **顯示器**一次顯示一台顯示器，帶有其亮度、文字大小、縮放、解析度和重新整理率。當你有不只一台螢幕時，下方有一張地圖以相對大小顯示全部螢幕：把一台拖到另一台旁邊來排列它們，在一台上面按右鍵將它旋轉，或把整個設定在「延伸」與「鏡像」之間切換。更多內容請看[顯示器](34-monitors.md)。
- **時鐘**會開啟一個月份格線，帶有 ISO 週數和月份切換。
- **世界時鐘**為每個城市保留一列，帶有其天氣和當天進行的情形。搜尋找得到鄉鎮，也找得到時區，所以 Fort Lauderdale 就是 Fort Lauderdale，而不是 New York。如果最上面那一行寫錯城市，點它並告訴它你在哪裡。挑一個位在其他時區的地方，系統時鐘也會一起移過去，旅行時很方便。把游標停在一個城市上，點那個人形按鈕就能說明誰住在那里：可以用普通姓名，或用 `@` GitHub 帳號把他們的大頭貼一起帶過來。

每個面板都能用鍵盤操作，也能用滑鼠：方向鍵可以移動，`Return` 會啟用，`Tab` 會跳到相鄰的面板，`Esc` 會關閉。

`Super + Ctrl + 1-9` 會從左到右計算右側區塊裡的面板，並跳過系統匣，因為它沒有自己的面板。所以那個數字正好對應你會指著的那個圖示。

### Tailscale 與 Dropbox

有另外兩個元件只會在你從 _Install > Service_ 安裝對應服務後，才出現在頂部欄上，而且它們不只是回報狀態。服務本身請看[商業應用程式與服務](22-commercial-apps-services.md)。

**Tailscale** 面板可以連線和中斷你的 tailnet（Tailscale 用你的機器組成的私人網路）、在帳號之間切換，並挑選一個 exit node，也就是你的網路流量離開時所經過的機器（你自己的機器和 Mullvad 地區都會出現在那個清單裡）。

它也能瀏覽你的機器。選了一台之後，按 `s` 會透過 Taildrop（Tailscale 的檔案傳輸功能）把檔案傳給它，這是把檔案移到你的手機或其他筆電最快的方法。`c` 會複製那台機器的 IP，`n` 複製它的名稱，`d` 則複製它的完整 DNS 名稱。每台機器的那一列上也有一個傳送按鈕，如果你比較喜歡用點的。同樣的事情從終端機做就是 `omarchy tailscale send <machine> [file...]`。更多內容請看[網路](36-networking.md)。

**Dropbox** 面板負責登入、顯示你已用了多少儲存空間，並列出最近同步的檔案。

移除任何一個服務，都會把它的元件從頂部欄上拿掉。

## 音效與 Bluetooth

有兩個面板負責處理你聽到的和聽到你的所有事情：音訊在 `Super + Ctrl + A`，Bluetooth 在 `Super + Ctrl + B`。兩個也都能從頂部欄上的圖示開啟。

### 連接 Bluetooth 耳機、喇叭、滑鼠與鍵盤

1. 讓裝置進入配對模式。通常是長按它的電源或 Bluetooth 按鈕，直到燈號開始閃爍。
2. 用 `Super + Ctrl + B` 開啟 Bluetooth 面板。它一開啟就會掃描。如果 Bluetooth 沒開，先在面板裡把它打開。
3. 在 _AVAILABLE_ 下面找到裝置，然後按 _Pair_。

就這樣。裝置會移到 _CONNECTED_，從此以後只要它開機並在附近，就會自己重新連線。它不在附近的時候會留在面板的 _PAIRED_ 裡，在那裡你可以手動 _Connect_ 它、_Disconnect_ 它，或 _Forget_ 它重新來過。

如果耳機連上後聲音還是從筆電出來，去音訊面板裡把耳機選為輸出。

### 挑選聲音的輸出與輸入來源

音訊面板分為三個部分：

- _OUTPUT_ 有音量，以及所有聲音能去的地方：筆電喇叭、耳機、透過 HDMI 連接的螢幕、Bluetooth 喇叭。點其中一個就能把所有聲音送去那裡，包括已經在播放的。具備降噪功能的 AirPods 在這裡也會顯示它們的電池和三種聆聽模式：_Noiseless_ 會把外面的世界隔絕掉，_Adaptive_ 會隨之調整，_Transparent_ 則讓外面的聲音進來。
- _INPUT_ 做的是麥克風的同樣事情。
- _SOURCES_ 會列出目前正在發出聲音的每個應用程式，各自帶有自己的音量，所以你可以調小單一個瀏覽器分頁或一款遊戲，不必動到其他東西。它只會在有東西正在播放時出現。

在鍵盤上，音量和靜音鍵就是做你預期的事情，而 `Alt` 加上音量增減會以更細的步進移動。`Shift + Mute` 會跳到下一個輸出，這是在喇叭和耳機之間切換的最快方法。麥克風靜音鍵會將麥克風靜音。

### 從終端機操作

| 指令 | 功能 |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth 是否開啟，以及已連接的裝置 |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth 無線電開關，重開機後仍會記住設定 |
| `omarchy bluetooth scan` | 搜尋附近的裝置 |
| `omarchy bluetooth pair "AirPods Pro"` | 依名稱或位址配對、信任並連接裝置 |
| `omarchy bluetooth connect`, `disconnect`, `forget` | 與面板按鈕相同 |
| `omarchy audio output switch` | 切換至下一個輸出 |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | 調整音量，或使用 `+1` 與 `-1` 進行細步調整 |
| `omarchy audio input mute` | 將麥克風靜音或取消靜音 |

如果聲音或 Bluetooth 整個停止運作，請看[疑難排解](50-troubleshooting.md)。

## 指示器

中央那一小簇就是指示器元件。這些是你已開啟模式的狀態圖示：請勿打擾、夜燈、排隊中的[提醒](13-reminders.md)、進行中的螢幕錄影，和保持喚醒，還有當無密碼 sudo 或[無密碼登入](49-security.md#passwordless-login)開啟時會亮起的紅色警告。它們在模式啟用時會亮起，否則就待在旁邊不礙事。把游標停在它們旁邊、也就是未啟用的那幾個本來會待的位置，那些就會以暗淡的樣子淡入，這樣你不必知道快捷鍵也能點一個把它開啟。點一個已啟用的就會把它關回去。還有一個只是狀態顯示：當有人透過 gliff 連接到這台機器時，遠端工作階段會亮起紅色。這些模式本身在[切換開關](16-toggles-idle-screensaver.md)裡有說明。

如果你希望它們永遠可見，把[設定檔](#the-config-file)裡 `omarchy.indicators` 項目上的 `alwaysShow` 設為 `true` 即可。而如果你只在乎其中幾個，就把你想要的列在 `items` 裡：`["Dnd", "Reminder", "NightLight"]`。你可以有不只一個指示器元件，所以不同的區塊可以顯示不同的子集。

## 重新排列頂部欄

你要移動東西不必開啟設定檔。你用滑鼠就能做到：

- **移動頂部欄。** 抓著頂部欄中央附近的一塊空白處，把它拖向另一個螢幕邊緣，頂部欄就會移到那裡。左、右、上或下都可以，每個元件都會跟著適應（垂直欄會退回成只剩圖示的精簡形式）。按住不放也能開始同樣的拖曳。
- **變更它的背景。** 在同一塊空白處連按兩下左鍵，即可循環切換頂部欄背景，從透明到玻璃質感到不透明。
- **移動一個元件。** 拖曳任何元件就能重新排序，或把它丟進另一個區塊。其他的元件會向兩邊滑開，在它將要落下的位置騰出空間。

頂部欄的中間是一個盒子：放在裡面的任何東西都會整群保持置中，而它兩側的元件則掛在它的邊緣上。當你拖曳一個元件時，那個盒子會以輪廓顯示，空的時候則顯示成橫跨頂部欄的一條線，你可以把元件放進它裡面或放在它旁邊。當放下的位置會落進盒子裡時，盒子會變大把元件收進去。

一個你想留著但不想永遠看見的元件可以放進系統匣的抽屜裡：把它拖到系統匣上，抽屜就會打開把它收進去。它待在那裡排在應用程式圖示後面，每當抽屜出現時就會跟著出現，而且它的面板開啟時會讓抽屜保持打開。把它拖回頂部欄上就能放回去。

如果你比較喜歡從選單挑，_Appearance > Menu Bar_ 裡有位置可選，而 _Background_ 則挑選頂部欄的繪製方式：_Opaque_、_Glassy_（半透明，後面的東西會被模糊），或 _Clear_。

同樣的事情也都有指令，這正是你用在 [dotfiles](44-dotfiles.md) 設定時想要的方式：

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

要把一個元件整個加上去或拿掉，請用 plugin 指令。`omarchy plugin list` 會列出 shell 認識的每個元件和它的 id，然後：

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## 隱藏頂部欄

`Super + Shift + Space` 會把頂部欄切換為關閉或重新開啟。面板和快捷鍵都還能運作，你只是把那些像素拿回來。它也在選單的 _Appearance > Menu Bar > Hide_ 裡。

## 設定檔

這一切都存在 `~/.config/omarchy/shell.json` 裡，放在 `bar` 鍵下面。這是一個精簡版：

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

每個元件都是五個 layout 陣列之一裡面的一個項目，而它的設定就直接寫在那個項目上。沒有另外的設定檔，也沒有 `config` 子物件。時鐘的 `format`、`formatAlt`（右鍵會切換到的那個）和 `verticalFormat` 全都直接在 `{ "id": "omarchy.clock" }` 上面。

`center` 是頂部欄中間的那個盒子：裡面的每一樣東西都會在螢幕上整群置中。`centerBegin` 和 `centerEnd` 則掛在盒子的兩側，這就是為什麼即使天氣和更新徽章來來去去，時鐘還能穩穩待在正中央。在 `center` 裡放不只一個元件，它們就會一起置中；讓它空著，`centerBegin` 和 `centerEnd` 就會在頂部欄中間碰頭。

有一條規則值得記牢：**只要你有了自己的 `shell.json`，就是它說了算**。在你自訂任何東西以前，shell 讀的是 Omarchy 的預設檔案。你一拖曳元件、執行 `omarchy bar`，或是自己編輯那個檔案，你就接管它了。Omarchy 不會把它的預設值合併進你的檔案裡，所以未來 Omarchy 版本中的新預設元件不會自動出現在你的頂部欄上。只要你想要一張乾淨的白紙，`omarchy bar defaults` 隨時能把出廠版面放回去。

同一個檔案也會在頂層保存你的閒置計時，放在 `bar` 鍵外面。請看[閒置設定](16-toggles-idle-screensaver.md#idle)。
