# 开始使用

Omarchy 使用 ISO 进行安装。你可以选择全盘安装，它会接管整个驱动器；也可以选择空闲空间安装，它会将 Omarchy 安装到驱动器上的未分配空间中——这就是与 Windows 或其他操作系统双启动的方式（请参阅[双启动安装](50-dual-boot-install.md)——请注意，你需要先在 Windows 中关闭 BitLocker）。无论哪种方式，安装默认都会启用全盘加密，而全盘安装选项会擦除所选驱动器，因此在使用现有驱动器之前，请务必先备份！

在 Apple Silicon Mac 上，你改为从 macOS 进行安装，无需 ISO 或 U 盘。请参阅 [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon)。

先[下载 Omarchy ISO](https://omarchy.org/)，将其写入 U 盘（在 Windows 上使用 [Rufus](https://rufus.ie/)，在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)），然后从 U 盘启动。

_你必须在 BIOS 中关闭 Secure Boot 和/或 TPM。你必须关闭这些功能才能安装 Omarchy。它们是 Microsoft 为 Windows 和与 Microsoft 相关的 Linux 发行版设计的安全方案。_

然后回答配置问题，并像这样确认它们：

 ![install-config](images/install-config.webp)

然后为安装选择一个驱动器，坐下来观看安装表演吧。在最快的现代机器上，不到一分钟就能完成，即使在较旧的电脑上也不应超过 5 分钟。

 ![install-done](images/install-done.webp)

现在你就可以开始使用 Omarchy 了！

### 使用有线或 2.4ghz 键盘！

全盘加密不允许你在启动时使用蓝牙键盘输入密码。就像你无法使用蓝牙键盘进入 PC 的 BIOS 一样。你需要一个使用 2.4ghz 接收器或线缆的键盘（而且线缆在延迟方面也好得多！）。我个人非常喜欢 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 为他人安装

如果你正在为其他人设置机器——家人、新员工、买家——你不应该代他们回答个人问题。在安装程序的第一个界面（键盘选择）按下 `Ctrl + C`，Omarchy 就会改为提供为他人准备这台机器的选项。系统会立即安装，但所有个人设置——键盘布局、用户名、密码——都会推迟到机器首次启动时再进行。驱动器默认仍会加密，新机主在首次启动时选择的密码也会成为加密密码。（你已经使用过的机器也可以在不重新安装的情况下交付给他人——请参阅[重置电脑](48-security.md)。）

### 无人值守安装

当把配置放在第二个驱动器上交给 ISO 时，ISO 也可以完全自行安装——无需键盘，无需向导。这就是将 Omarchy 用作 VM 和机群机器的基础镜像的方法。请参阅[无人值守安装](51-unattended-installs.md)。

### 加密

Omarchy 始终在安装时启用加密。对于任何可能丢失或被盗的电脑来说，这是安全、负责任的选择。你不希望任何能接触到你硬件的人都能获取你的数据！

对于必须在无人输入磁盘密码的情况下启动的机器，比如远程机器，或者你已经交给 agent 的机器，请改为开启[免密码登录](48-security.md#passwordless-login)。

### 语言

Omarchy 支持 50 种语言——与 omarchy.org 相同的语言集合——英语是默认语言。要切换语言，请打开 Omarchy 菜单，进入 _Setup > Region > Language_，或在终端中运行 `omarchy language <code>`（`omarchy language list` 会显示语言代码）。菜单、桌面和 Omarchy 自己的通知会立即更改语言，之后打开的每一个应用程序也会跟随更改。已经打开的应用程序会在你重启它们后切换。

如果你想保留当前语言，但让日期、时间、数字、货币、单位和纸张尺寸采用另一地区的书写方式（比如使用欧洲日期格式和 24 小时制的英语），请在 _Setup > Region > Formats_ 下选择一个地区，那里的每个选项都会显示一个示例，或运行 `omarchy region formats <code>`（`omarchy region formats list` 会显示地区代码）。_Same as language_ 会恢复为该语言自身的格式。与切换语言一样，它会影响你之后打开的应用程序。

Omarchy 有两个版本。中国版带有 Omarchy 的中国镜像，以及在中国大陆可替代被屏蔽应用的可用应用，并配有它们的快捷键；全球版则是其他所有内容。安装程序会根据中国大陆时区选择中国版。要切换版本，请在 _Setup > Region > Edition_ 下选择 _China_ 或 _Global_，或运行 `omarchy region set cn` 或 `omarchy region set global`。它会立即添加该版本的应用程序和快捷键，并从其镜像更新系统；npm、pip 和 Go 等开发者工具会在你下次重启后跟随切换。在 Apple Silicon 上，Asahi 软件包仍来自 GitHub，因此在那里更新需要能够访问 GitHub。

### 卡住时寻求帮助

如果你卡住了，通常可以在 [社区 Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 频道中找到愿意提供帮助的人。
