# 設定檔案（Dotfiles）

Omarchy 幾乎所有設定都放在純文字檔案裡，要調整你的系統，就是去編輯其中一個檔案。在 Linux 上，這些檔案稱為 dotfiles，因為它們位於名稱以點開頭的隱藏資料夾中。你需要知道兩個位置：

- `~/.config` 存放你的檔案，供你自行修改。更新不會動到這些檔案，只有在極少數情況下，更新必須將某個設定還原成原始版本，這時你的版本會以 `.bak.<timestamp>` 檔案的形式保留在旁邊。
- `/usr/share/omarchy` 存放 Omarchy 自己的預設值。不要編輯這裡的檔案：它們屬於 Omarchy 套件，你的變更在下次更新時就會直接被覆寫。若要變更某個預設值，請改在 `~/.config` 中覆寫它的值。

最簡單的進入方式是 Omarchy 選單（`Super + Space`）：_Setup > Keyboard > Keybindings_、_Setup > Hardware > Input_ 以及 _Setup > Config > [file]_ 會在你的編輯器中開啟重要設定（新安裝的系統是 Plain，4.6 之前安裝的機器是 Neovim；可在 _Setup > Defaults > Editor_ 底下變更）。以這種方式編輯檔案時，任何需要重新啟動的東西，都會在你關閉編輯器時為你重新啟動。

