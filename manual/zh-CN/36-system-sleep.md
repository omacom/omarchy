# 系统睡眠

Omarchy 默认启用挂起，休眠则在设置完成后启用，但如果你的机器在其中任何一项上出现问题，你可以把它们关掉。

在 NVIDIA GB10 机器上，例如 DGX Spark 和 ASUS Ascent GX10，挂起和休眠处于关闭状态，就像在 NVIDIA 的 DGX OS 中一样，因为尚未证明睡眠能在该硬件上工作。挂起开关和休眠设置在那里不适用。要重新开启睡眠，用 `sudo rm` 删除 `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf`；随后挂起会回到菜单中，休眠也可以像在其他机器上一样设置。运行 `sudo omarchy apply hardware --install-user "$USER"` 会把该文件放回去。

### 电源配置文件

在笔记本电脑上，Omarchy 会分别记住你接通电源和使用电池时的电源配置文件，并在你插拔电源时在两者之间切换。开箱即用时，这意味着接通 AC 电源时使用 performance，使用电池时使用 balanced。

更改它的最快方式是顶栏中的电源面板（`Super + Ctrl + P`），它会列出你的机器提供的配置文件。在受支持的笔记本电脑上，它还可以设置充电上限，并在你出行时补电至 100%。

你可以用 `omarchy powerprofiles list` 查看你的机器提供哪些选项，并用 `omarchy powerprofiles set autodetect power-saver` 为你当前所处的状态设置想要的选项。要在不拔掉任何东西的情况下设置另一个状态，直接指明它：`omarchy powerprofiles set battery power-saver`。无论你选哪个，下次你处于该状态时，都会恢复为那个选项。

### 切换挂起

你通过在终端运行 `omarchy toggle suspend` 来切换挂起。那只是在 _系统_（或 `Super + Esc`）下显示/隐藏该选项，然后你就可以看看它在你的系统上是否始终能正常工作。如果不能，你可以用同一条命令再次隐藏它。

### 切换休眠

你通过在终端运行 `omarchy hibernation setup` 来设置休眠（它在 Apple Silicon Mac 上不可用）。休眠会在你的启动驱动器上创建一个大小与你的物理 RAM 分配相同的 /swap 子卷，所以确保你有足够的剩余空间。在一台 32GB 的机器上，你始终需要为这个卷预留 32GB+ 的可用空间。休眠与 systemd-boot 和 Limine 都能配合工作，但在 [安全启动](48-security.md#secure-boot) 开启时不能工作。

设置完成后，你会在 _系统_（或 `Super + Esc`）下看到休眠选项，然后你就可以看看它在你的系统上是否始终能正常工作。如果不能，你可以运行 `omarchy hibernation remove` 再次移除它。
