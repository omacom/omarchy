# 从 Mac 或 Windows 迁移而来

如果你在 macOS 或 Windows 上用了很多年，你的手指知道一百件你的大脑已经忘了自己学过的事情。本章就是翻译层：那些本能在 Omarchy 里去了哪里。功能本身在其他地方有深入介绍。这里只是地图。

### Super 是一切的中心

围绕 Cmd 或 Windows 键建立的所有肌肉记忆，都转移到一个键上：Super。那就是 PC 键盘上的 Windows 键，它是 Omarchy 中几乎每个快捷键的锚点。

你的 Spotlight 或 Raycast 或开始菜单反射变成了 `Super + Space`。这会打开 Omarchy 菜单，它可以启动应用、更改设置、安装软件、截屏，以及几乎所有其他事情。开始输入即可筛选。`Super + Alt + Space` 会在一个网格中显示所有应用，就像 Launchpad 那样。参见 [窗口与工作区](08-navigation.md)。

### 没有桌面图标，dock 也不会挡道

桌面上没有要排列的图标。有一个 dock，但一旦某个工作区有了窗口，它就会隐藏，直到你把指针推到屏幕的那条边缘（除非你移动它，否则是底部那条）。参见 [dock](08-navigation.md#the-dock)。

应用从快捷键或菜单启动：`Super + Return` 打开终端，`Super + Shift + Return` 打开浏览器，`Super + K` 显示所有已映射内容的列表。

唯一常驻的 UI 是 [顶栏](09-the-top-bar.md)，它涵盖了以前菜单栏、系统托盘和 Notification Center 为你做的事。它上面的几乎每个小部件都支持左键、右键和中键点击操作。

### 窗口会自己就位

最大的思维转变：你不用拖动窗口，也不用把它们贴靠到屏幕的半边。打开一个窗口，它就占满整个屏幕。再打开一个，它们就平分屏幕。你永远不用从另一个窗口下面把某个窗口捞出来，因为窗口不会重叠。

当你真的需要一个浮动窗口时，`Super + T` 会把当前活动窗口切换出平铺布局（再按一次切回）。但先给平铺一个真正的机会。它是整个系统的核心。[窗口与工作区](08-navigation.md) 会带你了解它。

工作区会让你感觉熟悉：它们就是 macOS Spaces 或 Windows 虚拟桌面，只不过你真的会用它们，因为 `Super + 1/2/3/4` 可以直接跳到某一个，`Super + Shift + 1/2/3/4` 可以把当前活动窗口发送到那里。没有动画延迟，只有即时跳转。这意味着如果你以前习惯用多台显示器，你现在甚至可能不再需要它们了。

### 复制和粘贴就是能用

在 Mac 上，你到处都用 Cmd + C。在 Windows 上，你到处都用 Ctrl + C，终端除外，在终端里它会杀掉你的程序。Omarchy 给你 `Super + C`、`Super + X` 和 `Super + V`，它们在任何地方都能用，包括终端。不用为 shell 再学一套单独的反射。

Windows 用户：你的 Win + V 剪贴板历史在 `Super + Ctrl + V` 上，它既保存图片，也保存文本。参见 [剪贴板](11-unified-clipboard-history.md)。

### 翻译表

| 你习惯找的 | 在 Omarchy 中 |
| ------------- | ---------- |
| Spotlight / Raycast / Start menu | `Super + Space`，即 Omarchy 菜单 |
| AirDrop | LocalSend，通过 `Super + Ctrl + S`。参见 [桌面应用](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` 或 `Print Screen`。参见 [截图与录制](14-screenshots-recording.md) |
| 在通话中共享屏幕 | 从通话中启动它，然后选择屏幕、窗口或区域。参见 [屏幕共享](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printers & Scanners | 应用网格中的 _Print Settings_（`Super + Alt + Space`）。参见 [如何添加打印机？](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | 通知历史，在 `Super + Shift + Alt + ,` 上 |
| Time Machine（用于系统） | 每次更新时自动创建 [系统快照](48-system-snapshots.md) |
| App Store / 下载安装程序 | 菜单中的 _Install_，或 `omarchy pkg add`。参见 [其他软件包](17-other-packages.md) |
| System Settings / Control Panel | 菜单中的 _Setup_，它会编辑纯文本配置文件。参见 [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files，在 `Super + Shift + F` 上。参见 [桌面应用](20-guis.md#files) |
| Safari / Edge | Google Chrome，在 `Super + Shift + Return` 上；在 _Setup > Defaults > Browser_ 下选择另一个。参见 [浏览器](18-browsers.md) |
| Preview / Photos | Omaview 用于图片、视频和音乐，Document Viewer 用于 PDF。参见 [桌面应用](20-guis.md#omaview) |
| TextEdit / Notepad | Plain，在 `Super + Shift + N` 上；在 _Setup > Defaults > Editor_ 下选择另一个 |

### 有些事情确实不一样

许多设置都存在你编辑的文本文件中，而不是你点来点去的面板中。这听起来很原始，直到你意识到这意味着每个调整都能被看见、能复制到你的下一台机器，并能纳入版本控制。_Setup_ 菜单会把你直接带到正确的文件，并在你完成后重启任何需要重启的东西。

更新通过一个命令完成，_Update > Omarchy_，它会更新 Omarchy 本身和系统上的每个软件包，并先创建一个快照。没有各个应用的更新程序在随机时刻烦你。参见 [更新](47-updates.md)。

软件来自软件包管理器，而不是下载的安装程序。参见 [其他软件包](17-other-packages.md)。

而且当你关闭一个窗口时，应用真的会退出。没有 macOS 那种程序没有窗口却还在运行的中间状态。`Super + W`（或者 `Super + Q`，如果你带来的手指记忆是那个）意味着彻底关掉。

### 在 Mac 硬件上

Omarchy 在 Intel Mac 上运行良好，在 M1、M2 和 M3 Mac 上则有适用于 Apple Silicon 的 Omarchy。参见 [Mac 支持](05-mac-support.md)。而且键盘对你很友好：Omarchy 不会重映射任何东西，Linux 会把 Command 键当作 Super，所以 Super 就在 Cmd 一直所在的位置。你的拇指不会察觉到这次迁移。

### 给它两周时间

本能转移得比你想象的要快。把 [快捷键](10-hotkeys.md) 一章快速看一遍，每当你想不起某个绑定时，按 `Super + K`。它会显示所有绑定。这才是你真正必须记住的唯一快捷键。
