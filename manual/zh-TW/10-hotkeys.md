# 快捷鍵

這是 Omarchy 設定所有快捷鍵的參考。您不需要背誦：`Super + K` 會在畫面上顯示所有主要快捷鍵（Tmux 的用 `Super + Alt + K`，Herdr 的用 `Super + Ctrl + K`）。如果您才剛開始，先讀[視窗與工作區](08-navigation.md)。

Super 鍵就是 PC 鍵盤上的 Windows 鍵，Mac 鍵盤上則是 Command 鍵。

## 快捷鍵的配置方式

每個快捷鍵都位於一個由其修飾鍵決定的平面上，每個平面各司其職。這能讓快捷鍵彼此分明，也表示您通常能猜到某個功能位在哪裡。

| 平面 | 放在這裡的內容 | 範例 |
| --- | --- | --- |
| `Super + key` | 系統：視窗、工作區、版面配置與核心選單 | `Super + Space` Omarchy 選單、`Super + W` 關閉視窗、`Super + F` 全螢幕 |
| `Super + Shift + key` | 應用程式 | `Super + Shift + B` 瀏覽器、`Super + Shift + E` 電子郵件、`Super + Shift + N` 編輯器 |
| `Super + Ctrl + key` | 面板與系統選單 | `Super + Ctrl + A` 音訊、`Super + Ctrl + N` 網路、`Super + Ctrl + C` 擷取選單 |
| `Super + Ctrl + Alt + key` | 快速動作與提示 | `Super + Ctrl + Alt + T` 顯示時間、`Super + Ctrl + Alt + B` 電池、`Super + Ctrl + Alt + C` 螢幕截圖 |

在快捷鍵中加入 `Alt`，會得到同一功能的變體，絕不會變成毫不相關的功能：

- `Super + Shift + B` 開啟瀏覽器；`Super + Shift + Alt + B` 開啟隱私視窗
- `Super + Shift + E` 開啟電子郵件；`Super + Shift + Alt + E` 開始撰寫新郵件
- `Super + F` 進入全螢幕；`Super + Alt + F` 進入全寬
- `Super + Ctrl + C` 開啟擷取選單；`Super + Ctrl + Alt + C` 跳過選單，直接拍攝螢幕截圖

新增快捷鍵時：

1. 先依它的功能選平面，再選按鍵。
2. 不要移動現有快捷鍵來騰出位置。在正確的平面上找一個空閒的按鍵。
3. 只將 `Alt` 用於快捷鍵不加 `Alt` 時的變體。

有幾個快捷鍵違反這些規則，因為那樣更方便。`Shift` 加上方向鍵或 `Tab` 會移動或反向操作，而不是開啟應用程式，而 `Print`、媒體鍵、`Alt + Tab` 與 `Ctrl + Alt + Del` 都跟其他地方一樣運作。它們是例外，不是值得照抄的模式。

如果預設值不符合您的需求（例如您想像 Windows 上那樣用 `Super + Shift + S` 截圖），可以在 Omarchy 選單的 _Setup > Keyboard > Keybindings_ 底下重新綁定它。

## 導覽

請參閱[視窗與工作區](08-navigation.md)逐步了解這些功能。

### 選單與說明

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + Space` | Omarchy 選單（應用程式與其他所有內容） |
| `Super + Alt + Space` | 應用程式格狀清單 |
| `Super + D` | 開始或停止與 Omavoice 對話（說 "stop" 結束） |
| `Super + Escape` | 系統選單（暫停、重新啟動等） |
| `Super + Ctrl + L` | 鎖定電腦 |
| `Super + K` | 顯示所有快捷鍵 |
| `Super + Alt + K` | 顯示 tmux 快捷鍵 |
| `Super + Ctrl + K` | 顯示 herdr 快捷鍵 |
| `Super + I` | 切換輸入語言（有多種版面配置或輸入法時） |
| `Super + Shift + I` | 反向切換輸入語言 |

### 視窗與焦點

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + W` or `Super + Q` | 關閉視窗 |
| `Ctrl + Alt + Del` | 關閉所有視窗 |
| `Super + M` | 將視窗最小化至 dock |
| `Super + T` | 在平鋪／浮動之間切換視窗 |
| `Super + J` | 切換視窗位置（水平／垂直） |
| `Super + O` | 切換將視窗彈出為 sticky'n'floating |
| `Super + F` | 進入全螢幕 |
| `Super + Alt + F` | 進入全寬 |
| `Super + Ctrl + F` | 在視窗內進入全螢幕 |
| `Super + Arrow` | 將焦點移至箭頭方向的視窗，到了畫面邊緣時會跨到該側的螢幕 |
| `Super + Shift + Arrow` | 與箭頭方向的另一個視窗交換位置，包括該側螢幕上的視窗 |
| `Super + Left Mouse` | 拖動視窗 |
| `Super + Right Mouse` | 調整視窗大小 |
| `Alt + Tab` | 在目前工作區中向前循環切換視窗 |
| `Alt + Shift + Tab` | 在目前工作區中向後循環切換視窗 |

