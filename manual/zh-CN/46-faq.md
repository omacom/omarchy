# 常见问题

### 如何在键盘布局之间切换？

在 Omarchy 菜单的 _Setup > Keyboard > Keyboard Inputs_ 中选择你想要的布局，然后按 `Super + I` 循环切换，按 `Super + Shift + I` 反向切换。当你拥有多个布局时，栏上会显示你当前使用的布局，你也可以点击它来切换。更多信息请参阅[键盘、鼠标、触控板](34-keyboard-mouse-trackpad.md)。

### 如何将时钟格式更改为 12 小时制？

右键点击栏中的时钟，可在常用格式（包括 12 小时制格式）中循环切换。你也可以直接设置格式：

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

这将显示为 星期日 10:55 AM。

### 如何更改我的时区？

运行 Omarchy 菜单中的 _Setup > Region > Timezone_，然后从列表中选择。如果时区是正确的，但时钟本身出现了漂移，_Update > Time_ 会为你重新启动时间同步。

### 如何更改我的 DNS、共享我的 Wi-Fi 或检查我的连接速度？

这些都在[网络](35-networking.md)中。

### 如何检查我的硬盘有多快？

_Trigger > Speed Test > Disk Speed Test_ 可以测量硬盘的实时读取和写入速度，你也可以从终端运行 `omarchy disk speedtest`。

### 如何添加打印机？

打印功能开箱即用，已经设置好并正常运行，你可以从应用启动器（`Super + Alt + Space`）中的 _Print Settings_ 自行添加每台打印机。

选择 _Add_，稍等片刻让它查找：通过 USB 连接的打印机以及大多数网络打印机都会自动为你找到。如果你的打印机不在列表中，请选择 _Network Printer > Internet Printing Protocol (ipp)_ 并输入其地址——打印机自身的显示屏或其网页会告诉你地址是什么，通常是类似 `192.168.1.50` 的形式，队列为 `ipp/print`。接下来 _Forward_ 会提供驱动，现代打印机最好使用免驱动的 _IPP Everywhere_ 配置文件，而较旧的打印机则需要该型号自带的驱动。

右键点击打印机并选择 _Set as Default_，可选择你的应用优先使用哪台打印机，选择 _Properties_ 可设置纸张大小、双面打印和质量。

自动发现功能（即网络上的打印机无需添加即可出现）目前在改造期间临时关闭，这就是为什么上面的第一步需要你自己操作，而不是自动完成的。打印到 PDF 文件完全不需要任何打印机。

### 如何更改截图或录屏的保存位置？

保存的截图默认位于 `~/Pictures/Screenshots`。要使用其他目录，请将以下内容添加到 `~/.config/uwsm/env.d/` 下的文件中（比如 `~/.config/uwsm/env.d/capture`）：

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

对于录屏，你也可以使用同样的做法，使用 `OMARCHY_SCREENRECORD_DIR`。

Omasnap 会自动创建它的截图目录。录屏目录需要你自己创建，然后重启 Omarchy 才会让任一环境更改生效。

### 如何让我的 Apple Studio Display 上的扬声器 + 摄像头正常工作？

你可能会觉得插上 USB C 就应该全部正常工作，但遗憾的是情况并非如此。我发现能让它可靠工作的解决方案是使用 [WJESOG DisplayPort + USB-A => USB-C 线缆](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/)。这样扬声器和摄像头就能完美工作了。

请记住，Omarchy 内置了对 Apple Displays（包括 Studio 和 XDR）的亮度控制，可以使用常规的键盘亮度按钮。

### 如何移除所有额外软件？

如果你不想要 Obsidian、LibreOffice 或其他任何预装的东西，你可以很轻松地移除它们。

运行 _Remove > Package_ 可以查看所有已安装的软件包。然后你可以用 tab 选择任意想要移除的软件包，并用 return 开始移除你选中的所有内容。

你还可以使用 Omarchy 菜单中的 _Remove > Web App_ 来移除任何你不想要的预装网页应用。

或者运行 _Remove > Preinstalls_，一次性清扫所有预装的额外内容——网页应用、TUI 和可选应用程序。启动它们的热键也会随之消失，这样你就能得到一块干净的空白，可以在 `~/.config/hypr/bindings.lua` 中填入你自己的绑定。

---

有关错误和损坏的部分，请参阅[故障排除章节](45-troubleshooting.md)。
