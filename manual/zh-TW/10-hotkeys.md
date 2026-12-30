# 快捷鍵

這是 Omarchy 所設定每個快捷鍵的參考。你不用死記：`Super + K` 會在畫面上顯示所有主要快捷鍵（`Super + Alt + K` 顯示 Tmux 的，`Super + Ctrl + K` 顯示 Herdr 的）。如果你剛開始，先讀 [視窗與工作區](08-navigation.md)。

Super 是 PC 鍵盤上的 Windows 鍵，在 Mac 鍵盤上則是 Command。

## 快捷鍵的安排方式

每個快捷鍵都位於一個層面，由它的修飾鍵決定，每個層面都有一個用途。這讓快捷鍵不致混在一起，也意味著你通常能猜到某個功能放在哪裡。

| 層面 | 放在那裡的內容 | 範例 |
| --- | --- | --- |
| `Super + key` | 系統：視窗、工作區、版面配置與核心選單 | `Super + Space` Omarchy 選單，`Super + W` 關閉視窗，`Super + F` 全螢幕 |
| `Super + Shift + key` | 應用程式 | `Super + Shift + B` 瀏覽器，`Super + Shift + E` 電子郵件，`Super + Shift + N` 編輯器 |
| `Super + Ctrl + key` | 面板與系統選單 | `Super + Ctrl + A` 音訊，`Super + Ctrl + N` 網路，`Super + Ctrl + C` 擷取選單 |
| `Super + Ctrl + Alt + key` | 快速動作與提示 | `Super + Ctrl + Alt + T` 顯示時間，`Super + Ctrl + Alt + B` 電池，`Super + Ctrl + Alt + C` 螢幕截圖 |

在快捷鍵上加上 `Alt`，你得到的是同一件事的變體，絕不是不相關的東西：

- `Super + Shift + B` 開啟瀏覽器；`Super + Shift + Alt + B` 開啟隱私視窗
- `Super + Shift + E` 開啟電子郵件；`Super + Shift + Alt + E` 開始寫新郵件
- `Super + F` 進入全螢幕；`Super + Alt + F` 展開至全寬
- `Super + Ctrl + C` 開啟擷取選單；`Super + Ctrl + Alt + C` 跳過選單並擷取螢幕截圖

新增快捷鍵時：

1. 先依它做什麼選層面，然後選按鍵。
2. 不要移動現有快捷鍵來騰出位置。在正確的層面上找一個空的按鍵。
3. `Alt` 只用在不加 `Alt` 時那個快捷鍵的變體上。

有幾個快捷鍵因為方便而打破這些規則。`Shift` 加方向鍵或 `Tab` 是移動或反轉，而不是開啟應用程式；`Print`、媒體鍵、`Alt + Tab` 和 `Ctrl + Alt + Del` 則和其他地方一樣運作。它們是例外，不是可照抄的模式。

如果預設值不合你用（比如你想像在 Windows 上一樣用 `Super + Shift + S` 擷取螢幕截圖），就在 Omarchy 選單的 _Setup > Keyboard > Keybindings_ 底下重新綁定。

## 導覽

這些的完整說明見 [視窗與工作區](08-navigation.md)。

