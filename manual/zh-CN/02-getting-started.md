# 入门指南

Omarchy 使用 ISO 安装。你可以选择全盘安装，它会接管整个驱动器；也可以选择空闲空间安装，它会把 Omarchy 放到驱动器上未分配的空间里——这就是与 Windows 或其他操作系统并存双重启动的方法（参见[双重启动安装](50-dual-boot-install.md)——注意，你需要先在 Windows 中关闭 BitLocker）。无论哪种方式，安装默认都会全盘加密，而且全盘选项会抹除所选驱动器，所以在用已有驱动器之前务必先备份！

在 Apple Silicon Mac 上，你改为从 macOS 安装，无需 ISO 或 U 盘。参见[适用于 Apple Silicon 的 Omarchy](44-mac-support.md#omarchy-for-apple-silicon)。

先[下载 Omarchy ISO](https://omarchy.org/)，把它放到 U 盘上（在 Windows 上用 [Rufus](https://rufus.ie/)，在 Mac 上用 [balenaEtcher](https://etcher.balena.io/)，在 Linux 上用 [caligula](https://github.com/ifd3f/caligula)），然后从 U 盘启动。

_你必须在 BIOS 中关闭 Secure Boot 和/或 TPM。你必须关闭它们才能安装 Omarchy。它们是 Microsoft 为 Windows 和与 Microsoft 相关的 Linux 发行版设计的安全方案。_

然后回答配置问题，并像这样确认：

 ![install-config](images/install-config.webp)

然后为安装选择一个驱动器，坐下来看安装表演吧。在最快的现代机器上不到一分钟就能完成，即使在较旧的计算机上也不应超过 5 分钟。

 ![install-done](images/install-done.webp)

现在你已经准备好 Omarchy 了！

### 使用有线或 2.4ghz 键盘！

全盘加密不允许你在启动时用蓝牙键盘输入密码。就像你不能用蓝牙键盘在 PC 上进入 BIOS 一样。你需要一把使用 2.4ghz 接收器或线缆的键盘（而且线缆在延迟方面也好得多！）。我个人非常喜欢 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 为另一位所有者安装

如果你在为别人——家人、新员工、买家——设置一台机器，你不应该替他们回答个人问题。在安装程序的第一个界面（键盘选择）按 `Ctrl + C`，Omarchy 就会提供为另一位所有者准备这台机器的选项。系统会立即安装，但所有个人设置——键盘布局、用户名、密码——都会推迟到机器首次启动时再进行。驱动器仍默认加密，新所有者在首次启动时选择的密码也会成为加密密码。（你已经用过的一台机器也可以无需重装就交出去——参见[重置计算机](48-security.md)。）

### 无人值守安装

当把配置放在第二个驱动器上交给 ISO 时，它也可以完全自行安装——无需键盘，无需向导。这就是把 Omarchy 当作 VM 和机群机器的基础镜像的方法。参见[无人值守安装](51-unattended-installs.md)。

### 加密

Omarchy 在安装时始终带加密。对于任何可能丢失或被盗的计算机，这是安全、负责任的选择。你不会想让任何能接触到你硬件的人都能拿到你的数据！

对于必须在无人输入磁盘密码的情况下启动的机器，比如远程机器或你已交给 agent 的机器，请改为开启[无密码登录](48-security.md#passwordless-login)。

### 语言

Omarchy 支持 50 种语言——与 omarchy.org 相同的一组语言——默认是英语。要切换，打开 Omarchy 菜单并转到 _设置 > 区域 > 语言_，或在终端中运行 `omarchy language <code>`（`omarchy language list` 会显示代码）。菜单、桌面和 Omarchy 自己的通知会立即更改语言，之后打开的每个应用程序也会跟随。已经打开的应用在你重启它们后切换。

若要保留语言，但让日期、时间、数字、货币、单位和纸张尺寸按另一个区域的方式书写（比如使用欧洲日期和 24 小时制的英语），请在 _设置 > 区域 > 格式_ 下选择一个区域，那里每个选项都会显示示例，或运行 `omarchy region formats <code>`（`omarchy region formats list` 会显示代码）。_与语言相同_ 会回到该语言自身的格式。和切换语言一样，它会作用于你之后打开的应用。

Omarchy 有两个版本。中国版有 Omarchy 的中国镜像，以及在中国大陆可用的应用来替代被屏蔽的应用，并带有它们的快捷键；全球版则是其他一切。安装程序会根据中国大陆时区选择中国版。要切换，请在 _设置 > 区域 > 版本_ 下选择 _中国_ 或 _全球_，或运行 `omarchy region set cn` 或 `omarchy region set global`。它会立即添加该版本的应用和快捷键，并从其镜像更新系统；npm、pip 和 Go 等开发者工具会在你下次重启后跟随。

### 卡住时求助

如果你卡住了，通常可以在[社区 Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 频道找到愿意帮忙的人。
