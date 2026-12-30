# 快捷鍵

這是 Omarchy 設定的每一個快捷鍵的參考。你不必把它背下來：`Super + K` 會在畫面上顯示所有主要快捷鍵（`Super + Alt + K` 顯示 Tmux 的，`Super + Ctrl + K` 顯示 Herdr 的）。如果你才剛開始，先讀 [視窗與工作區](08-navigation.md)。

Super 是 PC 鍵盤上的 Windows 鍵，在 Mac 鍵盤上則是 Command。

## 快捷鍵如何安排

每個快捷鍵都位於一個平面上，由它的修飾鍵決定，而每個平面都有一個用途。這就是快捷鍵不會混在一起的原因，也表示你通常能猜出某個東西在哪裡。

| 平面 | 那裡有什麼 | 範例 |
| --- | --- | --- |
| `Super + key` | 系統：視窗、工作區、版面配置和核心選單 | `Super + Space` Omarchy 選單，`Super + W` 關閉視窗，`Super + F` 全螢幕 |
| `Super + Shift + key` | 應用程式 | `Super + Shift + B` 瀏覽器，`Super + Shift + E` 電子郵件，`Super + Shift + N` 編輯器 |
| `Super + Ctrl + key` | 面板和系統選單 | `Super + Ctrl + A` 音訊，`Super + Ctrl + N` 網路，`Super + Ctrl + C` 擷取選單 |
| `Super + Ctrl + Alt + key` | 快速動作和通知 | `Super + Ctrl + Alt + T` 顯示時間，`Super + Ctrl + Alt + B` 電池，`Super + Ctrl + Alt + C` 螢幕截圖 |

在快捷鍵中加入 `Alt` 會給你同一件事的變體，絕不會是毫不相關的東西：

- `Super + Shift + B` 開啟瀏覽器；`Super + Shift + Alt + B` 開啟私密視窗
- `Super + Shift + E` 開啟電子郵件；`Super + Shift + Alt + E` 開始寫一封新的
- `Super + F` 進入全螢幕；`Super + Alt + F` 進入全寬度
- `Super + Ctrl + C` 開啟擷取選單；`Super + Ctrl + Alt + C` 跳過選單並截圖

新增快捷鍵時：

1. 先依它做什麼來選平面，然後選按鍵。
2. 不要為了騰出空間而移動現有的快捷鍵。在正確的平面上找一個空閒的按鍵。
3. 只把 `Alt` 用在沒有它的那個快捷鍵的變體上。

有幾個快捷鍵違反了這些規則，因為那樣很方便。`Shift` 加方向鍵或 `Tab` 是移動或反向，而不是開啟應用程式，而 `Print`、媒體鍵、`Alt + Tab` 和 `Ctrl + Alt + Del` 則照它們在其他地方的運作方式運作。它們是例外，不是值得照抄的模式。

如果預設值不適合你（例如你想像在 Windows 上一樣，用 `Super + Shift + S` 截圖），就在 Omarchy 選單的 _Setup > Keyboard > Keybindings_ 下重新綁定它。

## 導覽

請見 [視窗與工作區](08-navigation.md)，了解這些功能的完整導覽。

### 選單與說明

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + Space` | Omarchy 選單（應用程式和其他所有東西） |
| `Super + Alt + Space` | 應用程式格狀檢視 |
| `Super + D` | 開始或停止與 Omi 對話（說 "stop" 結束） |
| `Super + Escape` | 系統選單（暫停、重新啟動等） |
| `Super + Ctrl + L` | 鎖定電腦 |
| `Super + K` | 顯示所有快捷鍵 |
| `Super + Alt + K` | 顯示 tmux 快捷鍵 |
| `Super + Ctrl + K` | 顯示 herdr 快捷鍵 |
| `Super + I` | 切換輸入語言（有多個配置或輸入法時） |
| `Super + Shift + I` | 切換回上一個輸入語言 |

### 視窗與焦點

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + W` or `Super + Q` | 關閉視窗 |
| `Ctrl + Alt + Del` | 關閉所有視窗 |
| `Super + M` | 將視窗最小化到 dock |
| `Super + T` | 在平鋪/浮動之間切換視窗 |
| `Super + J` | 切換視窗位置（水平/垂直） |
| `Super + O` | 切換將視窗彈出成 sticky'n'floating |
| `Super + F` | 進入全螢幕 |
| `Super + Alt + F` | 進入全寬度 |
| `Super + Ctrl + F` | 在視窗內進入全螢幕 |
| `Super + Arrow` | 將焦點移到方向鍵方向的視窗，在螢幕邊緣跨到那一側的顯示器 |
| `Super + Shift + Arrow` | 與方向鍵方向的另一個視窗交換，包括那一側顯示器上的那個 |
| `Super + Left Mouse` | 拖曳視窗 |
| `Super + Right Mouse` | 調整視窗大小 |
| `Alt + Tab` | 在作用中的工作區上向前循環切換視窗 |
| `Alt + Shift + Tab` | 在作用中的工作區上向後循環切換視窗 |

