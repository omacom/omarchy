# 与 Windows 双启动

你可以将 Omarchy 与 Windows（或其他操作系统）安装在同一块驱动器上，并在电脑启动时在它们之间进行选择。Omarchy 只需要未分配的空间，你可以通过缩小 Windows 分区来腾出这些空间。Omarchy 一侧的加密方式与整盘安装完全相同，使用 LUKS，即标准的 Linux 磁盘加密。

整个过程分为四个步骤：

1. 在 Windows 中关闭 [BitLocker](#bitlocker)（如果它已开启）。
2. 通过缩小 Windows 分区[腾出空间](#making-space-on-windows)。
3. 将 [Omarchy 安装](#installing-omarchy)到可用空间中。
4. 在启动时[选择你的操作系统](#choosing-your-os-at-boot)。

开始之前，请备份所有你承受不起丢失的内容。调整分区大小是常规操作，但这仍然是对驱动器动手术。

## BitLocker

BitLocker 是 Windows 的磁盘加密功能，如果磁盘仍在使用它，Omarchy 安装程序就会停止。所以先将其关闭：

1. 在 Windows 中，在 **Control Panel > BitLocker Drive Encryption** 中为该磁盘上的每个驱动器关闭 BitLocker，或者关闭 **Settings > Privacy & security > Device encryption**。
2. 等待解密完成后再缩小卷。

在这里，暂停 BitLocker 是不够的。（暂停是在[设置 Secure Boot](49-security.md#windows-and-bitlocker) 之前要做的事，那是另一项工作。）

![已关闭 Device encryption 的 Windows Settings](images/dual-boot-7.webp)

## 在 Windows 上腾出空间

1. 在开始菜单中输入 `disk management`，并选择 **Create and format hard disk partitions** 选项。

![在 Windows 开始菜单中搜索 "disk management"](images/dual-boot-1.webp)

2. 右键单击 Windows 分区，然后选择 **Shrink Volume**。

![在 Disk Management 中右键单击 C: 分区并选择 Shrink Volume](images/dual-boot-2.webp)

3. 输入你希望缩小的量。这将是你未来 Omarchy 安装的大小，包括其启动分区。

![在 Shrink 对话框中输入了 51200 MB 作为要缩小的量](images/dual-boot-3.webp)

完成后，你应该会看到类似这样的画面，其中本例中的 50GB 部分就是 Omarchy 将要安装的位置。

![Disk Management 显示 C: 分区之后有 50 GB 的未分配空间](images/dual-boot-4.webp)

## 安装 Omarchy

启动 Omarchy USB 启动盘，并像[安装 Omarchy](02-getting-started.md) 中那样完成安装程序。唯一的区别出现在你选择磁盘之后：你会看到 **Free space install** 选项。选择它，以防安装程序擦除整块磁盘。

![安装程序中已选择 "Free space install (alongside existing data)"](images/dual-boot-5.webp)

确认一切无误，然后像平常一样等待安装完成。

![安装程序要求确认在 50 GB 可用空间中安装 Omarchy](images/dual-boot-6.webp)

## 在启动时选择你的操作系统

如何在 Omarchy 和 Windows 之间进行选择，取决于你的引导加载程序，也就是启动操作系统的那个小程序。运行 `omarchy boot backend` 查看你使用的是哪一个：

| 它打印的内容 | 如何进入 Windows |
| --- | --- |
| `systemd-boot` | Windows 会自行出现在启动菜单中。如果菜单没有出现，在电脑启动时按住 `Space`。如果 Windows 未列出，则改为从电脑自带的启动菜单中选择 Windows Boot Manager。 |
| `limine` | 运行 `limine-scan` 将 Windows 添加到菜单中。Limine 一启动就按任意键以打开菜单。 |

## 重新开启 BitLocker

如果你之后重新开启 BitLocker，请从电脑自带的启动菜单启动 Windows，而不是从 Omarchy 的菜单启动。从 Omarchy 的菜单启动时，Windows 会要求提供其 BitLocker 恢复密钥。

如果你之后设置 Secure Boot，请在此之前[暂停 BitLocker](49-security.md#windows-and-bitlocker)。

## 重新安装 Windows

如果这台电脑出厂时预装了 Windows，其产品密钥会存储在固件中。运行 `omarchy windows key` 将其打印出来，这样如果你日后在这台机器上重新安装 Windows，就可以再次激活它。