### 選單與說明

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + Space` | Omarchy 選單（應用程式和所有其他東西） |
| `Super + Alt + Space` | 應用程式格狀清單 |
| `Super + D` | 開始或停止與 Omi 對話（說「stop」結束） |
| `Super + Escape` | 系統選單（暫停、重新啟動等） |
| `Super + Ctrl + L` | 鎖定電腦 |
| `Super + K` | 顯示所有快捷鍵 |
| `Super + Alt + K` | 顯示 tmux 快捷鍵 |
| `Super + Ctrl + K` | 顯示 herdr 快捷鍵 |
| `Super + I` | 切換輸入語言（有多個版面配置或輸入法時） |
| `Super + Shift + I` | 切換回輸入語言 |

### 視窗與焦點

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + W` or `Super + Q` | 關閉視窗 |
| `Ctrl + Alt + Del` | 關閉所有視窗 |
| `Super + M` | 將視窗最小化到 dock |
| `Super + T` | 切換視窗於並排/浮動之間 |
| `Super + J` | 切換視窗位置（水平/垂直） |
| `Super + O` | 切換將視窗彈出為 sticky'n'floating |
| `Super + F` | 進入全螢幕 |
| `Super + Alt + F` | 展開至全寬 |
| `Super + Ctrl + F` | 在視窗內全螢幕 |
| `Super + Arrow` | 將焦點移到方向鍵所指方向的視窗，到螢幕邊緣時跨到那一側的螢幕 |
| `Super + Shift + Arrow` | 與方向鍵所指方向的另一個視窗交換，包括那一側螢幕上的視窗 |
| `Super + Left Mouse` | 拖曳視窗 |
| `Super + Right Mouse` | 調整視窗大小 |
| `Alt + Tab` | 向前循環切換作用中工作區上的視窗 |
| `Alt + Shift + Tab` | 向後循環切換作用中工作區上的視窗 |

### 版面配置

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + L` | 在 dwindle、floating 與 scrolling 版面配置間循環切換 |
| `Super + Alt + L` | 反向循環切換版面配置 |

### 工作區

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + 1…9/0` | 跳至焦點所在螢幕上的指定工作區（0 為 10） |
| `Super + Tab` | 跳至焦點所在螢幕上的下一個工作區 |
| `Super + Shift + Tab` | 跳至焦點所在螢幕上的上一個工作區 |
| `Super + Ctrl + Tab` | 跳至焦點所在螢幕上先前的工作區 |
| `Super + Shift + 1…9/0` | 將視窗移到焦點所在螢幕上的工作區 |
| `Super + Shift + Alt + 1…9/0` | 將視窗移到焦點所在螢幕上的工作區，但不跟過去 |
| `Super + Scroll Wheel` | 滾動切換焦點所在螢幕上的工作區 |
| `Super + S` | 切換完整 scratchpad |
| `Super + Alt + S` | 將視窗移到完整 scratchpad |
| `Super + U` | 顯示或隱藏 agent 工作區，agents 在那裡工作，不擋你的路 |
| `Super + the key above Tab` (grave on US layouts) | 切換 Quake 主控台 |
| `Super + Shift + the key above Tab` (grave on US layouts) | 將視窗移到 Quake 主控台 |

在觸控板上，三指和四指滑動可切換工作區、移動視窗，以及開啟選單和 Quake 主控台；手勢見 [鍵盤、滑鼠與觸控板](35-keyboard-mouse-trackpad.md)。

### 螢幕與縮放

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | 將視窗移到該方向的螢幕 |
| `Super + Shift + Alt + Arrows` | 將工作區移到該方向的螢幕 |
| `Ctrl + Alt + Tab`| 向前循環切換螢幕焦點 |
| `Ctrl + Alt + Shift + Tab`| 向後循環切換螢幕焦點 |
| `Super + /` | 向前逐步切換螢幕縮放選項 |
| `Super + Alt + /` | 向後逐步切換螢幕縮放選項 |
| `Super + Ctrl + Z` | 放大畫面（重複按可更放大） |
| `Super + Ctrl + Alt + Z` | 將畫面完全縮小 |

### 調整視窗大小

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + Minus` | 向左擴大視窗 |
| `Super + Equal` | 向左縮小視窗 |
| `Super + Shift + Minus` | 向上縮小視窗 |
| `Super + Shift + Equal` | 向下擴大視窗 |
| `Super + Alt + Minus/Equal` | 以較小步進做相同大小調整 |
| `Super + Ctrl + Minus/Equal` | 以較大步進做相同大小調整 |
| `Super + Alt + Home` | 儲存視窗寬度 |
| `Super + Home` | 還原已儲存的視窗寬度 |

調整大小用的是 0 右邊的兩個按鍵，不管你的鍵盤上印的是什麼：美式鍵盤上是 `-` 和 `=`，丹麥和瑞典鍵盤上是 `+` 和 `´`，挪威鍵盤上是 `+` 和 `\`，德國鍵盤上是 `ß` 和 `´`，西班牙鍵盤上是 `'` 和 `¡`，日本鍵盤（JIS）上是 `-` 和 `^`。`Super + K` 會依你的鍵盤上印的樣子列出它們。在 JIS 上，`Super + ^` 是 `Super + Equal`，而 `Super + Shift + -`（會輸入 `=`）是 `Super + Shift + Minus`。螢幕縮放和密碼管理器用 `/`；在大多數歐洲版面配置這類只能用 Shift 輸入 `/` 的版面配置上，它們改用右邊 Shift 左側的按鍵（丹麥和德國鍵盤上是 `-`）。

