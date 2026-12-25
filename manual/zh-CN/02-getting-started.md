# 安装 Omarchy

在 Apple Silicon Mac 上，你改为从 macOS 安装，无需 ISO 或 U 盘。请参阅 [适用于 Apple Silicon 的 Omarchy](05-mac-support.md#omarchy-for-apple-silicon)。

在其他受支持的机器上，Omarchy 通过 U 盘安装，在最快的现代机器上不到一分钟，即使在较旧的电脑上也不超过 5 分钟。安装始终采用全盘加密，而且全盘安装会抹掉所选驱动器，因此在使用现有驱动器之前，务必先备份！

1. 为你的机器[下载 Omarchy ISO](https://omarchy.org/)（请参阅下方的[选择哪个 ISO](#which-iso)）。
2. 将它写入 U 盘。在 Windows 上使用 [Rufus](https://rufus.ie/)，在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，或在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)。
3. 在 UEFI 设置（较旧的 PC 称之为 BIOS 的固件界面）中关闭 **Secure Boot**，但保持 **TPM 2.0** 开启。Omarchy 支持 Secure Boot，但 U 盘本身目前还无法在开启它的情况下启动，因此 Omarchy 安装完成后，你再[进行设置](49-security.md#secure-boot)。
4. 从 U 盘启动。
5. 回答配置问题，并像这样确认：

![安装程序展示你的答案的核对表，下方有是和“不，修改它”](images/install-config.webp)

6. 为安装选择一个驱动器，然后坐下来欣赏安装表演。

![安装程序报告 Omarchy 已在 2.51 秒内安装完成，并带有立即重启按钮](images/install-done.webp)

现在，你已经准备好用 Omarchy 了！

还没准备好安装？在安装程序的欢迎界面按 `Space`，即可在不触碰磁盘的情况下试用完整的 Omarchy 桌面。你的机器硬件和驱动程序会为该会话设置好，因此你可以真实地测试 Wi-Fi、声音、主题和应用。

### 选择哪个 ISO

共有三个 ISO，请为你的机器选择对应的一个：

- **x86** 适用于搭载 Intel 或 AMD 处理器的 PC。
- **ARM** 适用于 NVIDIA DGX Spark、ASUS 和 Dell 的 RTX Spark 笔记本电脑，以及 Raspberry Pi 4。
- **Snapdragon** 适用于搭载 Qualcomm Snapdragon 处理器的笔记本电脑。

在中国大陆，请改为从 [omarchy.cn](https://omarchy.cn/) 下载中国版的 ISO。

### 全盘安装还是双启动

安装程序提供两种安装方式：

- **全盘安装** 会接管整个驱动器并将其抹掉。
- **空闲空间安装** 会将 Omarchy 放入驱动器上未分配的空间。这就是与 Windows 或另一个操作系统双启动的方式。你需要先在 Windows 中关闭 BitLocker。请参阅[双启动安装](04-dual-boot-install.md)。

### 使用有线或 2.4ghz 键盘！

全盘加密不允许你在启动时从 Bluetooth 键盘输入密码，就像你无法使用 Bluetooth 键盘在 PC 上进入 BIOS 一样。你需要一把使用 2.4ghz 接收器或线缆的键盘（而且线缆在延迟方面本来也好得多！）。我个人非常喜欢 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 为另一位所有者安装

如果你正在为其他人（家人、新员工、买家）设置机器，你不应该替他们回答个人问题。在安装程序的第一个界面（键盘选择）按 `Ctrl + C`，Omarchy 就会提供为另一位所有者准备机器的选项。

系统会立即安装，但所有个人设置（键盘布局、用户名、密码）都会推迟到机器首次启动时再进行。驱动器仍然是加密的，新所有者在首次启动时选择的密码也会成为加密密码。

已经使用过的机器也可以在不重新安装的情况下交接。请参阅[重置电脑](49-security.md)。

### 无人值守安装

当 ISO 从第二个驱动器获得其配置时，它也可以完全自行安装，无需键盘，也无需向导。这就是将 Omarchy 作为 VM 和机群机器的基础镜像的方式。请参阅[无人值守安装](06-unattended-installs.md)。

### 加密

没有不加密安装的选项。对于任何可能丢失或被盗的电脑，这是安全、负责任的选择。你肯定不希望任何能接触到你硬件的人都能获取你的数据！

对于必须在无人输入磁盘密码的情况下启动的机器，例如远程机器或你已交给 agent 的机器，请改为开启[无密码登录](49-security.md#passwordless-login)。

### 语言

Omarchy 提供 50 种语言，与 omarchy.org 相同的语言集合，English 为默认语言。要切换，请打开 Omarchy 菜单，进入 _设置 > 区域 > 语言_，或在终端中运行 `omarchy language <code>`（`omarchy language list` 显示代码列表）。菜单、桌面和 Omarchy 自身的通知会立即更改语言，之后打开的每个应用也会随之更改。已经打开的应用会在你重启它们后切换。

![Omarchy 菜单在英语、加泰罗尼亚语、希腊语、波兰语和僧伽罗语之间切换](images/language-menu.webp)

若要保留语言，但以另一个地区的方式书写日期、时间、数字、货币、单位和纸张尺寸（例如使用欧洲日期和 24 小时制的 English），请在 _设置 > 区域 > 格式_ 下选择一个地区，每个选项都会显示示例，或运行 `omarchy region formats <code>`（`omarchy region formats list` 显示代码列表）。_与语言相同_ 可恢复为该语言自身的格式。与切换语言一样，它会影响你之后打开的应用。

Omarchy 有两个版本。中国版带有 Omarchy 的中国镜像（更新下载所用的服务器），以及在中国大陆可用的应用（代替被封锁的应用），并带有它们的快捷键。全球版是其他一切。安装程序会根据中国大陆的时区选择中国版。

要切换，请在 _设置 > 区域 > 版本_ 下选择 _中国_ 或 _全球_，或运行 `omarchy region set cn` 或 `omarchy region set global`。它会立即添加该版本的应用程序和快捷键，并从其镜像更新系统；npm、pip 和 Go 等开发者工具会在你下次重启后随之切换。

### 卡住时获取帮助

如果你卡住了，通常可以在 [社区 Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 频道找到愿意帮忙的人。
