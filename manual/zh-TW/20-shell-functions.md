# Shell 函式

Omarchy 內建一組 shell 函式，用來簡化常見工作，並封裝繁瑣的參數呼叫。

## 壓縮

- `compress [file/dir]`：從檔案／目錄建立 tar.gz 封存檔。
- `decompress [file.tar.gz]`：展開 tar.gz 檔案。

## 磁碟

- `iso2sd [image.iso]`：使用指定的 iso 檔案在 SD 卡上建立可開機磁碟，並以互動方式選取磁碟。
- `format-drive [device] [name]`：將整顆磁碟格式化為單一 exFAT 分割區（在 Windows 和 macOS 上也能使用）。不帶參數執行，即可查看可用的磁碟。請小心！

## 開發版面配置

tmux 的即時多窗格開發版面配置：

- `tdl [ai]`：建立 Tmux Dev Layout，包含你的編輯器、一個 AI agent 和一個終端機。使用 agent 別名，例如用 `tdl c` 執行 opencode，或用 `tdl cx` 執行 Claude Code；也可以傳入第二個 agent 同時執行兩者，例如 `tdl c cx`。在 _Setup > Defaults > Editor_ 下設定 Neovim 等終端機編輯器，即可讓它出現在左側窗格；Plain 會在自己的視窗中開啟。
- `tds`：建立 Tmux Dev Square，包含 Neovim、diff 監看（透過 `hunk diff --watch`）、終端機和 opencode。請先從 _Install > CLI_ 安裝 Hunk，並從 _Install > AI > CLI_ 安裝 OpenCode。
- `tdlm [ai]`：為目前目錄中的每個子目錄建立一個 `tdl` 視窗。
- `tsl [count] [command]`：建立一群以格狀排列的窗格，全部執行相同的命令（非常適合 AI agent）。

相同的版面配置也可用於 Herdr，指令分別為 `hdl`、`hds`、`hdlm` 和 `hsl`。

## Git worktrees

- `ga [branch]`：在目前儲存庫旁建立新的 worktree 和分支，並直接切換進去。
- `gd`：移除目前的 worktree 及其分支（會先要求確認）。

## Rsync 監看器

- `rsw [source] [destination]`：啟動背景監看器，只要有任何變更，就會將來源 rsync 同步到目的地。目的地可以是遠端主機，例如 `rsw ~/Work/app nyc-dev:Work/app`。
- `lsw`：列出所有使用中的監看器。
- `dsw`：停止所有使用中的監看器。

## SSH 連接埠轉發

非常適合針對遠端機器進行 Web 開發，並享有 localhost 安全上下文權限。

- `fip`：透過 SSH 將遠端主機上的一個或多個連接埠轉發到 localhost。
- `dip`：中斷一個或多個已轉發的連接埠。
- `lip`：列出所有使用中的 SSH 連接埠轉發。

假設你在一台可透過 `nyc-dev` 存取的機器上，在連接埠 `3000` 啟動了開發伺服器，那麼你可以執行 `fip nyc-dev 3000` 來轉發該連接埠，讓 `localhost:3000` 實際上連接到 `nyc-dev:3000`，而且不需要 SSL 憑證，就能建立測試 WebSocket 之類功能所需的安全上下文。

## SSH 重新連線

`ssh` 本身被包裝成一個函式：如果連線在遠端 tmux、Herdr 或編輯器佔用終端機時中斷，它會清理終端機；當互動式工作階段斷線時，則會自動重新連線（按 Ctrl-C 可停止重試迴圈）。
