# 入门

Omarchy 使用 ISO 安装。你可以选择全盘安装（接管整个驱动器），或空闲空间安装（将 Omarchy 放入驱动器上的未分配空间）——与 Windows 或其他操作系统双启动并存就是这样实现的（参见[双启动安装](50-dual-boot-install.md)——请注意，你需要先在 Windows 中关闭 BitLocker）。无论哪种方式，安装默认都会进行全盘加密，并且全盘选项会抹除所选驱动器，所以在使用现有驱动器之前，务必做好备份！

在 Apple Silicon Mac 上，你改为从 macOS 安装，无需 ISO 或 U 盘。参见[适用于 Apple Silicon 的 Omarchy](44-mac-support.md#omarchy-for-apple-silicon)。

先[下载 Omarchy ISO](https://omarchy.org/)，将其写入 U 盘（在 Windows 上使用 [Rufus](https://rufus.ie/)，在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)），然后从 U 盘启动。

_你必须在 BIOS 中关闭 Secure Boot 和/或 TPM。你必须关闭它们才能安装 Omarchy。它们是 Microsoft 为 Windows 和与 Microsoft 相关的 Linux 发行版设计的安全方案。_

然后回答配置问题，并像这样确认：

 ![install-config](images/install-config.webp)

然后选择一个驱动器进行安装，坐下来观看安装秀吧。在最快的现代机器上，不到一分钟就能完成；即使是较旧的电脑，也不应该超过 5 分钟。

 ![install-done](images/install-done.webp)

现在，你已经准备好使用 Omarchy 了！

### 使用有线或 2.4ghz 键盘！

全盘加密不允许你在启动时使用 Bluetooth 键盘输入密码，就像你不能使用 Bluetooth 键盘进入 PC 的 BIOS 一样。你需要一个使用 2.4ghz 接收器或线缆的键盘（而且线缆在延迟方面也要好得多！）。我个人非常喜欢 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 为其他所有者安装

如果你正在为其他人——家人、新员工、买家——设置一台机器，你不应该替他们回答个人问题。在安装程序的第一个界面（键盘选择）按 `Ctrl + C`，Omarchy 就会改为提供为其他所有者准备这台机器。系统会立即安装，但所有个人设置——键盘布局、用户名、密码——都会推迟到机器首次启动时。驱动器仍然会加密，新所有者在首次启动时选择的密码也会成为加密密码。（已经使用过的机器也可以不重新安装就移交——参见[重置电脑](48-security.md)。）

### 无人值守安装

当通过第二个驱动器向 ISO 提供配置时，ISO 也可以完全自行安装——无需键盘，无需向导。这就是把 Omarchy 当作 VM 和批量机器的基础镜像来使用的做法。参见[无人值守安装](51-unattended-installs.md)。

### 加密

Omarchy 安装时始终会启用加密。对于任何可能丢失或被盗的电脑来说，这是安全、负责任的选择。你不会希望任何能接触到你硬件的人都能获取你的数据！

对于必须在无人输入磁盘密码的情况下启动的机器，比如远程机器，或者你已经交给 agent 的机器，请改为启用[无密码登录](48-security.md#passwordless-login)。

### 语言

Omarchy 支持 50 种语言——与 omarchy.org 相同的语言集合——英语是默认语言。要切换语言，请打开 Omarchy 菜单，进入 _Setup > Region > Language_，或在终端中运行 `omarchy language <code>`（`omarchy language list` 会显示这些代码）。菜单、桌面和 Omarchy 自己的通知会立即切换语言，你之后打开的每个应用程序也会随之切换。已经打开的应用会在你重启它们后切换。

如果你想保留语言，但按照另一个地区的方式书写日期、时间、数字、货币、单位和纸张尺寸（比如使用欧洲日期格式和 24 小时制的英语），请在 _Setup > Region > Formats_ 下选择一个地区，每个选项都会显示示例；或运行 `omarchy region formats <code>`（`omarchy region formats list` 会显示这些代码）。_Same as language_ 会恢复为该语言自身的格式。和切换语言一样，它会影响你之后打开的应用。

Omarchy 有两个版本。中国版包含 Omarchy 的中国镜像，以及可在中国大陆使用、用来替代被屏蔽应用的应用及其快捷键；全球版则包含其他所有内容。安装程序会根据中国大陆时区选择中国版。要切换版本，请在 _Setup > Region > Edition_ 下选择 _China_ 或 _Global_，或运行 `omarchy region set cn` 或 `omarchy region set global`。它会立即添加该版本的应用和快捷键，并通过其镜像更新系统；npm、pip 和 Go 等开发者工具会在你下次重启后随之切换。

### 卡住时寻求帮助

如果你卡住了，通常可以在[社区 Discord](https://omarchy.org/discord)的 _#omarchy-help_ 频道里找到愿意帮忙的人。
