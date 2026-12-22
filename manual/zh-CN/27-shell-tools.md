# Shell 工具

除了标准的 Linux 工具，Omarchy 还附带了一系列增强版的 shell 工具，也就是你在终端里输入命令的命令行。以下是几个关键工具。

| 工具 | 功能 |
| --- | --- |
| `ff` (fzf) | 模糊查找文件 |
| `cd` (Zoxide) | 跳转到你访问过的目录 |
| `rg` (ripgrep) | 搜索文件内容 |
| `ls` (eza) | 列出目录 |
| `fd` | 按名称查找文件 |
| `bat` | 以语法高亮显示文件 |
| `tldr` | 任意命令的简短示例 |
| `yt-dlp` | 下载视频 |
| `try` | 有条理地管理编程实验 |

## fzf

[fzf](https://junegunn.github.io/fzf/) 通过 `ff` 别名让你能模糊查找文件。进入任意目录，输入 `ff`，你就能模糊查找到该目录树中的任意文件，同时在右侧预览你正在缩小范围的文件。

你可以使用 `Ctrl + R` 通过 fzf 模糊查找你的命令历史。

Neovim 在 `Space Space` 上也内置了同样的模糊文件查找功能。

完整手册可通过 `man fzf` 查看。

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) 是 cd 的替代品。它会记住你访问过的目录，这样下次你就能更轻松地跳转过去。比如你执行过一次 `cd ~/.config/omarchy`。下次，你只需执行 `cd omarchy`（甚至只需 `cd oma`），Zoxide 就会直接带你到那里。

完整手册可通过 `man zoxide` 查看。

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) 使用 `rg <pattern> <path>` 搜索文件内容，例如 `rg Controller app/` 可以查找目录 app 中所有提及 `Controller` 的地方。

Neovim 在你输入 `Space S G` 时也会使用这个工具。

完整手册可通过 `man rg` 查看。

## eza

[eza](https://eza.rocks/) 是 ls 的替代品。它为你提供信息更丰富、带颜色和图标的目录列表。默认情况下，eza 已被别名为 ls。你还可以使用 `lt` 获取两层嵌套深度的列表。`lsa` 为你提供包含隐藏文件的列表。而 `lta` 则是包含隐藏文件的嵌套列表。

完整手册可通过 `man eza` 查看。

## fd

[fd](https://github.com/sharkdp/fd) 是比 `find` 更易于使用的替代品。使用 `fd person.rb` 在当前目录树中查找名为 `person.rb` 的文件。`fd person.rb /` 将搜索整个文件系统。`fd person.rb / -H` 搜索整个文件系统，包括隐藏目录。

完整手册可通过 `man fd` 查看。

## bat

[bat](https://github.com/sharkdp/bat) 是带有语法高亮、行号和分页功能的 `cat`。运行 `bat somefile.rb`，你就会明白为什么用过之后就很难再回去了。它还在其他地方默默为你工作：它为你的 man 页面（你用 `man` 打开的手册）着色，也是渲染 `ff` 中预览的工具。

完整手册可通过 `man bat` 查看。

## tldr

[tldr](https://tldr.sh/) 是对付那些打开先讲三屏历史、才给出一个示例的 man 页面的解药。`tldr tar` 会给你你真正想要的那几个用法。

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) 从 YouTube 和数百个其他网站下载视频。`yt-dlp <url>` 会将可用的最佳画质下载到当前目录。

完整手册可通过 `man yt-dlp` 查看。

## try

[try](https://github.com/tobi/try) 让你可以轻松地用带日期戳的目录管理编程实验。所有实验都位于 `~/Work/tries`，你可以通过 `try` 访问它们。

## 项目 bin 目录

Omarchy 不会自动将项目的 `bin/` 目录添加到 `PATH`。请使用明确的相对路径运行受信任的项目本地工具，例如 `bin/rails` 或 `./bin/dev`。
