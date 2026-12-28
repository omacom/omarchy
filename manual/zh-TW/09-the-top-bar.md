# 頂部列

螢幕頂部的那條列就是頂部列。它會顯示你的工作區、時鐘，以及聲音、網路、電池和其他狀態，而且上面的每個圖示都能開啟一個面板，讓你在裡面變更這些設定。它是桌面上唯一永遠顯示在螢幕上的部分，所以值得了解一下這些小圖示都在做什麼。

頂部列是 Omarchy shell 的一部分；這個單一程式同時也負責繪製選單、通知、音量與亮度彈出視窗，以及鎖定畫面。這就是為什麼它能跟其他所有東西完美搭配主題，也是為什麼面板會立即開啟，而不用再啟動一個新應用程式。

## 預設上面有什麼

頂部列分為三個區塊：

- **左側：** Omarchy 標誌（會開啟 Omarchy 選單）和工作區指示器。
- **中央：** 狀態[指示器](#indicators)、時鐘、Elsewhen（世界時鐘）、天氣，以及 Omarchy 更新徽章。
- **右側：** 系統匣（來自正在執行中應用程式的圖示）、鍵盤配置、agents、藍牙、音訊、網路、顯示器，以及電源。

![頂部列左側：Omarchy 標誌和工作區編號](images/top-bar-left.webp)
![頂部列中央：狀態指示器、時鐘、世界時鐘和天氣](images/top-bar-center.webp)

![頂部列右側：系統匣，接著是 agents、藍牙、音訊、顯示器、網路和電源](images/top-bar-right.webp)

其中有幾項只有在有事要告訴你時才會出現：

- 鍵盤配置只有在你設定了不只一種配置或輸入法時才會出現。
- 更新徽章只有在有 Omarchy 更新正在等待時才會出現。
- 當你的網路攝影機正在使用中時，右側會出現一個攝影機元件，裡面有其畫面的 gamma、對比和飽和度。
- 當 Shure MV7+ 麥克風插著時，右側會出現該麥克風的元件。

## 點擊操作方式

幾乎每個元件在左鍵、右鍵和中鍵點擊時都會做些事，有幾個還會回應捲動操作。這正是大家容易錯過的部分：很多好東西都藏在右鍵和中鍵裡。

| 元件 | 左鍵 | 右鍵 | 中鍵 / 捲動 |
| --- | --- | --- | --- |
| 選單 | Omarchy 選單 | 新的終端機 | — |
| 工作區 | 在這個螢幕上聚焦該工作區 | — | 捲動：下一個 / 上一個工作區 |
| 時鐘 | 行事曆彈出視窗 | 循環切換標籤格式 | 中鍵：時區選擇器 |
| 世界時鐘 | 世界時鐘面板 | 重新整理 | 中鍵：重新整理 |
| 天氣 | 天氣預報彈出視窗 | 以通知顯示完整天氣 | 中鍵：重新整理 |
| 音訊 | 音訊面板 | 靜音 | 中鍵：面板 · 捲動：音量 |
| 麥克風 | 將麥克風靜音 | — | 中鍵：音訊面板 · 捲動：輸入音量 |
| 網路 | 網路面板 | — | — |
| 藍牙 | 藍牙面板 | 切換無線電 | — |
| 顯示器 | 顯示器面板 | — | 捲動：亮度 |
| 電源 | 電源面板 | 切換電池百分比 | — |
| 媒體 | 播放 / 暫停 | 封面圖片彈出視窗 | 中鍵：下一首 · 捲動：上一首 / 下一首 |
| Agents | Agents 面板 | 啟動你的 agent | 中鍵：重新整理使用量 |
| 系統匣 | 懸停以展開抽屜 | 在 chevron 上按右鍵來管理 | — |
| Omarchy 更新 | 執行更新 | — | — |

那張表裡並非所有東西開箱就能在你的頂部列上看到。媒體元件（目前正在播放的內容，帶有捲動顯示的曲目和演出者）和麥克風元件都是內建的，但預設都是關閉的。如果你想要它們，就照[重新排列頂部列](#rearranging-the-bar)底下說明的方法加上去。

## 面板

點擊頂部列上的圖示會開啟一個面板；那是個正規的彈出視窗，帶有滑桿、清單和鍵盤導覽，而不是一個小小的工具提示。每個面板也都有快捷鍵，所以你永遠不用瞄準一個 16 像素的小圖示：

| 快捷鍵 | 面板 |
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

Bluetooth、Audio、Display 和 Power 也在 Omarchy 選單的 _Setup > Hardware_ 底下，而 Wi-Fi 則在 _Setup > Network_ 底下；每一個都只會在其圖示還留在頂部列上時出現。

這些面板不是只能看的讀數。它們是你實際動手做事的地方：

- **音訊**有主音量滑桿、輸出裝置選擇器，以及針對每個應用程式的混音器，所以你可以把某一個瀏覽器分頁調小聲一點，而不用動到其他一切。
- **網路**會掃描 Wi-Fi、顯示訊號強度、進行連線，並讓你挑選 DNS 供應商。
- **藍牙**會列出你的裝置，帶有連線 / 中斷連線狀態和電池電量。配對新裝置的方法在[聲音與藍牙](#sound-and-bluetooth)底下有說明。
- **電源**會顯示你電池的電量、大小和健康度，以及上一次睡眠耗用了多少電池。它會把過去 24 小時的電池電量和接上電源的時間做成圖表（把滑鼠懸停在某個小時上就能看到它用掉了多少），並列出你的螢幕開啟時間。它也會限制充電以保養電池（並提供一次性的充到 100% 選項，給你出門旅行時用），還能切換電源設定檔（它會分別記住你使用電池和接 AC 時的選擇）。
- **顯示器**一次會顯示一個顯示器，帶有它的亮度、文字大小、縮放、解析度和重新整理率。當你有不只一個螢幕時，下方的地圖會以相對大小顯示全部螢幕：把一個拖到另一個旁邊就能排它們的位置，在一個上面按右鍵就能把它旋轉，或是把整個配置在 Extend 和 Mirror 之間切換。更多內容請看[monitors](34-monitors.md)。
- **時鐘**會開啟一個帶有 ISO 週數和月份切換的月份網格。
- **世界時鐘**為每個城市保留一列，帶有當地天氣以及它的一天進展得如何。搜尋不只能找到時區，也能找到城鎮，所以 Fort Lauderdale 就是 Fort Lauderdale，而不是 New York。如果最上面那一行寫錯了城市，點它並告訴它你在哪裡。挑一個不同時區的地方，系統時鐘也會跟著移動到那裡，這在你旅行的時候很方便。把滑鼠懸停在一個城市上，並點擊那個個人按鈕，就能說誰住在那裡：用一般的名字，或者用 `@` GitHub 帳號把他們的臉孔也一併帶進來。

每個面板都能用鍵盤操作而不只是滑鼠：方向鍵用來移動，`Return` 用來啟動，`Tab` 用來跳到相鄰的面板，而 `Esc` 用來關閉。

`Super + Ctrl + 1-9` 會從右側區塊由左至右數面板，跳過系統匣，因為它本身沒有面板。所以編號會跟你會指著的那個圖示對得起來。

### Tailscale 與 Dropbox

另外還有兩個元件，只有在你從 _Install > Service_ 安裝對應的服務之後才會出現在頂部列上，而且它們做的不只是報告狀態。關於服務本身，請看[commercial apps & services](22-commercial-apps-services.md)。

**Tailscale** 面板會連接和中斷你的 tailnet（Tailscale 用你的機器組成的私人網路）、在帳號之間切換，並挑選一個 exit node，也就是一台讓你的網路流量從那裡出去的機器（你自己的機器和 Mullvad 地區都會出現在那份清單裡）。

它也能瀏覽你的機器。選好一台後，按 `s` 就會透過 Taildrop（Tailscale 的檔案傳輸功能）把檔案送給它，這是把檔案移到你的手機或其他筆電最快的方法。`c` 會複製該機器的 IP，`n` 會複製它的名稱，而 `d` 則會複製它完整的 DNS 名稱。每個機器列上也有一個傳送按鈕，如果你比較喜歡用點的。同樣的事情從終端機執行則是 `omarchy tailscale send <machine> [file...]`。更多內容請看[networking](36-networking.md)。

**Dropbox** 面板會處理登入、顯示你已用了多少儲存空間，並列出最近同步的檔案。

移除任一服務都會把它的元件從頂部列上收回來。

## 聲音與藍牙

兩個面板就包辦了所有關於你聽什麼、以及什麼在聽你的事：用 `Super + Ctrl + A` 開啟的 Audio 和用 `Super + Ctrl + B` 開啟的 Bluetooth。兩者也能從頂部列上的圖示開啟。

### 連接藍牙耳機、喇叭、滑鼠和鍵盤

1. 讓裝置進入配對模式。通常是長按它的電源或 Bluetooth 按鈕，直到燈號開始閃爍。
2. 用 `Super + Ctrl + B` 開啟 Bluetooth 面板。它一開啟就會開始掃描。如果 Bluetooth 是關著的，先在面板裡把它打開。
3. 在 _AVAILABLE_ 底下找到裝置並按下 _Pair_。

就這樣。裝置會往上移到 _CONNECTED_，之後只要它開著且在附近，就會自己重新連上來。當它不在附近時，它會留在面板的 _PAIRED_ 底下，你可以在那裡手動 _Connect_ 它、_Disconnect_ 它，或 _Forget_ 它重新來過。

如果耳機連上後聲音還在從筆電出來，就到 Audio 面板裡把它們選成輸出。

### 挑選聲音從哪裡出、往哪裡進

Audio 面板有三個部分：

- _OUTPUT_ 有音量，以及每個能讓聲音出去的地方：筆電喇叭、耳機、透過 HDMI 的螢幕、Bluetooth 喇叭。點擊其中一個就會把所有東西送到那裡，包括已經在播放的。帶有降噪功能的 AirPods 在這裡還會顯示它們的電池和三種聆聽模式：_Noiseless_ 把世界隔絕在外，_Adaptive_ 會對世界做調整，而 _Transparent_ 則讓它進來。
- _INPUT_ 對麥克風做同樣的事。
- _SOURCES_ 會列出每個現在正在發出聲音的應用程式，而且各自有自己的音量，所以你可以把一個瀏覽器分頁或一款遊戲調小聲一點，而不用動到其他的。它只會在有東西正在播放時出現。

在鍵盤上，音量鍵和靜音鍵會做你預期的事，而用 `Alt` 加上音量升高或降低會以更細的步進移動。`Shift + Mute` 跳到下一個輸出，這是在喇叭和耳機之間快速切換最快的方法。麥克風靜音鍵則會把麥克風靜音。

### 從終端機操作

| 指令 | 用途 |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth 是否開啟，以及什麼已連接 |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth 無線電，重新開機後會被記住 |
| `omarchy bluetooth scan` | 搜尋附近的裝置 |
| `omarchy bluetooth pair "AirPods Pro"` | 依名稱或位址配對、信任並連接一個裝置 |
| `omarchy bluetooth connect`, `disconnect`, `forget` | 與面板按鈕相同 |
| `omarchy audio output switch` | 跳到下一個輸出 |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | 音量，或用 `+1` 和 `-1` 做精細步進 |
| `omarchy audio input mute` | 靜音或取消靜音麥克風 |

如果聲音或 Bluetooth 完全停擺，請看[troubleshooting](50-troubleshooting.md)。

## 指示器

正中央那一小撮就是指示器元件。這些是給你已開啟模式用的狀態小圖示：請勿打擾、夜間光線、排隊中的[reminder](13-reminders.md)、進行中的螢幕錄影，和保持清醒，再加上當無密碼 sudo 或[passwordless login](49-security.md#passwordless-login) 開啟時，在大多數主題裡會以紅色顯示的警告。模式啟動時它們會亮起來，不然就乖乖待在一旁不礙事。把滑鼠懸停在它們旁邊，停用中的那些通常會坐的那個位置，這些圖示就會以黯淡的樣子淡入，這樣你就能點其中一個把它打開，而不用知道它的快捷鍵。點擊已啟動的一個就會把它關回去。再多說一個只能顯示狀態的：當有人透過 gliff 連接到這台機器時，遠端工作階段圖示會亮起紅色。模式本身在[toggles](16-toggles-idle-screensaver.md)裡有說明。

當 [Omarchy Dictation](15-text-extraction-dictation.md) 正在聆聽時，頂部列上會出現一個麥克風。點它就能停止錄音並貼上文字。

如果你寧願它們一直看得見，就在[設定檔](#the-config-file)裡把 `omarchy.indicators` 這個條目上的 `alwaysShow` 設成 `true`。而如果你只在乎其中某幾個，就把你想要的那些列在 `items` 裡：`["Dnd", "Reminder", "NightLight"]`。你可以有不只一個指示器元件，所以不同的區塊可以顯示不同的子集。

## 重新排列頂部列

你不用打開設定檔就能移動東西。你用滑鼠就能做到：

- **移動頂部列。** 抓著頂部列中間附近的一塊空白區域，把它拖向另一個螢幕邊緣，頂部列就會移到那裡。左、右、上或下都可以用，而且每個元件都會跟著調整（垂直的列會退回成緊湊的只剩圖示形式）。按住點擊也能啟動同樣的拖曳。
- **改變它的背景。** 在同一塊空白處用左鍵連點兩下，就能把頂部列背景從透明循環切到半透明，再切到不透明。
- **移動元件。** 拖曳任何元件就能重新排列它的順序，或把它丟到另一個區塊裡。其他元件會滑開，在它將要落下的地方騰出空間。

頂部列的中間是一個方框：裡面的任何東西都會以一個群組的形式保持置中，而它兩邊的元件則會掛在方框的邊緣上。當你拖曳元件時，這個方框會以輪廓的形式顯示；如果它是空的，則會在頂部列上顯示成一條線，而你可以丟進它裡面或它旁邊。當一個要落下的位置會掉進方框裡時，方框就會長大去把那個元件納進來。

對於你想要保留身邊、但不想永遠看見的元件，可以把它放進系統匣的抽屜裡：把它拖到系統匣上，抽屜就會打開去接住它。它會坐在應用程式圖示後面，抽屜出現時跟著出現，而且在自己的面板開著時會讓抽屜保持打開。把它拖回頂部列上就能把它放回去。

如果你比較喜歡從選單裡挑選，_Appearance > Menu Bar_ 裡有位置的設定，而 _Background_ 則是挑選頂部列的繪製方式：_Opaque_、_Glassy_（透明並會把後面的東西模糊化），或 _Clear_。

同樣的事情也有指令；這正是你為 [dotfiles](44-dotfiles.md) 設定會需要的方式：

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

要完整新增或移除一個元件，請使用 plugin 指令。`omarchy plugin list` 會列出 shell 知道的每個元件以及它的 id，然後：

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### 工作列或選單列

還有三個內建但預設關閉的元件，讓頂部列用起來像你之前那台電腦上的列一樣。它們會顯示在沿著頂部或底部的列上。

| 元件 | 這是什麼 | 將它打開 |
| --- | --- | --- |
| Window list | 依圖示和標題列出該工作區的視窗。點擊一個就能聚焦它，或把你現在正在用的那個最小化；點中鍵則會關掉它 | `omarchy plugin enable omarchy.window-list` |
| Menu bar | 你正在使用的應用程式和它視窗的選單，以及當 Omarchy 選單不在頂部列上時供系統用的一個選單 | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Omarchy 版本和剩餘可用的記憶體 | `omarchy plugin enable omarchy.screen-title` |

Window list 和 Menu bar 也能把最小化的視窗帶回來。兩者都沒有的話，關閉著的 dock 會在有視窗被最小化時跑出來。

Omarchy 選單可以在它標誌旁邊加一個字詞，例如 Start：

```bash
omarchy bar set omarchy.menu label Start
```

## 隱藏頂部列

`Super + Shift + Space` 會把頂部列關掉再開回來。面板和快捷鍵都還能用，你只是把像素要回來了而已。它也在選單的 _Appearance > Menu Bar > Hide_ 裡。

## 設定檔

這一切都存在 `~/.config/omarchy/shell.json`，在 `bar` 這個鍵底下。這是一個刪減過的版本：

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

每個元件都是五個 layout 陣列其中一個裡面的一個條目，而它的設定就內嵌在那個條目上。沒有單獨的設定檔案，也沒有 `config` 子物件。時鐘的 `format`、`formatAlt`（右鍵會循環切換到的那個），和 `verticalFormat` 全部都住在 `{ "id": "omarchy.clock" }` 那邊。

`center` 就是頂部列中間的那個方框：裡面的所有東西在螢幕上都以一個群組置中。`centerBegin` 和 `centerEnd` 掛在方框的兩邊，這就是為什麼天氣和更新徽章來來去去的時候，時鐘還能穩穩待在正中央。把不只一個元件放進 `center`，它們就會一起置中；把它留空，`centerBegin` 和 `centerEnd` 就會在頂部列中間相遇。

有一條規則值得內化：**一旦你有了自己的 `shell.json`，就算數的就是它那一份**。直到你自訂任何東西之前，shell 會去讀 Omarchy 的預設檔案。而你一拖曳元件、執行 `omarchy bar`，或者親手編輯這個檔案，你就得自己擁有它了。Omarchy 不會把它的預設值合併進你的檔案裡，所以未來 Omarchy 版本裡新的預設元件不會自動出現在你的頂部列上。`omarchy bar defaults` 隨時能把出貨時的布局放回去，讓你重新來一張乾淨的畫布。

同一個檔案在頂層也保有你的閒置計時，位置在 `bar` 這個鍵之外。請看[idle](16-toggles-idle-screensaver.md#idle)。
