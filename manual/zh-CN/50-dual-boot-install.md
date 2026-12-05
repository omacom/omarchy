# 双系统安装

你可以将 Omarchy 安装到单个分区中，与 Windows 或其他安装并存。

这种安装方式仍会使用 LUKS 加密该分区，因此它实际上与整盘安装没有区别，只是要求磁盘上有可用的空闲空间。

## 在 Windows 上腾出空间

要在 Windows 旁边安装，请在开始菜单中输入 `disk management`，并选择 **创建并格式化硬盘分区** 选项。

 ![dual-boot-1](images/dual-boot-1.webp)

如果 Windows 使用 BitLocker，请先[关闭它](#bitlocker)。然后右键单击该分区，并选择 **压缩卷**。

![dual-boot-2](images/dual-boot-2.webp)

 输入你想要压缩卷的量。请注意，这将是你日后安装 Omarchy 的大小，其中包含启动分区。

 ![dual-boot-3](images/dual-boot-3.webp)

完成后，你应该会看到类似这样的情况，其中 50GB 部分就是我们将在本示例中安装 Omarchy 的位置。

 ![dual-boot-4](images/dual-boot-4.webp)

## 安装 Omarchy

Omarchy 的安装过程实际上与正常安装相同。选择磁盘后，你会看到 **空闲空间安装** 选项。选择该选项，以免抹除整个磁盘。

 ![dual-boot-5](images/dual-boot-5.webp)

确认一切无误，然后像往常一样等待安装完成。
 ![dual-boot-6](images/dual-boot-6.webp)

## 在启动时选择你的操作系统

运行 `omarchy-boot-backend` 查看你使用的是哪种启动菜单：

- **`systemd-boot`：** Windows 会自行显示在菜单中。如果菜单没有出现，请在计算机启动时按住 `Space`。如果 Windows 未列出，则改为从计算机自身的启动菜单中选择 Windows Boot Manager。
- **`limine`：** 运行 `limine-scan` 将 Windows 添加到菜单中。Limine 一启动，就按任意键打开菜单。

## BitLocker

如果磁盘仍在使用 BitLocker，安装程序会停止。在 Windows 中，在 **控制面板 > BitLocker 驱动器加密** 中关闭该磁盘上每个驱动器的 BitLocker，或者关闭 **设置 > 隐私和安全性 > 设备加密**。等到解密完成后再压缩卷。暂停 BitLocker 是不够的。

 ![dual-boot-7](images/dual-boot-7.webp)

如果你之后重新启用 BitLocker，请从计算机自身的启动菜单启动 Windows，而不是从 Omarchy 的菜单启动。从 Omarchy 的菜单启动时，Windows 会要求提供其 BitLocker 恢复密钥。另外，在设置 Secure Boot 之前，请[暂停 BitLocker](48-security.md#windows-and-bitlocker)。

## 重新安装 Windows

如果这台计算机出厂时预装了 Windows，其产品密钥存储在固件中。运行 `omarchy windows key` 将其打印出来，这样如果你以后在这台机器上重新安装 Windows，就可以再次激活 Windows。
