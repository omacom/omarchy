# 双系统安装

你可以将 Omarchy 安装到单个分区中，与 Windows 或其他系统并存。

这种安装方式默认仍为该分区提供 LUKS 加密，因此实际上与整盘安装没有区别，只是要求磁盘上有可用的空闲空间。

## 在 Windows 中腾出空间

若要与 Windows 并存安装，请在开始菜单中输入 `disk management`，并选择 **创建并格式化硬盘分区** 选项。

 ![dual-boot-1](images/dual-boot-1.webp)

找到相应的分区，右键点击它，然后选择 **压缩卷**。

![dual-boot-2](images/dual-boot-2.webp)

 输入你想要压缩的容量。请注意，这将是你将来安装 Omarchy 的大小，其中包含启动分区。

 ![dual-boot-3](images/dual-boot-3.webp)

完成后，你应该会看到类似这样的界面，其中 50GB 的部分就是本例中我们将要安装 Omarchy 的位置。

 ![dual-boot-4](images/dual-boot-4.webp)

## 安装 Omarchy

Omarchy 的安装过程实际上与正常安装相同。选择磁盘后，你会看到 **空闲空间安装** 选项。选择该选项，以免擦除整个磁盘。

 ![dual-boot-5](images/dual-boot-5.webp)

确认一切无误，然后像正常安装一样等待安装完成。
 ![dual-boot-6](images/dual-boot-6.webp)

## 将其他系统添加到引导加载程序

完成 Omarchy 安装后，你会注意到 Limine 引导加载程序现在是默认的。有了它，你还可以为你的其他系统（例如 Windows）向 Limine 添加选项。

若要添加其他操作系统，请运行 `limine-scan`，并按照提示将需要的条目添加到你的 Limine 配置中。启动菜单默认保持隐藏，并在一秒后启动 Omarchy。若要选择 Windows 或其他条目，请在 Limine 一启动时立即按下任意键；菜单出现后，使用方向键选择一个条目，然后按 Enter。如果你还没来得及按键 Omarchy 就已启动，请重新启动并重试。

## Bitlocker

务必注意，这种安装方式与 Bitlocker 不兼容，因为它加密的是整个驱动器，而不仅仅是分区。如果你遇到提示 Bitlocker 已启用的错误，请启动到 Windows，进入 **设置 -> 隐私和安全性 -> 设备加密**，并关闭 Bitlocker。解密驱动器可能需要一些时间。

 ![dual-boot-7](images/dual-boot-7.webp)

## 重新安装 Windows

如果这台电脑出厂时预装了 Windows，其产品密钥会存储在固件中。运行 `omarchy windows key` 将其打印出来，这样如果你以后在这台机器上重新安装 Windows，就可以再次激活它。
