# 电源、睡眠与休眠

本章介绍你的机器如何省电：它运行的电源模式、挂起（睡眠，会话保留在内存中）以及休眠（会话保存到磁盘，机器关机）。挂起默认启用。休眠只需一条命令即可设置。如果其中任何一项在你的硬件上表现不正常，你都可以将其关闭。

### 电源模式

电源模式会在性能与电池续航之间做取舍。在笔记本电脑上，Omarchy 会分别记住接通电源和使用电池时的模式，并在你插拔电源时自动切换。开箱即用的设置为：交流电源时使用 performance，电池供电时使用 balanced。

最快的更改方式是顶部栏中的电源面板（`Super + Ctrl + P`），它会列出你的机器提供的各种模式。如果你的笔记本有性能键，它会在这些模式之间循环切换。在受支持的笔记本上，它还会设置充电上限，并支持在你出行时补电至 100%。

![电源面板，显示电池电量、健康状况、一天的电池历史记录以及三种电源模式](images/power-panel.webp)

从终端操作：

| Command | What it does |
| --- | --- |
| `omarchy powerprofiles list` | 显示你的机器提供的模式 |
| `omarchy powerprofiles set autodetect power-saver` | 为你当前所处的状态设置模式 |
| `omarchy powerprofiles set battery power-saver` | 按名称为某个状态设置模式，无需拔掉任何东西 |

无论你选择什么，下次你进入该状态时，都会恢复为该选择。

如果机器内存非常少，或者应该把全部资源都给单个任务，你可以完全不用顶部栏、面板和动画来运行 Omarchy。参见 [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it)。

### 切换挂起

挂起位于系统菜单中，在 Omarchy 菜单的 _System_ 下，或通过 `Super + Esc` 打开。使用电池时合上笔记本盖也会挂起（接通电源时盖子的行为参见 [显示器](34-monitors.md#extending-and-mirroring-laptop-displays)）。

如果挂起在你的机器上始终无法正常工作，在终端中运行 `omarchy toggle suspend`，即可从系统菜单中隐藏该选项。同一条命令可以将其恢复。

### 切换休眠

休眠在你主动要求前不会被设置：

1. 确保你有足够的磁盘空间。休眠会在你的启动驱动器上创建一个与 RAM 大小相同的 `/swap` 卷，因此在 32GB 的机器上，你始终需要为它留出 32GB 以上的可用空间。
2. 在终端中运行 `omarchy hibernation setup`。
3. 在系统菜单（_System_ 或 `Super + Esc`）中查找休眠选项，并确认它在你的系统上是否始终能正常工作。

如果不能，再用 `omarchy hibernation remove` 将其移除。

休眠可与任一引导加载程序（systemd-boot 或 Limine）配合使用，但当 [Secure Boot](49-security.md#secure-boot) 开启时不可用，且在 Apple Silicon Mac 上不可用。

### NVIDIA DGX Spark 和其他 GB10 机器

在 NVIDIA GB10 机器上，如 DGX Spark 和 ASUS Ascent GX10，挂起和休眠已被关闭，这一点与 NVIDIA 的 DGX OS 一致，因为睡眠尚未被证明能在该硬件上工作。那里的挂起开关和休眠设置不适用。

如果仍要重新开启睡眠，请使用 `sudo rm` 删除 `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf`。挂起随后会回到菜单中，休眠也可以像在其他机器上一样设置。运行 `sudo omarchy apply hardware --install-user "$USER"` 会把该文件恢复。
