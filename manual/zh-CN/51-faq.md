# 常见问题

刚开始几周大家常问的问题的简短回答，并附上完整说明所在章节的链接。如果是出了故障，而不是不明白，请参阅[故障排除](50-troubleshooting.md)。

## 第一天

### 如何打开菜单或启动应用？

按 `Super + Space`。这会打开 Omarchy 菜单，它同时也是应用启动器：开始输入应用名称，然后按 `Enter`。`Super + Alt + Space` 会以网格形式显示所有应用。参阅[窗口和工作区](08-navigation.md)。

### 如何关闭窗口？

`Super + W`。移动、调整大小等其余操作参阅[窗口和工作区](08-navigation.md)。

### 如何查看所有快捷键？

`Super + K` 会在屏幕上显示所有主要快捷键。完整参考参阅[快捷键](10-hotkeys.md)。

### 如何安装应用？

在 Omarchy 菜单中选择 _Install > Package_，然后输入其名称。如果那里没有，试试 _Install > AUR_。参阅[安装和删除软件](17-other-packages.md)。

### 如何去除所有多余的软件？

如果你不想要 Obsidian、LibreOffice 或其他任何预装程序，你可以非常轻松地删除它们：

- **一次一个软件包：**运行 _Remove > Package_ 查看每一个已安装的软件包。用 `Tab` 选择你要删除的任何软件包，然后用 `Return` 删除你所选择的一切。
- **Web 应用：**使用 _Remove > Web App_ 删除任何你不想要的预装 Web 应用。
- **一次全部删除：**运行 _Remove > Preinstalls_，一次清扫所有预装的额外内容（Web 应用、TUI 和可选应用程序）。启动它们的快捷键会随之消失，因此你得到一套干净的绑定，可以在 _Setup > Keyboard > Keybindings_ 下填入你自己的绑定。

### 如何撤销一次出问题的更新？

启动回 Omarchy 在更新前拍摄的快照。参阅[系统快照](48-system-snapshots.md)。

### 如何更改我的密码？

Omarchy 菜单中的 _Update > Password_ 会同时更改你的登录密码和磁盘密码。参阅[安全](49-security.md#changing-your-passwords)。

### 如何在 Windows 旁边运行 Omarchy？

参阅[与 Windows 双启动](04-dual-boot-install.md)。如果想改为在 Omarchy 内运行 Windows，参阅[Windows VM](24-windows-vm.md)。

## 键盘、时钟和区域

### 如何在键盘布局之间切换？

在 Omarchy 菜单的 _Setup > Keyboard > Keyboard Inputs_ 下选择你想要的布局，然后按 `Super + I` 循环切换，按 `Super + Shift + I` 返回上一个。一旦你有多个布局，顶栏会显示你当前的布局，你也可以点击它来切换。参阅[键盘、鼠标、触控板](35-keyboard-mouse-trackpad.md)。

### 如何将时钟格式更改为 12 小时制？

右键点击顶栏中的时钟，循环切换常用格式，包括 12 小时制格式。你也可以直接设置格式：

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

这将显示星期日 10:55 AM。

### 如何更改我的时区？

在 Omarchy 菜单中运行 _Setup > Region > Timezone_，然后从列表中选择。如果时区正确但时钟本身漂移了，_Update > Time_ 会为你重启时间同步。

## 网络和磁盘

### 如何更改我的 DNS、共享我的 Wi-Fi，或检查我的连接速度？

DNS 位于 _Setup > Network > DNS_ 下，_Setup > Network > QR Code_ 会显示一个手机可扫描以加入你的 Wi-Fi 的二维码，_Trigger > Speed Test > Network Speed Test_ 会测量你的连接。参阅[网络](36-networking.md)。

### 如何检查我的磁盘有多快？

_Trigger > Speed Test > Disk Speed Test_ 会测量你驱动器上的实时读写速度，或从终端运行 `omarchy disk speedtest`。

## 打印机和显示器

### 如何添加打印机？

打印功能开箱即用地已设置并运行，但网络上的打印机不会自行出现，因此你需要自己逐个添加：

1. 从应用网格（`Super + Alt + Space`）打开 _Print Settings_。
2. 选择 _Add_，并给它一点时间查找。通过 USB 插入的打印机和大多数网络打印机都会为你找到。
3. 如果你的打印机不在列表中，选择 _Network Printer > Internet Printing Protocol (ipp)_ 并输入其地址。打印机自身的显示屏或其网页会告诉你地址是什么，通常类似 `192.168.1.50`，队列为 `ipp/print`。
4. 选择 _Forward_ 并选择一个驱动程序。现代打印机在无驱动的 _IPP Everywhere_ 配置文件上效果最佳，较旧的打印机则需要该型号自己的驱动程序。

右键点击打印机并选择 _Set as Default_，选择你的应用首先使用哪一台，并选择 _Properties_ 设置纸张大小、双面打印和质量。

打印到 PDF 文件完全不需要任何打印机即可工作。

### 如何让我的 Apple Studio Display 上的扬声器 + 摄像头工作？

你可能会以为只插入 USB-C 就应该全部能工作，但不幸的是情况并非如此。我发现能让它可靠工作的解决方案是使用 [WJESOG DisplayPort + USB-A => USB-C 线缆](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/)。然后扬声器和摄像头就能完美工作。

Apple 显示器（Studio 和 XDR 两者）的亮度控制是内置的，使用常规键盘亮度键即可。参阅[显示器](34-monitors.md#apple-displays)。

## 文件

### 如何更改屏幕截图或录屏的保存位置？

已保存的屏幕截图默认进入 `~/Pictures/Screenshots`。要使用另一个目录，将此内容添加到 `~/.config/uwsm/env.d/` 下的一个文件（例如 `~/.config/uwsm/env.d/capture`）：

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

你可以使用 `OMARCHY_SCREENRECORD_DIR` 对录屏做同样的事情。

Omasnap，这个屏幕截图工具，会自动创建它的屏幕截图目录。录屏目录要你自己创建，然后重启 Omarchy，任一更改才会生效。
