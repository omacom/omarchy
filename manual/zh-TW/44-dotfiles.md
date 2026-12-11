# 設定檔 (Dotfiles)

Omarchy 幾乎所有東西都設定在純文字檔案中，而變更你的設定就意味著編輯其中一個檔案。在 Linux 上這些檔案稱為 dotfiles，因為它們位於名稱以點開頭的隱藏資料夾中。有兩個地方需要知道：

- `~/.config` 存放你的檔案，供你變更。更新不會動它們，除非在極少數情況下，更新必須把某個設定還原為原始版本，而那時你的版本會以 `.bak.<timestamp>` 檔案的形式保存在它旁邊。
- `/usr/share/omarchy` 存放 Omarchy 自己的預設值。不要編輯這些：它們屬於 Omarchy 套件，所以你的變更在下次更新時就會被直接覆寫。若要變更預設值，請改在 `~/.config` 中覆寫它的值。

最簡單的入口是 Omarchy 選單 (`Super + Space`)：_Setup > Keyboard > Keybindings_、_Setup > Input_ 和 _Setup > Config > [file]_ 會在你的編輯器中開啟主要的設定檔（新安裝為 Plain，在 4.6 之前安裝的機器上為 Neovim；在 _Setup > Defaults > Editor_ 下變更它）。當你以這種方式編輯檔案時，任何需要重新啟動的東西都會在你關閉編輯器時為你重新啟動。

### 主要檔案

