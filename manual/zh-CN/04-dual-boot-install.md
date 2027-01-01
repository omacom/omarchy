# 与 Windows 双启动

你可以将 Omarchy 与 Windows（或另一个操作系统）安装在同一块硬盘上，并在计算机启动时在它们之间进行选择。Omarchy 只需要未分配的空间，你可以通过压缩 Windows 来腾出这部分空间。Omarchy 一侧的加密方式与全盘安装完全相同，使用 LUKS，也就是 Linux 的标准磁盘加密。

整个过程共四步：

1. 如果 Windows 中开启了 [BitLocker](#bitlocker)，先将其关闭。
2. 通过压缩 Windows 分区[腾出空间](#making-space-on-windows)。
3. 将 [Omarchy 安装](#installing-omarchy)到空闲空间中。
4. 在启动时[选择你的操作系统](#choosing-your-os-at-boot)。

开始之前，请备份所有你承受不起丢失的数据。调整分区大小是常规操作，但这仍然是对你的硬盘动手术。

## BitLocker

BitLocker 是 Windows 的磁盘加密功能，如果磁盘仍在使用它，Omarchy 安装程序就会停止。因此请先将其关闭：

1. 在 Windows 中，在 **控制面板 > BitLocker 驱动器加密** 中关闭该磁盘上每个驱动器的 BitLocker，或者关闭 **设置 > 隐私与安全 > 设备加密**。
2. 等待它完成解密之后，再压缩卷。

在这里，暂停 BitLocker 还不够。（暂停是在[设置 Secure Boot](49-security.md#windows-and-bitlocker) 之前要做的事，那是另一项工作。）

![Windows 设置中已关闭设备加密](images/dual-boot-7.webp)

## 在 Windows 上腾出空间

1. 在开始菜单中输入 `disk management`，然后选择 **创建并格式化硬盘分区** 选项。

   ![在 Windows 开始菜单中搜索 "disk management"](images/dual-boot-1.webp)

2. 右键点击 Windows 分区，然后选择 **压缩卷**。

   ![在磁盘管理中右键点击 C: 分区并选择压缩卷](images/dual-boot-2.webp)

3. 输入你希望将卷压缩的容量。这将是你未来 Omarchy 安装的大小，包括其启动分区。

   ![压缩对话框中输入了 51200 MB 作为要压缩的容量](images/dual-boot-3.webp)

完成后，你应该会看到类似这样的界面，其中在本例中 50GB 的部分就是 Omarchy 将要安装的位置。

![磁盘管理显示 C: 分区之后有 50 GB 未分配空间](images/dual-boot-4.webp)

## 安装 Omarchy

启动 Omarchy USB 启动盘，并按照 [安装 Omarchy](02-getting-started.md) 中的说明完成安装程序。唯一的区别出现在你选择磁盘之后：你会看到 **Free space install** 选项。选择它可以防止安装程序抹除整块磁盘。

![安装程序中已选择 "Free space install (alongside existing data)"](images/dual-boot-5.webp)

确认一切看起来都没问题，然后像平常一样等待安装完成。

![安装程序要求确认在 50 GB 空闲空间中安装 Omarchy](images/dual-boot-6.webp)

## 在启动时选择你的操作系统

如何在 Omarchy 和 Windows 之间进行选择，取决于你的引导加载程序，也就是启动操作系统的那个小程序。运行 `omarchy boot backend` 查看你使用的是哪一个：

| 它输出 | 如何进入 Windows |
| --- | --- |
| `systemd-boot` | Windows 会自行出现在启动菜单中。如果菜单没有出现，在计算机启动时按住 `Space`。如果列表中没有 Windows，则改为从计算机自身的启动菜单中选择 Windows Boot Manager。 |
| `limine` | 运行 `limine-scan` 将 Windows 添加到菜单中。Limine 一启动就按任意键以打开菜单。 |

## 重新开启 BitLocker

如果你之后重新开启 BitLocker，请从计算机自身的启动菜单启动 Windows，而不是从 Omarchy 的菜单启动。从 Omarchy 的菜单启动时，Windows 会要求输入其 BitLocker 恢复密钥。

而且如果你之后设置 Secure Boot，请在此之前[暂停 BitLocker](49-security.md#windows-and-bitlocker)。

## 重新安装 Windows

如果这台计算机出厂时预装了 Windows，其产品密钥会存储在固件中。运行 `omarchy windows key` 将其打印出来，这样如果你以后在这台机器上重新安装 Windows，就可以再次激活它。
