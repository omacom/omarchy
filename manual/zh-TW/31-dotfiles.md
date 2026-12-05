# Dotfiles

Omarchy 主要透過所謂的 dotfiles 進行設定，這些檔案位於 `~/.config`。這些被視為你的檔案，供你自行變更。位於 `/usr/share/omarchy` 的檔案屬於 Omarchy 本身，你不應該去動那些檔案。如果你需要變更 `/usr/share/omarchy` 中的任何內容，你應該改在 `~/.config` 中覆寫該值。

主要設定可以直接從 Omarchy 選單（`Super + Space`）編輯，像是 _設定 > 鍵盤 > 按鍵綁定_、_設定 > 輸入_ 以及 _設定 > 設定 > [file]_。當你用這種方式操作時，任何在設定編輯後需要重新啟動的程序，都會在你關閉編輯器後自動重新啟動（新安裝預設為 Plain，4.6 之前安裝的機器為 Neovim；可透過 _設定 > 預設值 > 編輯器_ 變更）。

以下是 `~/.config` 中的主要檔案清單，以及它們各自控制的內容：

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | 主要的 Hyprland 設定。載入 Omarchy 預設值以及你下方的覆寫檔案。[深入瞭解 Hyprland 設定](https://wiki.hypr.land/Configuring/)。  |
| `~/.config/hypr/bindings.lua` | 你自己的按鍵綁定，以及對預設值的覆寫。 |
| `~/.config/hypr/monitors.lua` | 顯示器面板未涵蓋的顯示器設定，例如旋轉、額外模式，或讓某台顯示器保持關閉。 |
| `~/.config/hypr/input.lua` | 控制你的鍵盤配置、滑鼠和觸控板設定。 |
| `~/.config/hypr/looknfeel.lua` | 控制間距、邊框、動畫，以及其餘外觀。 |
| `~/.config/hypr/autostart.lua` | 控制隨工作階段啟動的額外程序。 |
| `~/.config/omarchy/shell.json` | 控制 Omarchy shell：狀態列位置、版面配置和小工具，以及螢幕保護程式、鎖定和閒置時間。 |
| `~/.config/foot/foot.ini` | 控制你的終端機（foot 是預設值）。 |
| `~/.XCompose` | 定義你快速存取的 emoji 和姓名/電子郵件自動完成。變更後務必執行 `omarchy-restart-xcompose`。 |

如果你最終做了很多變更來調整你自己的設定，最好備份所有這些 dotfiles。[Stow 是很好的做法](https://www.youtube.com/watch?v=NoFiYOqnC4o)。

### 讓你自己的應用程式隨工作階段啟動

如果你希望某個東西在每次登入時都執行——同步常駐程式、聊天應用程式、你自己的指令碼——把它放進 `~/.config/hypr/autostart.lua`：

```lua
o.launch_on_start("my-service")
```

這會將該命令作為工作階段的一部分啟動，因此當你再次登出時，它會被妥善清理。

### 在系統事件時執行指令碼

Omarchy 會在少數幾個時刻觸發 hook，你可以把你自己的指令碼掛在上面。它們位於 `~/.config/omarchy/hooks/<event>.d/`，每個事件一個目錄，其中每個不以 `.sample` 結尾的檔案都會在事件發生時以 bash 執行：

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | 桌面剛啟動後 |
| `post-update` | 在 `omarchy update` 接近尾聲時，在套件、遷移和服務重新啟動之後，在 mise 工具更新之前 |
| `pre-refresh-pacman` | 在 `omarchy refresh pacman` 重新同步套件設定後，在它更新套件之前；頻道切換會在同一個 refresh 步驟中執行它 |
| `theme-set` | 主題變更後（主題名稱在 `$1`） |
| `font-set` | 字型變更後（字型名稱在 `$1`） |
| `battery-low` | 電池電量不足時（百分比在 `$1`） |

`pre-refresh-pacman` hook 是自訂儲存庫或 `IgnorePkg` 行應該放的地方，因為它會在套件交易之前執行。兩者都以你的使用者身分執行。`post-update` 會在 `omarchy update` 的 sudo 授權仍有效時執行，因此使用 `sudo` 的 hook 不會再次要求你輸入密碼；`pre-refresh-pacman` 則在 `omarchy refresh pacman` 本身用過 sudo 之後立即執行。

這些目錄中每個都已經有一個 `.sample` 檔案，展示 hook 的形式——把名稱中的 `.sample` 去掉就能讓它生效。若要安裝你寫在其他地方的指令碼，請使用 `omarchy hook install post-boot ~/my-hook`，它會把指令碼複製進去並使其可執行。

### 新增你自己的選單項目

Omarchy 選單（`Super + Space`）可以透過編輯 `~/.config/omarchy/extensions/omarchy-menu.jsonc`，以你自己的列來擴充。項目以帶點的 id 為鍵，而 id 決定它們在樹狀結構中的位置，因此 `personal` 會出現在根選單上，`personal.notes` 則會出現在它裡面：

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

重複使用現有的 id，你就會覆寫該列，而不是新增一列。該檔案隨附了所有可用欄位，並以註解形式記錄說明。

### 新增你自己的 shell 匯出變數、函式和別名

Omarchy 隨附了一堆順手的別名和實用的函式，但想要新增你自己的也很常見。你應該在 `~/.bashrc` 中新增別名、函式和匯出變數。這個檔案在更新時不會被覆寫。如果你想變更任何 Omarchy 預設值，你也可以安全地在這裡新增。

### 為桌面設定環境變數

桌面工作階段的匯出變數屬於 `~/.config/uwsm/env.d/`。這些檔案會在你的桌面啟動前執行，因此 shell 錯誤可能會把你送回登入畫面。編輯它們時，請保持一個可用的終端機開啟。若要停用某個覆寫，請把它移出 `env.d`。如果某項變更導致無法登入，請參閱[登入復原](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen)。

### 變更 Omarchy 內部檔案

聽著，這是你的電腦。你可以對它做任何你想做的事，但我建議不要直接變更 `/usr/share/omarchy` 中的檔案。它們屬於 Omarchy pacman 套件，因此你的變更在下一次更新時就會被覆寫。你最好改在 `~/.config/*` 資料夾中覆寫任何你不喜歡的預設值。

你幾乎可以透過這種方式變更所有東西，像是預設按鍵綁定。只需編輯 `~/.config/hypr/bindings.lua`，例如把 [Obsidian](https://obsidian.md/) 換成 [Joplin](https://joplinapp.org/)（使用 `omarchy-pkg-add joplin-bin` 安裝）：

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` 會先移除現有的綁定，再新增其替代綁定。它接受與 `o.bind` 相同的參數，包括啟動輔助函式和綁定選項。使用 `o.bind` 新增綁定，或使用 `hl.unbind` 移除綁定而不取代它。

如果你堅持要動 Omarchy 內部檔案，請透過 _更新 > 頻道 > Dev_ 切換到 dev channel。那會把 Omarchy 連結到位於 `~/omarchy` 的原始碼 git checkout，你可以自由地隨心所欲變更。這裡沒人會告訴你該怎麼做！

### 重置任何變更

如果你最終把設定弄得一團糟，你隨時可以透過 Omarchy 選單中的 _更新 > 設定_ 將它們還原為預設值。或者執行 `omarchy reinstall configs` 來重置所有內容。
