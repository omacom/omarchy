# Shell 工具

除了标准 Linux 工具外，Omarchy 还附带了一批增强型 shell 工具。以下是其中的关键工具。

## fzf

[fzf](https://junegunn.github.io/fzf/) 让你可以通过 `ff` 别名对文件进行模糊查找。进入任意目录，输入 `ff`，你就能以模糊查找的方式找到该目录树中的任何文件，同时在右侧看到你正在缩小范围的文件的预览。

你可以使用 `Ctrl + R`，用 fzf 对你的命令历史进行模糊查找。

Neovim 在 `Space Space` 上内置了同类模糊文件查找器。

完整手册可通过 `man fzf` 查看。

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) 是 cd 的替代品。它会记住你去过的目录，这样你下次就能更轻松地跳转到它们。比如你执行过一次 `cd ~/.config/omarchy`。下次，你只需执行 `cd omarchy`（甚至只需 `cd oma`），Zoxide 就会直接带你到那里。

完整手册可通过 `man zoxide` 查看。

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) 使用 `rg <pattern> <path>` 搜索文件内容，例如 `rg Controller app/` 可以查找目录 app 中所有提到 `Controller` 的地方。

当你在 Neovim 中输入 `Space S G` 时，用的也是这个工具。

完整手册可通过 `man rg` 查看。

## eza

[eza](https://eza.rocks/) 是 ls 的替代品。它为你提供带有更多信息、颜色和图标的目录列表。默认情况下，eza 已被别名为 ls。你还可以使用 `lt` 获取两层嵌套深度的列表。`lsa` 为你提供包含隐藏文件的列表。而 `lta` 则是包含隐藏文件的嵌套列表。

完整手册可通过 `man eza` 查看。

## fd

[fd](https://github.com/sharkdp/fd) 是一个更易用的 `find` 替代品。使用 `fd person.rb` 在当前目录树中查找名为 `person.rb` 的文件。`fd person.rb /` 将搜索整个文件系统。`fd person.rb / -H` 搜索整个文件系统，包括隐藏目录。

完整手册可通过 `man fd` 查看。

## bat

[bat](https://github.com/sharkdp/bat) 是带有语法高亮、行号和分页功能的 `cat`。运行 `bat somefile.rb`，你就会明白为什么用过之后就很难再回头。它还在其他地方默默为你工作：它为你的 man 页面着色，也负责渲染 `ff` 中的预览。

完整手册可通过 `man bat` 查看。

## tldr

[tldr](https://tldr.sh/) 是对付那些 man 页面的解药——那些页面一打开先来三屏历史，才给你看一个示例。`tldr tar` 会给你你真正想要的那几个用法。

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) 从 YouTube 和数百个其他网站下载视频。`yt-dlp <url>` 会将可用的最佳画质抓取到当前目录。

完整手册可通过 `man yt-dlp` 查看。

## try

[try](https://github.com/tobi/try) 让你可以轻松管理带有日期戳目录的编程实验。所有实验都位于 `~/Work/tries`，你可以通过 `try` 访问它们。

Omarchy 不会自动将项目的 `bin/` 目录添加到 `PATH`。请使用明确的相对路径运行受信任的项目本地工具，例如 `bin/rails` 或 `./bin/dev`。
