# Neovim

[Neovim](https://neovim.io/) 是一款在终端中运行的键盘驱动文本编辑器。它不是新安装系统上的默认编辑器（默认是 [Plain](20-guis.md#plain)），但它随附了一套完整的配置，即 `omarchy-nvim` 软件包，经过精心调校，开箱即可展示其最佳状态。你无需编写一行配置！它基于 [LazyVim](https://www.lazyvim.org/) 构建，那是 Neovim 插件和配置的发行版。太棒了。

Neovim 是 [vi 编辑器](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) 的现代实现，后者由 Bill Joy 早在 1976 年创建。它是一款模式编辑器，插入模式和命令模式相互分离；只要你学会那套深不可测的按键命令集中的一小部分，它就有点像一种超能力。但它的学习曲线也相当陡峭！

## 启动 Neovim

通常从终端驱动 Neovim 最简单：导航到你想工作的目录，然后输入 `n`。`n` 是 `nvim` 的别名，默认会打开当前目录。你可以用 `n myfile.txt` 打开单个文件。

`Super + Shift + N` 会启动你的默认编辑器，新安装系统上是 Plain。在 _Setup > Defaults > Editor_ 中选择 Neovim，即可改为启动 Neovim。

## 学习 vim

如果你完全是 vim 风格编辑的新手，我推荐你看看 YouTube 上的 [ThePrimeagen 的 Vim As Your Editor 系列](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R)。那会教你基础知识。只是要知道，与更熟悉的主流编辑器不同，你需要更长时间才能达到 vim 的基本熟练度。但一旦掌握，回报也更大。

如果你想掌握 vim 的基本语言，我写过关于[三段式语法](https://world.hey.com/dhh/wonderful-vi-a1d034d3)的文章，以及如何打出那些帅气的连招！

Neovim 基本上可以无限配置。如果你真的想玩个痛快，你可以从零创建自己的 Neovim 配置。有一个很棒的课程，来自 [Typecraft 从零搭建 Neovim](https://www.youtube.com/watch?v=zHTeCSVAFNY)。[ThePrimeagen 也有一个](https://www.youtube.com/watch?v=w7i4amO_zaE)。

## LazyVim 基础

我不会在这篇简短的介绍中教你 vim，但我可以向你展示一些 LazyVim 的基础知识，以及如何四处操作。

首先，Neovim 有 leader 键的概念。那基本上是通往所有命令的门户。LazyVim 已将其设为 `Space`。所以只需按下它，等一秒，你就会看到一堆选项以内联方式解释。

以下是我一直使用的一些基本命令：

- `Space Space` - 模糊查找当前目录中的任何文件。
- `Space S G` - 使用 grep 搜索所有文件并预览。
- `Space E` - 开关文件树。
- `Ctrl + W W` - 在文件树和编辑器之间来回跳转。
- `Shift + H` - 在打开的标签页之间向左移动（vim 称之为 buffers）。
- `Shift + L` - 在打开的标签页之间向右移动。
- `Space B D` - 关闭一个标签页。
- `Space B O` - 关闭除当前标签页外的所有其他标签页。
- `Space G G` - 从当前目录在浮动窗格中启动 LazyGit。
- `Space U W` - 切换软换行。

当你在文件树中时（按 `Space E` 显示，按 `Ctrl + W W` 跳过去），你可以用 `a` 添加新文件，或用 `A` 添加新目录。在树中按 `?` 查看所有命令。

你可以在 [LazyVim Keymaps 页面](https://www.lazyvim.org/keymaps) 上查看所有可能的命令，上面的这些命令也在[快捷键](10-hotkeys.md#neovim-w-lazyvim)参考中。

## 使用 Neovim 进行 sudo 编辑

如果你需要编辑只能以管理员（root）身份更改的文件，运行 `sudoedit /etc/sudoers.d/00-sudo-only-file`。它会打开你的默认编辑器，所以如果你想在那里使用 Neovim 及其所有插件，请在 _Setup > Defaults > Editor_ 中将编辑器设为 Neovim。
