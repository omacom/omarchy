# 开始使用

Omarchy 使用 ISO 安装。你可以选择全盘安装，它会接管整个驱动器；也可以选择空闲空间安装，它会将 Omarchy 安装到驱动器上的未分配空间中——这就是与 Windows 或其他操作系统并存双启动的方式（参见[双启动安装](50-dual-boot-install.md)——请注意，你需要先在 Windows 中关闭 BitLocker）。无论哪种方式，安装始终完全加密，而全盘选项会擦除所选驱动器，所以在使用现有驱动器之前，务必做好备份！

在 Apple Silicon Mac 上，你改为从 macOS 安装，无需 ISO 或 USB 盘。参见 [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon)。

先[下载 Omarchy ISO](https://omarchy.org/)，将其写入 USB 盘（在 Windows 上使用 [Rufus](https://rufus.ie/)，在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)），然后从该盘启动。

共有三个 ISO，请为你的机器选择合适的那个：

- **x86** 适用于搭载 Intel 或 AMD 处理器的 PC。
- **ARM** 适用于 NVIDIA DGX Spark、ASUS 和 Dell 的 RTX Spark 笔记本电脑以及 Raspberry Pi 4。
- **Snapdragon** 适用于搭载 Qualcomm Snapdragon 处理器的笔记本电脑。

在中国大陆，请改为从 [omarchy.cn](https://omarchy.cn/) 下载中国版的 ISO。

Omarchy 支持 Secure Boot，Omarchy 安装完成后，你可以[进行设置](48-security.md#secure-boot)。USB 盘本身尚无法在开启 Secure Boot 的情况下启动，所以在从该盘启动之前，请在 UEFI 设置中关闭 **Secure Boot**，但保持 **TPM 2.0** 开启。

还没准备好安装？在安装程序的欢迎屏幕上按 `Space`，即可在不触碰磁盘的情况下试用完整的 Omarchy 桌面。你的机器硬件和驱动程序会为该会话设置好，所以你可以真实地测试 Wi-Fi、声音、主题和应用。

然后回答配置问题，并像这样确认它们：

 ![install-config](images/install-config.webp)

然后为你的安装选择一个驱动器，坐下来看安装表演吧。在最快的现代机器上，不到一分钟就能完成，但即使在较旧的计算机上，也不应超过 5 分钟。

 ![install-done](images/install-done.webp)

现在你已经准备好使用 Omarchy 了！

### 使用有线或 2.4ghz 键盘！

全盘加密不允许你在启动时通过 Bluetooth 键盘输入密码。就像你无法使用 Bluetooth 键盘在 PC 上进入 BIOS 一样。你需要一个使用 2.4ghz 接收器或线缆的键盘（而且线缆在延迟方面也好得多！）。我个人非常喜欢 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 为另一位所有者安装

如果你正在为其他人设置机器——家人、新员工、买家——你不应该替他们回答个人问题。在安装程序的第一个屏幕（键盘选择）上按 `Ctrl + C`，Omarchy 会改为提供为另一位所有者准备机器的选项。系统会立即安装，但所有个人设置——键盘布局、用户名、密码——都会推迟到机器首次启动时再进行。驱动器仍然经过加密，新所有者在首次启动时选择的密码也会成为加密密码。（你已经使用过的机器也可以无需重新安装就移交——参见[重置计算机](48-security.md)。）

### 无人值守安装

当通过第二个驱动器向 ISO 提供配置时，ISO 也可以完全自行安装——无需键盘，无需向导。这就是将 Omarchy 用作 VM 和机群机器的基础镜像的方式。参见[无人值守安装](51-unattended-installs.md)。

### 加密

Omarchy 始终以加密方式安装。对于任何可能丢失或被盗的计算机，这是安全、负责任的选择。你肯定不想让任何能接触到你硬件的人都能获取你的数据！

对于必须在无人输入磁盘密码的情况下启动的机器，例如远程机器或你已交给 agent 的机器，请改为开启[无密码登录](48-security.md#passwordless-login)。

### 语言

Omarchy 支持 50 种语言——与 omarchy.org 相同的语言集合——默认语言为 English。要切换语言，请打开 Omarchy 菜单并前往 _Setup > Region > Language_，或在终端中运行 `omarchy language <code>`（`omarchy language list` 会显示代码）。菜单、桌面和 Omarchy 自身的通知会立即更改语言，你之后打开的每个应用程序也会随之更改。已经打开的应用会在你重新启动它们后切换。

要保留语言，但按照另一个地区的习惯书写日期、时间、数字、货币、单位和纸张尺寸（例如使用欧洲日期格式和 24 小时制的 English），请在 _Setup > Region > Formats_ 下选择一个地区，其中每个选项都会显示示例，或运行 `omarchy region formats <code>`（`omarchy region formats list` 会显示代码）。_Same as language_ 会恢复为该语言自身的格式。与语言切换一样，它会应用到你之后打开的应用。

Omarchy 有两个版本。中国版带有 Omarchy 的中国镜像，以及可在中国大陆使用、替代被屏蔽应用的应用及其快捷键；全球版则是其他一切。安装程序会根据中国大陆时区选择中国版。要切换，请在 _Setup > Region > Edition_ 下选择 _China_ 或 _Global_，或运行 `omarchy region set cn` 或 `omarchy region set global`。它会立即添加该版本的应用和快捷键，并从其镜像更新系统；npm、pip 和 Go 等开发者工具会在你下次重启后跟进。

### 遇到问题时寻求帮助

如果你卡住了，通常可以在[社区 Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 频道中找到愿意帮忙的人。
