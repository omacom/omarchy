# Mac 支持

## 适用于 Apple Silicon 的 Omarchy

适用于 Apple Silicon 的 Omarchy 是 Omacom 的官方解决方案，随 Omarchy 4.5 首次发布。它与 macOS 并存安装，Mac 启动时你在两者之间选择。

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

M4 及更新的 Mac 尚未受支持。M4 支持正在 edge 频道中测试，接下来就会推出。安装程序在更改任何内容之前会先检查你的 Mac。

在任何 Apple Silicon Mac 上，包括 M4 及更新机型，你都可以使用 [Try Omarchy](https://github.com/omacom/try-omarchy) 在虚拟机中运行 Omarchy。

### 所需条件

- macOS 15 Sequoia 或更高版本，以及一个管理员账户
- 为 Omarchy 预留的可用磁盘空间。安装程序会建议一个大小，并允许你更改它。
- Mac 的备份、电源和互联网连接。安装过程会下载数 GB 数据。

### 安装

你从 macOS 中进行安装。使用 [Homebrew](https://brew.sh) 安装 Omarchy Installer：

```sh
brew install omacom/mac/omarchy
```

或者从 [omarchy.org](https://omarchy.org/#install) 下载 Omarchy Installer 并打开它。

安装程序会检查你的 Mac，向你展示方案，并通过缩小 macOS 分区为 Omarchy 腾出空间。macOS 会保留在磁盘上，且不需要 USB 驱动器。第一阶段完成后，它会引导你在 macOS Recovery 中完成设置：关机，按住电源按钮，直到出现“正在载入启动选项”，选择 Omarchy，然后按照步骤操作。

首次启动时，Omarchy 会要求你设置一个用于加密其磁盘的密码。没有恢复密钥：如果你忘记密码，你的 Omarchy 文件将无法恢复。

日后如需在 Omarchy 和 macOS 之间切换，请关机，然后按住电源按钮，直到出现启动选项，再选择其中一个。

### 从 Omarchy Mac 迁移

Omarchy Mac 现在是适用于 Apple Silicon 的 Omarchy 的一部分，所有曾运行它的 Mac 都受支持。你当前的安装会继续运行，其系统软件包仍会更新，但不会再收到 Omarchy 更新。没有截止日期，也没有就地升级：你需要备份、移除旧安装、全新安装，然后恢复。第 2 步到第 5 步在 macOS 中进行，因此在重新启动之前，先在手机上打开此页面。

1. **从 Omarchy 备份到 Mac 之外。** 移除旧安装会将其抹除，且 macOS 无法读取 Omarchy 磁盘。将你的主文件夹复制到外部驱动器或另一台电脑，包括 SSH 和 GPG 密钥、浏览器配置文件以及未推送的工作。使用 `pacman -Qqe > ~/packages.txt` 保存你的软件包列表。也请备份 macOS，因为移除和安装都会调整其磁盘大小。
2. **在 macOS 中启动你的 Mac。** 关机，按住电源按钮，直到出现启动选项，然后选择 macOS。
3. **安装 Omarchy Installer**，如[安装](#installing)中所示。
4. **移除旧安装。** 打开 Omarchy Installer，选择“安装 > 移除 Omarchy”。它会显示将要删除的内容，并将空间归还给 macOS。如果它无法识别你的安装，它会停止且不更改磁盘。请在 [Discord](https://discord.gg/tXFUdasqhY) 中寻求帮助，不要手动删除分区，那样可能会抹除 macOS。
5. **安装适用于 Apple Silicon 的 Omarchy**，使用安装程序进行安装。
6. **恢复你的文件。** 逐项恢复你的设置，不要将整个 `~/.config` 复制并覆盖新默认值，因为旧设置可能会覆盖它们。

### 需要知道的事项

- 在 M1 和 M2 MacBook 上，通过打开盖子或按下电源按钮从睡眠中唤醒。
- 适用于 Apple Silicon 的 Omarchy 与其他所有 Omarchy 机器一样，拥有稳定频道。在 Omarchy 菜单的 _更新 > 频道_ 下切换。
- 有问题或遇到困难：在我们的 [Discord](https://discord.gg/tXFUdasqhY) 中提问。

[安装程序的 README](https://github.com/omacom/omarchy-mac-installer#readme) 涵盖了发布频道、更新安装程序和移除 Omarchy。

## Intel Mac

在一项简单的测试中，我们仅通过安装 Omarchy，就在 2019 款 MacBook Pro 上实现了 36% 的性能提升。

 ![macbook-omarchy](images/macbook-omarchy.webp)

### 在 Mac 上安装 Omarchy

Omarchy 目前仅支持作为**唯一**安装的操作系统。安装过程中，驱动器将被抹除，macOS 将不再可启动。

如果你愿意，日后仍可通过 Internet Recovery 恢复它。

在这一部分，我们假设你已经阅读了[入门指南](02-getting-started.md)，并已准备好 USB 驱动器。如果你还没有，现在就去做。

#### 禁用 Secure Boot

为了启动可启动 USB 以及操作系统，必须禁用 Apple 的 Secure Boot。要禁用它，请执行以下操作：

1. 关闭你的 Mac
2. 将其开机，并_立即_按住 Command-R，直到看到载入屏幕出现
3. 选择你的用户，并在出现提示时输入密码
4. 进入恢复屏幕后，从菜单栏选择 **实用工具 > 启动安全性实用工具**
5. 出现提示时输入密码进行认证
6. 从 Secure Boot 选项中选择“无安全性”
7. 从外部启动选项中选择“允许从外部或可移动介质启动”

#### 开始安装

1. 插入 USB 驱动器
2. 重新启动你的 Mac，并_立即_按住 Option，直到看到启动设备屏幕
3. 选择橙色的 EFI Boot 设备
4. 按照[常规安装方式](02-getting-started.md)继续

安装程序会检测 Mac 硬件并自动应用所需的修复：Broadcom Wi-Fi 驱动程序和固件、配备 Broadcom 1570 的机器上的 FaceTime HD 摄像头驱动程序（其固件会在 Mac 联网后从 Apple 下载，因为安装程序可离线工作）、需要它的 MacBook 机型上的 SPI 键盘驱动程序，以及这些相同机型上的 NVMe 挂起修复。

### 已知限制

社区成员一直在努力解决这些挑战，因此如果这些问题对你造成困扰，请加入我们 [Discord](https://discord.gg/tXFUdasqhY) 中的 #omarchy-on-other，看看是否有最新的解决方法。

#### FaceTime HD 摄像头

如果 Mac 休眠时摄像头驱动程序处于已加载状态，它会导致机器死机，因此会先将其卸载。如果某个应用正打开着摄像头，它就无法卸载，因此休眠会被取消，并会发送一条注明该应用名称的通知：关闭该应用，然后再次休眠。这包括电池电量严重不足时自动休眠，以及先挂起再休眠（suspend-then-hibernate），后者会在挂起之前就被拒绝。当摄像头打开时，普通挂起会被驱动程序本身拒绝，且不会发送通知。

摄像头的固件从 Apple 下载，因此只有 Mac 曾联网后摄像头才能工作。下载会在启动时开始，当问题出在网络上时，每 15 分钟重试一次；如果 Apple 的文件已更改，它会停止并等待 Omarchy 更新。如果摄像头没有出现，`journalctl -u facetimehd-firmware-fetcher` 会说明原因，`sudo systemctl restart facetimehd-firmware-fetcher` 会再次尝试，如果下载已完成但摄像头仍未出现，重新启动会加载驱动程序。

#### 配备 T1 芯片的设备

Apple T1 芯片于 2016 年末推出，仅用于第一代配备 Touch Bar 的 MacBook Pro 机型。
- MacBook Pro 13 英寸（2016 年，两个 Thunderbolt 3 端口）– 型号：A1706
- MacBook Pro 13 英寸（2016 年，四个 Thunderbolt 3 端口）– 型号：A1708
- MacBook Pro 15 英寸（2016 年）– 型号：A1707

#### 已知问题

- Touch Bar 无法使用
- 声音无法工作

#### 配备 T2 芯片的设备

Apple T2 安全芯片于 2017 年推出。T2 芯片随着 2020 年开始向 Apple Silicon（M 系列芯片）过渡而停产。

- iMac Pro（2017 年）– 型号：A1862
- MacBook Pro 13 英寸（2018 年，四个 Thunderbolt 3 端口）– 型号：A1989
- MacBook Pro 15 英寸（2018 年）– 型号：A1990
- MacBook Air（Retina，13 英寸，2018 年）– 型号：A1932
- Mac mini（2018 年）– 型号：A1998
- MacBook Pro 13 英寸（2019 年，两个 Thunderbolt 3 端口）– 型号：A2159
- MacBook Pro 13 英寸（2019 年，四个 Thunderbolt 3 端口）– 型号：A2178
- MacBook Pro 15 英寸（2019 年）– 型号：A1990
- iMac（Retina 5K，27 英寸，2020 年）– 型号：A2115（iMac20,1 和 iMac20,2）
- MacBook Pro 13 英寸（2020 年，两个 Thunderbolt 3 端口）– 型号：A2265
- MacBook Pro 15 英寸（2020 年）– 型号：A1990

在这些机型上，安装程序会自动设置打过补丁的 `linux-t2` 内核、T2 音频配置、Apple 的 Broadcom Wi-Fi/Bluetooth 固件，以及通过 `t2fanrd` 实现的风扇控制。Touch Bar 运行在内核内置的类似 Boot Camp 的支持之上。

#### iMac Retina 5K (2017)

2017 款 27 英寸 iMac 没有 T2 芯片，因此安装程序会像设置其他 Intel Mac 一样设置它。

- iMac（Retina 5K，27 英寸，2017 年）– 型号：A1419

#### 已知问题

- 显示器无法以其原生 5120×2880 分辨率运行：该面板由两个图块组成，默认驱动程序只点亮其中一个
- 声音无法工作
- 亮度控制不起作用
- 睡眠会使机器死机；只有断电重启才能恢复

一个针对此机型的社区修补程序修复了显示、声音和亮度：[omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3)。
