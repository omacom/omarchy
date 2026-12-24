# 設定檔案（Dotfiles）

Omarchy 的幾乎所有設定都放在純文字檔案中，而要變更你的設定，就是編輯其中一個檔案。在 Linux 上，這些檔案稱為 dotfiles，因為它們位於名稱以點開頭的隱藏資料夾中。有兩個地方需要知道：

- `~/.config` 存放你的檔案，供你進行變更。更新不會動這些檔案，除非在極少數情況下，更新必須把某個設定還原為原始版本；這時你的版本會以 `.bak.<timestamp>` 檔案的形式保留在它旁邊。
- `/usr/share/omarchy` 存放 Omarchy 自己的預設值。不要編輯這些檔案：它們屬於 Omarchy 套件，所以你的變更在下次更新時就會直接被覆寫。若要變更某個預設值，請改在 `~/.config` 中覆寫它的值。

最簡單的進入方式是透過 Omarchy 選單（`Super + Space`）：_設定 > 鍵盤 > 按鍵綁定_、_設定 > 輸入_，以及 _設定 > 設定 > [file]_，會在你的編輯器中開啟主要設定檔（新安裝使用 Plain，4.6 之前安裝的機器使用 Neovim；可在 _設定 > 預設值 > 編輯器_ 下變更）。當你以這種方式編輯檔案時，任何需要重新啟動的項目，都會在你關閉編輯器時自動為你重新啟動。

### 主要檔案

