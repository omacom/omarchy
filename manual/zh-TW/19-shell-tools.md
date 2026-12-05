# Shell 工具

除了標準 Linux 工具之外，Omarchy 也附帶了一批強化版的 shell 工具。以下是其中最重要的幾個。

## fzf

[fzf](https://junegunn.github.io/fzf/) 讓你可以透過 `ff` 別名來模糊搜尋檔案。進入任何目錄，輸入 `ff`，就能模糊搜尋那棵目錄樹中的任何檔案，同時在右側看到你正在縮小範圍的那些檔案的預覽。

你可以使用 `Ctrl + R`，透過 fzf 在你的指令歷史中進行模糊搜尋。

Neovim 也內建了相同類型的模糊檔案搜尋功能，快捷鍵是 `Space Space`。

完整手冊可透過 `man fzf` 查閱。

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) 是 cd 的替代工具。它會記住你去過的目錄，讓你下次能更輕鬆地跳過去。比方說，你做過一次 `cd ~/.config/omarchy`。下一次，你只要做 `cd omarchy`（甚至只要 `cd oma`），Zoxide 就會直接帶你到那裡。

完整手冊可透過 `man zoxide` 查閱。

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) 透過 `rg <pattern> <path>` 來搜尋檔案內容，例如 `rg Controller app/` 就能找出目錄 app 中所有提到 `Controller` 的地方。

當你在 Neovim 中輸入 `Space S G` 時，用的也是這個工具。

完整手冊可透過 `man rg` 查閱。

## eza

[eza](https://eza.rocks/) 是 ls 的替代工具。它提供的目錄清單資訊更豐富，還帶有色彩和圖示。預設情況下，eza 已經被設為 ls 的別名。你也可以使用 `lt` 來取得兩層深度的巢狀清單。`lsa` 提供包含隱藏檔案的清單。而 `lta` 則是包含隱藏檔案的巢狀清單。

完整手冊可透過 `man eza` 查閱。

## fd

[fd](https://github.com/sharkdp/fd) 是更容易使用的 `find` 替代工具。使用 `fd person.rb` 在目前的目錄樹中尋找名為 `person.rb` 的檔案。`fd person.rb /` 會搜尋整個檔案系統。`fd person.rb / -H` 會搜尋整個檔案系統，包括隱藏目錄。

完整手冊可透過 `man fd` 查閱。

## bat

[bat](https://github.com/sharkdp/bat) 是加上了語法醒目提示、行號和分頁功能的 `cat`。執行 `bat somefile.rb`，你就會明白為什麼用過之後就很難回頭了。它也在其他地方默默為你工作：它為你的 man 手冊頁面上色，也負責呈現 `ff` 中的預覽。

完整手冊可透過 `man bat` 查閱。

## tldr

[tldr](https://tldr.sh/) 是那種 man 手冊的解藥——那種在給你看一個範例之前，先鋪滿三個螢幕歷史的 man 手冊。`tldr tar` 會給你那幾個你真正想要的用法。

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) 能從 YouTube 和數百個其他網站下載影片。`yt-dlp <url>` 會把可取得的最佳畫質抓到目前目錄中。

完整手冊可透過 `man yt-dlp` 查閱。

## try

[try](https://github.com/tobi/try) 讓你輕鬆管理帶有日期戳記目錄的程式實驗。所有實驗都存放於 `~/Work/tries`，你可以透過 `try` 存取它們。

Omarchy 不會自動將專案的 `bin/` 目錄加入 `PATH`。請以明確的相對路徑執行受信任的專案本地工具，例如 `bin/rails` 或 `./bin/dev`。