| 檔案 | 用途 |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | 主要的 Hyprland 設定檔。載入 Omarchy 預設值，以及下方你的覆寫檔案。[深入瞭解 Hyprland 設定](https://wiki.hypr.land/Configuring/)。 |
| `~/.config/hypr/bindings.lua` | 你自己的快捷鍵，以及對預設值的覆寫。 |
| `~/.config/hypr/monitors.lua` | 顯示器面板未涵蓋的顯示器設定，例如旋轉、額外模式，或讓某台顯示器保持關閉。 |
| `~/.config/hypr/input.lua` | 控制你的鍵盤配置、滑鼠和觸控板設定。 |
| `~/.config/hypr/looknfeel.lua` | 控制間距、邊框、動畫，以及外觀的其餘部分。 |
| `~/.config/hypr/autostart.lua` | 控制隨工作階段啟動的額外程序。 |
| `~/.config/omarchy/shell.json` | 控制 Omarchy shell：列的位置、版面配置與小工具，再加上螢幕保護程式、鎖定和閒置計時。 |
| `~/.config/foot/foot.ini` | 控制你的終端機（foot 是預設值）。 |
| `~/.XCompose` | 定義你的快速取用表情符號和姓名/電子郵件自動完成。變更後務必執行 `omarchy restart xcompose`。 |

如果你最終對自己的設定做了很多變更，最好備份所有這些 dotfiles。[Stow 是個很好的做法](https://www.youtube.com/watch?v=NoFiYOqnC4o)。

### 重置為預設值

如果你把設定搞得一團亂，有三個層級的復原方式，從輕微到徹底：

| 對象 | 做法 | 作用 |
| --- | --- | --- |
| 一個設定檔 | Omarchy 選單中的 _Update > Config_ | 把你選取的設定檔重置為 Omarchy 的預設值 |
| 所有設定檔 | `omarchy reinstall configs` | 把每個設定檔都重置為預設值 |
| 設定檔和套件 | `omarchy reinstall` | 重新安裝所有預設的 Omarchy 套件，讓你回到 stable 頻道（Apple Silicon 上為 edge），降級任何太新的套件，並重置所有設定檔 |

這三種方式都會覆寫它們所重置的設定中你自己的變更，所以請先複製任何你想保留的內容。

如果問題是更新造成的，而不是你自己的編輯造成的，請改用[回復到某個快照](48-system-snapshots.md)。

### 變更快捷鍵

你可以從 `~/.config` 變更幾乎每個預設值，例如預設快捷鍵。編輯 `~/.config/hypr/bindings.lua`，例如把 [Obsidian](https://obsidian.md/) 換成 [Joplin](https://joplinapp.org/)（使用 `omarchy pkg add joplin-bin` 安裝）：

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` 會先移除既有的綁定，再加入它的替代綁定。它接受與 `o.bind` 相同的參數，包括啟動輔助函式和綁定選項。使用 `o.bind` 新增綁定，或使用 `hl.unbind` 移除綁定而不加以取代。

### 讓自己的應用程式隨工作階段啟動

如果你希望某個東西在每次登入時都執行，例如同步守護程序、聊天應用程式或你自己的腳本，請把它放在 `~/.config/hypr/autostart.lua`：

```lua
o.launch_on_start("my-service")
```

這會把該命令作為工作階段的一部分啟動，因此當你再次登出時，它會被妥善清理。

### 新增自己的 shell 匯出變數、函式和別名

Omarchy 附帶了一堆符合人體工學的別名和實用的函式，但想要新增自己的也很常見。在 `~/.bashrc` 中新增別名、函式和匯出變數。這個檔案在更新時不會被覆寫。如果你想變更任何 Omarchy 預設值，也可以安心在這裡進行。

### 為桌面設定環境變數

整個桌面都應該看得到、而不只是你的終端機的變數，屬於 `~/.config/uwsm/env.d/` 下的檔案（UWSM 是啟動桌面的工作階段管理程式）。這些檔案會在你的桌面啟動之前執行，所以其中一個檔案裡的 shell 錯誤可能會把你送回登入畫面。編輯它們時請保持一個可運作的終端機開啟。若要停用某個覆寫，請把它移出 `env.d`。如果某項變更導致無法登入，請參閱[登入復原](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen)。

### 新增自己的選單項目

Omarchy 選單 (`Super + Space`) 可以透過編輯 `~/.config/omarchy/extensions/omarchy-menu.jsonc`，以你自己的列加以擴充。項目以點分 id 為鍵，而 id 決定它們在樹狀結構中的位置，所以 `personal` 會出現在根選單上，而 `personal.notes` 則會出現在它裡面：

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

重用既有的 id，你就會覆寫該列，而不是新增一列。該檔案附帶了所有可用欄位，並以註解形式記錄說明。

### 在系統事件時執行腳本

Omarchy 會在少數幾個時刻觸發 hooks，你可以把自己的腳本掛在上面。它們位於 `~/.config/omarchy/hooks/<event>.d/`，每個事件一個目錄，而其中每個不以 `.sample` 結尾的檔案，都會在事件發生時以 bash、作為你的使用者執行：

| 事件 | 何時執行 |
| ----- | ------------ |
| `post-boot` | 桌面啟動之後立刻 |
| `post-update` | 在 `omarchy update` 接近結束時，在套件、遷移和服務重新啟動之後，在 mise 工具更新之前 |
| `pre-refresh-pacman` | 在 `omarchy refresh pacman` 重新同步套件設定之後、在它更新套件之前；切換頻道會在同一個 refresh 步驟中執行它 |
| `theme-set` | 主題變更之後（主題名稱在 `$1`） |
| `font-set` | 字型變更之後（字型名稱在 `$1`） |
| `battery-low` | 當電池電量偏低時（百分比在 `$1`） |

這些目錄中的每一個都已經有一個 `.sample` 檔案，展示 hook 的形式。把名稱中的 `.sample` 去掉就可以讓它開始運作。若要安裝你在其他地方寫好的腳本，請使用 `omarchy hook install post-boot ~/my-hook`，它會把腳本複製進去並讓它可執行。

關於套件 hooks 的兩點說明：

- `pre-refresh-pacman` 是放自訂套件庫或 `IgnorePkg` 行的地方，因為它在套件交易之前執行。
- 使用 `sudo` 的 hook 不會再次要求你輸入密碼：`post-update` 會在 `omarchy update` 的 sudo 授權仍有效時執行，而 `pre-refresh-pacman` 則在 `omarchy refresh pacman` 自己剛使用過 sudo 之後執行。

### 改造 Omarchy 本身

聽著，這是你的電腦。你想用它做什麼都可以。但如果你堅持要變更 Omarchy 的內部檔案，不要編輯 `/usr/share/omarchy`。改為透過 _Update > Channel > Dev_ 切換到 dev 頻道。那會把 Omarchy 連結到位於 `~/omarchy` 的原始碼 git checkout，你可以隨心所欲地變更它。這裡沒人能對你指手畫腳！
