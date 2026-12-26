# 頂部列

螢幕頂部的那條列就是頂部列。它會顯示你的工作區、時鐘、聲音、網路、電池等狀態，而且它上面的每一個圖示都會開啟一個面板，讓你在裡面調整這些項目。它是整個桌面上唯一永遠在畫面上的部分，所以很值得搞清楚這些小圖示各自的作用。

頂部列是 Omarchy shell 的一部分，這個單一程式同時也負責繪製選單、通知、音量與亮度彈出視窗，以及鎖定畫面。這也是為什麼它能和其它所有東西完美地套用同一個主題，而且面板會立即開啟，不需要再啟動一個新應用程式。

## 預設有哪些東西

頂部列有三個區段：

- **左側：** Omarchy 標誌（會開啟 Omarchy 選單）和工作區指示器。
- **中央：** 狀態[指示器](#indicators)、時鐘、Elsewhen（世界時鐘）、天氣，以及 Omarchy 更新徽章。
- **右側：** 系統匣（來自執行中應用程式的圖示）、鍵盤配置、Agents、藍牙、音訊、網路、顯示和電源。

![頂部列左側：Omarchy 標誌和工作區數字](images/top-bar-left.webp)
![頂部列中央：狀態指示器、時鐘、世界時鐘和天氣](images/top-bar-center.webp)

![頂部列右側：系統匣，接著是 Agents、藍牙、音訊、顯示、網路和電源](images/top-bar-right.webp)

其中有幾個只有在有事情要說時才會出現：

- 鍵盤配置只有在你設定了不只一種配置或輸入法時才會出現。
- 更新徽章只有在有 Omarchy 更新正在等待時才會出現。
- 當你的網路攝影機正在使用中時，右側會出現一個攝影機小工具，裡面有它畫面的 gamma、對比和飽和度。
- 當那支麥克風插著時，右側會出現一個 Shure MV7+ 小工具。

## 到處點一點

幾乎每個小工具在左鍵、右鍵和中鍵點擊時都會做點事，有幾個還會回應捲動。這是大家最容易漏掉的部分：很多好東西就藏在右鍵和中鍵裡。

| 小工具 | 左鍵 | 右鍵 | 中鍵 / 捲動 |
| --- | --- | --- | --- |
| 選單 | Omarchy 選單 | 新終端機 | — |
| 工作區 | 在這個顯示器上聚焦該工作區 | — | 捲動：下一個／上一個工作區 |
| 時鐘 | 行事曆彈出視窗 | 循環切換標籤格式 | 中鍵：時區選擇器 |
| 世界時鐘 | 世界時鐘面板 | 重新整理 | 中鍵：重新整理 |
| 天氣 | 天氣預報彈出視窗 | 以通知顯示完整天氣 | 中鍵：重新整理 |
| 音訊 | 音訊面板 | 靜音 | 中鍵：面板 · 捲動：音量 |
| 麥克風 | 將麥克風靜音 | — | 中鍵：音訊面板 · 捲動：輸入音量 |
| 網路 | 網路面板 | — | — |
| 藍牙 | 藍牙面板 | 切換無線電 | — |
| 顯示 | 顯示面板 | — | 捲動：亮度 |
| 電源 | 電源面板 | 切換電池百分比 | — |
| 媒體 | 播放／暫停 | 封面圖彈出視窗 | 中鍵：下一首 · 捲動：上一首／下一首 |
| Agents | Agents 面板 | 啟動你的 agent | 中鍵：重新整理用量 |
| 系統匣 | 懸停以顯示抽屜 | 在 chevron 上按右鍵來管理 | — |
| Omarchy 更新 | 執行更新 | — | — |

那張表裡的東西不是全部都開箱即在你的頂部列上。媒體小工具（目前正在播放的內容，附上會捲動的曲目和藝人）和麥克風小工具都是內建的，但預設關閉。想要的話就自己加上，方法如[重新排列頂部列](#rearranging-the-bar)所述。

## 面板

點擊頂部列上的圖示會開啟一個面板，那是一個正經的彈出視窗，裡面有滑桿、清單和鍵盤導覽，而不是一個工具提示。每一個面板也都有熱鍵，所以你永遠不必去瞄準一個 16 像素的小圖示：

| 熱鍵 | 面板 |
| --- | --- |
| `Super + Ctrl + A` | 音訊 |
| `Super + Ctrl + N` | 網路 |
| `Super + Ctrl + B` | 藍牙 |
| `Super + Ctrl + D` | 顯示 |
| `Super + Ctrl + P` | 電源 |
| `Super + Ctrl + Alt + D` | 行事曆 |
| `Super + Ctrl + Alt + E` | 世界時鐘 |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | 切換右側區段中的第 n 個面板 |

Bluetooth、Audio、Display 和 Power 也在 Omarchy 選單的 _Setup > Hardware_ 裡面，而 Wi-Fi 在 _Setup > Network_ 裡面，各自只在它的圖示位在頂部列上時才存在。

這些面板不是只能看的讀數。它們就是你真正做事的地方：

- **音訊** 有一個主音量滑桿、一個輸出裝置選擇器，和一個逐應用程式的混音器，所以你可以調低那一個瀏覽器分頁，而不用動到其它所有東西。
- **網路** 會掃描 Wi-Fi、顯示訊號強度、連線，並讓你挑選一個 DNS 供應商。
- **藍牙** 會列出你的裝置，附上連線／中斷連線和電池電量。配對一個新裝置的方法在[聲音與藍牙](#sound-and-bluetooth)中說明。
- **電源** 會顯示你電池的電量、容量和健康度，以及上一次睡眠用掉了多少電池。它會圖表化過去 24 小時的電池電量和接電時間（把滑鼠停在某個小時上就能看到它用了什麼），並在旁邊顯示你的螢幕開啟時間。它也會限制充電以保護電池（還有一次性充到 100% 的選項，給你旅行時用），並切換電源設定檔（它會分別記住你使用電池和 AC 時的選擇）。
- **顯示** 一次顯示一個顯示器，附上它的亮度、文字大小、縮放、解析度和更新率。有不只一個螢幕時，下方有一張地圖，會以它們的相對大小顯示全部：把一個拖到另一個旁邊就能排列它們，在一個上面按右鍵就能旋轉它，或在 Extend 和 Mirror 之間切換整個配置。更多內容請看 [顯示器](34-monitors.md)。
- **時鐘** 會開啟一個月份網格，附上 ISO 週數和月份切換。
- **世界時鐘** 每一座城市保留一列，附上它的天氣和它那一天的進展。搜尋能找城鎮，也能找時區，所以 Fort Lauderdale 就是 Fort Lauderdale，而不是 New York。如果頂部那行寫錯了城市，點它並告訴它你在哪裡。挑一個不同時區的地方，系統時鐘也會一起移到那裡，旅行時很方便。把滑鼠停在一座城市上，點那個人形按鈕來說誰住在那裡：可以用純名字，或用 `@` GitHub 帳號把他們的臉一起帶過來。

每個面板都能用鍵盤，也能用滑鼠：方向鍵可以移動，`Return` 可以啟動，`Tab` 可以切換到旁邊的面板，`Esc` 可以關閉。

`Super + Ctrl + 1-9` 會從左到右計算右側區段中的面板，並跳過系統匣，因為它本身沒有面板。所以這個數字會和你會指的那個圖示吻合。

### Tailscale 和 Dropbox

另外兩個小工具只有在你從 _Install > Service_ 安裝對應的服務後，才會出現在頂部列上，而且兩者都不只是回報狀態。服務本身請看[商業應用程式與服務](22-commercial-apps-services.md)。

**Tailscale** 面板會連線和中斷你的 tailnet（Tailscale 用你的機器組成的私人網路）、在帳號之間切換，並挑選一個 exit node，讓你的網際網路流量從那台機器出去（你自己的機器和 Mullvad 地區都會出現在那個清單裡）。

它也能瀏覽你的機器。選好一台後，`s` 會透過 Taildrop（Tailscale 的檔案傳輸）把檔案送給它，這是把檔案移到你的手機或另一台筆電最快的方法。`c` 會複製機器的 IP，`n` 會複製它的名稱，`d` 會複製它完整的 DNS 名稱。每列機器上也有一個傳送按鈕，如果你比較想用點的。在終端機裡做同一件事是 `omarchy tailscale send <machine> [file...]`。更多內容請看[網路](36-networking.md)。

**Dropbox** 面板會處理登入、顯示你已用掉多少儲存空間，並列出最近同步的檔案。

移除任一服務都會把它的小工具從頂部列上撤下來。

## 聲音與藍牙

有兩個面板涵蓋你聽到的和聽你的的一切：`Super + Ctrl + A` 上的 Audio 和 `Super + Ctrl + B` 上的 Bluetooth。兩者也能從它們在頂部列上的圖示開啟。

### 連接藍牙耳機、揚聲器、滑鼠和鍵盤

1. 把裝置切換到配對模式。通常是長按它的電源或藍牙按鈕，直到燈開始閃爍。
2. 用 `Super + Ctrl + B` 開啟藍牙面板。它一開啟就會掃描。如果藍牙是關閉的，先在面板裡把它打開。
3. 在 _AVAILABLE_ 底下找到裝置，按 _Pair_。

就這樣。裝置會移到 _CONNECTED_，而且從那之後，每當它在附近開機時，它就會自己重新連線。當它不在附近時，它會留在面板的 _PAIRED_ 底下，在那裡你可以手動 _Connect_ 它、_Disconnect_ 它，或 _Forget_ 它重新來過。

如果耳機連線後聲音還是從筆電出來，去音訊面板裡把它們挑成輸出。

### 挑選聲音從哪裡出來、從哪裡進去

音訊面板有三個部分：

- _OUTPUT_ 有音量，以及聲音可以去的每一個地方：筆電揚聲器、耳機、透過 HDMI 連接的顯示器、藍牙揚聲器。點一個就能把所有東西送到那裡，包括已經正在播放的內容。有降噪功能的 AirPods 在這裡也會顯示它們的電池，以及三種聆聽模式：_Noiseless_ 會隔絕世界，_Adaptive_ 會順應它，_Transparent_ 會讓它進來。
- _INPUT_ 對麥克風做同樣的事。
- _SOURCES_ 會列出每一個此刻正在發出聲音的應用程式，各自有自己的音量，所以你可以調低一個瀏覽器分頁或一款遊戲，而不用動到其它東西。它只有在有東西在播放時才會出現。

在鍵盤上，音量和靜音鍵會做你預期的事，而 `Alt` 加上音量升高或降低會以更細的步進移動。`Shift + Mute` 會跳到下一個輸出，這是在揚聲器和耳機之間切換的快速方法。麥克風靜音鍵會將麥克風靜音。

### 從終端機操作

| 指令 | 它做什麼 |
| --- | --- |
| `omarchy bluetooth status` | 藍牙是否開啟，以及連接了什麼 |
| `omarchy bluetooth on`, `off`, `toggle` | 藍牙無線電，會跨重開機記住 |
| `omarchy bluetooth scan` | 尋找附近的裝置 |
| `omarchy bluetooth pair "AirPods Pro"` | 依名稱或位址配對、信任並連接一個裝置 |
| `omarchy bluetooth connect`, `disconnect`, `forget` | 和面板的按鈕一樣 |
| `omarchy audio output switch` | 跳到下一個輸出 |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | 音量，或用 `+1` 和 `-1` 做細步進 |
| `omarchy audio input mute` | 將麥克風靜音或取消靜音 |

如果聲音或藍牙完全停止運作，請看[疑難排解](50-troubleshooting.md)。

## 指示器

中央的那一小簇就是指示器小工具。這些是給你已開啟模式的狀態圖示：勿擾、夜間模式、一個排隊中的[提醒](13-reminders.md)、一個進行中的螢幕錄影，和保持清醒，再加上無密碼 sudo 或[無密碼登入](49-security.md#passwordless-login)開啟時的紅色警告。它們會在模式啟用時亮起，不然就會閃到一邊去。只要把滑鼠停在它們旁邊、也就是未啟用的那些會坐的地方，那些就會以變暗的樣子淡入，所以你不用知道它的熱鍵就能點一個把它開啟。點一個已啟用的就會把它關回去。還有一個只是狀態：當有人透過 gliff 連接到這台機器時，遠端工作階段會亮起紅色。這些模式本身在[切換開關](16-toggles-idle-screensaver.md)中說明。

如果你寧願讓它們永遠可見，就把[設定檔](#the-config-file)中 `omarchy.indicators` 條目上的 `alwaysShow` 設為 `true`。如果你只在乎其中幾個，就把你想要的列在 `items` 裡：`["Dnd", "Reminder", "NightLight"]`。你可以有不只一個指示器小工具，所以不同區段可以顯示不同的子集。

## 重新排列頂部列

你不必打開設定檔就能移動東西。你用滑鼠就能做到：

- **移動頂部列。** 抓住中央附近頂部列的一塊空白處，把它拖向另一個螢幕邊緣，頂部列就會移到那裡。左、右、上或下都行，而且每個小工具都會隨之調整（垂直列會退回到僅圖示的精簡形式）。按住不放也能啟動同樣的拖曳。
- **改變它的背景。** 在同一塊空白處連點兩下左鍵，就能讓頂部列背景在透明、玻璃感和不透明之間循環切換。
- **移動小工具。** 拖曳任何小工具就能重新排序它，或把它扔進另一個區段。其它小工具會滑開，在它會落下的地方騰出空間。

頂部列的中間是一個盒子：不管裡面有什麼都會以一組的形式保持置中，它兩邊的小工具則掛在它的邊緣上。當你拖曳一個小工具時，盒子會以輪廓顯示，或在它空著時以一條橫過頂部列的線顯示，你可以掉進它裡面或掉到它旁邊。當一次掉落會落在盒子裡時，盒子會變大把小工具收進去。

一個你想留著但不想永遠看見的小工具可以放進系統匣的抽屜裡：把它拖到系統匣上，抽屜就會打開收下它。它會坐在那裡，排在應用程式圖示後面，每當抽屜出現時就會出現，而且在它的面板開著時會保持自己的抽屜打開。把它拖回頂部列上就能放回去。

如果你寧願從選單裡挑，_Appearance > Menu Bar_ 有位置，而 _Background_ 挑選頂部列的繪製方式：_Opaque_、_Glassy_（半透明，後面的東西會模糊），或 _Clear_。

同樣的事也有指令，這正是你為 [dotfiles](44-dotfiles.md) 配置會想要的：

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

要完全新增或移除一個小工具，使用外掛指令。`omarchy plugin list` 會印出 shell 知道的每一個小工具及其 id，然後：

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### 工作列或選單列

還有三個小工具是內建但預設關閉的，給想像你來自的那台電腦那樣運作的列使用。它們會顯示在頂部或底部的列上。

| 小工具 | 它是什麼 | 如何開啟 |
| --- | --- | --- |
| 視窗清單 | 以圖示和標題顯示工作區的視窗。點一個就能聚焦它，或最小化你正在用的那個；中鍵點擊會關閉它 | `omarchy plugin enable omarchy.window-list` |
| 選單列 | 你正在用的應用程式及其視窗的選單，以及當 Omarchy 選單不在列上時給系統的一個選單 | `omarchy plugin enable omarchy.menu-bar` |
| 螢幕標題 | Omarchy 版本和空閒的記憶體 | `omarchy plugin enable omarchy.screen-title` |

視窗清單和選單列也能把最小化的視窗帶回來，所以只要其中一個開著，你就可以關掉 dock，仍然能最小化。

Omarchy 選單可以在它的標誌旁邊帶一個字，例如 Start：

```bash
omarchy bar set omarchy.menu label Start
```

## 隱藏頂部列

`Super + Shift + Space` 會把頂部列切換關閉再切回來。面板和熱鍵仍然運作，你只是把像素拿回來。它也在選單的 _Appearance > Menu Bar > Hide_ 裡面。

## 設定檔

這一切都儲存在 `~/.config/omarchy/shell.json` 裡，在 `bar` 鍵底下。這是一個修剪過的版本：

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

每個小工具都是五個版面陣列之一中的一個條目，它的設定就內嵌在那個條目上。沒有分開的設定檔，也沒有 `config` 子物件。時鐘的 `format`、`formatAlt`（右鍵會循環切換到的）和 `verticalFormat` 全都直接住在 `{ "id": "omarchy.clock" }` 上。

`center` 是頂部列中間的那個盒子：裡面的每一樣東西都會以一組的形式在螢幕上置中。`centerBegin` 和 `centerEnd` 掛在盒子的任一側，這就是時鐘如何在天氣和更新徽章來來去去時仍保持正中央。把不只一個小工具放進 `center`，它們會一起置中；把它留空，`centerBegin` 和 `centerEnd` 就會在頂部列中間相遇。

有一條規則值得記住：**一旦你有了自己的 `shell.json`，算數的就是它。** 在你自訂任何東西之前，shell 會讀取 Omarchy 的預設檔。在你拖曳一個小工具、執行 `omarchy bar`，或自己編輯檔案的那一刻，它就是你的了。Omarchy 不會把它的預設值合併進你的檔案，所以未來 Omarchy 版本中的新預設小工具不會自動出現在你的頂部列上。`omarchy bar defaults` 會在你想要一張乾淨的白紙時，把出廠的版面放回去。

同一個檔案也會在最上層、`bar` 鍵之外存放你的閒置時間。請看[閒置](16-toggles-idle-screensaver.md#idle)。