### 版面配置

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + L` | 在 dwindle、浮動與捲動版面配置之間循環切換 |
| `Super + Alt + L` | 以反向順序在版面配置之間循環切換 |

### 工作區

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + 1…9/0` | 跳至位於聚焦螢幕上的指定工作區（0 為 10） |
| `Super + Tab` | 跳至位於聚焦螢幕上的下一個工作區 |
| `Super + Shift + Tab` | 跳至位於聚焦螢幕上的上一個工作區 |
| `Super + Ctrl + Tab` | 跳至位於聚焦螢幕上的先前工作區 |
| `Super + Shift + 1…9/0` | 將視窗移至位於聚焦螢幕上的工作區 |
| `Super + Shift + Alt + 1…9/0` | 將視窗移至位於聚焦螢幕上的工作區，但不跟隨過去 |
| `Super + Scroll Wheel` | 在聚焦螢幕上的工作區之間捲動切換 |
| `Super + S` | 切換完整 scratchpad |
| `Super + Alt + S` | 將視窗移至完整 scratchpad |
| `Super + U` | 顯示或隱藏 agent 工作區，讓 agents 在不打擾您的地方工作 |
| `Super + the key above Tab` (grave on US layouts) | 切換 Quake 主控台 |
| `Super + Shift + the key above Tab` (grave on US layouts) | 將視窗移至 Quake 主控台 |

在觸控板上，三指與四指滑動可切換工作區、移動視窗，並開啟選單與 Quake 主控台；手勢請參閱[鍵盤、滑鼠與觸控板](35-keyboard-mouse-trackpad.md)。

### 螢幕與縮放

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | 將視窗移至該方向的螢幕 |
| `Super + Shift + Alt + Arrows` | 將工作區移至該方向的螢幕 |
| `Ctrl + Alt + Tab`| 在螢幕之間向前循環切換焦點 |
| `Ctrl + Alt + Shift + Tab`| 在螢幕之間向後循環切換焦點 |
| `Super + /` | 逐步向前切換螢幕縮放選項 |
| `Super + Alt + /` | 逐步向後切換螢幕縮放選項 |
| `Super + Ctrl + Z` | 放大畫面（重複按下可進一步放大） |
| `Super + Ctrl + Alt + Z` | 將畫面完全縮小 |

### 調整視窗大小

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + Minus` | 向左擴大視窗 |
| `Super + Equal` | 向左縮小視窗 |
| `Super + Shift + Minus` | 向上縮小視窗 |
| `Super + Shift + Equal` | 向下擴大視窗 |
| `Super + Alt + Minus/Equal` | 以較小步幅進行相同的大小調整 |
| `Super + Ctrl + Minus/Equal` | 以較大步幅進行相同的大小調整 |
| `Super + Alt + Home` | 儲存視窗寬度 |
| `Super + Home` | 還原已儲存的視窗寬度 |

調整大小使用的是 0 右邊的兩個按鍵，不論您的鍵盤上印的是什麼：美國鍵盤上是 `-` 和 `=`，丹麥和瑞典鍵盤上是 `+` 和 `´`，挪威鍵盤上是 `+` 和 `\`，德國鍵盤上是 `ß` 和 `´`，西班牙鍵盤上是 `'` 和 `¡`，日本（JIS）鍵盤上則是 `-` 和 `^`。`Super + K` 會依您的鍵盤印示方式列出它們。在 JIS 上，`Super + ^` 是 `Super + Equal`，而 `Super + Shift + -`（輸入 `=`）是 `Super + Shift + Minus`。螢幕縮放與密碼管理員使用 `/`；在大多數歐洲版面配置等只能用 Shift 輸入 `/` 的版面上，它們改用右 Shift 左邊的按鍵（丹麥與德國版面上是 `-`）。

### 視窗群組

