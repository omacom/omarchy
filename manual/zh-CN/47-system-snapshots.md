# 系统快照

每次 Omarchy 更新时，我们都会自动创建快照，但如果你想创建自己的快照，可以使用 `omarchy-snapshot create`。

如何启动和恢复快照，取决于你的机器启动时使用的引导加载程序。新的 UEFI 安装使用 systemd-boot；较旧的安装、BIOS 机器和 Intel Mac 使用 Limine。`omarchy-boot-backend` 会告诉你你使用的是哪一个。当你运行 _Setup > Security > Secure Boot_ 时，较旧的安装会迁移到 systemd-boot（参见 [Secure Boot](48-security.md#secure-boot)）。该迁移无法撤销，并且会删除在此之前创建的快照，因此请先确保你不需要其中任何一个。

## 使用 systemd-boot

在 Omarchy 菜单中选择 _System > Snapshots_，然后选择你想要启动进入的快照。机器会重启并进入该快照一次。或者在机器启动时按住 Space 查看启动菜单，其中每个快照都按从新到旧的顺序列出，并附有其 Omarchy 版本和日期。

快照启动时会在顶部叠加一个临时层，因此你可以像平常一样使用它，但你所做的任何更改都会在下次重启时消失。要保留它，就把它设为你的系统：点击登录时出现的通知，选择 _System > Snapshots > Restore This Snapshot_，或者运行 `omarchy-snapshot restore`。恢复会在机器重启时进行。之前的系统会以 _Before restore_ 的形式保留在启动菜单中，而 `omarchy-snapshot restore backup` 可以把它恢复回来。

从终端：

- `omarchy-snapshot list` 列出你可以启动的快照；
- `omarchy-snapshot boot 12` 重启并进入快照 12 一次；
- `omarchy-snapshot restore 12` 在下次重启时将快照 12 设为系统，而 `omarchy-snapshot restore --cancel` 可以在那次重启之前改变主意。

## 使用 Limine

要启动和恢复快照，你需要从 Limine 引导加载程序中选择它。启动菜单默认保持隐藏，因此在 Limine 启动时立即按任意键即可将其调出。

在该屏幕上，根据日期和版本选择你想要启动进入的快照。快照时 Omarchy 的版本可以在左下角看到。

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

当你进入之后，会弹出一个通知，告知你正处于一个可启动的快照中，如果你点击它，就会开始恢复过程。或者，你也可以使用 `omarchy-snapshot restore`。

 ![snapshots-restore](images/snapshots-restore.webp)

## 恢复涵盖的范围

恢复会带回你的根文件系统，但不会带回你的 `/home`。因此，它适用于回退一次损坏的系统更新，但不适用于恢复丢失的个人文件。

这也意味着你的 `~/.config` 目录会保持原样。因此，如果你回退到某个库或应用程序的较早版本，而该库或应用程序以新格式存储配置文件，你就必须手动处理这个问题。

Omarchy 自己关于哪些迁移已经运行过的记录也是如此：它位于你的主目录中，因此在恢复后依然保留。在快照创建之后运行过的迁移会继续标记为已完成，即使它们对根文件系统所做的更改已经被回退，而且下一次 `omarchy update` 也不会再次运行它们。因此，如果你在恢复后再次更新，而某个较早更新曾经设置好的东西仍然缺失，这很可能就是原因。