### 視窗群組

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + G` | 切換視窗群組 |
| `Super + Alt + G` | 將視窗移出群組 |
| `Super + Alt + Tab` | 在群組內的視窗間循環切換 |
| `Super + Alt + Shift + Tab` | 在群組內的視窗間向後循環切換 |
| `Super + Alt + Scroll Wheel` | 在群組內的視窗間循環切換 |
| `Super + Alt + 1/2/3/4/5` | 跳至群組內的指定視窗 |
| `Super + Alt + Arrow` | 將視窗朝方向鍵所指方向移入群組，包括那一側螢幕上的視窗 |
| `Super + Ctrl + Left/Right` | 在並排群組內的視窗間移動 |

## 系統控制

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | 音訊面板    |
| `Super + Ctrl + B`           | Bluetooth 面板    |
| `Super + Ctrl + N`           | Wifi/網路面板    |
| `Super + Ctrl + D`           | 顯示面板    |
| `Super + Ctrl + P`           | 電源面板    |
| `Super + Ctrl + X`           | Agents 面板    |
| `Super + Ctrl + Alt + D`           | 行事曆面板    |
| `Super + Ctrl + Alt + E`           | 世界時鐘面板    |
| `Super + Ctrl + 1-9`           | 依位置切換工具列面板    |
| `Super + Ctrl + S` | 分享選單（透過 LocalSend） |
| `Super + Ctrl + C` | 擷取選單（螢幕截圖、錄影、顏色挑選器） |
| `Super + Ctrl + O` | 切換選單 |
| `Super + Ctrl + H` | 硬體選單 |
| `Super + Ctrl + E` | Emoji 挑選器 |
| `Super + Ctrl + .` | 轉碼媒體 |
| `Super + Shift + Ctrl + A` | 啟動你的預設 agent |
| `Power` key | 系統選單 |
| `Super + Shift + Copilot` key | Omarchy 選單 |

## 調整

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | 螢幕亮度最大 |
| `Shift + Brightness Down` | 螢幕亮度最小 |
| `Alt + Brightness Up/Down` | 精確的 1% 亮度變更 |
| `Alt + Volume Up/Down` | 精確的 1% 音量變更 |
| `Keyboard Brightness Up/Down` | 鍵盤背光更亮/更暗 |
| `Keyboard Backlight` | 循環切換鍵盤背光等級 |
| `Ctrl + Brightness Up/Down` | 在沒有專用按鍵的鍵盤上，讓鍵盤背光更亮/更暗 |
| `Mic Mute` | 靜音麥克風 |
| `Shift + Mute` | 切換音訊輸出 |
| `Touchpad Toggle` | 開啟或關閉觸控板 |
| `Display` key | 循環切換工作區版面配置 |
| `Alt + Play` | 下一首 |
| `Alt + Shift + Play` | 上一首 |

## 啟動應用程式

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + Return`           | 終端機    |
| `Super + Alt + Return` | Tmux 終端機 |
| `Super + Ctrl + Return` | Herdr (agent manager) |
| `Super + Shift + Return` or `Super + Shift + B`  | 瀏覽器    |
| `Super + Shift + Alt + B`           | 瀏覽器（隱私/無痕）    |
| `Super + Shift + F`           | 檔案管理器    |
| `Super + Shift + Alt + F`           | 在終端機的 cwd 中開啟檔案管理器    |
| `Super + Shift + M`           | 音樂 (Spotify)    |
| `Super + Shift + Alt + M`           | 音樂 (cliamp)    |
| `Super + Shift + /`           | 密碼管理器 (1password)    |
| `Super + Shift + Q` or `Calculator` key  | 計算機 (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker，安裝後可用)    |
| `Super + Shift + T`           | 活動 (btop)    |
| `Super + Shift + N`           | 編輯器 (Plain，或你選的預設)  |
| `Super + Shift + C`           | 行事曆 ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | 電子郵件 ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | 新電子郵件 ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | 即時通訊 (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | 即時通訊 (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | 即時通訊 (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | 寫作 (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X（新貼文） |
| `Super + Shift + Y`           | YouTube |

在 _Setup > Keyboard > Keybindings_ 底下變更或新增快捷鍵。

在中國版上，在中國大陸無法使用的服務的快捷鍵會改開本地替代服務：`Super + Shift + A` 開啟 DeepSeek，`Super + Shift + Alt + A` 開啟 Qwen，`Super + Shift + Y` 開啟 Bilibili，`Super + Shift + S` 開啟 Amap，`Super + Shift + X` 開啟 Weibo。Spotify、Signal、HEY、WhatsApp、Google Messages 和 Google Photos 的快捷鍵在那裡不綁定。

## 通用剪貼簿

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + A`           | 在支援 `Ctrl + A` 的應用程式中全選    |
| `Super + C`           | 複製    |
| `Super + X`           | 剪下（終端機中除外）    |
| `Super + V`           | 貼上    |
| `Super + Ctrl + V`           | 剪貼簿管理器    |

這些到處都能用，包括終端機。見 [剪貼簿](11-unified-clipboard-history.md)。

## 擷取

| 快捷鍵              | 功能                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | 螢幕截圖                      |
| `Super + Ctrl + Alt + C`            | 螢幕截圖（同一種截圖，給沒有 Print Screen 鍵的鍵盤用） |
| `Super + Ctrl + C` | 擷取選單 |
| `Alt + Print Screen`            | 螢幕錄影                     |
| `Super + Shift + Ctrl + Alt + C` | 無音訊螢幕錄影，跳過選單（再按一次停止） |
| `Super + Print Screen` | 顏色挑選器 |
| `Super + Ctrl + Print Screen` | 將文字擷取到剪貼簿 |
| `Super + Alt + [` | 錄影時縮小 webcam 浮層 |
| `Super + Alt + ]` | 錄影時放大 webcam 浮層 |
| `Alt + Shift + L` | 從 webapp 或瀏覽器複製目前的 URL |
| `Alt + Shift + D` | 將目前頁面上的影片下載到 `~/Videos` |
| `Alt + Space` | 開始/停止聽寫（需要 _Setup > Dictation > Engine_） |
| `Right Alt` | 按住進行聽寫（需要 _Setup > Dictation > Engine_） |

螢幕錄影時，快捷鍵會先問你要哪種音訊，然後開始錄影。再按一次停止。詳情見 [螢幕截圖與錄影](14-screenshots-recording.md)。

所有擷取選項也能在 Omarchy 選單（`Super + Space`）的 _Trigger > Capture_ 底下取得。

## 通知

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + ,` | 處理最新通知：開啟它或按下它唯一的按鈕、從它的選項中挑選，或在它沒有任何選項時關閉它  |
| `Super + Shift + ,` | 關閉所有通知 |
| `Super + Ctrl + ,` | 用鍵盤控制通知  |
| `Super + Alt + ,` | 關閉最新通知  |
| `Super + Shift + Alt + ,` | 開啟通知歷史  |
| `Super + Ctrl + Alt + ,` | 切換通知靜音  |

## 樣式

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 挑選新主題（也可用 `Super + Ctrl + Shift + Space`） |
| `Super + Ctrl + W` | 挑選主題背景（也可用 `Super + Ctrl + Space`） |
| `Super + Backspace` | 切換視窗透明度 |
| `Super + Ctrl + Backspace` | 切換單一視窗的方形長寬比 |

在 Omarchy 選單用 _Appearance > Background > Install_ 新增你自己的背景圖片。

所有樣式選項也能在 Omarchy 選單（`Super + Space`）的 _Appearance_ 底下取得。

## 切換

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | 切換閒置時鎖定 |
| `Super + Ctrl + Delete` | 切換筆記型電腦螢幕開/關 |
| `Super + Ctrl + Alt + Delete` | 切換筆記型電腦螢幕鏡像 |
| `Super + Shift + Space` | 切換上方列  |
| `Shift + Play` | 切換到下一個媒體來源 |
| `Super + Shift + Backspace` | 切換視窗間隙 |
| `Super + Ctrl + Alt + F` | 切換全螢幕桌面（上方列 + 視窗間隙） |

## 提醒

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | 設定提醒  |
| `Super + Ctrl + Alt + R` | 查看所有提醒  |
| `Super + Ctrl + Shift + R` | 清除所有提醒  |

## 提示

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | 以通知顯示時間  |
| `Super + Ctrl + Alt + B` | 以通知顯示電池  |
| `Super + Ctrl + Alt + W` | 切換以通知顯示天氣  |

## Tmux

大多數 Tmux 快捷鍵以 prefix 鍵開始：按下它、放開，再按下下一個鍵。prefix 是 `Ctrl + Space`（`Ctrl + B` 也行）。你可以在 `~/.config/tmux/tmux.conf` 變更這些快捷鍵。Tmux 是什麼，見 [終端機](25-terminal.md#tmux)。

### 窗格

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Prefix + v` | 並排分割窗格（垂直） |
| `Prefix + h` | 在下方分割窗格（水平） |
| `Prefix + x` | 終止窗格 |
| `Prefix + z` | 切換窗格縮放（全螢幕） |
| `Alt + Return` | 在下方分割窗格（免 prefix） |
| `Alt + Shift + Return` | 並排分割窗格（免 prefix） |
| `Alt + Escape` | 終止窗格（免 prefix） |
| `Ctrl + Alt + Arrows` | 在窗格間移動 |
| `Ctrl + Alt + Shift + Arrows` | 調整窗格大小 |

### 視窗

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Prefix + c` | 新視窗 |
| `Prefix + k` | 終止視窗 |
| `Prefix + r` | 重新命名視窗 |
| `Alt + 1-9` | 前往指定視窗 |
| `Alt + Arrow Left/Right` | 在視窗間移動 |
| `Alt + Shift + Arrow Left/Right` | 將視窗左移/右移 |

### 工作階段

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Prefix + C` | 新工作階段 |
| `Prefix + K` | 終止工作階段 |
| `Prefix + R` | 重新命名工作階段 |
| `Prefix + N` | 下一個工作階段 |
| `Prefix + P` | 上一個工作階段 |
| `Alt + Arrow Up/Down` | 在工作階段間移動 |
| `Prefix + s` | 列出工作階段 |
| `Prefix + d` | 從工作階段分離 |

### 複製模式（vi 風格）

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Prefix + [` | 進入複製模式 |
| `v` | 開始選取（在複製模式中） |
| `y` | 複製選取內容（在複製模式中） |

### 一般

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Prefix + q` | 重新載入設定 |
| `Prefix + ?` | 顯示 Tmux 快捷鍵 |
| `Prefix + :` | 指令提示 |

### Tmux 版面配置函數

這些函數必須在 Tmux 工作階段內執行。每個函數的樣子，見 [Tmux 版面配置函數](25-terminal.md#tmux-layout-functions)。

| 指令 | 功能 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | 以編輯器、AI 和終端機建立開發版面配置 |
| `tdlm <ai> [<second_ai>]` | 為每個子目錄建立開發版面配置 |
| `tds` | 以編輯器、diff watcher、終端機和 opencode 建立開發方形版面配置 |
| `tsl <count> <command>` | 建立多窗格 swarm 版面配置 |

## Ghostty Terminal

Ghostty 是你可以用 Omarchy 選單的 _Install > Terminal_ 安裝的 [終端機](25-terminal.md) 之一。

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 在下方新增分割 |
| `Ctrl + Shift + O` | 並排新增分割 |
| `Ctrl + Alt + Arrows` | 在分割間移動 |
| `Super + Ctrl + Shift + Arrows` | 以 10 行調整分割大小 |
| `Super + Ctrl + Shift + Alt + Arrows` | 以 100 行調整分割大小 |
| `Ctrl + Shift + T` | 新分頁  |
| `Ctrl + Shift + Arrows` | 在分頁間移動 |
| `Alt + Numbers` | 前往指定分頁 |
| `Shift + Pg Up/Down` | 滾動歷史 |
| `Ctrl + Left mouse` | 在瀏覽器開啟連結 |

## 檔案管理器

| 快捷鍵              | 功能                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | 前往路徑                     |
| `Space`               | 預覽檔案（方向鍵導覽） |
| `Alt + Up`       | 前往上層資料夾        |

## Neovim (w/ lazyvim)

### 導覽

| 快捷鍵                   | 功能                        |
| ------------------------ | ------------------------------- |
| `Space`                    | 顯示指令選項            |
| `Space Space`              | 透過模糊搜尋開啟檔案      |
| `Space E`                  | 切換側邊欄                  |
| `Space G G`                | 顯示 git 控制               |
| `Space S G`                | 搜尋檔案內容             |
| `Ctrl + W W`               | 在側邊欄與編輯器間跳換 |
| `Ctrl + Left/right arrow`  | 改變側邊欄大小          |
| `Shift + H`                      | 前往左邊的檔案分頁             |
| `Shift + L`                      | 前往右邊的檔案分頁            |
| `Space B D`                | 關閉檔案分頁                  |

### 在側邊欄時

| 快捷鍵                   | 功能                        |
| ------------------------ | ------------------------------- |
| `A`                        | 在上層目錄新增檔案      |
| `Shift + A`                | 在上層目錄新增子目錄    |
| `D`                        | 刪除反白的檔案/目錄     |
| `M`                        | 移動反白的檔案/目錄       |
| `R`                        | 重新命名反白的檔案/目錄     |
| `?`                        | 顯示所有指令的說明      |

[查看 LazyVim 設定的所有 Neovim 快捷鍵](https://www.lazyvim.org/keymaps)。

## 快速 Emoji

你可以用 `Super + Ctrl + E` 顯示完整的 emoji 挑選器，它會把你挑的直接輸入到你正在用的應用程式裡，或者你可以用這些快速存取選項。按下 `Shift + CapsLock`、放開，再輸入後面的兩個按鍵。

| 快捷鍵       | EM | 線索       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | 微笑      |
| `Shift + CapsLock M C` | 😂 | 哭        |
| `Shift + CapsLock M L` | 😍 | 愛       |
| `Shift + CapsLock M V` | ✌️ | 勝利    |
| `Shift + CapsLock M H` | ❤️ | 愛心      |
| `Shift + CapsLock M Y` | 👍 | 是        |
| `Shift + CapsLock M N` | 👎 | 否         |
| `Shift + CapsLock M F` | 🖕 | 幹       |
| `Shift + CapsLock M W` | 🤞 | 許願       |
| `Shift + CapsLock M R` | 🤘 | 搖滾       |
| `Shift + CapsLock M K` | 😘 | 親吻       |
| `Shift + CapsLock M E` | 🙄 | 翻白眼    |
| `Shift + CapsLock M I` | 😉 | 眨眼       |
| `Shift + CapsLock M P` | 🙏 | 祈禱 |
| `Shift + CapsLock M D` | 🤤 | 流口水      |
| `Shift + CapsLock M M` | 💰 | 錢      |
| `Shift + CapsLock M X` | 🎉 | 慶祝 |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | 乾杯      |
| `Shift + CapsLock M O` |👌 | 好 |
| `Shift + CapsLock M G` |👋 | 問候 |
| `Shift + CapsLock M A` |💪 | 手臂 |
| `Shift + CapsLock M B` |🤯 | 爆炸 |

## 快速補全

| 快捷鍵       | 補全       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | 你的名字（如設定時輸入的）  |
| `Shift + CapsLock Space E` | 你的電子信箱（如設定時輸入的）  |

你可以編輯 `~/.XCompose` 新增更多你自己的，然後在終端機執行 `omarchy restart xcompose`，讓變更被採用。
