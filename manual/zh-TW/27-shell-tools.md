# Shell 工具

除了標準的 Linux 工具之外，Omarchy 還附帶了一批增強版的 shell 工具，也就是你在終端機中輸入的命令列工具。以下是最重要的幾個。

| 工具 | 用途 |
| --- | --- |
| `ff` (fzf) | 模糊搜尋檔案 |
| `cd` (Zoxide) | 跳轉到你去過的目錄 |
| `rg` (ripgrep) | 搜尋檔案內容 |
| `ls` (eza) | 列出目錄 |
| `fd` | 依名稱尋找檔案 |
| `bat` | 以語法醒目提示顯示檔案 |
| `tldr` | 任何命令的簡短範例 |
| `yt-dlp` | 下載影片 |
| `try` | 讓程式實驗井然有序 |

## fzf

[fzf](https://junegunn.github.io/fzf/) 透過 `ff` 別名為你提供檔案的模糊搜尋功能。進入任何目錄，輸入 `ff`，你就能以模糊搜尋的方式在該目錄樹中找到任何檔案，同時在右側看到你正在縮小範圍的檔案預覽。

你可以使用 `Ctrl + R` 透過 fzf 在命令歷史中進行模糊搜尋。

Neovim 內建了相同類型的模糊檔案搜尋器，使用 `Space Space` 開啟。

完整手冊可透過 `man fzf` 查看。

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) 是 cd 的替代工具。它會記住你去過的目錄，讓你下次能更輕鬆地跳轉過去。比如你曾經執行過一次 `cd ~/.config/omarchy`。下次你只要執行 `cd omarchy`（甚至只要 `cd oma`），Zoxide 就會直接帶你過去。

完整手冊可透過 `man zoxide` 查看。

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) 使用 `rg <pattern> <path>` 搜尋檔案內容，例如 `rg Controller app/` 可找出 app 目錄中所有提及 `Controller` 的地方。

當你在 Neovim 中輸入 `Space S G` 時，使用的也是這個工具。

完整手冊可透過 `man rg` 查看。

## eza

[eza](https://eza.rocks/) 是 ls 的替代工具。它為你提供資訊更豐富、帶有色彩和圖示的目錄列表。預設情況下，eza 已被設為 ls 的別名。你也可以使用 `lt` 取得兩層深度的巢狀列表。`lsa` 會提供包含隱藏檔案的列表。而 `lta` 則是包含隱藏檔案的巢狀列表。

完整手冊可透過 `man eza` 查看。

## fd

[fd](https://github.com/sharkdp/fd) 是更容易使用的 `find` 替代工具。使用 `fd person.rb` 可在目前的目錄樹中找到名為 `person.rb` 的檔案。`fd person.rb /` 會搜尋整個檔案系統。`fd person.rb / -H` 會搜尋整個檔案系統，包括隱藏目錄。

完整手冊可透過 `man fd` 查看。

## bat

[bat](https://github.com/sharkdp/bat) 是加上了語法醒目提示、行號和分頁功能的 `cat`。執行 `bat somefile.rb`，你就會明白為什麼用過之後就回不去了。它也在其他地方默默為你工作：它為你的 man 頁面（你用 `man` 開啟的手冊）加上色彩，也負責渲染 `ff` 中的預覽。

完整手冊可透過 `man bat` 查看。

## tldr

[tldr](https://tldr.sh/) 是那些一打開就先講三個畫面歷史、才給你一個範例的 man 頁面的解藥。`tldr tar` 會給你那幾個你真正想知道的用法。

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) 可從 YouTube 和數百個其他網站下載影片。`yt-dlp <url>` 會將可取得的最高畫質下載到目前目錄。

完整手冊可透過 `man yt-dlp` 查看。

## try

[try](https://github.com/tobi/try) 讓你輕鬆管理以日期戳記命名的目錄中的程式實驗。所有實驗都位於 `~/Work/tries`，你可以透過 `try` 存取它們。

## 專案 bin 目錄

Omarchy 不會自動將專案的 `bin/` 目錄加入 `PATH`。請使用明確的相對路徑來執行受信任的專案本地工具，例如 `bin/rails` 或 `./bin/dev`。
