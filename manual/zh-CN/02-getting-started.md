# 开始使用

Omarchy 使用 ISO 安装。您可以选择全磁盘安装，即占用整个驱动器；也可以选择空闲空间安装，即将 Omarchy 放入驱动器上的未分配空间中——这就是与 Windows 或其他操作系统双启动的方式（请参阅[双启动安装](50-dual-boot-install.md)——请注意，您需要先在 Windows 中关闭 BitLocker）。无论哪种方式，安装默认都会启用全盘加密，而且全磁盘选项会擦除所选驱动器，因此在已有驱动器上操作前，请务必先做好备份！

在 Apple Silicon Mac 上，您需要从 macOS 安装，无需 ISO 或 USB 闪存盘。请参阅 [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon)。

先[下载 Omarchy ISO](https://omarchy.org/)，将其写入 USB 闪存盘（在 Windows 上使用 [Rufus](https://rufus.ie/)，在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)），然后从闪存盘启动。

_您必须在 BIOS 中关闭 Secure Boot 和/或 TPM。必须关闭这些功能才能安装 Omarchy。它们是 Microsoft 为 Windows 和与 Microsoft 相关的 Linux 发行版设计的安全方案。_

然后回答配置问题，并像这样确认：

 ![install-config](images/install-config.webp)

然后为安装选择一个驱动器，接下来坐下来观看安装表演吧。在最快的现代机器上不到一分钟就能完成，即使在较旧的电脑上也不应超过 5 分钟。

 ![install-done](images/install-done.webp)

现在您已经准备好使用 Omarchy 了！

### 使用有线或 2.4ghz 键盘！

全磁盘加密不允许您在启动时使用蓝牙键盘输入密码。就像您无法使用蓝牙键盘进入 PC 的 BIOS 一样。您需要使用带 2.4ghz 接收器或有线连接的键盘（有线连接的延迟表现也好得多！）。我个人非常喜欢 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 为他人安装

如果您是为其他人设置机器——家人、新员工、买家——您不应该替他们回答个人问题。在安装程序的第一个界面（键盘选择）按 `Ctrl + C`，Omarchy 就会提供为另一位所有者准备机器的选项。系统会立即安装，但所有个人设置——键盘布局、用户名、密码——都会推迟到机器首次启动时再进行。驱动器默认仍会加密，新所有者在首次启动时选择的密码也会成为加密密码。（您已经使用过的机器也可以在不重装的情况下交接——请参阅[重置电脑](48-security.md)。）

### 无人值守安装

当 ISO 从第二个驱动器获得配置时，它也可以完全自行安装——无需键盘，无需向导。这就是将 Omarchy 用作 VM 和机群机器基础镜像的方式。请参阅[无人值守安装](51-unattended-installs.md)。

### 加密

Omarchy 始终在安装时启用加密。对于任何可能丢失或被盗的电脑来说，这是安全、负责任的选择。您绝不希望任何能接触到您硬件的人都能获取您的数据！

对于必须在无人输入磁盘密码的情况下启动的机器，例如远程机器或您已交给 agent 的机器，请改用[无密码登录](48-security.md#passwordless-login)。

### 语言

Omarchy 支持 50 种语言——与 omarchy.org 相同的语言集合——默认语言为英语。要切换语言，请打开 Omarchy 菜单并前往 _Setup > Region > Language_，或在终端中运行 `omarchy language <code>`（`omarchy language list` 会显示语言代码）。菜单、桌面以及 Omarchy 自身的通知会立即切换语言，之后打开的每个应用程序也会随之切换。已经打开的应用程序在您重启它们后切换。

如果想保留语言，但以另一个地区的格式书写日期、时间、数字、货币、单位和纸张尺寸（例如使用欧洲日期格式和 24 小时制的英语），请在 _Setup > Region > Formats_ 下选择一个地区，每个选项都会显示示例；或运行 `omarchy region formats <code>`（`omarchy region formats list` 会显示代码）。_Same as language_ 会恢复为该语言自身的格式。与语言切换一样，它会影响您之后打开的应用程序。

### 卡住时获取帮助

如果您卡住了，通常可以在 [the community Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 频道中找到愿意帮助您的人。
