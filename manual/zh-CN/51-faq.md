# FAQ

下面是大家在最初几周常问的问题的简短答案，并附有详细介绍该主题的章节链接。如果遇到的是故障而不是不明白的问题，请参阅[故障排除](50-troubleshooting.md)。

## 第一天

### 如何打开菜单或启动应用？

按 `Super + Space`。这会打开 Omarchy 菜单，它同时也是应用启动器：开始输入应用名称，然后按 `Enter`。`Super + Alt + Space` 会以网格形式显示所有应用。请参阅[窗口和工作区](08-navigation.md)。

### 如何关闭窗口？

`Super + W`。有关移动、调整大小等其他操作，请参阅[窗口和工作区](08-navigation.md)。

### 如何查看所有快捷键？

`Super + K` 会在屏幕上显示所有主要快捷键。完整参考请参阅[快捷键](10-hotkeys.md)。

### 如何安装应用？

在 Omarchy 菜单中选择 _安装 > 软件包_，然后输入它的名称。如果那里没有，可以试试 _安装 > AUR_。请参阅[安装和删除软件](17-other-packages.md)。

### 如何删除所有额外的软件？

如果你不想要 Obsidian、LibreOffice 或其他预装程序，可以非常轻松地删除它们：

- **一次删除一个软件包：**运行 _删除 > 软件包_，查看所有已安装的软件包。用 `Tab` 选择你想删除的软件包，然后用 `Return` 删除所有已选软件包。
- **Web 应用：**使用 _删除 > Web 应用_ 删除你不想要的任何预装 Web 应用。
- **一次全部删除：**运行 _删除 > 预装项_，一次性清掉所有预装的额外内容（Web 应用、TUI 和可选应用）。启动它们的快捷键也会随之消失，这样你就得到了一套干净的绑定，可以在 _设置 > 键盘 > 按键绑定_ 下填入你自己的绑定。

### 如何撤销一次出问题的更新？

重新启动到 Omarchy 在更新前拍摄的快照。请参阅[系统快照](48-system-snapshots.md)。

### 如何更改密码？

Omarchy 菜单中的 _更新 > 密码_ 会同时更改你的登录密码和磁盘密码。请参阅[安全性](49-security.md#changing-your-passwords)。

### 如何让 Omarchy 与 Windows 并存运行？

请参阅[与 Windows 双启动](04-dual-boot-install.md)。如果想改为在 Omarchy 内部运行 Windows，请参阅 [Windows VM](24-windows-vm.md)。

## 键盘、时钟和区域

### 如何在键盘布局之间切换？

在 Omarchy 菜单的 _设置 > 键盘 > 布局_ 下选择你想要的布局，然后按 `Super + I` 依次切换，按 `Super + Shift + I` 返回上一个。当你有多个布局时，顶栏会显示当前布局，你也可以点击它来切换。请参阅[键盘、鼠标、触控板](35-keyboard-mouse-trackpad.md)。

### 如何将时钟格式改成 12 小时制？

右键点击顶栏中的时钟，可依次切换常见格式，包括 12 小时制格式。你也可以直接设置格式：

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

这样会显示星期日 10:55 AM。

### 如何更改时区？

在 Omarchy 菜单中运行 _设置 > 区域 > 时区_，然后从列表中选择。旅行时，Omarchy 会注意到当地时间不同，并主动询问是否切换。如果时区正确但时钟本身走偏了，_更新 > 时间_ 会为你重新启动时间同步。

## 网络和磁盘

### 如何更改 DNS、共享 Wi-Fi 或测试连接速度？

DNS 位于 _设置 > 网络 > DNS_ 下，_设置 > 网络 > QR Code_ 会显示一个可供手机扫描以加入你的 Wi-Fi 的二维码，_触发器 > 速度测试 > 网络_ 会测量你的连接速度。请参阅[网络](36-networking.md)。

### 如何检查磁盘速度？

_触发器 > 速度测试 > 磁盘_ 会测量硬盘的实时读写速度，也可以在终端中运行 `omarchy disk speedtest`。

## 打印机和显示器

### 如何添加打印机？

打印功能开箱即用，已经设置好并在运行，但网络上的打印机不会自己出现，所以你需要逐一添加：

1. 从应用网格（`Super + Alt + Space`）打开 _Print Settings_。
2. 选择 _Add_，稍等片刻让它查找。通过 USB 连接的打印机以及大多数网络打印机都会自动被找到。
3. 如果你的打印机不在列表中，选择 _Network Printer > Internet Printing Protocol (ipp)_ 并输入它的地址。打印机自身的显示屏或其网页会告诉你地址是什么，通常类似 `192.168.1.50`，队列为 `ipp/print`。
4. 选择 _Forward_ 并挑选一个驱动程序。现代打印机使用无驱动的 _IPP Everywhere_ 配置效果最好，老打印机则需要使用该型号自带的驱动程序。

右键点击打印机并选择 _Set as Default_，可以指定应用优先使用哪一台；选择 _Properties_ 可以设置纸张大小、双面打印和质量。

即使完全没有打印机，也可以打印到 PDF 文件。

### 如何让 Apple Studio Display 的扬声器和摄像头工作？

你可能会以为只插上 USB-C 就应该全部能用，但很遗憾事实并非如此。我找到的能让它可靠工作的办法是使用[这根 WJESOG DisplayPort + USB-A => USB-C 线缆](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/)。之后扬声器和摄像头就能完美工作了。

Apple 显示器（Studio 和 XDR 都包括）的亮度控制是内置的，使用普通的键盘亮度键即可。请参阅[显示器](34-monitors.md#apple-displays)。

## 文件

### 如何更改截图或录屏的保存位置？

保存的截图默认位于 `~/Pictures/Screenshots`。要使用其他目录，请将以下内容添加到 `~/.config/uwsm/env.d/` 下的一个文件中（例如 `~/.config/uwsm/env.d/capture`）：

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

你可以使用 `OMARCHY_SCREENRECORD_DIR` 对录屏做同样的设置。

截图工具 Omasnap 会自动创建其截图目录。录屏目录需要你自己创建，然后重新启动 Omarchy，任一更改才会生效。