| 快捷鍵 | 功能 |
| --- | --- |
| `Super + G` | 切換視窗群組 |
| `Super + Alt + G` | 將視窗移出群組 |
| `Super + Alt + Tab` | 在群組內的視窗之間循環切換 |
| `Super + Alt + Shift + Tab` | 在群組內的視窗之間向後循環切換 |
| `Super + Alt + Scroll Wheel` | 在群組內的視窗之間循環切換 |
| `Super + Alt + 1/2/3/4/5` | 跳至群組內的指定視窗 |
| `Super + Alt + Arrow` | 依箭頭方向將視窗移入群組，包括該側螢幕上的視窗 |
| `Super + Ctrl + Left/Right` | 在平鋪群組內的視窗之間移動 |

## 系統控制

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | 音訊面板    |
| `Super + Ctrl + B`           | Bluetooth 面板    |
| `Super + Ctrl + N`           | Wifi/網路面板    |
| `Super + Ctrl + D`           | 顯示器面板    |
| `Super + Ctrl + P`           | 電源面板    |
| `Super + Ctrl + X`           | Agents 面板    |
| `Super + Ctrl + Alt + D`           | 日曆面板    |
| `Super + Ctrl + Alt + E`           | 世界時鐘面板    |
| `Super + Ctrl + 1-9`           | 依位置切換工具列面板    |
| `Super + Ctrl + S` | 分享選單（透過 LocalSend） |
| `Super + Ctrl + C` | 擷取選單（螢幕截圖、錄影、色彩選擇器） |
| `Super + Ctrl + O` | 切換選單 |
| `Super + Ctrl + H` | 硬體選單 |
| `Super + Ctrl + E` | 表情符號選擇器 |
| `Super + Ctrl + .` | 轉碼媒體 |
| `Super + Shift + Ctrl + A` | 啟動您的預設 agent |
| `Power` key | 系統選單 |
| `Super + Shift + Copilot` key | Omarchy 選單 |

