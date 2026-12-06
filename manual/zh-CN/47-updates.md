# 更新

只需一个菜单项就能让一切保持最新：在 Omarchy 菜单（`Super + Space`）中选择 _更新 > Omarchy_，或在终端中运行 `omarchy update`。它会更新 Omarchy 本身和系统上的每个软件包，并会先创建一个[快照](48-system-snapshots.md)，所以即使更新出了问题，也不过是一次重启就能撤销。

当有新版本发布时，时钟右侧会出现一个圆形箭头图标。点击它，更新过程就会开始。

![顶栏中时钟旁边的更新图标](images/update-available.webp)

### 更新会做什么

Omarchy 本身以普通的 pacman 软件包形式安装（pacman 是 Arch 的包管理器），来自 [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs)。一次更新会：

1. 为当前系统创建一个快照。
2. 安装[最新的 Omarchy 版本](https://github.com/omacom/omarchy/releases)，并从 [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) 更新所有系统软件包。
3. 运行任何待处理的迁移，也就是那些让你现有的设置与新版本保持一致的小脚本。
4. 如果你安装过来自 [AUR](https://aur.archlinux.org/) 的软件包，也会更新它们。

### 不要直接用 pacman 或 yay 更新

如果你已经熟悉 Arch，可能会忍不住自己直接运行 `pacman -Syu` 或 `yay -Syu`。但那样你就会错过 Omarchy 在更新新软件包时一并运行的快照、迁移和配置更新。这就是为什么 Omarchy 会阻止直接的系统升级，并让你改用 `omarchy update`。（如果你真的知道自己在做什么，防护机制会告诉你如何为单次事务绕过它。）

### 回滚有问题的更新

如果更新后出现了问题，就把系统回滚到更新前刚创建的快照。在 Omarchy 菜单中选择 _系统 > 快照_，或在机器启动时按住 `Space`，然后选择更新前的快照。在使用 Limine 引导的较旧安装上，在 Limine 启动时按任意键，然后在那里选择快照。完整的流程请参阅[系统快照](48-system-snapshots.md)，包括机器完全无法启动时该怎么做。

如果坏掉的是你的配置文件而不是更新本身，请参阅[重置为默认设置](44-dotfiles.md#resetting-to-the-defaults)。

### 固件更新

会过时的不只是你的软件包。许多笔记本电脑和外围设备会通过 Linux Vendor Firmware Service 提供 BIOS、SSD 和扩展坞固件，而 Omarchy 菜单中的 _更新 > 固件_ 会获取并安装你的硬件正在等待的任何更新。第一次运行时，它会安装 `fwupd`。很多固件只能在重启期间写入，所以如果它要求你重启，不要感到意外。

当你需要更改 BIOS 本身中的某项设置时，在系统菜单（`Super + Escape`）中按住 `Alt`，_重启_ 就会变成 _重启到 BIOS_，它会直接重启进入固件设置，无需在开机时抢按正确的按键。在终端中，则是 `omarchy system firmware`。

### 四个通道

通道决定了你的更新有多新。大多数人应该留在 stable 上。

| 通道 | 你会得到什么 | 适合谁 |
| --- | --- | --- |
| stable | [正式发布版本](https://github.com/omacom/omarchy/releases/)，加上[稳定的 Omarchy Arch 镜像](https://github.com/omacom-io/omarchy-mirror)，它比最新的 Arch 软件包晚一个月，这样新的不兼容问题在给你造成麻烦之前就会被发现 | 所有人。新安装从这里开始（Apple Silicon 上为 edge，你可以在 _更新 > 通道_ 下选择 stable）。 |
| RC | 下一个主要版本的发布候选版，用于最终验证 | 任何想帮忙做最后打磨的人。来 Discord 的 #omarchy-release-candidates 频道一起聊吧。 |
| edge | 最新的 Omarchy 开发构建，以及一发布就能用上的最新 Arch 软件包 | 熟悉 Linux、知道如何恢复出问题的系统，并想帮忙尽早发现问题的人。 |
| dev | Omarchy 直接链接到 `~/omarchy` 中源代码的 git 检出，并搭配 edge 软件包 | 直接参与 Omarchy 开发、且愿意容忍损坏的经验丰富的 Linux 用户。 |

使用 Omarchy 菜单中的 _更新 > 通道_ 在通道之间切换，或在终端中运行 `omarchy channel set <stable|rc|edge|dev>`，用 `omarchy channel current` 查看你当前在哪里。

### 切换内核

内核是 Linux 的核心，是与你的硬件打交道的那部分。Omarchy 引导它自己的 `linux-omarchy` 内核，但你可以在它旁边保留安装其他内核，比如原装的 Arch `linux` 内核，或你正在测试的实验性构建。

当有多个内核时，Omarchy 菜单中的 _更新 > 内核_ 会列出它们，并在默认引导的那个旁边打一个勾。选择另一个，输入一次密码，它就会在下次重启后引导。其他内核依然留在引导菜单中，所以如果新的默认内核给你带来麻烦，你仍然可以手动选择一个。

在终端中：

- `omarchy kernel` 显示当前默认内核。
- `omarchy kernel list` 显示已安装的内核。
- `omarchy kernel set <kernel>` 进行切换。
