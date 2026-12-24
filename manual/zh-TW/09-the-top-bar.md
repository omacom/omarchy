# 頂部列

螢幕最上方那一條就是頂部列。它顯示你的工作區、時鐘，以及音效、網路、電池等狀態，而且上面每個圖示都會開啟一個面板，讓你在那裡調整這些東西。它是桌面上唯一永遠顯示在螢幕上的部分，所以值得弄清楚那些小圖示各是做什麼的。

頂部列是 Omarchy shell 的一部分，這個單一程式也負責繪製選單、通知、音量與亮度彈出視窗，以及鎖定畫面。這就是為什麼它跟其他一切都完美搭配主題，也是為什麼面板會立即開啟，而不是啟動一個新的 app。

## 預設上面有什麼

頂部列有三個區塊：

- **左側：** Omarchy 標誌（會開啟 Omarchy 選單）和工作區指示器。
- **中央：** 狀態[指示器](#indicators)、時鐘、Elsewhen（一個世界時鐘）、天氣，以及 Omarchy 更新徽章。
- **右側：** 系統匣（來自正在運行 app 的圖示）、鍵盤配置、agents、藍牙、音訊、網路、顯示器和電源。

![頂部列左側：Omarchy 標誌和工作區數字](images/top-bar-left.webp)
![頂部列中央：狀態指示器、時鐘、世界時鐘和天氣](images/top-bar-center.webp)

![頂部列右側：系統匣，然後是 agents、藍牙、音訊、顯示器、網路和電源](images/top-bar-right.webp)

其中有幾個只有在有話要說時才會出現：

- 只有在你設定了不只一種配置或輸入法時，鍵盤配置才會出現。
- 只有在有 Omarchy 更新等著你時，更新徽章才會出現。
- 當你的網路攝影機正在使用時，右側會出現一個攝影機 widget，帶有其畫面的 gamma、contrast 和 saturation。
- 當那支麥克風插著時，右側會出現一個 Shure MV7+ widget。

## 點擊操作

幾乎每個 widget 在左鍵、右鍵和中鍵點擊時都會做一些事，而且好幾個還會回應滾動。這是人們容易錯過的部分：右鍵和中鍵按鈕正是很多好東西藏身之處。

| Widget | 左鍵 | 右鍵 | 中鍵 / 滾動 |
| --- | --- | --- | --- |
| 選單 | Omarchy 選單 | 新終端機 | — |
| 工作區 | 將焦點移到此監視器上的該工作區 | — | 滾動：下一個/上一個工作區 |
| 時鐘 | 行事曆彈出視窗 | 循環切換標籤格式 | 中鍵：時區選擇器 |
| 世界時鐘 | 世界時鐘面板 | 重新整理 | 中鍵：重新整理 |
| 天氣 | 天氣預報彈出視窗 | 以通知顯示完整天氣 | 中鍵：重新整理 |
| 音訊 | 音訊面板 | 靜音 | 中鍵：面板 · 滾動：音量 |
| 麥克風 | 將麥克風靜音 | — | 中鍵：音訊面板 · 滾動：輸入音量 |
| 網路 | 網路面版 | — | — |
| 藍牙 | 藍牙面板 | 切換無線開關 | — |
| 顯示器 | 顯示器面板 | — | 滾動：亮度 |
| 電源 | 電源面板 | 切換電池百分比顯示 | — |
| 媒體 | 播放/暫停 | 封面圖彈出視窗 | 中鍵：下一首 · 滾動：上一首/下一首 |
| Agents | Agents 面板 | 啟動你的 agent | 中鍵：重新整理用量 |
| 系統匣 | 懸停以顯示抽屜 | 在 chevron 上按右鍵以管理 | — |
| Omarchy 更新 | 執行更新 | — | — |

那張表裡不是每樣東西開箱就在你的頂部列上。媒體 widget（正在播放的內容，帶有滾動中的曲目與藝人）和麥克風 widget 都是內建的，但預設為關閉。如果你想要它們，就把它們加進來，方法如[重新排列頂部列](#rearranging-the-bar)所述。

## 面板

點擊頂部列上的一個圖示會開啟一個面板，那是個正經的彈出視窗，帶有滑桿、清單和鍵盤導覽，而不是工具提示。每個面板也有個快捷鍵，所以你永遠不必去瞄準一個 16 像素的圖示：

| Hotkey | 面板 |
| --- | --- |
| `Super + Ctrl + A` | 音訊 |
| `Super + Ctrl + N` | 網路 |
| `Super + Ctrl + B` | 藍牙 |
| `Super + Ctrl + D` | 顯示器 |
| `Super + Ctrl + P` | 電源 |
| `Super + Ctrl + Alt + D` | 行事曆 |
| `Super + Ctrl + Alt + E` | 世界時鐘 |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | 切換右側區塊中的第 n 個面板 |

面板不是只能看的讀數。它們是你真正把事情做好的地方：

- **音訊**有一個主音量滑桿、一個輸出裝置選擇器，以及一個每個 app 各自的混音器，所以你可以把那一個瀏覽器分頁調小聲，而不必動到其他一切。
- **網路**會掃描 Wi-Fi、顯示訊號強度、進行連線，並讓你挑選 DNS 提供者。
- **藍牙**會列出你的裝置，帶有連線/中斷連線和電池電量。配對新裝置請見[音效與藍牙](#sound-and-bluetooth)。
- **電源**顯示你電池的電量、容量和健康度，以及上次睡眠用掉了多少電。它會圖表化過去 24 小時的電池電量和電源接通時間（將滑鼠懸停在某一小時上，看看它用了什麼），並對照你的螢幕開啟時間。它也會限制充電以保護電池（並提供旅行時一次性補充到 100% 的選項），並切換電源設定檔（它會為電池和 AC 記住各自的選擇）。
- **顯示器**一次顯示一台顯示器，帶有其亮度、文字大小、縮放比例、解析度和重新整理率。若有不止一個螢幕，下方的地圖會以相對大小顯示所有螢幕：將一台拖到另一台旁邊來排列它們，在一台上按右鍵來旋轉它，或是在 Extend 和 Mirror 之間切換整個設置。更多內容請見[顯示器](34-monitors.md)。
- **時鐘**會開啟一個月份格，帶有 ISO 週數和月份步進。
- **世界時鐘**為每個城市保留一列，帶有當地天氣以及那一天的進展情形。搜尋能找到城鎮，也能找到時區，所以 Fort Lauderdale 就是 Fort Lauderdale，而不是 New York。如果頂端那一行標錯了城市，點它並告訴它你人在哪裡。選一個在另一個時區的地方，系統時鐘也會一起移到那裡，旅行時很方便。將滑鼠懸停在一個城市上並點一下人物按鈕，告訴它誰住在那裡：純名字，或是 `@` GitHub 帳號，把他們的臉孔也帶進來。

每個面板都同時吃鍵盤和滑鼠：方向鍵移動，`Return` 啟動，`Tab` 跳到相鄰面板，`Esc` 關閉。

`Super + Ctrl + 1-9` 在右側區塊中從左到右數面板，跳過系統匣，因為它沒有自己的面板。所以數字正好對得上你要指的那個圖示。

### Tailscale 與 Dropbox

只有當你在 _Install > Service_ 安裝了對應的服務後，另有兩個 widget 才會出現在頂部列上，而且兩者都不只是回報狀態。服務本身請見[商業 app 與服務](22-commercial-apps-services.md)。

**Tailscale** 面板會連線和中斷你的 tailnet（Tailscale 用你的機器組成的私用網路）、在不同帳戶間切換，並挑選一個 exit node，也就是你的網際網路流量離開時所經過的那台機器（你自己的機器和 Mullvad 區域名稱都會出現在那份清單裡）。

它也能瀏覽你的機器。選定一台後，`s` 會透過 Taildrop（Tailscale 的檔案傳輸功能）把檔案送給它，那是把檔案移到你的手機或另一部筆電最快的方法。`c` 複製那台機器的 IP，`n` 複製它的名稱，`d` 複製它的完整 DNS 名稱。每個機器列上也有一個傳送按鈕，如果你比較想用點的。在終端機做同樣的事就是 `omarchy tailscale send <machine> [file...]`。更多內容請見[網路](36-networking.md)。

**Dropbox** 面板處理登入、顯示你已經用掉多少儲存空間，並列出最近同步的檔案。

移除任何一個服務，都會把它的 widget 從頂部列上拿掉。

## 音效與藍牙

有兩個面板涵蓋了所有關於你聽見什麼、以及什麼聽見你的事：`Super + Ctrl + A` 開音訊，`Super + Ctrl + B` 開藍牙。兩者也都能從頂部列上的圖示開啟。

### 連接藍牙耳機、喇叭、滑鼠和鍵盤

1. 把裝置放進配對模式。通常是長按它的電源或藍牙按鈕，直到燈光閃爍。
2. 用 `Super + Ctrl + B` 開啟藍牙面板。它一開啟就會掃描。如果藍牙是關的，先在面板裡把它開啟。
3. 在 _AVAILABLE_ 之下找到裝置並按下 _Pair_。

就這樣。裝置會上移到 _CONNECTED_，從此只要它在你附近開啟，就會自己重新連線。當它不在附近時，它會留在面板中的 _PAIRED_ 之下，在那裡你可以手動 _Connect_ 它、_Disconnect_ 它，或 _Forget_ 它以重新開始。

如果耳機連上後聲音還是一直從筆電出來，請在音訊面板中把它們選為輸出。

### 挑選聲音從哪裡出來、從哪裡進去

音訊面板有三個部分：

- _OUTPUT_ 有音量，以及所有聲音能去的地方：筆電喇叭、耳機、透過 HDMI 連接的顯示器、藍牙喇叭。點其中一個，就把所有東西都送到那裡，包括已經在播放的內容。
- _INPUT_ 對麥克風做同樣的事。
- _SOURCES_ 列出每個目前正在發出聲音的 app，各自有自己的音量，所以你可以調小某個瀏覽器分頁或一款遊戲，而不必動到其他東西。它只在有東西正在播放時才會出現。

在鍵盤上，音量鍵和靜音鍵如你所料運作，而 `Alt` 加音量調高或調低會以更細的步進移動。`Shift + Mute` 會跳到下一個輸出，這是在喇叭和耳機間快速切換的方法。麥克風靜音鍵會讓麥克風靜音。

### 從終端機操作

| 指令 | 作用 |
| --- | --- |
| `omarchy bluetooth status` | 藍牙是否開啟，以及連接了什麼 |
| `omarchy bluetooth on`、`off`、`toggle` | 藍牙無線功能，重新開機後也會記得 |
| `omarchy bluetooth scan` | 尋找附近的裝置 |
| `omarchy bluetooth pair "AirPods Pro"` | 依名稱或位址配對、信任並連接裝置 |
| `omarchy bluetooth connect`、`disconnect`、`forget` | 與面板按鈕相同 |
| `omarchy audio output switch` | 跳到下一個輸出 |
| `omarchy audio output volume raise`、`lower`、`mute-toggle` | 音量，或 `+1` 與 `-1` 的細微步進 |
| `omarchy audio input mute` | 將麥克風設為靜音或取消靜音 |

如果音效或藍牙完全不工作了，請見[疑難排解](50-troubleshooting.md)。

## 指示器

中間那一小簇就是指示器 widget。它們是你所開啟模式的狀態圖示：請勿打擾、夜間模式、排隊中的[提醒](13-reminders.md)、進行中的螢幕錄影，以及保持喚醒；此外，當無密碼 sudo 或[無密碼登入](49-security.md#passwordless-login) 開啟時，還會有紅色警告。模式啟動時它們會亮起來，否則就乖乖待在一旁不礙事。將滑鼠懸停在它們旁邊那個未啟動圖示應該待的位置，那些圖示會淡淡地淡入顯示，這樣你就能點一下開啟某個模式，而無需知道它的快捷鍵。點一下已啟動的就會把它關回去。還有一個僅顯示狀態：當有人透過 gliff 連接到這台機器時，遠端工作階段會亮起紅色。這些模式本身請參見[開關、閒置與螢幕保護程式](16-toggles-idle-screensaver.md)。

如果你寧可它們永遠可見，可以在[設定檔](#the-config-file)中把 `omarchy.indicators` 條目的 `alwaysShow` 設為 `true`。如果你只在乎其中一些，把你要的那些列在 `items` 中：`["Dnd", "Reminder", "NightLight"]`。你可以擁有不止一個指示器 widget，因此不同區塊可以顯示不同的子集。

## 重新排列頂部列

你不需要為了移動東西而打開設定檔。你用滑鼠來做：

- **移動頂部列。**抓住中間附近頂部列上的一塊空白處，把它拖向另一個螢幕邊緣，頂部列就會移動到那裡。左、右、上、下全都行，而且每個 widget 都會適應（縱向的列會退回緊湊的純圖示形式）。按住點擊也能啟動同樣的拖曳。
- **變更它的背景。**在同一塊空白處雙擊左鍵，即可循環切換頂部列的背景，從透明到玻璃感再到不透明。
- **移動 widget。**拖曳任何 widget 來重新排列，或把削丟進另一個區塊。其他 widget 會滑開，為它即將落下的位置騰出空間。

頂部列的中間是一個盒子：裡面的任何東西都作為一組保持置中，它兩側的 widget 則從它的邊緣垂掛。當你拖曳一個 widget 時，這個盒子會顯示為一個輪廓，若它是空的則顯示為一道橫跨頂部列的線，你可以把它放到裡面或旁邊。當某次放下會落進盒子裡時，盒子會變大，把 widget 收進去。

你希望留著但不想永遠看到的 widget 可以放進系統匣的抽屜：把它拖到系統匣上，抽屜就會打開接住它。它會待在 app 圖示之後，每當抽屜出現時跟著一起出現，而且在它的面板開啟時會讓抽屜保持打開。把它拖回頂部列就可以把它放回去。

如果你比較喜歡從選單裡挑，_Appearance > Menu Bar_ 有位置，而 _Bar Background_ 則挑選列的繪製方式：_Opaque Bar_、_Glassy Bar_（透明，背景會被模糊），或是 _Clear Bar_。

同樣的事也有指令可用，這正是你在做 [dotfiles](44-dotfiles.md) 設置時想要的：

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

若要完全新增或移除一個 widget，請使用 plugin 指令。`omarchy plugin list` 會列印出 shell 所知道的每個 widget 以及它的 id，然後：

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## 隱藏頂部列

`Super + Shift + Space` 切換把列關掉再開啟。面板和快捷鍵照常工作，你只是把像素收回來。它也在選單中的 _Appearance > Menu Bar > Hide Bar_ 裡。

## 設定檔

這一切都存放在 `~/.config/omarchy/shell.json` 中的 `bar` 鍵底下。這是一個刪減後的版本：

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

每個 widget 都是五個版面配置陣列之一中的一個條目，並且它的設定就內嵌在該條目上。沒有單獨的設定檔，也沒有 `config` 子物件。時鐘的 `format`、`formatAlt`（右鍵點擊切換到的格式），以及 `verticalFormat` 全都直接住在 `{ "id": "omarchy.clock" }` 上。

`center` 是頂部列中間的那個盒子：裡面的所有東西會作為一組，在畫面上置中。`centerBegin` 和 `centerEnd` 分別懸掛在盒子的兩側，這就是為什麼即使天氣和更新徽章來來去去，時鐘仍然能夠穩穩置中。若你在 `center` 中放不止一個 widget，它們會一起置中；若你讓它保持為空，`centerBegin` 和 `centerEnd` 就會在頂部列中間相遇。

有一條規則值得內化：**一旦你有了自己的 `shell.json`，能算數的就是它**。在你自訂任何東西之前，shell 讀取的是 Omarchy 的預設檔案。一旦你拖曳某個 widget、執行 `omarchy bar`，或者自己編輯檔案，那檔案就是你的了。Omarchy 不會把它的預設值合併進你的檔案，所以未來 Omarchy 版本中新增的預設 widget 不會自動出現在你的列上。`omarchy bar defaults` 可以在任何時候把出廠版面配置放回去，給你一個乾淨的起點。

同一個檔案也保存著你的閒置時間設定，位於頂層、`bar` 鍵之外。請見 [idle](16-toggles-idle-screensaver.md#idle)。
