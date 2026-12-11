# 終端機

終端機是你輸入指令的地方，而在 Omarchy 裡你會非常常用到它。使用 `Super + Return` 就能開啟一個新的終端機。

[Foot](https://codeberg.org/dnkl/foot) 是 Omarchy 的預設終端機。它快速、輕量，連舊電腦都相容。不過，它不支援原生的分頁或分割功能。

如果你使用 [Tmux](#tmux)，你可能不在意，但如果沒有，Omarchy 也完整支援 _Alacritty_、_Ghostty_ 和 _Kitty_ 作為選項。在 Omarchy 選單的 _安裝 > 終端機_ 底下挑選你偏好的選項。`Super + Return` 會自動指向你用這種方式安裝的任何終端機，你也可以在 _設定 > 預設值 > 終端機_ 底下切換已安裝的終端機。

## Tmux

Tmux 會把一個終端機分割成窗格和視窗（也就是分頁），並在你關閉終端機後，讓它們在工作階段中持續執行。無論你用哪個終端機，它的使用方式都一樣，在遠端主機上也是如此，所以當你透過 SSH 連入伺服器時，你可以用同樣的方法。

`Super + Alt + Return` 會在新的終端機中開啟 Tmux。第一次使用時，它會啟動一個名為 Work 的工作階段。關閉那個終端機並不會結束工作階段，再按一次相同的快捷鍵就能直接回到裡面。

大多數 Tmux 快捷鍵都從前綴鍵開始：按下 `Ctrl + Space`，放開，然後再按下一個鍵。所以先按 `Ctrl + Space` 再按 `s`，就會顯示你所有正在進行的工作階段。

Omarchy 附帶一份符合人體工學最佳化的 Tmux 設定，要學的快捷鍵有很多，所以請把[速查表備在手邊](10-hotkeys.md#tmux)（`Super + Alt + K` 會把它顯示在畫面上）。

## Tmux 版面配置函式

因為 Tmux 可以程式化，單一指令就能建立整個版面配置。Omarchy 附帶四個函式，適用於常見的開發者版面配置。在 Tmux 工作階段內執行它們。簡短清單在 [shell 函式](28-shell-functions.md#dev-layouts) 中。

`tdl [agent]` 會啟動一個三分分割、類似 IDE 的介面，左邊是你的編輯器，右邊是你選擇的 [AI agent](32-ai.md)（例如用 `c` 代表 opencode，或 `cx` 代表 Claude，或 `codex` 代表 OpenAI），底部則是終端機。

編輯器就是 `$EDITOR` 所指向的程式，所以先到 _設定 > 預設值 > 編輯器_ 底下挑選 Neovim（或其他終端機編輯器）。Plain 是新安裝時的預設值，它會在自己的視窗中開啟，而不是在窗格中。

因此 `tdl c` 會啟動成這樣（或直接用 `ic`）：

![tdl 版面配置：左邊是編輯器，右邊是 agent，沿著底部是終端機](images/tmux-tdl.webp)

你也可以用 `tdl c cx`（opencode + claude）啟動第二個 agent（或直接用 `icx`）：

![tdl 版面配置，兩個 agent 上下堆疊在右邊](images/tmux-tdl2.webp)

還有 `tds`，它會啟動一個四格方陣，左上是 Neovim，右上是即時 diff 監看器，左下是終端機，右下是 opencode。它需要從 _安裝 > CLI_ 取得 Hunk，以及從 _安裝 > AI > CLI_ 取得 OpenCode。

你也可以用 `tdlm [agent]` 為目前目錄中的每個子目錄啟動這套版面配置，然後用 `Alt + 1/2/3/4/5/...` 來導覽切換：

![tdlm 版面配置，每個專案資料夾各有一個 Tmux 視窗](images/tmux-tdlm.webp)

最後，你可以用 `tsl [panes] [command]` 啟動一群 agents。因此 `tsl 4 c` 會給你一個四格網格的 opencode agents：

![tsl 版面配置，四個 agents 以網格排列](images/tmux-tsl.webp)
