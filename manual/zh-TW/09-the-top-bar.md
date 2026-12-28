# 頂部列

螢幕頂部那條橫帶就是頂部列。它會顯示你的工作區、時鐘，以及音訊、網路、電池等狀態，而且上面的每個圖示都會開啟一個面板，讓你在那裡變更這些設定。它是桌面上唯一始終顯示在螢幕上的部分，所以很值得搞清楚那些小圖示到底能做什麼。

頂部列是 Omarchy shell 的一部分，這個單一程式同時也負責繪製選單、通知、音量與亮度彈出視窗，以及鎖定畫面。這就是它為什麼能和所有其他部分完美搭配主題，也為什麼面板能立即開啟，而不必啟動新的應用程式。

## 依預設有什麼

頂部列有三個區塊：

- **左側：** Omarchy 標誌（會開啟 Omarchy 選單）和工作區指示符號。
- **中央：** 狀態[指示符號](#indicators)、時鐘、Elsewhen（世界時鐘）、天氣，以及 Omarchy 更新徽章。
- **右側：** 系統匣（來自執行中應用程式的圖示）、鍵盤配置、Agents、Bluetooth、音訊、網路、顯示器和電源。

![頂部列左側：Omarchy 標誌與工作區數字](images/top-bar-left.webp)
![頂部列中央：狀態指示符號、時鐘、世界時鐘與天氣](images/top-bar-center.webp)

![頂部列右側：系統匣，接著是 Agents、Bluetooth、音訊、顯示器、網路與電源](images/top-bar-right.webp)

其中有幾個只有在有事情要說時才會出現：

- 只有在你設定了多個鍵盤配置或輸入法時，鍵盤配置才會出現。
- 只有在有 Omarchy 更新等待安裝時，更新徽章才會出現。
- 當你的網路攝影機正在使用時，右側會出現一個攝影機小工具，附有其畫面的 gamma、對比和飽和度設定。
- 當該麥克風插入時，右側會出現一個 Shure MV7+ 小工具。

## 點擊方式

幾乎每個小工具在左鍵、右鍵和中鍵點擊時都會做點什麼，有幾個還會回應捲動。這是大家容易錯過的部分：很多好東西都藏在右鍵和中鍵裡。

| 小工具 | 左鍵 | 右鍵 | 中鍵 / 捲動 |
| --- | --- | --- | --- |
| 選單 | Omarchy 選單 | 新的終端機 | — |
| 工作區 | 在這台螢幕上聚焦該工作區 | — | 捲動：下一個 / 上一個工作區 |
| 時鐘 | 行事曆彈出視窗 | 循環切換標籤格式 | 中鍵：時區選擇器 |
| 世界時鐘 | 世界時鐘面板 | 重新整理 | 中鍵：重新整理 |
| 天氣 | 天氣預報彈出視窗 | 以通知顯示完整天氣 | 中鍵：重新整理 |
| 音訊 | 音訊面板 | 靜音 | 中鍵：面板 · 捲動：音量 |
| 麥克風 | 將麥克風靜音 | — | 中鍵：音訊面板 · 捲動：輸入音量 |
| 網路 | 網路面板 | — | — |
| Bluetooth | Bluetooth 面板 | 切換無線電開關 | — |
| 顯示器 | 顯示面板 | — | 捲動：亮度 |
| 電源 | 電源面板 | 切換電池百分比顯示 | — |
| 媒體 | 播放 / 暫停 | 封面圖片彈出視窗 | 中鍵：下一個 · 捲動：上一個 / 下一個 |
| Agents | Agents 面板 | 啟動你的 agent | 中鍵：重新整理用量 |
| 系統匣 | 懸停以顯示抽屜 | 在 chevron 圖示上按右鍵以管理 | — |
| Omarchy 更新 | 執行更新 | — | — |

並非表格裡的所有東西在開箱後都會出現在你的頂部列上。媒體小工具（目前正在播放的內容，附有捲動的曲目和演出者）和麥克風小工具都是內建的，但預設為關閉。如果你想要它們，就照[重新排列頂部列](#rearranging-the-bar)下方所述把它們加進來。

## 面板

點擊頂部列上的圖示會開啟一個面板，這是個正規的彈出視窗，附有滑桿、清單和鍵盤導覽，而不是工具提示。每個面板也都有快捷鍵，所以你永遠不必瞄準一個 16 像素的小圖示：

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

Bluetooth、Audio、Display 和 Power 也在 Omarchy 選單的 _Setup > Hardware_ 下，而 Wi-Fi 則在 _Setup > Network_ 下，只要其圖示還在頂部列上，每個都一樣。

面板不是只能看的讀數。它們是你真正動手做事的地方：

- **音訊**有主音量滑桿、輸出裝置選擇器，以及個別應用程式的混音器，所以你可以把那一個瀏覽器分頁調小聲，而不影響其他所有東西。
- **網路**會掃描 Wi-Fi、顯示訊號強度、連線，並讓你選擇 DNS 供應商。
- **Bluetooth**會列出你的裝置，附有連線 / 中斷連線和電池電量。配對新裝置的方法在[音訊與 Bluetooth](#sound-and-bluetooth)有說明。
- **電源**會顯示電池的電量、大小和健康度，以及上次睡眠用了多少電池。它會繪製過去 24 小時的電池電量和接電時間圖表（將滑鼠懸停在某個小時上可看它用了什麼），同時也顯示你的螢幕開啟時間。它也會限制充電以保護電池（附有一次性充到 100% 的選項，供你旅行時用），並切換電源設定檔（它會記住電池和 AC 時各自獨立的選擇）。
- **顯示器**一次顯示一台顯示器，附有其亮度、文字大小、縮放、解析度和更新率。有多台螢幕時，下方的地圖會以相對大小顯示所有螢幕：將一台拖到另一台旁邊以排列它們，右鍵點擊一台以旋轉它，或在 Extend 和 Mirror 之間切換整個設定。詳見[螢幕](34-monitors.md)。
- **時鐘**會開啟一個月份格狀檢視，附有 ISO 週數和月份步進。
- **世界時鐘**每座城市保留一列，附有其天氣和當天進展。搜尋能找到城鎮，也能找到時區，所以 Fort Lauderdale 就是 Fort Lauderdale，而不是 New York。如果頂部那一行寫錯了城市，點擊它並告訴它你在哪裡。選擇另一個時區的地方，系統時鐘也會跟著移動過去，這在旅行時很方便。將滑鼠懸停在一座城市上，並點擊人物按鈕以說明誰住在那裡：純姓名，或 `@` GitHub 帳號名稱，好把他們的頭像也帶進來。

每個面板都同時支援鍵盤和滑鼠：方向鍵可以移動，`Return` 會啟用，`Tab` 會跳到相鄰的面板，而 `Esc` 會關閉。

`Super + Ctrl + 1-9` 會從右側區塊由左至右計算面板數量，並跳過系統匣，因為它沒有自己的面板。所以數字會和你想指的那個圖示對上。

### Tailscale 與 Dropbox

只有在你從 _Install > Service_ 安裝對應的服務後，另外兩個小工具才會出現在頂部列上，而且兩者都不只是回報狀態。服務本身詳見[商業應用程式與服務](22-commercial-apps-services.md)。

**Tailscale** 面板會連接和中斷你的 tailnet（Tailscale 用你的機器組成的私人網路）、在帳號間切換，並選擇一個 exit node，讓你的網際網路流量從該機器出去（你自己的機器和 Mullvad 區域都會出現在該清單裡）。

它也會瀏覽你的機器。選取一台後，按 `s` 會透過 Taildrop（Tailscale 的檔案傳輸功能）把檔案傳送給它，這是將檔案移到手機或另一台筆記型電腦最快的方法。`c` 會複製該機器的 IP，`n` 會複製其名稱，而 `d` 會複製其完整的 DNS 名稱。每台機器的那一列上也有傳送按鈕，如果你比較想用點的。從終端機執行同樣的事是 `omarchy tailscale send <machine> [file...]`。詳見[網路](36-networking.md)。

**Dropbox** 面板會處理登入、顯示你已用了多少儲存空間，並列出最近同步的檔案。

移除其中任何一個服務，就會把其小工具從頂部列拿掉。

## 音訊與 Bluetooth

兩個面板涵蓋了你聽到的和聽到你的所有事情：`Super + Ctrl + A` 的 Audio 和 `Super + Ctrl + B` 的 Bluetooth。兩者也都能從頂部列上的圖示開啟。

### 連接 Bluetooth 耳機、喇叭、滑鼠與鍵盤

1. 將裝置置於配對模式。通常是長按其電源或 Bluetooth 按鈕，直到燈號閃爍。
2. 用 `Super + Ctrl + B` 開啟 Bluetooth 面板。它一開啟就會掃描。如果 Bluetooth 已關閉，先在面板裡把它開啟。
3. 在 _AVAILABLE_ 下找到裝置，然後按 _Pair_。

就這樣。裝置會移到 _CONNECTED_，從那之後，只要它在附近開啟，就會自行重新連接。當它不在附近時，它會留在面板的 _PAIRED_ 下，你可以在那裡手動 _Connect_ 它、_Disconnect_ 它，或 _Forget_ 它以重新開始。

如果耳機連接後聲音還是從筆記型電腦出來，就在音訊面板裡把它們選為輸出。

### 選擇聲音的輸出與輸入

音訊面板有三個部分：

- _OUTPUT_ 有音量，以及所有聲音可以去的地方：筆記型電腦喇叭、耳機、透過 HDMI 連接的螢幕、Bluetooth 喇叭。點擊其中一個，就會把所有聲音送到那裡，包括已經在播放的聲音。具備降噪功能的 AirPods 也會在這裡顯示其電池和三種聆聽模式：_Noiseless_ 會隔絕外界，_Adaptive_ 會隨外界調整，而 _Transparent_ 會讓外界聲音進來。
- _INPUT_ 對麥克風做同樣的事。
- _SOURCES_ 會列出目前正在發出聲音的每個應用程式，各自附有音量，所以你可以把一個瀏覽器分頁或一款遊戲調小聲，而不影響其他部分。它只會在有東西播放時出現。

在鍵盤上，音量和靜音鍵會照你預期的方式運作，而 `Alt` 加上音量增加或減少會以更細的幅度移動。`Shift + Mute` 會跳到下一個輸出，這是快速在喇叭和耳機間切換的方法。麥克風靜音鍵會將麥克風靜音。

### 從終端機操作

| 指令 | 作用 |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth 是否開啟，以及已連接了什麼 |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth 無線電，會在重新開機後記住 |
| `omarchy bluetooth scan` | 尋找附近的裝置 |
| `omarchy bluetooth pair "AirPods Pro"` | 依名稱或位址配對、信任並連接裝置 |
| `omarchy bluetooth connect`, `disconnect`, `forget` | 與面板按鈕相同 |
| `omarchy audio output switch` | 跳到下一個輸出 |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | 音量，或用 `+1` 和 `-1` 做細微調整 |
| `omarchy audio input mute` | 將麥克風靜音或取消靜音 |

如果音訊或 Bluetooth 完全停止運作，詳見[疑難排解](50-troubleshooting.md)。

## 指示符號

中央那一小簇就是指示符號小工具。這些是你已開啟模式的狀態圖示：勿擾、夜間光線、排隊中的[提醒](13-reminders.md)、進行中的螢幕錄影，和保持喚醒，外加在免密碼 sudo 或[免密碼登入](49-security.md#passwordless-login)開啟時顯示的紅色警告。它們會在模式啟用時亮起，否則就安靜地待在一旁。將滑鼠懸停在它們旁邊、也就是未啟用圖示原應出現的位置，那些圖示就會以變暗的方式淡入，所以你不必知道其快捷鍵就能點擊其中一個來開啟它。點擊已啟用的圖示會把它關回去。還有一個僅供顯示狀態：當有人透過 gliff 連接到這台機器時，遠端工作階段會亮起紅色。這些模式本身在[切換開關](16-toggles-idle-screensaver.md)有說明。

當 [Omarchy Dictation](15-text-extraction-dictation.md) 正在聆聽時，頂部列會出現一個麥克風。點擊它即可停止錄音並貼上文字。

如果你寧可它們始終可見，就在[設定檔](#the-config-file)裡的 `omarchy.indicators` 條目上，將 `alwaysShow` 設為 `true`。如果你只在意其中一部分，就在 `items` 裡列出你想要的：`["Dnd", "Reminder", "NightLight"]`。你可以擁有多個指示符號小工具，所以不同區塊可以顯示不同的子集。

## 重新排列頂部列

你不必開啟設定檔就能移動東西。你可以用滑鼠來做：

- **移動頂部列。** 抓住中央附近頂部列的一塊空白處，將它朝另一側螢幕邊緣拖曳，頂部列就會移動到那裡。左、右、上或下都行，而且每個小工具都會適應（垂直列會退回成僅圖示的緊湊形式）。按住不放也會開始同樣的拖曳。
- **變更其背景。** 在同一塊空白處按兩下左鍵，即可將頂部列背景從透明循環切換為玻璃感，再到不透明。
- **移動小工具。** 拖曳任何小工具即可重新排序，或將它丟進另一個區塊。其他小工具會滑開，在它將落下的位置騰出空間。

頂部列的中間是一個方框：裡面的東西會作為一組保持置中，而它兩側的小工具則懸掛在它的邊緣上。當你拖曳小工具時，方框會以輪廓顯示，或者在它為空時以一條橫貫頂部列的線顯示，你可以把它放入其中或旁邊。當放下的位置會落在方框裡時，方框會變大以容納該小工具。

如果你想讓某個小工具隨時可用，但不必總是看得見，可以把它放進系統匣的抽屜：將它拖到系統匣上，抽屜就會開啟來接住它。它會排在應用程式圖示後面，每當抽屜出現時就會出現，而且當其面板開啟時，抽屜也會保持開啟。將它拖回頂部列上即可把它放回去。

如果你比較喜歡從選單選擇，_Appearance > Menu Bar_ 有位置，而 _Background_ 會選擇頂部列的繪製方式：_Opaque_、_Glassy_（透明，且其後的內容會被模糊），或 _Clear_。

同樣的事情也有指令，這正是你設定 [dotfiles](44-dotfiles.md) 時想要的方式：

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

若要完全新增或移除小工具，請使用 plugin 指令。`omarchy plugin list` 會印出 shell 已知的每個小工具及其 id，然後：

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### 工作列或選單列

另外三個小工具是內建的，但預設為關閉，適用於運作方式像你以前那台電腦的頂部列。它們會顯示在沿著頂部或底部的列上。

| 小工具 | 它是什麼 | 如何開啟 |
| --- | --- | --- |
| 視窗清單 | 該工作區的視窗，依圖示和標題顯示。點擊一個以聚焦它，或最小化你目前所在的視窗；中鍵點擊會關閉它 | `omarchy plugin enable omarchy.window-list` |
| 選單列 | 你目前使用的應用程式及其視窗的選單，以及當 Omarchy 選單不在列上時供系統使用的一個選單 | `omarchy plugin enable omarchy.menu-bar` |
| 螢幕標題 | Omarchy 版本和剩餘的可用記憶體 | `omarchy plugin enable omarchy.screen-title` |

視窗清單和選單列也會把最小化的視窗帶回來。若兩者都沒有，原本關閉的 dock 會在視窗最小化時跑出來。

Omarchy 選單可以在其標誌旁帶一個字詞，例如 Start：

```bash
omarchy bar set omarchy.menu label Start
```

## 隱藏頂部列

`Super + Shift + Space` 會將頂部列關閉再開啟。面板和快捷鍵仍能運作，你只是拿回那些像素。它也在選單的 _Appearance > Menu Bar > Hide_ 下。

## 設定檔

所有設定都儲存在 `~/.config/omarchy/shell.json` 的 `bar` 鍵下。這是精簡過的版本：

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

每個小工具都是五個 layout 陣列之一中的一個條目，其設定就直接寫在該條目上。沒有個別的設定檔，也沒有 `config` 子物件。時鐘的 `format`、`formatAlt`（右鍵會循環切換到的格式）和 `verticalFormat` 全都直接寫在 `{ "id": "omarchy.clock" }` 上。

`center` 是頂部列中間的那個方框：其中所有東西都會作為一組在螢幕上置中。`centerBegin` 和 `centerEnd` 懸掛在方框的兩側，這就是時鐘即使在天氣和更新徽章來來去去時也能保持在正中央的原因。在 `center` 裡放多個小工具，它們會一起置中；將它留空，`centerBegin` 和 `centerEnd` 就會在頂部列中間相遇。

有一條規則值得內化：**一旦你有了自己的 `shell.json`，就以它為準**。在你自訂任何東西之前，shell 會讀取 Omarchy 的預設檔。當你拖曳小工具、執行 `omarchy bar`，或自己編輯檔案的那一刻起，它就歸你管了。Omarchy 不會把它的預設值合併進你的檔案，所以未來 Omarchy 版本中的新預設小工具不會自動出現在你的頂部列上。只要你想要重新開始，`omarchy bar defaults` 隨時都能把出廠配置放回來。

同一個檔案也會在頂層、也就是 `bar` 鍵之外，儲存你的閒置計時。詳見[閒置](16-toggles-idle-screensaver.md#idle)。