### 版面配置

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + L` | 在 dwindle、floating 和 scrolling 版面配置之間循環 |
| `Super + Alt + L` | 以反向順序循環切換版面配置 |

### 工作區

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + 1…9/0` | 跳到已聚焦顯示器上的特定工作區（0 是 10） |
| `Super + Tab` | 跳到已聚焦顯示器上的下一個工作區 |
| `Super + Shift + Tab` | 跳到已聚焦顯示器上的上一個工作區 |
| `Super + Ctrl + Tab` | 跳到已聚焦顯示器上的前一個工作區 |
| `Super + Shift + 1…9/0` | 將視窗移到已聚焦顯示器上的工作區 |
| `Super + Shift + Alt + 1…9/0` | 將視窗移到已聚焦顯示器上的工作區，但不跟隨過去 |
| `Super + Scroll Wheel` | 在已聚焦顯示器上滾動切換工作區 |
| `Super + S` | 切換完整 scratchpad |
| `Super + Alt + S` | 將視窗移到完整 scratchpad |
| `Super + U` | 顯示或隱藏 agent 工作區，agents 會在那裡不妨礙你地工作 |
| `Super + the key above Tab` (grave on US layouts) | 切換 Quake 主控台 |
| `Super + Shift + the key above Tab` (grave on US layouts) | 將視窗移到 Quake 主控台 |

在觸控板上，三指和四指滑動會切換工作區、移動視窗，並開啟選單和 Quake 主控台；手勢請見 [鍵盤、滑鼠和觸控板](35-keyboard-mouse-trackpad.md)。

### 顯示器與縮放

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | 將視窗移到那個方向的顯示器 |
| `Super + Shift + Alt + Arrows` | 將工作區移到那個方向的顯示器 |
| `Ctrl + Alt + Tab`| 在顯示器之間向前循環切換焦點 |
| `Ctrl + Alt + Shift + Tab`| 在顯示器之間向後循環切換焦點 |
| `Super + /` | 向前逐步切換顯示器縮放選項 |
| `Super + Alt + /` | 向後逐步切換顯示器縮放選項 |
| `Super + Ctrl + Z` | 放大螢幕（重複按下可獲得更多縮放） |
| `Super + Ctrl + Alt + Z` | 將螢幕完全縮小 |

### 調整視窗大小

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + Minus` | 向左擴大視窗 |
| `Super + Equal` | 向左縮小視窗 |
| `Super + Shift + Minus` | 向上縮小視窗 |
| `Super + Shift + Equal` | 向下擴大視窗 |
| `Super + Alt + Minus/Equal` | 以較小的步幅進行相同的大小調整 |
| `Super + Ctrl + Minus/Equal` | 以較大的步幅進行相同的大小調整 |
| `Super + Alt + Home` | 儲存視窗寬度 |
| `Super + Home` | 還原已儲存的視窗寬度 |

調整大小使用 0 右邊的兩個按鍵，不管你的鍵盤在上面印了什麼：在美式鍵盤上是 `-` 和 `=`，在丹麥和瑞典鍵盤上是 `+` 和 `´`，在挪威鍵盤上是 `+` 和 `\`，在德文鍵盤上是 `ß` 和 `´`，在西班牙文鍵盤上是 `'` 和 `¡`，在日文（JIS）鍵盤上是 `-` 和 `^`。`Super + K` 會以你的鍵盤所印的字元列出它們。在 JIS 上，`Super + ^` 是 `Super + Equal`，而 `Super + Shift + -`（輸入 `=`）則是 `Super + Shift + Minus`。顯示器縮放和密碼管理員使用 `/`；在只能用 Shift 才能打出 `/` 的配置上，如大多數歐洲配置，它們改用右 Shift 左邊的那個按鍵（在丹麥和德文配置上是 `-`）。