### 重要檔案

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | 主要的 Hyprland 設定。會載入 Omarchy 預設值，以及你下面這些覆寫檔案。[深入了解 Hyprland 設定](https://wiki.hypr.land/Configuring/)。  |
| `~/.config/hypr/bindings.lua` | 你自己的快速鍵，以及對預設值的覆寫。 |
| `~/.config/hypr/monitors.lua` | 螢幕面板沒有涵蓋的螢幕設定，例如旋轉、額外模式，或讓某台螢幕保持關閉。 |
| `~/.config/hypr/input.lua` | 控制你的鍵盤配置、滑鼠和觸控板設定。 |
| `~/.config/hypr/looknfeel.lua` | 控制間距、邊框、動畫，以及外觀的其餘部分。 |
| `~/.config/hypr/autostart.lua` | 控制隨工作階段啟動的額外程序。 |
| `~/.config/omarchy/shell.json` | 控制 Omarchy shell：列的位置、版面配置和小工具，以及螢幕保護程式、鎖定和閒置計時。 |
| `~/.config/foot/foot.ini` | 控制你的終端機（foot 是預設值）。 |
| `~/.XCompose` | 定義你的快速取用 emoji，以及姓名／電子郵件自動完成。變更後務必執行 `omarchy restart xcompose`。 |

如果你最後對自己的系統做了很多調整，最好備份所有這些 dotfiles。[Stow 是個很好的做法](https://www.youtube.com/watch?v=NoFiYOqnC4o)。

### 重設回預設值

如果你把自己的設定搞得一團亂，有三個層級的復原方式，從輕微到徹底：

| What | How | What it does |
| --- | --- | --- |
| 單一設定 | Omarchy 選單中的 _Update > Config_ | 將你選取的設定重設為 Omarchy 的預設值 |
| 所有設定 | `omarchy reinstall configs` | 將每個設定重設為預設值 |
| 設定和套件 | `omarchy reinstall` | 重新安裝所有預設的 Omarchy 套件，將你切換到 stable 通道（Apple Silicon 上是 edge），降級任何太新的套件，並重設所有設定檔案 |

這三種方式都會覆寫它們所重設的設定中你自己的變更，所以請先複製任何你想保留的內容。

如果問題是更新造成的，而不是你自己的編輯所致，請改為[回復到快照](48-system-snapshots.md)。

### 變更快速鍵

你可以從 `~/.config` 變更幾乎所有預設值，例如預設快速鍵。編輯 `~/.config/hypr/bindings.lua`，比方說，將 [Obsidian](https://obsidian.md/) 換成 [Joplin](https://joplinapp.org/)（用 `omarchy pkg add joplin-bin` 安裝）：

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` 會先移除既有的綁定，再加入替代綁定。它接受與 `o.bind` 相同的參數，包括啟動輔助函式和綁定選項。使用 `o.bind` 新增綁定，或使用 `hl.unbind` 移除某個綁定而不以其他綁定取代。

### 隨工作階段啟動你自己的應用程式

如果你希望某個東西在每次登入時執行，例如同步精靈、聊天應用程式，或你自己的指令碼，請將它放在 `~/.config/hypr/autostart.lua` 中：

```lua
o.launch_on_start("my-service")
```

這樣會將該指令作為工作階段的一部分啟動，所以當你再次登出時，它會被妥善清理。

### 新增你自己的 shell 匯出變數、函式和別名

Omarchy 附帶了一堆符合人體工學的別名和實用函式，但想新增自己的內容是非常常見的需求。在 `~/.bashrc` 中新增別名、函式和匯出變數。這個檔案在更新時不會被覆寫。如果你想變更任何 Omarchy 預設值，也可以放心在這裡進行。

### 設定桌面環境變數

整個桌面都應該看得到的變數，包括圖形應用程式，應放在 `~/.config/uwsm/env.d/` 底下的檔案中。Omarchy 工作階段輔助程式會在啟動 Hyprland 之前讀取這些 Bash 檔案。編輯它們時，請保持一個可運作的終端機開啟。若要停用某個覆寫，請將它移出 `env.d`。如果某項變更導致無法登入，請參閱[登入救援](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen)。

### 新增你自己的選單項目

Omarchy 選單（`Super + Space`）可以透過編輯 `~/.config/omarchy/extensions/omarchy-menu.jsonc`，以你自己的列來擴充。項目以點分隔的 id 為鍵，而 id 決定了它們在樹狀結構中的位置，所以 `personal` 會顯示在根選單上，而 `personal.notes` 則會顯示在它的裡面：

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

重複使用既有的 id，你就會覆寫該列，而不是新增一列。該檔案隨附了所有可用欄位，並以註解形式記錄。

### 在系統事件時執行指令碼

Omarchy 會在少數幾個時刻觸發 hook，而你可以將自己的指令碼掛在它們上面。它們位於 `~/.config/omarchy/hooks/<event>.d/`，每個事件一個目錄，而當事件發生時，該目錄中每個未以 `.sample` 結尾的檔案都會以 bash、以你的使用者身分執行：

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | 桌面剛啟動完畢後 |
| `post-update` | 在 `omarchy update` 即將結束時，套件、遷移和服務重新啟動之後，mise 工具更新之前 |
| `pre-refresh-pacman` | 在 `omarchy refresh pacman` 重新同步套件設定之後、更新套件之前；切換通道會在同一個 refresh 步驟中執行它 |
| `theme-set` | 主題變更後（主題名稱在 `$1` 中） |
| `font-set` | 字型變更後（字型名稱在 `$1` 中） |
| `battery-low` | 電池電量不足時（百分比在 `$1` 中） |

這些目錄中每個都已經有一個 `.sample` 檔案，展示了 hook 的形態。將名稱中的 `.sample` 去掉，即可讓它開始運作。若要安裝你在其他地方寫好的指令碼，請使用 `omarchy hook install post-boot ~/my-hook`，它會將指令碼複製進來，並使其可執行。

關於套件 hook 的兩點說明：

- `pre-refresh-pacman` 是自訂儲存庫或 `IgnorePkg` 行應該放的位置，因為它會在套件交易之前執行。
- 使用 `sudo` 的 hook 不會再次要求你輸入密碼：`post-update` 會在 `omarchy update` 的 sudo 授權仍然有效時執行，而 `pre-refresh-pacman` 則會在 `omarchy refresh pacman` 自己剛使用完 sudo 之後執行。

### 動手改造 Omarchy 本身

聽著，這是你的電腦。你想怎麼弄就怎麼弄。但如果你堅持要變更 Omarchy 的內部檔案，不要編輯 `/usr/share/omarchy`。改為透過 _Update > Channel > Dev_ 切換到 dev 通道。這會將 Omarchy 連結到 `~/omarchy` 中的原始碼 git checkout，你可以隨心所欲地變更它。這裡沒人能對你指手畫腳！