| 檔案 | 用途 |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | 主要的 Hyprland 設定檔。會載入 Omarchy 預設值，以及下方你的覆寫檔案。[進一步了解 Hyprland 設定](https://wiki.hypr.land/Configuring/)。 |
| `~/.config/hypr/bindings.lua` | 你自己的快速鍵，以及對預設值的覆寫。 |
| `~/.config/hypr/monitors.lua` | 螢幕面板未涵蓋的螢幕設定，例如旋轉、額外模式，或讓某台螢幕保持關閉。 |
| `~/.config/hypr/input.lua` | 控制你的鍵盤配置、滑鼠和觸控板設定。 |
| `~/.config/hypr/looknfeel.lua` | 控制間隙、邊框、動畫，以及其他外觀項目。 |
| `~/.config/hypr/autostart.lua` | 控制隨工作階段一同啟動的額外程序。 |
| `~/.config/omarchy/shell.json` | 控制 Omarchy shell：列的位置、版面配置和小工具，以及螢幕保護程式、鎖定和閒置時間。 |
| `~/.config/foot/foot.ini` | 控制你的終端機（預設為 foot）。 |
| `~/.XCompose` | 定義你的快速存取表情符號，以及姓名和電子郵件自動完成。變更後，請務必執行 `omarchy restart xcompose`。 |

如果你最後對自己的設定做了很多變更，最好備份所有這些 dotfiles。[Stow 是很好的做法](https://www.youtube.com/watch?v=NoFiYOqnC4o)。

### 重設為預設值

如果你把自己的設定弄得一團亂，有三個層級的復原方式，從溫和到激烈：

| 項目 | 做法 | 作用 |
| --- | --- | --- |
| 單一設定 | Omarchy 選單中的 _更新 > 設定_ | 將你選取的設定重設為 Omarchy 預設值 |
| 所有設定 | `omarchy reinstall configs` | 將每個設定都重設為預設值 |
| 設定和套件 | `omarchy reinstall` | 重新安裝所有預設的 Omarchy 套件，將你切換到穩定頻道（Apple Silicon 上為 edge），降級任何版本太新的套件，並重設所有設定檔案 |

這三種方式都會覆寫它們所重設的設定中你自己的變更，所以請先複製任何你想保留的內容。

如果問題來自更新，而不是你自己的編輯，請改用[還原到快照](48-system-snapshots.md)。

### 變更快速鍵

你幾乎可以從 `~/.config` 變更每一項預設值，例如預設快速鍵。舉例來說，編輯 `~/.config/hypr/bindings.lua`，把 [Obsidian](https://obsidian.md/) 換成 [Joplin](https://joplinapp.org/)（以 `omarchy pkg add joplin-bin` 安裝）：

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` 會先移除現有綁定，再加入它的替代綁定。它接受與 `o.bind` 相同的參數，包括啟動輔助函式和綁定選項。使用 `o.bind` 新增綁定，或使用 `hl.unbind` 移除某個綁定而不以其他綁定取代它。

### 讓你自己的應用程式隨工作階段啟動

如果你希望某個東西在每次登入時執行，例如同步守護程序、聊天應用程式，或你自己的指令碼，請把它放進 `~/.config/hypr/autostart.lua`：

```lua
o.launch_on_start("my-service")
```

這樣會把該命令作為工作階段的一部分啟動，所以當你再次登出時，它會被妥善清除。

### 新增你自己的 shell 匯出變數、函式和別名

Omarchy 附帶了一堆好用的別名和實用的函式，但想要新增自己的也很常見。在 `~/.bashrc` 中新增別名、函式和匯出變數。這個檔案不會在更新時被覆寫。如果你想變更任何 Omarchy 預設值，也可以安心在這裡進行。

### 為桌面設定環境變數

整個桌面都應該看得到的變數，包括圖形應用程式所用的變數，應放在 `~/.config/uwsm/env.d/` 下的檔案中。Omarchy 工作階段輔助程式會在啟動 Hyprland 之前讀取這些 Bash 檔案。編輯它們時，請保持一個可用的終端機開啟。若要停用某個覆寫，請把它移出 `env.d`。如果某項變更讓你無法登入，請參閱[登入復原](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen)。

### 新增你自己的選單項目

你可以透過編輯 `~/.config/omarchy/extensions/omarchy-menu.jsonc`，擴充 Omarchy 選單（`Super + Space`）。項目以帶點的 id 為鍵，而 id 決定了它們在樹狀結構中的位置，因此 `personal` 會出現在根選單上，而 `personal.notes` 會出現在它裡面：

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

重複使用現有的 id，你就會覆寫該列，而不是新增一列。該檔案附帶了所有可用欄位，並以註解形式記錄了它們。

### 在系統事件時執行指令碼

Omarchy 會在少數幾個時機觸發 hook，你可以把你自己的指令碼掛在上面。它們位於 `~/.config/omarchy/hooks/<event>.d/`，每個事件一個目錄；當事件發生時，其中每個不以 `.sample` 結尾的檔案，都會以你的使用者身分透過 bash 執行：

| 事件 | 執行時機 |
| ----- | ------------ |
| `post-boot` | 桌面剛啟動後 |
| `post-update` | 在 `omarchy update` 即將結束時，在套件、遷移和服務重新啟動之後，在 mise 工具更新之前 |
| `pre-refresh-pacman` | 在 `omarchy refresh pacman` 重新同步套件設定之後，在它更新套件之前；切換頻道時會在同一個重新整理步驟中執行它 |
| `theme-set` | 主題變更後（主題名稱位於 `$1`） |
| `font-set` | 字型變更後（字型名稱位於 `$1`） |
| `battery-low` | 電池電量不足時（百分比位於 `$1`） |

這些目錄中每個都已經有一個 `.sample` 檔案，展示了 hook 的形式。把名稱中的 `.sample` 去掉，就能讓它開始運作。若要安裝你在其他地方寫好的指令碼，請使用 `omarchy hook install post-boot ~/my-hook`，它會把指令碼複製進去，並使其可執行。

關於套件 hook 的兩點注意事項：

- `pre-refresh-pacman` 是放置自訂套件庫或 `IgnorePkg` 行的地方，因為它在套件交易之前執行。
- 使用 `sudo` 的 hook 不會再次要求你輸入密碼：`post-update` 會在 `omarchy update` 的 sudo 授權仍然有效時執行，而 `pre-refresh-pacman` 則在 `omarchy refresh pacman` 剛使用過 sudo 本身之後執行。

### 改造 Omarchy 本身

聽著，這是你的電腦。你想用它做什麼都可以。但如果你堅持要變更 Omarchy 的內部檔案，不要編輯 `/usr/share/omarchy`。改為透過 _更新 > 頻道 > Dev_ 切換到 dev 頻道。這會把 Omarchy 連結到 `~/omarchy` 中原始碼的 git checkout，你可以隨心所欲地變更它。這裡沒有人會告訴你該怎麼做！
