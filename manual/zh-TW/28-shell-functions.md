# Shell 函式

Omarchy 附帶一組 shell 函式：你在終端機中輸入的簡短指令，可簡化常見工作，並包裝繁瑣的參數呼叫。

## 壓縮

- `compress [file/dir]`：從檔案/目錄建立 tar.gz 封存檔。
- `decompress [file.tar.gz]`：展開 tar.gz 檔案。

## 磁碟機

- `iso2sd [image.iso]`：使用參照的 iso 檔案，在 SD 卡上建立可開機磁碟機，並以互動方式選取磁碟機。
- `format-drive [device] [name]`：將整個磁碟格式化為單一 exFAT 分割區（在 Windows 和 macOS 上也能使用）。不帶引數執行即可查看可用的磁碟機。小心使用！

## 開發版面配置

Tmux 的即時多窗格開發版面配置。請參閱 [Tmux 版面配置函式](25-terminal.md#tmux-layout-functions) 了解每個版面的樣子。

- `tdl [ai]`：建立 Tmux Dev Layout，包含你的編輯器、一個 AI agent 和一個終端機。使用 agent 別名，例如用於 opencode 的 `tdl c` 或用於 Claude Code 的 `tdl cx`，或傳入第二個 agent 來同時執行兩者，例如 `tdl c cx`。在 _Setup > Defaults > Editor_ 下設定 Neovim 這類終端機編輯器，就能讓它出現在左側窗格；Plain 會在自己的視窗中開啟。
- `tds`：建立 Tmux Dev Square，包含 Neovim、diff 監看（透過 `hunk diff --watch`）、終端機與 opencode。請先從 _Install > CLI_ 安裝 Hunk，並從 _Install > AI > CLI_ 安裝 OpenCode。
- `tdlm [ai]`：為目前目錄中的每個子目錄建立一個 `tdl` 視窗。
- `tsl [count] [command]`：建立一群以格狀平鋪的窗格，全部執行同一個指令（非常適合 AI agent）。

相同的版面配置也可用於 [Herdr](29-tuis.md#herdr)，指令為 `hdl`、`hds`、`hdlm` 和 `hsl`。

## Git 工作樹

worktree 是同一個儲存庫在獨立目錄中的第二個 checkout，因此你可以同時處理兩個分支。

- `ga [branch]`：在目前儲存庫旁建立新的 worktree 與分支，並跳進去。
- `gd`：移除目前的 worktree 及其分支（會先要求確認）。

## Rsync 監看器

- `rsw [source] [destination]`：啟動背景監看器，只要有任何變更，就將來源 rsync 同步到目的地。目的地可以是遠端主機，例如 `rsw ~/Work/app nyc-dev:Work/app`。
- `lsw`：列出所有使用中的監看器。
- `dsw`：停止所有使用中的監看器。

## SSH 連接埠轉發

非常適合針對遠端機器進行享有 localhost 安全情境權限的 Web 開發。

- `fip`：透過 SSH 將遠端主機的一個或多個連接埠轉發到 localhost。
- `dip`：中斷一個或多個已轉發連接埠的連線。
- `lip`：列出所有使用中的 SSH 連接埠轉發。

假設你在一台可透過 `nyc-dev` 存取的機器上，在連接埠 `3000` 啟動了開發伺服器，那麼你可以執行 `fip nyc-dev 3000` 來轉發該連接埠，這樣 `localhost:3000` 實際上就會連到 `nyc-dev:3000`，而且不需要 SSL 憑證，就能建立測試 web sockets 或類似功能所需的安全情境。

## SSH 重新連線

`ssh` 本身被包裝在一個函式中，當遠端 Tmux、Herdr 或編輯器已佔用終端機時，如果連線中斷，該函式會清理終端機，然後在互動式工作階段中斷時自動重新連線（`Ctrl + C` 可停止重試迴圈）。
