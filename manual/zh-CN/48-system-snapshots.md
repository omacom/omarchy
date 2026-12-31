# 系统快照

快照是系统的一份已保存副本，当出问题时，你可以启动回到这份副本。Omarchy 会在每次更新前自动创建一个快照，所以糟糕的更新永远只需重启一次就能撤销。你也可以随时用 `omarchy snapshot create` 创建自己的快照。

快照涵盖的是系统，而不是你自己的文件。它会恢复根文件系统，也就是操作系统及其软件包所在的位置，但不包括 `/home`。所以它能修复损坏的系统更新，却无法找回丢失的个人文件。那些文件你需要自己做备份：请参阅[快照不是备份](#snapshots-are-not-backups)。

## 你用的是哪个引导加载程序？

引导加载程序是机器开机时启动 Omarchy 的那个小程序，快照在启动时也是在它那里列出的。Omarchy 会使用其中一种，而两者的步骤不同。运行 `omarchy boot backend` 查看你用的是哪个：

| 它输出 | 你用的是 | 出现在 |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | 新的 UEFI 安装 |
| `limine` | Limine | 较旧的安装、BIOS 机器和 Intel Mac |

## 使用 systemd-boot 时

1. **启动快照。** 在 Omarchy 菜单（`Super + Space`）中选择 _System > Snapshots_，然后选择你想启动进入的快照。机器会重启一次并进入该快照。如果系统无法启动到足以进行这一步的程度，就在机器启动时按住 `Space` 查看启动菜单，其中每个快照都按从新到旧的顺序列出，并带有其 Omarchy 版本和日期。
2. **试用一下。** 快照启动时会在上面加一个临时层，所以你可以正常使用它，但你做的任何更改都会在下一次重启时消失。
3. **把它变成你的系统。** 点击你登录时出现的通知，选择 _System > Snapshots > Restore This Snapshot_，或者运行 `omarchy snapshot restore`。恢复会在机器重启时进行。

恢复之前系统的样子会以 _Before restore_ 的形式保留在启动菜单中，而 `omarchy snapshot restore backup` 可以把它恢复回来。

从终端操作：

| 命令 | 作用 |
| --- | --- |
| `omarchy snapshot list` | 列出你可以启动的快照 |
| `omarchy snapshot boot 12` | 重启一次并进入快照 12 |
| `omarchy snapshot restore 12` | 在下一次重启时让快照 12 成为系统 |
| `omarchy snapshot restore --cancel` | 在那次重启之前反悔 |

## 使用 Limine 时

1. **打开启动菜单。** 它默认保持隐藏状态，所以 Limine 一启动就按任意键把它调出来。
2. **启动快照。** 根据日期和版本选择你想启动进入的快照。快照时所用的 Omarchy 版本显示在左下角。

![带有 Omarchy 下按日期列出的快照列表的 Limine 启动菜单](images/snapshots-bootloader.webp)

3. **把它变成你的系统。** 登录之后，会弹出一则通知，告诉你正处于一个可启动快照中。点击它开始恢复，或者运行 `omarchy snapshot restore`。

![一则通知，告诉你正处于快照中，应在重启前将其恢复](images/snapshots-restore.webp)

当你运行 _Setup > Security > Secure Boot_ 时，Limine 安装会迁移到 systemd-boot（请参阅[安全启动](49-security.md#secure-boot)）。这一迁移无法撤销，并会删除在它之前创建的快照，所以先确保你不需要其中任何一个。

## 恢复不会影响什么

由于 `/home` 不会被回滚，恢复后有两件事可能会让你感到意外：

- **你的 `~/.config` 目录会保持原样。** 如果你回滚到较早版本的某个库或应用，而它以较新的格式存储其配置文件，你将不得不手动处理这个问题。
- **Omarchy 关于哪些迁移已经运行过的记录也会保留。** 它位于你的主目录中，所以在快照创建之后运行过的迁移会继续被标记为已完成，即使它们对根文件系统所做的更改已经被回滚，而且下一次 `omarchy update` 也不会再次运行它们。所以如果你在恢复之后再次更新，而某个更早的更新曾经设置好的东西仍然缺失，这很可能就是原因。

## 快照不是备份

快照保护的是系统，而不是你的工作成果。它们不包括你的主目录，而且它们与一切其他东西都存放在同一块驱动器上，所以它们无法找回你删除的文件，而且如果驱动器损坏或笔记本电脑被盗，它们也会随之消失。Omarchy 不会替你备份文件。你必须自己选一种方式并设置好。

值得保留的东西都在你的主目录中：你的文档、图片和项目、你在 `~/.config` 中的设置，以及你在 `~/.ssh` 中的密钥。保留第二份副本的三种简单方式：

- **同步到云端。** 通过 _Install > Service > Dropbox_ 安装 Dropbox，并把你的文档放在它的文件夹中。请参阅[商业应用和服务](22-commercial-apps-services.md)。
- **复制到外部驱动器。** 插入它，并在 Files 中查看它出现在哪里。如果它挂载在 `/run/media/$USER/Backup`，就运行 `rsync -a ~/ "/run/media/$USER/Backup/home/"`。以后的运行会复制已更改的文件，并保留你已经从笔记本电脑上删除的文件。如果你要复制 SSH 密钥等敏感文件，请使用加密驱动器。
- **复制到另一台机器。** 同样的 `rsync` 可以通过 SSH 工作：`rsync -a ~/Work/ nas:Work/`。对于你想在工作时持续镜像的文件夹，请参阅 [shell 函数](28-shell-functions.md) 中的 `rsw`。

代码最安全的做法是推送到 git 远程仓库。至于哪些设置文件是你该保留的，请参阅 [dotfiles](44-dotfiles.md)。

无论你选哪一种，只和笔记本电脑放在同一个包里的备份，只能应对可能出问题的一半情况。
