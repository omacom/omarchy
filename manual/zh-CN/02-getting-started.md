# 入门

Omarchy 使用 ISO 安装。你可以选择全盘安装，它会接管整个驱动器；也可以选择空闲空间安装，它会将 Omarchy 安装到驱动器上的未分配空间中——这就是与 Windows 或其他操作系统双启动的方式（参见[双启动安装](50-dual-boot-install.md)——请注意，你需要先在 Windows 中关闭 BitLocker）。无论哪种方式，安装默认都会启用全盘加密，而且全盘选项会擦除所选驱动器，因此在使用现有驱动器之前，请务必做好备份！

在 Apple Silicon Mac 上，你改为从 macOS 安装，无需 ISO 或 USB 闪存盘。参见 [适用于 Apple Silicon 的 Omarchy](44-mac-support.md#omarchy-for-apple-silicon)。

先[下载 Omarchy ISO](https://omarchy.org/)，将其写入 USB 闪存盘（在 Windows 上使用 [Rufus](https://rufus.ie/)，在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)），然后从闪存盘启动。

在从 USB 闪存盘启动之前，在 UEFI 设置中关闭 **Secure Boot**，但保持 **TPM 2.0** 开启。安装 Omarchy 后，你可以[设置 Secure Boot](48-security.md#secure-boot)。

然后回答配置问题，并像这样确认它们：

 ![install-config](images/install-config.webp)

然后选择一个用于安装的驱动器，坐下来观看安装表演吧。在最快的现代机器上，它不到一分钟就能完成，即使在较旧的电脑上也不应超过 5 分钟。

 ![install-done](images/install-done.webp)

现在你已经准备好使用 Omarchy 了！

### 使用有线或 2.4ghz 键盘！

全盘加密不允许你在启动时使用蓝牙键盘输入密码。就像你无法使用蓝牙键盘进入 PC 的 BIOS 一样。你需要一个使用 2.4ghz 接收器或线缆的键盘（而且线缆的延迟表现要好得多！）。我个人非常喜欢 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 为他人安装

如果你正在为其他人设置机器——家人、新员工、买家——你不应该替他们回答个人问题。在安装程序的第一个屏幕（键盘选择）按 `Ctrl + C`，Omarchy 会提供为另一位所有者准备机器的选项。系统会立即安装，但所有个人设置——键盘布局、用户名、密码——都会推迟到机器首次启动时进行。驱动器仍会加密，新所有者在首次启动时选择的密码也会成为加密密码。（已经使用过的机器也可以无需重新安装就移交——参见[重置电脑](48-security.md)。）

### 无人值守安装

当 ISO 从第二个驱动器获得其配置时，它也可以完全自行安装——无需键盘，无需向导。这是将 Omarchy 作为 VMs 和批量机器的基础镜像的方式。参见[无人值守安装](51-unattended-installs.md)。

### 加密

Omarchy 始终在启用加密的情况下安装。对于任何可能丢失或被盗的电脑，这是安全、负责任的选择。你不会希望任何能接触到你硬件的人都能获取你的数据！

对于必须在无人输入磁盘密码的情况下启动的机器，例如远程机器或你已交给智能体的机器，请改为启用[免密码登录](48-security.md#passwordless-login)。

### 语言

Omarchy 支持 50 种语言——与 omarchy.org 相同的语言集合——英语是默认语言。要切换，打开 Omarchy 菜单并前往 _设置 > 区域 > 语言_，或在终端中运行 `omarchy language <code>`（`omarchy language list` 显示代码）。菜单、桌面和 Omarchy 自己的通知会立即更改语言，之后打开的每个应用程序也会跟随更改。已经打开的应用会在你重启它们后切换。

若要保留语言，但以另一个区域的方式书写日期、时间、数字、货币、单位和纸张尺寸（例如使用欧洲日期和 24 小时制的英语），请在 _设置 > 区域 > 格式_ 下选择一个区域，那里的每个选项都会显示一个示例，或运行 `omarchy region formats <code>`（`omarchy region formats list` 显示代码）。_与语言相同_ 会返回到语言本身的格式。与切换语言一样，它会影响你之后打开的应用。

Omarchy 有两个版本。中国版带有 Omarchy 的中国镜像，以及可在中国大陆使用、替代被屏蔽应用的应用及其快捷键；全球版是其他一切。安装程序会根据中国大陆时区选择中国版。要切换，请在 _设置 > 区域 > 版本_ 下选择 _中国_ 或 _全球_，或运行 `omarchy region set cn` 或 `omarchy region set global`。它会立即添加该版本的应用和快捷键，并从其镜像更新系统；npm、pip 和 Go 等开发者工具会在你下次重启后跟随切换。

### 卡住时寻求帮助

如果你卡住了，通常可以在[社区 Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 频道中找到愿意帮忙的人。
