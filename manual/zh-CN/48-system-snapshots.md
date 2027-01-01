# 系统快照

快照是系统的一份已保存副本，当出问题时，你可以启动回该状态。Omarchy 会在每次更新前自动创建一个快照，所以更新出错时，只需重启一次就能撤销。你可以随时用 `omarchy snapshot create` 创建自己的快照。

快照覆盖的是系统，不是你自己的文件。它会恢复根文件系统，也就是操作系统及其软件包所在的位置，但不会恢复 `/home`。所以它能修复出问题的系统更新，却无法找回丢失的个人文件。那类文件需要你自己的备份：请参阅[快照不是备份](#snapshots-are-not-backups)。

## 你用的是哪个引导加载程序？

引导加载程序是在机器开机时启动 Omarchy 的小小程，也是开机时列出快照的地方。Omarchy 使用其中一种，而两种的操作步骤有所不同。运行 `omarchy boot backend` 查看你用的是哪个：

| 它输出 | 你用的是 | 出现于 |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | 新的 UEFI 安装 |
| `limine` | Limine | 较旧的安装、BIOS 机器和 Intel Mac |

## 使用 systemd-boot 时

1. **启动快照。** 在 Omarchy 菜单（`Super + Space`）中选择 _System > Snapshots_，然后选择你想启动进入的快照。机器将重启并进入该快照一次。如果系统无法启动到足以完成此操作的程度，请在机器启动时按住 `Space` 查看启动菜单，其中每个快照都按从新到旧的顺序列出，并显示其 Omarchy 版本和日期。
2. **试用一下。** 快照启动时会在上面加一个临时层，所以你可以像平常一样使用它，但你做的任何更改都会在下次重启时消失。
3. **让它成为你的系统。** 点击登录时出现的通知，选择 _System > Snapshots > Restore This Snapshot_，或运行 `omarchy snapshot restore`。恢复将在机器重启时进行。

恢复之前系统的样子会以 _Before restore_ 的形式保留在启动菜单中，而 `omarchy snapshot restore backup` 可以将它恢复回来。

在终端中：

| 命令 | 作用 |
| --- | --- |
| `omarchy snapshot list` | 列出你可以启动的快照 |
| `omarchy snapshot boot 12` | 重启并进入快照 12 一次 |
| `omarchy snapshot restore 12` | 在下次重启时让快照 12 成为系统 |
| `omarchy snapshot restore --cancel` | 在该次重启之前改变主意 |

## 使用 Limine 时

1. **打开启动菜单。** 它默认保持隐藏，所以请在 Limine 一启动时就按任意键将它调出来。
2. **启动快照。** 根据日期和版本选择你想启动进入的快照。创建快照时的 Omarchy 版本显示在左下角。

   ![Limine 启动菜单，其中 Omarchy 下方列出了多份带日期的快照](images/snapshots-bootloader.webp)

3. **让它成为你的系统。** 登录后，会弹出一条通知，告诉你正处于一个可启动的快照中。点击它开始恢复，或运行 `omarchy snapshot restore`。

   ![一条通知，提示你正处于快照中，应在重启前将其恢复](images/snapshots-restore.webp)

当你运行 _Setup > Security > Secure Boot_ 时，Limine 安装会迁移到 systemd-boot（请参阅[Secure Boot](49-security.md#secure-boot)）。此迁移无法撤销，并会删除在迁移之前创建的快照，所以请先确认你不需要其中任何一份。

## 恢复快照不会动到的东西

由于 `/home` 不会被回滚，恢复后有两件事可能会让你措手不及：

- **你的 `~/.config` 目录会原样保留。** 如果你正在回滚到某个库或应用程序的较早版本，而该库或应用程序以更新的格式存储其配置文件，你就必须手动处理这个问题。
- **Omarchy 关于哪些迁移已运行的记录也会保留。** 它位于你的主目录中，所以在快照创建之后运行的迁移仍会标记为已完成，尽管它们对根文件系统所做的更改已被回滚，而且下一次 `omarchy update` 不会再次运行它们。所以如果你在恢复后再次更新，而某个更早的更新本来已设置好的东西仍然缺失，这多半就是原因。

## 快照不是备份

快照保护的是系统，不是你的工作成果。它们不包括你的主目录，而且与所有其他内容位于同一个驱动器上，所以它们无法找回你删除的文件，而且如果驱动器损坏或笔记本电脑被盗，它们也会随之消失。Omarchy 不会为你备份文件。你必须选一种方法并自己设置好。

值得保留的东西都在你的主目录中：你的文档、图片和项目、你在 `~/.config` 中的设置，以及你在 `~/.ssh` 中的密钥。以下是保留第二份副本的三种简单方法：

- **同步到云端。** 通过 _Install > Service > Dropbox_ 安装 Dropbox，并把你的文档放在它的文件夹中。请参阅[商业应用和服务](22-commercial-apps-services.md)。
- **复制到外部驱动器。** 将它插入，并查看它在 Files 中出现的位置。如果它挂载在 `/run/media/$USER/Backup`，请运行 `rsync -a ~/ "/run/media/$USER/Backup/home/"`。之后运行此命令会复制已更改的文件，并保留你已从笔记本电脑上删除的文件。如果你要复制 SSH 密钥等敏感文件，请使用加密驱动器。
- **复制到另一台机器。** 同样的 `rsync` 可通过 SSH 工作：`rsync -a ~/Work/ nas:Work/`。对于你想在工作时持续镜像的文件夹，请参阅 [shell 函数](28-shell-functions.md) 中的 `rsw`。

代码推送到 git 远程仓库时最安全。关于哪些设置文件值得你保留，请参阅 [dotfiles](44-dotfiles.md)。

无论你选哪一种，与笔记本电脑放在同一个包里的备份只能覆盖可能出问题情况的一半。
