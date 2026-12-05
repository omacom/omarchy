# 更新

通过 Omarchy 菜单（`Super + Space`）中的 _Update > Omarchy_，可以让 Omarchy 和你的软件包保持最新。

Omarchy 本身以普通的 pacman 软件包形式从 [Omarchy 软件包仓库](https://github.com/omacom-io/omarchy-pkgs) 安装，因此更新会安装[最新的 Omarchy 发布版本](https://github.com/omacom/omarchy/releases)，运行所有待处理的迁移，让你的系统与最新版本保持同步，并从 [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) 和 [AUR](https://aur.archlinux.org/) 更新所有系统软件包（如果你安装了任何 AUR 软件包）。

当有新版本发布时，时钟右侧会出现一个圆形箭头图标。点击它，更新过程就会开始。

![update-available](images/update-available.webp)

### 四个渠道

Omarchy 通过四个渠道进行更新：stable、RC、edge 和 dev。新安装默认使用 stable 渠道（在 Apple Silicon 上为 edge，你可以在 _Update > Channel_ 下选择 stable），该渠道跟踪[官方版本发布](https://github.com/omacom/omarchy/releases/)，以及[稳定的 Omarchy Arch 镜像](https://github.com/omacom-io/omarchy-mirror)，后者比最新版本落后一个月，这样我们就能在任何需要更改配置的新不兼容问题给大家带来麻烦之前，及时发现它们。

但如果你想帮忙发现这些潜在问题，可以运行 edge 渠道。这样你的 Omarchy 软件包会跟踪最新的开发构建，并且一有最新的 Arch 软件包可用，你就能立即更新。只有当你经验丰富、熟悉 Linux，并且知道如何恢复出问题的系统时，才应该这样做。

在每个新的大版本发布之前，我们会使用 RC 渠道进行最后验证。如果你有兴趣帮忙做最后的打磨，欢迎来 Discord 的 #omarchy-release-candidates 频道一起交流。

最后是 dev 渠道，它将 Omarchy 直接链接到 `~/omarchy` 中的源代码 git 检出，并结合 edge 软件包。只有当你是经验丰富的 Linux 用户、直接参与 Omarchy 开发，并且愿意容忍系统损坏时，才应该使用这个渠道。

你可以使用 Omarchy 菜单中的 _Update > Channel_ 在各个渠道之间切换（或者在终端中使用 `omarchy channel set <stable|rc|edge|dev>`，使用 `omarchy channel current` 查看你当前所在的渠道）。

### 切换内核

Omarchy 使用自己的 `linux-omarchy` 内核启动，但你可以同时安装其他内核，例如 Arch 原装的 `linux` 内核，或者你正在测试的实验性构建。当有多个内核时，Omarchy 菜单中的 _Update > Kernel_ 会列出它们，并在默认启动的那个旁边打勾。选择另一个，输入一次密码，它就会在下次重启后启动。其他内核依然保留在启动菜单中，所以如果新的默认内核给你带来麻烦，你仍然可以手动选择一个。在终端中，使用 `omarchy kernel` 查看当前默认内核，`omarchy kernel list` 查看已安装的内核，`omarchy kernel set <kernel>` 进行切换。

### 固件更新

会过期的不只是你的软件包。许多笔记本电脑和外围设备通过 Linux Vendor Firmware Service 发布 BIOS、SSD 和扩展坞固件，Omarchy 菜单中的 _Update > Firmware_ 会获取并安装你的硬件等待更新的任何固件。第一次运行时，它会安装 `fwupd`。许多固件只能在重启期间写入，所以如果系统要求你重启，不要感到意外。

当你需要更改 BIOS 本身中的某项设置时，在系统菜单（`Super + Escape`）中按住 `Alt`，_Reboot_ 就会变成 _Reboot to BIOS_，它会直接重启进入固件设置，而不用在启动时费劲去按对键。在终端中，命令是 `omarchy system firmware`。

### 关于直接使用 pacman/yay 更新的警告

如果你已经熟悉 Arch，可能会忍不住自己直接运行 `pacman -Syu` 或 `yay -Syu`，但如果你这样做，就会错过 Omarchy 随新软件包一起运行的快照、迁移和配置更新。这就是为什么 Omarchy 实际上会阻止直接的系统升级，并引导你改用 `omarchy update`。（如果你真的知道自己在做什么，这个防护机制会告诉你如何绕过它来进行单次事务。）

### 回滚有问题的更新

如果你在更新后遇到任何问题，可以将系统回滚到更新前拍摄的快照。在新安装的系统上，在 Omarchy 菜单中选择 _System > Snapshots_，或者在机器启动时按住 `Space`，然后选择更新前的快照。在使用 Limine 启动的旧安装上，在 Limine 启动时按任意键，然后在那里选择快照。有关如何让快照重新成为你的系统，请参阅[系统快照](47-system-snapshots.md)。

![bootloader](images/bootloader.webp)

如果不知怎么你的配置文件损坏了，你也可以在终端中使用 `omarchy reinstall` 执行 Omarchy 重装。这将重新安装所有默认的 Omarchy 软件包，将你置于 stable 渠道（在 Apple Silicon 上为 edge），降级任何过新的软件包，并重置所有配置文件。请注意，这样做会覆盖你对 Omarchy 默认值所做的所有用户配置更改！