## 調整

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | 螢幕亮度最大 |
| `Shift + Brightness Down` | 螢幕亮度最小 |
| `Alt + Brightness Up/Down` | 精確以 1% 調整亮度 |
| `Alt + Volume Up/Down` | 精確以 1% 調整音量 |
| `Keyboard Brightness Up/Down` | 鍵盤背光變亮／變暗 |
| `Keyboard Backlight` | 循環切換鍵盤背光等級 |
| `Ctrl + Brightness Up/Down` | 鍵盤背光變亮／變暗，適用於沒有專用按鍵的鍵盤 |
| `Mic Mute` | 將麥克風靜音 |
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
| `Super + Shift + Alt + B`           | 瀏覽器（隱私／無痕）    |
| `Super + Shift + F`           | 檔案管理員    |
| `Super + Shift + Alt + F`           | 在終端機的 cwd 中開啟檔案管理員    |
| `Super + Shift + M`           | 音樂 (Spotify)    |
| `Super + Shift + Alt + M`           | 音樂 (cliamp)    |
| `Super + Shift + /`           | 密碼管理員 (1password)    |
| `Super + Shift + Q` or `Calculator` key  | 計算機 (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, once installed)    |
| `Super + Shift + T`           | 活動 (btop)    |
| `Super + Shift + N`           | 編輯器 (Plain, or your chosen default)  |
| `Super + Shift + C`           | 日曆 ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | 電子郵件 ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | 新電子郵件 ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | 通訊 (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | 通訊 (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | 通訊 (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | 寫作 (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (new post) |
| `Super + Shift + Y`           | YouTube |

在 _Setup > Keyboard > Keybindings_ 底下變更或新增快捷鍵。

在 China 版本上，無法在中國大陸使用的服務，其快捷鍵會改前往當地替代服務：`Super + Shift + A` 開啟 DeepSeek，`Super + Shift + Alt + A` 開啟 Qwen，`Super + Shift + Y` 開啟 Bilibili，`Super + Shift + S` 開啟 Amap，`Super + Shift + X` 開啟 Weibo。Spotify、Signal、HEY、WhatsApp、Google Messages 與 Google Photos 的快捷鍵在該版本中未綁定。

## 通用剪貼簿

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + A`           | 在支援 `Ctrl + A` 的應用程式中全選    |
| `Super + C`           | 複製    |
| `Super + X`           | 剪下（終端機中除外）    |
| `Super + V`           | 貼上    |
| `Super + Ctrl + V`           | 剪貼簿管理員    |

這些在所有地方都能使用，包括終端機。請參閱[剪貼簿](11-unified-clipboard-history.md)。

## 擷取

| 快捷鍵              | 功能                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | 螢幕截圖                      |
| `Super + Ctrl + Alt + C`            | 螢幕截圖（相同的擷取方式，適用於沒有 Print Screen 鍵的鍵盤） |
| `Super + Ctrl + C` | 擷取選單 |
| `Alt + Print Screen`            | 螢幕錄影                     |
| `Super + Shift + Ctrl + Alt + C` | 無音訊螢幕錄影，跳過選單（再按一次停止） |
| `Super + Print Screen` | 色彩選擇器 |
| `Super + Ctrl + Print Screen` | 將文字擷取至剪貼簿 |
| `Super + Alt + [` | 錄影時縮小 webcam 浮框 |
| `Super + Alt + ]` | 錄影時放大 webcam 浮框 |
| `Alt + Shift + L` | 從 webapp 或瀏覽器複製目前 URL |
| `Alt + Shift + D` | 將目前頁面上的影片下載至 `~/Videos` |
| `Alt + Space` | 開始／停止聽寫（需要 _Setup > Defaults > Dictation_） |
| `Right Alt` | 按住以聽寫（需要 _Setup > Defaults > Dictation_） |

進行螢幕錄影時，快捷鍵會先詢問您想使用哪種音訊，然後開始錄影。再按一次即可停止。詳情請參閱[螢幕截圖與錄影](14-screenshots-recording.md)。

所有擷取選項也可在 Omarchy 選單（`Super + Space`）的 _Trigger > Capture_ 底下存取。

## 通知

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + ,` | 對最新通知進行操作：開啟它或按下它唯一的按鈕、從它的選項中選擇，或在它沒有任何按鈕時關閉它  |
| `Super + Shift + ,` | 關閉所有通知 |
| `Super + Ctrl + ,` | 以鍵盤控制通知  |
| `Super + Alt + ,` | 關閉最新通知  |
| `Super + Shift + Alt + ,` | 開啟通知記錄  |
| `Super + Ctrl + Alt + ,` | 切換通知靜音  |

## 樣式

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 選擇新主題（也可用 `Super + Ctrl + Shift + Space`） |
| `Super + Ctrl + W` | 選擇主題背景（也可用 `Super + Ctrl + Space`） |
| `Super + Backspace` | 切換視窗透明度 |
| `Super + Ctrl + Backspace` | 切換單一視窗正方形比例 |

使用 Omarchy 選單中的 _Appearance > Background > Install_ 新增您自己的背景圖片。

所有樣式選項也可在 Omarchy 選單（`Super + Space`）的 _Appearance_ 底下存取。

## 切換

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | 切換閒置時鎖定 |
| `Super + Ctrl + Delete` | 切換筆電顯示器開啟／關閉 |
| `Super + Ctrl + Alt + Delete` | 切換筆電顯示器鏡像 |
| `Super + Shift + Space` | 切換頂部工具列  |
| `Shift + Play` | 切換至下一個媒體來源 |
| `Super + Shift + Backspace` | 切換視窗間隙 |
| `Super + Ctrl + Alt + F` | 切換全螢幕桌面（頂部工具列 + 視窗間隙） |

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

大多數 Tmux 快捷鍵都以 prefix 鍵開始：按下它，放開，然後再按後面的按鍵。prefix 是 `Ctrl + Space`（`Ctrl + B` 也可以）。您可以在 `~/.config/tmux/tmux.conf` 中變更這些快捷鍵。Tmux 是什麼，請參閱[終端機](25-terminal.md#tmux)。

### 面板

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Prefix + v` | 在旁邊分割面板（垂直） |
| `Prefix + h` | 在下方分割面板（水平） |
| `Prefix + x` | 關閉面板 |
| `Prefix + z` | 切換面板縮放（全螢幕） |
| `Alt + Return` | 在下方分割面板（無需 prefix） |
| `Alt + Shift + Return` | 在旁邊分割面板（無需 prefix） |
| `Alt + Escape` | 關閉面板（無需 prefix） |
| `Ctrl + Alt + Arrows` | 在面板之間移動 |
| `Ctrl + Alt + Shift + Arrows` | 調整面板大小 |

### 視窗

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Prefix + c` | 新視窗 |
| `Prefix + k` | 關閉視窗 |
| `Prefix + r` | 重新命名視窗 |
| `Alt + 1-9` | 前往指定視窗 |
| `Alt + Arrow Left/Right` | 在視窗之間移動 |
| `Alt + Shift + Arrow Left/Right` | 將視窗向左／向右移動 |

### 工作階段

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Prefix + C` | 新工作階段 |
| `Prefix + K` | 關閉工作階段 |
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

### Tmux 版面配置函式

這些函式必須在 Tmux 工作階段內執行。每個函式的樣貌請參閱[Tmux 版面配置函式](25-terminal.md#tmux-layout-functions)。

| 指令 | 功能 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | 以編輯器、AI 與終端機建立開發版面配置 |
| `tdlm <ai> [<second_ai>]` | 依各子目錄建立開發版面配置 |
| `tds` | 以編輯器、diff 監看器、終端機與 opencode 建立開發方形版面配置 |
| `tsl <count> <command>` | 建立多面板 swarm 版面配置 |

## Ghostty Terminal

Ghostty 是您可使用 Omarchy 選單中的 _Install > Terminal_ 安裝的[終端機](25-terminal.md)之一。

| 快捷鍵                  | 功能              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 在下方新增分割 |
| `Ctrl + Shift + O` | 在旁邊新增分割 |
| `Ctrl + Alt + Arrows` | 在分割之間移動 |
| `Super + Ctrl + Shift + Arrows` | 將分割調整 10 行 |
| `Super + Ctrl + Shift + Alt + Arrows` | 將分割調整 100 行 |
| `Ctrl + Shift + T` | 新分頁  |
| `Ctrl + Shift + Arrows` | 在分頁之間移動 |
| `Alt + Numbers` | 前往指定分頁 |
| `Shift + Pg Up/Down` | 捲動記錄 |
| `Ctrl + Left mouse` | 在瀏覽器中開啟連結 |

## File Manager

| 快捷鍵              | 功能                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | 前往路徑                     |
| `Space`               | 預覽檔案（以方向鍵導覽） |
| `Alt + Up`       | 向上前往上層資料夾        |

## Neovim (w/ lazyvim)

### 導覽

| 快捷鍵                   | 功能                        |
| ------------------------ | ------------------------------- |
| `Space`                    | 顯示指令選項            |
| `Space Space`              | 透過模糊搜尋開啟檔案      |
| `Space E`                  | 切換側邊欄                  |
| `Space G G`                | 顯示 git 控制               |
| `Space S G`                | 搜尋檔案內容             |
| `Ctrl + W W`               | 在側邊欄與編輯器之間跳轉 |
| `Ctrl + Left/right arrow`  | 變更側邊欄大小          |
| `Shift + H`                      | 前往左側檔案分頁             |
| `Shift + L`                      | 前往右側檔案分頁            |
| `Space B D`                | 關閉檔案分頁                  |

### 在側邊欄中時

| 快捷鍵                   | 功能                        |
| ------------------------ | ------------------------------- |
| `A`                        | 在上層目錄新增檔案      |
| `Shift + A`                | 在上層目錄新增子目錄    |
| `D`                        | 刪除反白的檔案／目錄     |
| `M`                        | 移動反白的檔案／目錄       |
| `R`                        | 重新命名反白的檔案／目錄     |
| `?`                        | 顯示所有指令的說明      |

[查看 LazyVim 設定的所有 Neovim 快捷鍵](https://www.lazyvim.org/keymaps)。

## 快速 Emojis

您可使用 `Super + Ctrl + E` 顯示完整的 emoji 選擇器，它會將您選的符號直接輸入到您正在使用的應用程式中，或者您可使用這些快速存取選項。按下 `Shift + CapsLock`，放開，然後輸入接下來的兩個按鍵。

| 快捷鍵       | EM | 提示       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | 微笑      |
| `Shift + CapsLock M C` | 😂 | 哭        |
| `Shift + CapsLock M L` | 😍 | 愛       |
| `Shift + CapsLock M V` | ✌️ | 勝利    |
| `Shift + CapsLock M H` | ❤️ | 愛心      |
| `Shift + CapsLock M Y` | 👍 | 好        |
| `Shift + CapsLock M N` | 👎 | 不好         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | 許願       |
| `Shift + CapsLock M R` | 🤘 | 搖滾       |
| `Shift + CapsLock M K` | 😘 | 親吻       |
| `Shift + CapsLock M E` | 🙄 | 翻白眼    |
| `Shift + CapsLock M I` | 😉 | 眨眼       |
| `Shift + CapsLock M P` | 🙏 | 祈禱 |
| `Shift + CapsLock M D` | 🤤 | 流口水      |
| `Shift + CapsLock M M` | 💰 | 金錢      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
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
| `Shift + CapsLock Space N` | 您的姓名（依設定時所輸入）  |
| `Shift + CapsLock Space E` | 您的電子郵件（依設定時所輸入）  |

您可透過編輯 `~/.XCompose` 新增更多自己的補全，然後在終端機中執行 `omarchy restart xcompose`，讓變更被採用。
