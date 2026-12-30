# 电源、睡眠与休眠

本章介绍你的机器如何节能：它运行的电源配置文件、挂起（睡眠， сеанс 保存在内存中）和休眠（会话保存到磁盘并关机）。挂起默认开启。休眠只需一条命令即可设置。如果任何一个在你的硬件上表现异常，你可以将其关闭。

### 电源配置文件

电源配置文件在性能与电池续航之间权衡。在笔记本电脑上，Omarchy 会分别记住插入电源和电池供电时的配置文件，并在你插拔电源时在两者之间切换。开箱即用意味着交流电源上用性能模式，电池供电时用均衡模式。

更改它的最快方法是通过顶栏的电源面板（`Super + Ctrl + P`），它会列出你的机器提供的配置文件。在受支持的笔记本电脑上，它还可以设置充电限制，并可补充充电至 100% 以供出行时使用。

![电源面板，显示电池电量、健康状况、一天的电池使用历史和三个电源配置文件](images/power-panel.webp)

从终端操作：

| Command | What it does |
| --- | --- |
| `omarchy powerprofiles list` | 显示你的机器提供的配置文件 |
| `omarchy powerprofiles set autodetect power-saver` | 为你当前所处的状态设置配置文件 |
| `omarchy powerprofiles set battery power-saver` | 按名称为某个状态设置配置文件，无需拔掉任何东西 |

无论你选择什么，下次你进入该状态时都会恢复为该选择。

在内存非常少的机器上，或应该将所有资源都投入单个任务的机器上，你可以在完全不运行顶栏、面板和动画的情况下运行 Omarchy。参见 [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it)。

### 切换挂起

挂起位于系统菜单中，在 Omarchy 菜单的 _System_ 下，或通过 `Super + Esc` 打开。在电池供电时合上笔记本电脑盖子也会挂起（有关插入电源时盖子行为，请参见 [monitors](34-monitors.md#extending-and-mirroring-laptop-displays)）。

如果挂起在你的机器上不能稳定工作，在终端中运行 `omarchy toggle suspend` 以从系统菜单中隐藏该选项。同一条命令可以将其恢复。

### 切换休眠

休眠在你要求之前不会设置：

1. 确保你有足够的磁盘空间。休眠会在你的启动盘上创建一个与 RAM 大小相同的 `/swap` 卷，因此在 32GB 机器上，你始终需要 32GB+ 的可用空间。
2. 在终端中运行 `omarchy hibernation setup`。
3. 在系统菜单（_System_ 或 `Super + Esc`）中查找休眠选项，并查看它是否能在你的系统上稳定工作。

如果不能，再次使用 `omarchy hibernation remove` 将其移除。

休眠适用于任一引导加载程序（systemd-boot 或 Limine），但当 [Secure Boot](49-security.md#secure-boot) 开启时不适用，并且在 Apple Silicon Macs 上不可用。

### NVIDIA DGX Spark 和其他 GB10 机器

在 NVIDIA GB10 机器上，例如 DGX Spark 和 ASUS Ascent GX10，挂起和休眠被关闭，如同在 NVIDIA 的 DGX OS 中一样，因为睡眠尚未证明能在该硬件上工作。挂起切换和休眠设置在那里不适用。

若仍要重新开启睡眠，请使用 `sudo rm` 删除 `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf`。随后挂起会返回菜单，休眠可以像在其他机器上一样设置。运行 `sudo omarchy apply hardware --install-user "$USER"` 会将该文件放回。
