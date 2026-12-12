# 终端应用

TUI（terminal user interface，终端用户界面）是一种在终端内运行、由键盘驱动的全屏应用。Omarchy 大量使用它们，因为它们速度快、会跟随你的主题，而且通过 SSH 使用时体验完全一致。以下这些是预装的。

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) 是 GitHub Desktop 这类应用的一个令人愉快的替代品，而且它运行在终端里。

你可以直接运行它：进入任意由 Git 管理的目录，然后运行 `lazygit`。或者你也可以在 [Neovim](30-neovim.md) 里运行它，在那里可以用 `Space G G` 启动它。

你用 `Tab` 在不同面板之间跳转。在文件面板中，你用 `Space` 选择要暂存的文件，然后可以用 `c` 创建一次新的提交。你可以用 `?` 查看所有可用命令。

## Btop

[Btop](https://github.com/aristocratos/btop) 是一个漂亮的资源管理器，可以显示内存、CPU、磁盘和网络使用情况。它还会列出所有活动进程，并允许你管理它们。

Omarchy 称它为 Activity Monitor（如果你来自 Windows，也就是任务管理器），你可以从应用启动器启动它，或者按 `Super + Shift + T`。它会以浮动窗口打开，你可以用 `Super + T` 将它平铺。

## Herdr

[Herdr](https://herdr.dev) 是一个终端工作区管理器，专为运行编程 [智能体](32-ai.md) 而打造。它为你提供工作区、标签页和面板，并让它们全部在一个持久会话中运行，你可以从会话中分离，稍后再回来，和 [Tmux](25-terminal.md#tmux) 非常相似。

你可以通过应用启动器或按 `Super + Ctrl + Return` 启动它（或重新连接到你现有的会话）。Omarchy 附带了一份 Herdr 配置，与它的 Tmux 配置如出一辙，所以这里的前缀键也是 `Ctrl + Space`。你可以用 `Super + Ctrl + K` 浏览所有快捷键。

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) 显示系统信息，如内核版本、运行时间、主题、CPU、内存等。它是广受欢迎的 neofetch 工具的后继者。

Omarchy 已将它打包为 Omarchy 菜单（`Super + Space`）中的 _系统 > 关于_。

## Cliamp

[Cliamp](https://www.cliamp.stream/) 是一款受 Winamp 2.x 启发的复古终端音乐播放器，还内置了用于 lo-fi 节拍的电台。用 `Super + Shift + Alt + M` 启动它，或者从 Omarchy 菜单的 _应用_ 下启动。按 `?` 查看完整的按键列表。

## Wi-Fi 和 Bluetooth 怎么办？

你找不到用于 Wi-Fi 和 Bluetooth 的 TUI。那些工作属于[顶部栏](09-the-top-bar.md#the-panels)中的面板。点击顶部栏中的 Wi-Fi 图标（或者按 `Super + Ctrl + N`）查看网络并连接，点击 Bluetooth 图标（或者按 `Super + Ctrl + B`）配对并连接设备。更多内容请参阅[网络](36-networking.md)。

## 添加你自己的

任何终端程序都能获得完整的应用待遇。前往 Omarchy 菜单（`Super + Space`）中的 _安装 > TUI_，给它一个名称、一个启动命令、一个窗口样式和一个图标，它就会像任何其他应用一样显示在应用启动器中。你可以在 _移除 > TUI_ 下再次将其删除。
