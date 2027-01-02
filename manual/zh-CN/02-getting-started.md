# 安装 Omarchy

在 Apple Silicon Mac 上，你改为从 macOS 安装，不需要 ISO 或 USB 闪存盘。参见[适用于 Apple Silicon 的 Omarchy](05-mac-support.md#omarchy-for-apple-silicon)。

在其他受支持的机器上，Omarchy 从 USB 闪存盘安装，在最快的现代机器上只需几秒钟，即使在较旧的电脑上也不超过 30 秒。安装始终是完全加密的，全盘安装会擦除所选驱动器，因此在使用现有驱动器之前务必做好备份！

1. 为你的机器[下载 Omarchy ISO](https://omarchy.org/)（参见下文的[选择哪个 ISO](#which-iso)）。
2. 将它写入 USB 闪存盘。在 Windows 上使用 [Rufus](https://rufus.ie/)，在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)。
3. 在 UEFI 设置（较旧的 PC 称之为 BIOS 的固件界面）中关闭 **Secure Boot**，但保持 **TPM 2.0** 开启。Omarchy 支持 Secure Boot，但 USB 闪存盘本身还不能在开启它的情况下启动，所以等 Omarchy 安装完成后再[对其进行设置](49-security.md#secure-boot)。
4. 从闪存盘启动。
5. 回答配置问题，并像这样确认它们：

   ![安装程序展示你的回答的复核表格，下方有 Yes 和 "No, change it"](images/install-config.webp)

6. 为安装选择一个驱动器，然后坐下来观看安装表演吧。

   ![安装程序报告 Omarchy 已在 2.51 秒内安装完成，并带有 Reboot Now 按钮](images/install-done.webp)

现在你准备好使用 Omarchy 了！

还没准备好安装？在安装程序的欢迎界面上按 `Space`，即可在不触及磁盘的情况下试用完整的 Omarchy 桌面。你的机器硬件和驱动会为该会话配置好，所以你可以真实地测试 Wi-Fi、声音、主题和应用。

### 选择哪个 ISO

有三个 ISO，请为你的机器选择对应的一个：

- **x86** 适用于搭载 Intel 或 AMD 处理器的 PC。
- **ARM** 适用于 NVIDIA DGX Spark、ASUS 和 Dell 的 RTX Spark 笔记本电脑，以及 Raspberry Pi 4。
- **Snapdragon** 适用于搭载 Qualcomm Snapdragon 处理器的笔记本电脑。

在中国大陆，请改为从 [omarchy.cn](https://omarchy.cn/) 下载中国版的 ISO。

### 全盘安装还是双启动

安装程序提供两种安装方式：

- **全盘安装**会接管整个驱动器并将其擦除。
- **空闲空间安装**会将 Omarchy 放入驱动器上的未分配空间。这就是与 Windows 或其他 OS 并存双启动的方式。你需要先在 Windows 中关闭 BitLocker。参见[双启动安装](04-dual-boot-install.md)。

### 使用有线或 2.4ghz 键盘！

全盘加密不允许你在启动时使用 Bluetooth 键盘输入密码，就像你无法在 PC 上使用 Bluetooth 键盘进入 BIOS 一样。你需要一款使用 2.4ghz 接收器或线缆的键盘（而且线缆在延迟方面也好得多！）。我个人非常喜欢 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 为另一位所有者安装

如果你是在为其他人（家人、新员工、买家）设置机器，你不应该替他们回答个人问题。在安装程序的第一个界面（键盘选择）上按 `Ctrl + C`，Omarchy 就会改为提供为另一位所有者准备机器的选项。

系统会立即安装，但所有个人设置（键盘布局、用户名、密码）都会推迟到机器首次启动时再进行。驱动器仍然是加密的，新所有者在首次启动时选择的密码也会成为加密密码。

已经使用过的机器也可以在不重装的情况下交接。参见[重置电脑](49-security.md)。

### 无人值守安装

当通过第二个驱动器向 ISO 提供其配置时，它也可以完全自行安装，无需键盘，也无需向导。这是将 Omarchy 用作 VMs 和机群机器的基础镜像的方式。参见[无人值守安装](06-unattended-installs.md)。

### 加密

没有不加密安装的选项。对于任何可能丢失或被盗的电脑来说，这是安全、负责任的选择。你肯定不希望任何能接触到你硬件的人都能获取你的数据！

对于必须在无人输入磁盘密码的情况下启动的机器，例如远程机器或你已交给 agent 的机器，请改为开启[无密码登录](49-security.md#passwordless-login)。

### 卡住时获取帮助

如果你卡住了，通常可以在[社区 Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 频道中找到愿意帮忙的人。