### 視窗群組

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + G` | 切換視窗分組 |
| `Super + Alt + G` | 將視窗移出群組 |
| `Super + Alt + Tab` | 在群組中的視窗之間循環 |
| `Super + Alt + Shift + Tab` | 在群組中的視窗之間向後循環 |
| `Super + Alt + Scroll Wheel` | 在群組中的視窗之間循環 |
| `Super + Alt + 1/2/3/4/5` | 跳到群組中的特定視窗 |
| `Super + Alt + Arrow` | 將視窗依方向鍵方向移入群組，包括那一側顯示器上的那個 |
| `Super + Ctrl + Left/Right` | 在平鋪群組內的視窗之間移動 |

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
| `Super + Ctrl + 1-9`           | 依位置切換列面板    |
| `Super + Ctrl + S` | 分享選單（透過 LocalSend） |
| `Super + Ctrl + C` | 擷取選單（截圖、錄影、顏色挑選器） |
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
| `Ctrl + Brightness Up/Down` | 鍵盤背光更亮/更暗，適用於沒有自己專用按鍵的鍵盤 |
| `Mic Mute` | 將麥克風靜音 |
| `Shift + Mute` | 切換音訊輸出 |
| `Touchpad Toggle` | 開啟或關閉觸控板 |
| `Display` key | 循環切換工作區版面配置 |
| `Alt + Play` | 下一首曲目 |
| `Alt + Shift + Play` | 上一首曲目 |

## 啟動應用程式

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + Return`           | 終端機    |
| `Super + Alt + Return` | Tmux 終端機 |
| `Super + Ctrl + Return` | Herdr（agent 管理員） |
| `Super + Shift + Return` or `Super + Shift + B`  | 瀏覽器    |
| `Super + Shift + Alt + B`           | 瀏覽器（私密/無痕）    |
| `Super + Shift + F`           | 檔案管理員    |
| `Super + Shift + Alt + F`           | 在終端機的 cwd 中開啟檔案管理員    |
| `Super + Shift + M`           | 音樂 (Spotify)    |
| `Super + Shift + Alt + M`           | 音樂 (cliamp)    |
| `Super + Shift + /`           | 密碼管理員 (1password)    |
| `Super + Shift + Q` or `Calculator` key  | 計算機 (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker，安裝後)    |
| `Super + Shift + T`           | 活動 (btop)    |
| `Super + Shift + N`           | 編輯器 (Plain，或你選擇的預設值)  |
| `Super + Shift + C`           | 行事曆 ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | 電子郵件 ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | 新電子郵件 ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | 通訊軟體 (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | 通訊軟體 (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | 通訊軟體 (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | 寫作 (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X（新貼文） |
| `Super + Shift + Y`           | YouTube |

在 _Setup > Keyboard > Keybindings_ 下變更或新增快捷鍵。

在中國版上，無法在中國大陸運作的服務的快捷鍵會改去它們的當地替代品：`Super + Shift + A` 開啟 DeepSeek，`Super + Shift + Alt + A` 開啟 Qwen，`Super + Shift + Y` 開啟 Bilibili，`Super + Shift + S` 開啟 Amap，而 `Super + Shift + X` 開啟 Weibo。Spotify、Signal、HEY、WhatsApp、Google Messages 和 Google Photos 的快捷鍵在那裡沒有綁定。

## 通用剪貼簿

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + A`           | 在支援 `Ctrl + A` 的應用程式中全選    |
| `Super + C`           | 複製    |
| `Super + X`           | 剪下（在終端機中不適用）    |
| `Super + V`           | 貼上    |
| `Super + Ctrl + V`           | 剪貼簿管理員    |

這些在任何地方都能運作，包括終端機。請見 [剪貼簿](11-unified-clipboard-history.md)。

## 擷取

| 快捷鍵              | 功能                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | 截圖                      |
| `Super + Ctrl + Alt + C`            | 截圖（同一個截圖，適用於沒有 Print Screen 按鍵的鍵盤） |
| `Super + Ctrl + C` | 擷取選單 |
| `Alt + Print Screen`            | 螢幕錄影                     |
| `Super + Shift + Ctrl + Alt + C` | 不含音訊的螢幕錄影，跳過選單（再按一次停止） |
| `Super + Print Screen` | 顏色挑選器 |
| `Super + Ctrl + Print Screen` | 將文字擷取到剪貼簿 |
| `Super + Alt + [` | 錄影時讓 webcam 疊加層變小 |
| `Super + Alt + ]` | 錄影時讓 webcam 疊加層變大 |
| `Alt + Shift + L` | 從 webapp 或瀏覽器複製目前的 URL |
| `Alt + Shift + D` | 將目前頁面上的影片下載到 `~/Videos` |
| `Alt + Space` | 開始/停止聽寫（需要 _Setup > Defaults > Dictation_） |
| `Right Alt` | 按住進行聽寫（需要 _Setup > Defaults > Dictation_） |

使用螢幕錄影時，快捷鍵會先詢問你想要哪種音訊，然後開始錄影。再按一次即可停止。詳情請見 [截圖與錄影](14-screenshots-recording.md)。

所有擷取選項也可以在 Omarchy 選單（`Super + Space`）的 _Trigger > Capture_ 下存取。

## 通知

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + ,` | 對最新通知採取行動：開啟它或按下它唯一的按鈕、從它的選項中選擇，或在它沒有任何選項時 dismiss 它  |
| `Super + Shift + ,` | Dismiss 所有通知 |
| `Super + Ctrl + ,` | 用鍵盤控制通知  |
| `Super + Alt + ,` | Dismiss 最新的通知  |
| `Super + Shift + Alt + ,` | 開啟通知歷史記錄  |
| `Super + Ctrl + Alt + ,` | 切換是否將通知靜音  |

## 樣式

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 挑選新主題（也可以用 `Super + Ctrl + Shift + Space`） |
| `Super + Ctrl + W` | 挑選主題背景（也可以用 `Super + Ctrl + Space`） |
| `Super + Backspace` | 切換視窗的透明度 |
| `Super + Ctrl + Backspace` | 切換單一視窗的正方形外觀比例 |

用 Omarchy 選單中的 _Appearance > Background > Install_ 新增你自己的背景圖片。

所有樣式選項也可以在 Omarchy 選單（`Super + Space`）的 _Appearance_ 下存取。

## 切換

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | 切換閒置時鎖定 |
| `Super + Ctrl + Delete` | 切換筆電顯示器開啟/關閉 |
| `Super + Ctrl + Alt + Delete` | 切換筆電顯示器鏡像 |
| `Super + Shift + Space` | 切換頂部列  |
| `Shift + Play` | 切換到下一個媒體來源 |
| `Super + Shift + Backspace` | 切換視窗間距 |
| `Super + Ctrl + Alt + F` | 切換全螢幕桌面（頂部列 + 視窗間距） |

## 提醒

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | 設定提醒  |
| `Super + Ctrl + Alt + R` | 查看所有提醒  |
| `Super + Ctrl + Shift + R` | 清除所有提醒  |

## 通知訊息

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | 以通知形式顯示時間  |
| `Super + Ctrl + Alt + B` | 以通知形式顯示電池  |
| `Super + Ctrl + Alt + W` | 切換以通知形式顯示天氣  |

## Tmux

大多數 Tmux 快捷鍵都以 prefix 按鍵開始：按下它、放開，然後按下一個按鍵。prefix 是 `Ctrl + Space`（`Ctrl + B` 也能用）。你可以在 `~/.config/tmux/tmux.conf` 中變更這些快捷鍵。Tmux 是什麼，請見 [終端機](25-terminal.md#tmux)。

### 窗格

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Prefix + v` | 在旁邊分割窗格（垂直） |
| `Prefix + h` | 在下方分割窗格（水平） |
| `Prefix + x` | 終止窗格 |
| `Prefix + z` | 切換窗格縮放（全螢幕） |
| `Alt + Return` | 在下方分割窗格（無 prefix） |
| `Alt + Shift + Return` | 在旁邊分割窗格（無 prefix） |
| `Alt + Escape` | 終止窗格（無 prefix） |
| `Ctrl + Alt + Arrows` | 在窗格之間移動 |
| `Ctrl + Alt + Shift + Arrows` | 調整窗格大小 |

### 視窗

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Prefix + c` | 新視窗 |
| `Prefix + k` | 終止視窗 |
| `Prefix + r` | 重新命名視窗 |
| `Alt + 1-9` | 前往特定視窗 |
| `Alt + Arrow Left/Right` | 在視窗之間移動 |
| `Alt + Shift + Arrow Left/Right` | 將視窗向左/向右移動 |

### 工作階段

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Prefix + C` | 新工作階段 |
| `Prefix + K` | 終止工作階段 |
| `Prefix + R` | 重新命名工作階段 |
| `Prefix + N` | 下一個工作階段 |
| `Prefix + P` | 上一個工作階段 |
| `Alt + Arrow Up/Down` | 在工作階段之間移動 |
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

這些函數必須在 Tmux 工作階段內執行。每個函數長什麼樣子，請見 [Tmux 版面配置函數](25-terminal.md#tmux-layout-functions)。

| 指令 | 功能 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | 建立包含編輯器、AI 和終端機的開發版面配置 |
| `tdlm <ai> [<second_ai>]` | 為每個子目錄建立開發版面配置 |
| `tds` | 建立包含編輯器、diff 監視器、終端機和 opencode 的開發方形版面配置 |
| `tsl <count> <command>` | 建立多窗格 swarm 版面配置 |

## Ghostty 終端機

Ghostty 是你可以使用 Omarchy 選單中的 _Install > Terminal_ 安裝的 [終端機](25-terminal.md) 之一。

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 在下方新增分割 |
| `Ctrl + Shift + O` | 在旁邊新增分割 |
| `Ctrl + Alt + Arrows` | 在分割之間移動 |
| `Super + Ctrl + Shift + Arrows` | 將分割調整 10 行 |
| `Super + Ctrl + Shift + Alt + Arrows` | 將分割調整 100 行 |
| `Ctrl + Shift + T` | 新分頁  |
| `Ctrl + Shift + Arrows` | 在分頁之間移動 |
| `Alt + Numbers` | 前往特定分頁 |
| `Shift + Pg Up/Down` | 滾動歷史記錄 |
| `Ctrl + Left mouse` | 在瀏覽器中開啟連結 |

## 檔案管理員

| 快捷鍵              | 功能                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | 前往路徑                     |
| `Space`               | 預覽檔案（用方向鍵導覽） |
| `Alt + Up`       | 前往上層資料夾        |

## Neovim（搭配 lazyvim）

### 導覽

| 快捷鍵                   | 功能                        |
| ------------------------ | ------------------------------- |
| `Space`                    | 顯示指令選項            |
| `Space Space`              | 透過模糊搜尋開啟檔案      |
| `Space E`                  | 切換側邊欄                  |
| `Space G G`                | 顯示 git 控制               |
| `Space S G`                | 搜尋檔案內容             |
| `Ctrl + W W`               | 在側邊欄和編輯器之間跳轉 |
| `Ctrl + Left/right arrow`  | 變更側邊欄的大小          |
| `Shift + H`                      | 前往左邊的檔案分頁             |
| `Shift + L`                      | 前往右邊的檔案分頁            |
| `Space B D`                | 關閉檔案分頁                  |

### 在側邊欄時

| 快捷鍵                   | 功能                        |
| ------------------------ | ------------------------------- |
| `A`                        | 在上層目錄中新增檔案      |
| `Shift + A`                | 在上層目錄中新增子目錄    |
| `D`                        | 刪除反白的檔案/目錄     |
| `M`                        | 移動反白的檔案/目錄       |
| `R`                        | 重新命名反白的檔案/目錄     |
| `?`                        | 顯示所有指令的說明      |

[查看 LazyVim 設定的所有 Neovim 快捷鍵](https://www.lazyvim.org/keymaps)。

## 快速 Emoji

你可以使用 `Super + Ctrl + E` 顯示完整的 emoji 挑選器，它會將你的選擇直接輸入到你正在使用的應用程式中，或者你也可以使用這些快速存取選項。按下 `Shift + CapsLock`、放開，然後輸入接下來的兩個按鍵。

| 快捷鍵       | EM | 線索       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | 微笑      |
| `Shift + CapsLock M C` | 😂 | 哭        |
| `Shift + CapsLock M L` | 😍 | 愛       |
| `Shift + CapsLock M V` | ✌️ | 勝利    |
| `Shift + CapsLock M H` | ❤️ | 心      |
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
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | 問候 |
| `Shift + CapsLock M A` |💪 | 手臂 |
| `Shift + CapsLock M B` |🤯 | 爆炸 |

## 快速補全

| 快捷鍵       | 補全       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | 你的名字（設定時輸入的）  |
| `Shift + CapsLock Space E` | 你的電子郵件（設定時輸入的）  |

你可以透過編輯 `~/.XCompose` 新增更多你自己的內容，然後在終端機中執行 `omarchy restart xcompose`，讓變更被拾取。
