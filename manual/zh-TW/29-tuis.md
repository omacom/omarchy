# 終端機應用程式

TUI（terminal user interface）是在終端機內執行的全螢幕應用程式，完全用鍵盤操作。Omarchy 大量使用它們，因為它們速度快、會跟隨你的主題，而且透過 SSH 操作起來也完全一樣。以下是隨附安裝的幾款。

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) 是 GitHub Desktop 這類應用程式令人愉快的替代品，而且它在終端機內執行。

你可以從任何由 Git 管理的目錄直接執行 `lazygit` 來啟動它。或者你也可以在 [Neovim](30-neovim.md) 內執行它，用 `Space G G` 啟動。

你用 `Tab` 在不同的窗格之間跳轉。在 Files 窗格中，你用 `Space` 選取要暫存的檔案，然後用 `c` 建立一個新的 commit。你可以用 `?` 查看所有可用的命令。

## Btop

[Btop](https://github.com/aristocratos/btop) 是一個精美的資源管理工具，會顯示記憶體、CPU、磁碟和網路用量。它也會列出所有作用中的程序，並讓你管理它們。

Omarchy 稱它為 Activity Monitor（如果你是從 Windows 過來的，就是 Task Manager），你從應用程式啟動器啟動它，或者按下 `Super + Shift + T`。它會以浮動視窗開啟，你可以用 `Super + T` 把它平鋪。

## Herdr

[Herdr](https://herdr.dev) 是專為執行程式 [agents](32-ai.md) 而打造的終端機工作區管理工具。它為你提供工作區、標籤頁和窗格，並讓它們全部在一個持續存在的 session 中執行，你可以中斷連接、之後再回來，很像 [Tmux](25-terminal.md#tmux)。

你從應用程式啟動器啟動它（或重新連接你既有的 session），或者按下 `Super + Ctrl + Return`。Omarchy 隨附的 Herdr 設定與其 Tmux 設定相對應，所以這裡的 prefix 鍵同樣是 `Ctrl + Space`。你可以用 `Super + Ctrl + K` 瀏覽所有快速鍵。

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) 會顯示系統資訊，例核心版本、運作時間、主題、CPU、記憶體等等。它是熱門的 neofetch 工具的後繼者。

Omarchy 已將它打包為 Omarchy 功能表（`Super + Space`）中的 _System > About_。

## Cliamp

[Cliamp](https://www.cliamp.stream/) 是一款受 Winamp 2.x 啟發的復古終端機音樂播放器，還內建了 lo-fi beats 廣播電台。用 `Super + Shift + Alt + M` 啟動它，或者從 Omarchy 功能表的 _Apps_ 下啟動。按下 `?` 查看完整的按鍵列表。

## 那 Wi-Fi 和 Bluetooth 呢？

你不會找到 Wi-Fi 和 Bluetooth 的 TUI。那些工作屬於[頂部列](09-the-top-bar.md#the-panels)中的面板。點選頂部列的 Wi-Fi 圖示（或按下 `Super + Ctrl + N`）來查看網路並連線，點選 Bluetooth 圖示（或按下 `Super + Ctrl + B`）來配對並連接裝置。更多資訊請參閱[網路](36-networking.md)。

## 新增你自己的

任何終端機程式都可以獲得完整的應用程式待遇。前往 Omarchy 功能表（`Super + Space`）中的 _Install > TUI_，給它一個名稱、一個啟動命令、一個視窗樣式和一個圖示，它就會像其他應用程式一樣出現在應用程式啟動器中。你可以在 _Remove > TUI_ 下再次將它移除。
