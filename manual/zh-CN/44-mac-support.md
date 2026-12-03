# Mac 支持

## 适用于 Apple Silicon 的 Omarchy

适用于 Apple Silicon 的 Omarchy 是 Omacom 官方解决方案，随 Omarchy 4.5 首次发布。它与 macOS 并存安装，Mac 启动时你在两者之间选择。

收到有关 Omarchy Mac 的通知？请前往[从 Omarchy Mac 迁移](#coming-from-omarchy-mac)。

它可在以下 Mac 上运行：

| Mac | 芯片 |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 及更新的 Mac 尚不受支持。M4 支持正在 edge 渠道中测试，接下来就会推出。安装程序在更改任何内容之前会检查你的 Mac。

在任何 Apple Silicon Mac 上，包括 M4 及更新的型号，你都可以使用 [Try Omarchy](https://github.com/omacom/try-omarchy) 在虚拟机中运行 Omarchy。

### 所需条件

- macOS 15 Sequoia 或更高版本，以及一个管理员账户
- 为 Omarchy 预留的可用磁盘空间。安装程序会建议一个大小，并允许你更改。
- 对你的 Mac 进行备份，并准备好电源和互联网连接。安装将下载数 GB 数据。

### 安装

你在 macOS 中进行安装。使用 [Homebrew](https://brew.sh) 安装 Omarchy Installer：

```sh
brew install omacom/mac/omarchy
```

或从 [omarchy.org](https://omarchy.org/#install) 下载 Omarchy Installer 并打开它。

安装程序会检查你的 Mac，向你展示计划，并通过缩小 macOS 分区为 Omarchy 腾出空间。macOS 会保留在磁盘上，且不需要 USB 驱动器。第一阶段完成后，它会引导你在 macOS Recovery 中完成设置：关机，按住电源按钮，直到出现“正在载入启动选项”，选择 Omarchy，然后按照步骤操作。

首次启动时，Omarchy 会要求你设置一个用于加密其磁盘的密码。没有恢复密钥：如果你忘记密码，你的 Omarchy 文件将无法恢复。

之后要在 Omarchy 和 macOS 之间切换，请关机，然后按住电源按钮，直到出现启动选项，然后选择其中一个。

### 从 Omarchy Mac 迁移

Omarchy Mac 现在已成为适用于 Apple Silicon 的 Omarchy 的一部分，所有运行过它的 Mac 都受支持。你当前的安装会继续运行，其系统软件包仍会更新，但它不会再收到 Omarchy 更新。没有截止日期，也没有就地升级：你需要备份、移除旧安装、全新安装，然后恢复。步骤 2 至 5 在 macOS 中进行，因此请在重启前先在手机上打开此页面。

1. **从 Omarchy 中备份，并将备份保存到 Mac 之外。** 移除旧安装会将其抹除，且 macOS 无法读取 Omarchy 磁盘。将你的主文件夹复制到外部驱动器或另一台计算机，包括 SSH 和 GPG 密钥、浏览器配置文件和未推送的工作。使用 `pacman -Qqe > ~/packages.txt` 保存你的软件包列表。也请备份 macOS，因为移除和安装都会调整其磁盘大小。
2. **在 macOS 中启动你的 Mac。** 关机，按住电源按钮，直到出现启动选项，然后选择 macOS。
3. **安装 Omarchy Installer**，如[安装](#installing)所示。
4. **移除旧安装。** 打开 Omarchy Installer 并选择 Installation > Remove Omarchy。它会显示将要删除的内容，并将空间归还给 macOS。如果它无法识别你的安装，它会停止且不更改磁盘。请在 [Discord](https://discord.gg/tXFUdasqhY) 中寻求帮助，而不是手动删除分区，手动删除可能会抹除 macOS。
5. **使用安装程序安装适用于 Apple Silicon 的 Omarchy**。
6. **恢复你的文件。** 一点一点地恢复你的设置，而不是将整个 `~/.config` 复制到新默认值之上，因为旧设置可能会覆盖它们。

### 须知

- 在 M1 和 M2 MacBook 上，通过打开盖子或按电源按钮从睡眠中唤醒。
- 有疑问或问题：请在我们的 [Discord](https://discord.gg/tXFUdasqhY) 中询问。

[安装程序的 README](https://github.com/omacom/omarchy-mac-installer#readme) 涵盖了发布渠道、更新安装程序和移除 Omarchy。

## Intel Macs

在一项简单测试中，我们仅通过安装 Omarchy，就让一台 2019 款 MacBook Pro 获得了 36% 的性能提升。

 ![macbook-omarchy](images/macbook-omarchy.webp)

### 在 Mac 上安装 Omarchy

目前，Omarchy 仅支持作为**唯一**安装的操作系统。安装过程中，驱动器将被抹除，MacOS 将无法再启动。

如果你愿意，之后仍可通过 Internet Recovery 恢复它。

在这一部分，我们假设你已经查阅了[入门指南](02-getting-started.md)，并已准备好 USB 驱动器。如果你还没有，现在就去做。

#### 禁用 Secure Boot

必须禁用 Apple 的 Secure Boot，才能启动可启动 USB 以及该操作系统。要禁用它，请执行以下操作：

1. 关闭你的 Mac
2. 开机，并_立即_按住 Command-R，直到看到载入屏幕出现
3. 选择你的用户，并在提示时输入密码
4. 进入恢复屏幕后，从菜单栏中选择 **Utilities > Startup Security Utility**
5. 在提示进行身份验证时输入密码
6. 从 Secure Boot 选项中选择“无安全性”
7. 从 External Boot 选项中选择“允许从外部或可移动介质启动”

#### 开始安装

1. 插入 USB 驱动器
2. 重启你的 Mac，并_立即_按住 Option，直到看到启动设备屏幕
3. 选择橙色的 EFI Boot 设备
4. 继续[按正常流程安装](02-getting-started.md)

安装程序会检测 Mac 硬件并自动应用所需的修复：Broadcom Wi-Fi 驱动程序和固件、配备 Broadcom 1570 的机器上的 FaceTime HD 摄像头驱动程序（由于安装程序可离线工作，其固件会在 Mac 联网后从 Apple 下载）、需要它的 MacBook 型号上的 SPI 键盘驱动程序，以及适用于这些相同型号的 NVMe 挂起修复。

### 已知限制

社区成员一直在努力解决这些挑战，因此如果这些问题对你造成困扰，请在我们的 [Discord](https://discord.gg/tXFUdasqhY) 中加入 #omarchy-on-other，看看是否有最新的解决方法。

#### FaceTime HD 摄像头

如果摄像头驱动程序在 Mac 休眠时已加载，它会使机器挂起，因此会先卸载它。当某个应用打开摄像头时，它无法被卸载，因此休眠会被取消，并通过一条指明该应用的通知进行提示：关闭它，然后再次休眠。这包括在电池电量严重不足时自动休眠，以及 suspend-then-hibernate，后者会在挂起之前被拒绝。普通挂起在摄像头打开时会被驱动程序本身拒绝，且没有通知。

摄像头的固件从 Apple 下载，因此摄像头只有在 Mac 联网后才能工作。下载在启动时开始，当问题出在网络上时，每 15 分钟重试一次；如果 Apple 的文件已更改，它会停止并等待 Omarchy 更新。如果摄像头没有出现，`journalctl -u facetimehd-firmware-fetcher` 会说明原因，`sudo systemctl restart facetimehd-firmware-fetcher` 会再次尝试，如果下载已完成但摄像头仍不在，重启会加载驱动程序。

#### 配备 T1 芯片的设备

Apple T1 芯片于 2016 年末推出，仅用于配备 Touch Bar 的第一代 MacBook Pro 型号。
- MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) – Model: A1706
- MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) – Model: A1708
- MacBook Pro 15-inch (2016) – Model: A1707

#### 已知问题

- Touch Bar 无法使用
- 声音无法工作

#### 配备 T2 芯片的设备

Apple T2 安全芯片于 2017 年推出。随着 2020 年开始向 Apple silicon（M 系列芯片）过渡，T2 芯片已停产。

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) – Model: A1989
- MacBook Pro 15-inch (2018) – Model: A1990
- MacBook Air (Retina, 13-inch, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) – Model: A2159
- MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) – Model: A2178
- MacBook Pro 15-inch (2019) – Model: A1990
- iMac (Retina 5K, 27-inch, 2020) – Model: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) – Model: A2265
- MacBook Pro 15-inch (2020) – Model: A1990

在这些型号上，安装程序会自动设置打过补丁的 `linux-t2` 内核、T2 音频配置、Apple 的 Broadcom Wi-Fi/Bluetooth 固件，以及通过 `t2fanrd` 实现的风扇控制。Touch Bar 运行于内核内置的 Boot Camp 风格支持之上。

#### iMac Retina 5K (2017)

2017 款 27 英寸 iMac 没有 T2 芯片，因此安装程序会像设置其他 Intel Mac 一样设置它。

- iMac (Retina 5K, 27-inch, 2017) – Model: A1419

#### 已知问题

- 显示屏无法以其原生 5120×2880 运行：面板由两块拼贴组成，标配驱动只能点亮其中一块
- 声音无法工作
- 亮度控制不起作用
- 睡眠会使机器挂起；只能通过断电重启来恢复

一个针对该型号的社区补丁程序修复了显示屏、声音和亮度：[omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3)。
