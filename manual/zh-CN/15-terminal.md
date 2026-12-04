# 终端

[Foot](https://codeberg.org/dnkl/foot) 是 Omarchy 的默认终端。它速度快、轻量，甚至在旧电脑上也能顺畅使用。不过，它不支持原生标签页或分屏。

如果你用 Tmux，可能不会在意这一点；但如果不用，我们也完全支持 _Alacritty_、_Ghostty_ 和 _Kitty_ 作为可选项。在 Omarchy 菜单的 _Install > Terminal_ 下选择你偏好的终端即可。

使用 `Super + Return` 启动新终端。（这个快捷键会自动指向你通过 _Install > Terminal_ 安装的任意终端，你也可以在 _Setup > Defaults > Terminal_ 下切换已安装的终端。）

## Tmux

Tmux 提供了一套一致、可编程的界面，用于管理窗格、窗口（即标签页）和可恢复会话，不受你所用终端的限制。它甚至可以在远程主机上工作，所以当你通过 SSH 登录服务器时，也可以使用同样的方法。

`Super + Alt + Return` 在新终端中打开 Tmux。第一次启动时，它会创建一个名为 Work 的会话；由于 Tmux 是持久运行的进程，关闭该终端并不会结束它，再次使用同一个快捷键就会直接回到该会话。按下 `Ctrl + Space`（称为前缀键），然后按 `s`，即可查看所有活动会话。

Omarchy 附带了一套符合人体工程学优化的 Tmux 配置，其中有很多快捷键需要学习，所以请把[速查表放在手边](07-hotkeys.md#tmux)。

## Tmux 布局函数

因为 Tmux 是可编程的，我们可以用函数来创建布局。Omarchy 附带了四个不同的函数，用于常见的开发者布局。

`tdl [agent]` 启动一个三分屏的类 IDE 界面：编辑器在左侧，你选择的 AI agent 在右侧（例如 opencode 用 `c`，Claude 用 `cx`，OpenAI 用 `codex`），底部则是一个终端。编辑器由 `$EDITOR` 指向的程序决定，所以请先在 _Setup > Defaults > Editor_ 下选择 Neovim（或其他终端编辑器）；Plain 是新安装时的默认选项，它会在自己的窗口中打开，而不是在窗格中打开。

这样，`tdl c` 就会启动这个布局（或者直接用 `ic`）：

 ![tmux-tdl](images/tmux-tdl.webp)

你还可以用 `tdl c cx` 启动第二个 agent（opencode + claude）（或者直接用 `icx`）：

 ![tmux-tdl2](images/tmux-tdl2.webp)

还有 `tds`，它启动一个四分屏的方形布局：Neovim 在左上角，右上角是实时 diff 监视器，左下角是终端，右下角是 opencode。它需要从 _Install > CLI_ 安装 Hunk，以及从 _Install > AI > CLI_ 安装 OpenCode。

你还可以用 `tdlm [agent]` 为当前目录下的每个子目录启动这一布局配置，然后使用 `alt + 1/2/3/4/5/...` 进行导航：

 ![tmux-tdlm](images/tmux-tdlm.webp)

最后，你可以用 `tsl [panes] [command]` 启动一群 agent。这样，`tsl 4 c` 就会给你一个由 opencode agent 组成的四格网格：

 ![tmux-tsl](images/tmux-tsl.webp)
