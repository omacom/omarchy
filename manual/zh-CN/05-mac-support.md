# Mac 支持

Omarchy 可以在两种 Mac 上运行，但两种安装方式几乎没有什么共同之处：

- **[Apple Silicon Mac](#omarchy-for-apple-silicon)**（M1、M2、M3 和 MacBook Neo）从 macOS 安装，Omarchy 与 macOS 并存。
- **[Intel Mac](#intel-macs)** 像 PC 一样从 U 盘安装，Omarchy 会取代 macOS。

收到关于 Omarchy Mac 的通知？请前往[从 Omarchy Mac 迁移](#coming-from-omarchy-mac)。

## 适用于 Apple Silicon 的 Omarchy

适用于 Apple Silicon 的 Omarchy 是 Omacom 的官方解决方案。它安装在 macOS 旁边，Mac 启动时你可以在两者之间选择。

它可以在以下 Mac 上运行：

| Mac | 芯片 |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 及更新的 Mac 尚不受支持。M4 支持正在 edge 频道上测试，接下来就会推出。安装程序在做出任何更改之前会先检查你的 Mac。

在任何 Apple Silicon Mac 上，包括 M4 及更新机型，你都可以使用 [Try Omarchy](https://github.com/omacom/try-omarchy) 在虚拟机中运行 Omarchy。

### 你需要准备

- macOS 15 Sequoia 或更高版本，以及一个管理员账户
- 为 Omarchy 预留的可用磁盘空间。安装程序会建议一个大小，并允许你更改。
- Mac 的备份、电源和互联网连接。安装过程会下载数 GB 的数据。

### 安装

你从 macOS 进行安装。macOS 会保留在磁盘上，不需要 USB 驱动器。

1. 获取 Omarchy Installer。可以使用 [Homebrew](https://brew.sh) 安装它：

   ```sh
   brew install omacom/mac/omarchy
   ```

   或者从 [omarchy.org](https://omarchy.org/#install) 下载并打开它。

2. 运行安装程序。它会检查你的 Mac，向你展示安装计划，并通过缩小 macOS 分区为 Omarchy 腾出空间。
3. 第一阶段完成后，按照安装程序的引导，在 macOS Recovery 中完成设置：关机，按住电源按钮，直到出现“Loading startup options”，选择 Omarchy，然后按照步骤操作。
4. 首次启动时，选择用于加密 Omarchy 磁盘的密码。没有恢复密钥：如果你忘记密码，你的 Omarchy 文件将无法恢复。

### 在 Omarchy 和 macOS 之间切换

关机，然后按住电源按钮，直到出现启动选项，然后选择一个。

### 注意事项

- 在 M1 和 M2 MacBook 上，通过打开盖子或按下电源按钮从睡眠中唤醒。
- 新安装默认使用 edge [频道](47-updates.md#four-channels)。和其他所有 Omarchy 机器一样，也有 stable 频道：在 Omarchy 菜单的 _Update > Channel_ 下切换。
- Apple Silicon Mac 上不提供休眠和 Secure Boot。
- 有问题或疑问：请在 [Discord](https://discord.gg/tXFUdasqhY) 中询问。

[安装程序的 README](https://github.com/omacom/omarchy-mac-installer#readme) 介绍了发布频道、更新安装程序和移除 Omarchy。

## Intel Mac

在一项简单测试中，一台 2019 年的 MacBook Pro 仅通过安装 Omarchy 就获得了 36% 的性能提升。

![同一套测试套件在 macOS 上耗时 396 秒，在 Omarchy 上耗时 253 秒](images/macbook-omarchy.webp)

在 Intel Mac 上，Omarchy 必须是安装的**唯一**操作系统。安装过程中，驱动器会被抹除，macOS 将不再可启动。如果你愿意，之后仍然可以通过 Internet Recovery 恢复 macOS。

### 在 Intel Mac 上安装

请先阅读[安装 Omarchy](02-getting-started.md)，并准备好带有 x86 ISO 的 U 盘。然后还有两个 Mac 特有的部分：让 Mac 从 USB 启动，以及从 U 盘启动。

#### 1. 禁用 Secure Boot

必须关闭 Apple 的 Secure Boot，才能启动 U 盘和 Omarchy 本身：

1. 关闭你的 Mac。
2. 打开它，并*立即*按住 `Cmd + R`，直到看到加载屏幕出现。
3. 选择你的用户，并在提示时输入密码。
4. 进入恢复屏幕后，从菜单栏选择 _Utilities > Startup Security Utility_。
5. 在提示进行身份验证时输入你的密码。
6. 从 Secure Boot 选项中选择 **No Security**。
7. 从 External Boot 选项中选择 **Allow booting from external or removable media**。

#### 2. 开始安装

1. 插入 U 盘。
2. 重启你的 Mac，并*立即*按住 `Option`，直到看到启动设备屏幕。
3. 选择橙色的 EFI Boot 设备。
4. 按照[正常安装流程](02-getting-started.md)继续。

安装程序会检测 Mac 硬件并自动应用所需的修复：

- Broadcom Wi-Fi 驱动程序和固件。
- 配备 Broadcom 1570 的机器上的 FaceTime HD 摄像头驱动程序。由于安装程序是离线工作的，其固件会在 Mac 联网后从 Apple 下载。
- 需要它的 MacBook 机型上的 SPI 键盘驱动程序，以及针对同一批机型的 NVMe 挂起修复。

### 哪些 Intel Mac 可以使用，效果如何

哪些功能可用主要取决于 Mac 配备的是哪种 Apple 安全芯片。

| Mac | 型号 | 芯片 | 预期表现 |
| --- | --- | --- | --- |
| MacBook Pro 13 英寸（2016，两个 Thunderbolt 3 端口） | A1706 | T1 | Touch Bar 和声音无法工作 |
| MacBook Pro 13 英寸（2016，四个 Thunderbolt 3 端口） | A1708 | T1 | Touch Bar 和声音无法工作 |
| MacBook Pro 15 英寸（2016） | A1707 | T1 | Touch Bar 和声音无法工作 |
| iMac（Retina 5K，27 英寸，2017） | A1419 | 无 | 见[下文](#imac-retina-5k-2017) |
| iMac Pro（2017） | A1862 | T2 | 自动完成设置 |
| MacBook Pro 13 英寸（2018，四个 Thunderbolt 3 端口） | A1989 | T2 | 自动完成设置 |
| MacBook Pro 15 英寸（2018） | A1990 | T2 | 自动完成设置 |
| MacBook Air（Retina，13 英寸，2018） | A1932 | T2 | 自动完成设置 |
| Mac mini（2018） | A1998 | T2 | 自动完成设置 |
| MacBook Pro 13 英寸（2019，两个 Thunderbolt 3 端口） | A2159 | T2 | 自动完成设置 |
| MacBook Pro 13 英寸（2019，四个 Thunderbolt 3 端口） | A2178 | T2 | 自动完成设置 |
| MacBook Pro 15 英寸（2019） | A1990 | T2 | 自动完成设置 |
| iMac（Retina 5K，27 英寸，2020） | A2115 (iMac20,1 and iMac20,2) | T2 | 自动完成设置 |
| MacBook Pro 13 英寸（2020，两个 Thunderbolt 3 端口） | A2265 | T2 | 自动完成设置 |
| MacBook Pro 15 英寸（2020） | A1990 | T2 | 自动完成设置 |

T1 芯片仅用于 2016 年末推出的第一代带 Touch Bar 的 MacBook Pro 机型。T2 芯片于 2017 年推出，一直使用到 2020 年转向 Apple Silicon 为止。

在 T2 机型上，安装程序会自动设置打过补丁的 `linux-t2` 内核、T2 音频配置、Apple 的 Broadcom Wi-Fi/Bluetooth 固件，以及通过 `t2fanrd` 进行的风扇控制。Touch Bar 运行在内核内置的 Boot Camp 风格支持之上。

社区一直在努力解决剩余的缺口，所以如果其中某个问题困扰着你，请加入 [Discord](https://discord.gg/tXFUdasqhY) 中的 #omarchy-on-other，看看是否有最新的修复方案。

#### iMac Retina 5K (2017)

2017 年的 27 英寸 iMac 没有 T2 芯片，因此安装程序会像对待其他 Intel Mac 一样设置它。它存在以下已知问题：

- 显示屏无法以其原生 5120×2880 分辨率运行：面板由两块拼接而成，自带驱动只能点亮其中一块。
- 声音无法工作。
- 亮度控制没有效果。
- 睡眠会使机器挂起，只能通过重新开关机来恢复。

针对该机型的社区修补程序修复了显示、声音和亮度问题：[omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3)。

### FaceTime HD 摄像头

关于 Intel Mac 上的内置摄像头，有两点需要了解：

**它只有在 Mac 联网后才能工作。** 摄像头的固件会从 Apple 下载。下载会在启动时开始，当问题出在网络上时，每 15 分钟重试一次；如果 Apple 的文件已经更改，它会停止并等待 Omarchy 更新。如果摄像头没有出现：

| 命令 | 作用 |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | 说明下载失败的原因 |
| `sudo systemctl restart facetimehd-firmware-fetcher` | 再次尝试下载 |

如果下载已经完成，但摄像头仍然没有出现，请重启以加载驱动程序。

**休眠前请关闭摄像头应用。** 如果摄像头驱动程序在 Mac 休眠时已加载，它会使机器挂起，因此 Omarchy 会先卸载它，而当某个应用正在使用摄像头时，它无法被卸载。在这种情况下，休眠会被取消，并会显示一条指明该应用的通知：关闭它，然后再次休眠。这包括电池电量危急时自动休眠，以及 suspend-then-hibernate，后者会在挂起之前就被拒绝。普通的挂起在摄像头打开时会被驱动程序本身拒绝，且不会有通知。

## 从 Omarchy Mac 迁移

Omarchy Mac 是早期适用于 Apple Silicon Mac 的 Omarchy，现已成为适用于 Apple Silicon 的 Omarchy 的一部分，所有运行过它的 Mac 都受支持。你当前的安装会继续运行，其系统软件包仍会更新，但它不会再获得 Omarchy 更新。

没有截止日期，也没有就地升级：你需要备份、移除旧安装、全新安装，然后恢复。第 2 步到第 5 步在 macOS 中进行，因此请在重启前在手机上打开此页面。

1. **从 Omarchy 中备份，备份到 Mac 之外。** 移除旧安装会将其抹除，而 macOS 无法读取 Omarchy 磁盘。将你的 home 文件夹复制到外部驱动器或另一台计算机，包括 SSH 和 GPG 密钥、浏览器配置文件和未推送的工作。使用 `pacman -Qqe > ~/packages.txt` 保存你的软件包列表。也请备份 macOS，因为移除和安装都会调整其磁盘大小。
2. **在 macOS 中启动你的 Mac。** 关机，按住电源按钮，直到出现启动选项，然后选择 macOS。
3. **安装 Omarchy Installer**，如[安装](#installing)中所示。
4. **移除旧安装。** 打开 Omarchy Installer 并选择 _Installation > Remove Omarchy_。它会展示将要删除的内容，并将空间归还给 macOS。如果它无法识别你的安装，它会停止且不更改磁盘。请在 [Discord](https://discord.gg/tXFUdasqhY) 中寻求帮助，而不是手动删除分区，那样可能会抹除 macOS。
5. **使用安装程序安装适用于 Apple Silicon 的 Omarchy。**
6. **恢复你的文件。** 一点一点地恢复你的设置，而不是将整个 `~/.config` 复制到新默认设置之上，因为旧设置可能会覆盖它们。
