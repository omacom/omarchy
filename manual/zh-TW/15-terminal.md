# 終端機

[Foot](https://codeberg.org/dnkl/foot) 是 Omarchy 的預設終端機。它速度快、輕量，連舊電腦也能順暢使用。不過，它不支援原生分頁或分割視窗。

如果你使用 Tmux，你可能不在意，但如果沒有，我們也完整支援 _Alacritty_、_Ghostty_ 和 _Kitty_ 作為選項。在 Omarchy 選單的 _Install > Terminal_ 下挑選你偏好的選項。

使用 `Super + Return` 即可開啟新的終端機。（這個按鍵綁定會自動指向你透過 _Install > Terminal_ 安裝的任何 Terminal，你也可以在 _Setup > Defaults > Terminal_ 下，在已安裝的終端機之間切換。）

## Tmux

Tmux 為窗格、視窗（也就是分頁）和可恢復的工作階段提供一致且可程式化的介面，不受你使用的終端機影響。它甚至能在遠端主機上運作，所以當你透過 SSH 連入伺服器時，也能使用相同的做法。

`Super + Alt + Return` 會在新的終端機中開啟 Tmux。第一次使用時，它會啟動一個名為 Work 的工作階段；因為 Tmux 是常駐程序，關閉該終端機不會結束它，同一個快捷鍵會直接把你帶回其中。按下 `Ctrl + Space`（稱為前綴鍵），再按 `s`，即可查看所有使用中的工作階段。

Omarchy 附帶一份針對人體工學最佳化的 Tmux 設定，有很多按鍵綁定要學，所以請把[速查表放在手邊](07-hotkeys.md#tmux)。

## Tmux 版面配置函式

因為 Tmux 可程式化，我們可以使用函式來建立版面配置。Omarchy 附帶四個不同的函式，用於常見的開發者版面配置。

`tdl [agent]` 會啟動一個三分分割、類似 IDE 的介面，左側是你的編輯器，右側是你選擇的 AI agent（例如 `c` 代表 opencode，或 `cx` 代表 Claude，或 `codex` 代表 OpenAI），底部則是終端機。編輯器就是 `$EDITOR` 指向的程式，所以請先在 _Setup > Defaults > Editor_ 下挑選 Neovim（或其他終端機編輯器）；Plain 是新安裝時的預設值，它會在自己的視窗中開啟，而不是在窗格中開啟。

所以 `tdl c` 會啟動這個版面（或直接使用 `ic`）：

 ![tmux-tdl](images/tmux-tdl.webp)

你也可以使用 `tdl c cx` 啟動第二個 agent（opencode + claude）（或直接使用 `icx`）：

 ![tmux-tdl2](images/tmux-tdl2.webp)

還有 `tds`，它會啟動一個四分方形版面，左上是 Neovim，右上是即時 diff 監看器，左下是終端機，右下是 opencode。它需要 _Install > CLI_ 中的 Hunk，以及 _Install > AI > CLI_ 中的 OpenCode。

你也可以使用 `tdlm [agent]`，為目前目錄中的每個子目錄啟動這個版面配置，然後使用 `alt + 1/2/3/4/5/...` 進行導覽：

 ![tmux-tdlm](images/tmux-tdlm.webp)

最後，你可以使用 `tsl [panes] [command]` 啟動一群 agent。所以 `tsl 4 c` 會給你一個由 opencode agent 組成的四分格版面：

 ![tmux-tsl](images/tmux-tsl.webp)
