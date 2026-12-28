# 终端

终端就是你输入命令的地方，在 Omarchy 中你会频繁使用它。使用 `Super + Return` 启动一个新的终端。

[Foot](https://codeberg.org/dnkl/foot) 是 Omarchy 的默认终端。它快速、轻量，并且即使在老旧的电脑上也能很好地兼容。不过，它不支持原生的标签页或分屏。

如果你使用 [Tmux](#tmux)，也许并不会介意这一点；但如果不用，Omarchy 也完整支持 _Alacritty_、_Ghostty_ 和 _Kitty_ 作为可选项。在 Omarchy 菜单的 _Install > Terminal_ 下选择你偏好的终端。`Super + Return` 会自动指向你通过这种方式安装的终端，你也可以在 _Setup > Defaults > Terminal_ 下切换已安装的终端。

## Tmux

Tmux 可以将一个终端拆分为多个窗格和窗口（也就是标签页），并在你关闭终端后仍让它们在会话中继续运行。无论你使用的是哪种终端，它的工作方式都相同，甚至在远程主机上也是如此，因此当你通过 SSH 连接到服务器时，也可以使用同样的方法。

`Super + Alt + Return` 会在一个全新的终端中打开 Tmux。第一次使用时，它会启动一个名为 Work 的会话。关闭该终端并不会结束会话，再次按下同一个快捷键就会直接回到该会话中。

大多数 Tmux 快捷键都以 prefix 键开头：按下 `Ctrl + Space`，松开，然后再按下下一个键。因此，先按 `Ctrl + Space` 再按 `s` 就会显示所有当前活跃的会话。

Omarchy 附带了一套经过人体工程学优化的 Tmux 配置，需要学习的快捷键有很多，因此请把 [速查表](10-hotkeys.md#tmux) 放在手边（`Super + Alt + K` 可以将其显示在屏幕上）。

## Tmux 布局函数

由于 Tmux 是可编程的，单个命令就可以构建一整套布局。Omarchy 附带了四个用于常见开发布局的函数。在 Tmux 会话内部运行它们。简要列表位于 [shell 函数](28-shell-functions.md#dev-layouts) 中。

`tdl [agent]` 会启动一个类似 IDE 的三路分屏界面，编辑器位于左侧，你选定的 [AI agent](32-ai.md) 位于右侧（例如用 `c` 代表 opencode，用 `cx` 代表 Claude，用 `codex` 代表 OpenAI），终端位于底部。

编辑器由 `$EDITOR` 指向的内容决定，因此请先在 _Setup > Defaults > Editor_ 下选择 Neovim（或其他终端编辑器）。在新安装中默认的 Plain 会在独立的窗口中打开，而不是在窗格中打开。

因此，`tdl c` 会启动如下界面（或者直接使用 `ic`）：

![tdl 布局：左侧为编辑器，右侧为一个 agent，底部为终端](images/tmux-tdl.webp)

你也可以使用 `tdl c cx` 启动第二个 agent（opencode + claude）（或者直接使用 `icx`）：

![右侧堆叠着两个 agent 的 tdl 布局](images/tmux-tdl2.webp)

还有 `tds`，它会启动一个四路方形布局，Neovim 位于左上方，实时 diff 监视器位于右上方，终端位于左下方，opencode 位于右下方。它需要从 _Install > CLI_ 安装 Hunk，并从 _Install > AI > CLI_ 安装 OpenCode。

你还可以使用 `tdlm [agent]` 为当前目录中的每个子目录启动这一布局配置，然后使用 `Alt + 1/2/3/4/5/...` 进行导航：

![每个项目文件夹对应一个 tmux 窗口的 tdlm 布局](images/tmux-tdlm.webp)

最后，你可以使用 `tsl [panes] [command]` 启动一组 agent。比如 `tsl 4 c` 会给你一个包含四个 opencode agent 的四路网格：

![四个 agent 呈网格排列的 tsl 布局](images/tmux-tsl.webp)
