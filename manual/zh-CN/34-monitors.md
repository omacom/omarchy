# 显示器

关于你的屏幕的几乎一切都集中在一处设置：顶部栏中的显示面板，点击显示图标或按 `Super + Ctrl + D` 即可打开。它可以设置每个显示器的缩放、亮度、分辨率、刷新率、旋转和位置，还能设置整个桌面的文字大小。本章介绍这个面板、与之配套的快捷键，以及供面板够不到的那几项设置使用的配置文件。

![带有文字大小滑块、从 1x 到 4x 的缩放按钮以及两个显示器布局的显示面板](images/monitors-display-panel.webp)

### 缩放

缩放决定了所有内容的绘制大小。Omarchy 让 Hyprland 为每个显示器挑选一个缩放比例，这样像素密度较低的显示器就不会被迫使用 2x。如果挑出来的结果不合你的口味，比如在 27" 或 32" 4K 显示器上，那就改掉它：

- 在显示面板（`Super + Ctrl + D`）中选择一个缩放比例，或者
- 用 `Super + /` 调高、用 `Super + Alt + /` 调低，在几个主要的缩放比例（1x、1.25x、1.6x、2x、3x、4x）之间逐步切换。

无论用哪种方式，更改都只会应用到你当前聚焦的显示器，所以笔记本屏幕和外接显示器可以各有各的缩放比例。

你在面板中所做的选择会按物理显示器保存在 `~/.local/state/omarchy/monitors/settings` 中，因此重启后仍然有效，而且下次不管把显示器插到哪个接口或扩展坞上，这些选择都会跟随显示器。

#### 当某些应用显示得过大时

GTK 和 X11 应用是逐显示器缩放的例外。它们在所有屏幕之间共享一个缩放比例，由一个名为 `GDK_SCALE` 的环境变量设置，而且在你在显示面板中选择缩放比例之前，它们一开始都会按 2x 显示器来绘制。所以在 1080p 或 1440p 显示器上，它们可能会显示得过大。

解决办法是在面板中为那台显示器选择 1x，然后退出并重新打开那些过大的应用，因为这项更改只会影响在它之后启动的应用。（你可以用 `Ctrl + Alt + Del` 一次关闭所有窗口！）

一旦你选择了缩放比例，`GDK_SCALE` 就会跟随缩放比例最低的显示器，所以当两块屏幕不同时，这些应用在像素密度更高的那块上会稍微小一点，而不是在另一块上显示得过大。

### 让文字变大或变小

显示器缩放会改变所有内容的大小。如果你只想让_文字_变大或变小，请使用显示面板中的文字大小滑块，或者它背后的命令：

```
omarchy display text size 14
```

它接受 9 到 20 之间的像素大小，并会同时移动 Omarchy shell、GTK 应用和你的终端，让整个桌面保持比例协调。不带参数运行它可以查看你当前的状态，运行 `omarchy display text size reset` 可以回到默认值。Foot 是唯一的掉队者：它没有重新加载其配置的方法，所以正在运行的终端会保持旧大小，直到你打开一个新终端。

### 控制亮度

显示器亮度由专用的亮度调高/调低功能键控制。按住 `Shift` 的同时按这些键，可以直接调到最大或最小亮度。这些键控制的是你当前聚焦的显示器，所以外接显示器和笔记本屏幕的调整方式相同，要么通过显示器暴露的内核背光，要么通过 DDC/CI（通过线缆控制显示器的标准）。

### 扩展和镜像笔记本显示器

当你把外接屏幕连接到笔记本时，显示会自动扩展。你可以用显示面板中的 _Extend_ | _Mirror_、Omarchy 菜单中的 _Trigger > Hardware_，或者按 `Super + Ctrl + Alt + Delete`，把它改成镜像。如果那块外接屏幕是投影仪，而你想一边工作一边展示些东西，这一点尤其有用。

当你使用扩展时，合上笔记本的盖子会自动关闭内建屏幕，打开盖子则会把它重新开启。你也可以用 Omarchy 菜单中的 _Trigger > Hardware_ 或者按 `Super + Ctrl + Delete` 来手动控制这一点。

合上盖子会发生什么，取决于电源和屏幕情况：

| 情况 | 合上盖子 |
| --- | --- |
| 已接通电源，已连接外接屏幕 | 笔记本保持唤醒状态，即使外接屏幕短暂断开也是如此 |
| 已接通电源，没有外接屏幕 | 笔记本会锁定，但不会睡眠 |
| 使用电池 | 笔记本照常挂起 |

### 排列多个屏幕

显示面板会按照屏幕实际所在的位置来绘制它们：把一个屏幕拖到另一个屏幕的侧边贴住，就能把它移到那里，而且这种排列会和该显示器的其他设置一起保存。

对于面板没有覆盖的任何内容，可以向 `~/.config/hypr/monitors.lua` 中添加 `hl.monitor` 条目。该文件附带了注释掉的示例，涉及保持显示器关闭、面板不提供的模式、10-bit 色彩和可变刷新率，其余内容见 [Hyprland 显示器文档](https://wiki.hypr.land/Configuring/Basics/Monitors/)。你也可以看看 [Hyprmon](https://github.com/erans/hyprmon/)，如果你想用一个 TUI 来帮你定位多个屏幕的位置。

Omarchy 从不编辑 `monitors.lua`，而且在面板中所做的选择优先于该文件中针对同一显示器的任何规则。如果你宁愿完全在该文件中设置你的显示器，就把 `omarchy_monitor_panel_settings = false` 添加到其中，这样面板的更改只会持续到 Hyprland 重新加载为止。

### 在屏幕之间移动

方向键可以在你的布局中共用一条边的显示器之间工作。只在角落处相接、或者之间有间隙的屏幕不是邻居，所以要用 `Ctrl + Alt + Tab` 在它们之间切换。

| 快捷键 | 跨显示器 |
| --- | --- |
| `Super + Arrow` | 当那个方向上再没有窗口时，将焦点移至那一侧的显示器 |
| `Super + Shift + Arrow` | 与那一侧显示器上的一个窗口交换 |
| `Super + Alt + Arrow` | 将窗口移入那一侧显示器上的一个组中 |
| `Super + Shift + Ctrl + Arrow` | 将窗口移至那一侧的显示器，并放到它当前显示的工作区上 |
| `Super + Shift + Alt + Arrow` | 将工作区移至那一侧的显示器，如果编号空闲则保持其编号 |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | 不管布局如何，将焦点移至下一台或上一台显示器 |
| `Super + 1-0`、`Super + Tab`、`Super + Scroll Wheel` | 停留在你当前所在的显示器上 |

### 每个显示器上的工作区

每个显示器都有自己的 1 到 10 号工作区，所以 `Super + 1` 始终指的是你当前所在显示器的第一个工作区。

只有当你为某个特定显示器编写 Hyprland [工作区规则](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) 或窗口规则时，你才需要了解下面这些内容。在幕后，Hyprland 仍然会跨所有显示器为工作区编号：你的笔记本屏幕（或第一台显示器）得到 1–10，下一台显示器得到 11–20，依此类推，而且每台显示器每次插上时都会保留自己的编号块。在你的规则中使用这些编号，所以工作区 12 就是你的第二台显示器的第二个工作区。`~/.local/state/omarchy/monitors/workspaces` 会列出每台显示器拥有的编号块。

### Apple 显示器

如果你使用的是 Apple 显示器，当你聚焦在它上面时，常规的键盘亮度键也会自动工作。当显示器暴露了内核背光时，这会通过内核背光完成，否则会通过 `asdcontrol` 命令完成。

在 Intel 机器上，使用普通的 Thunderbolt 线缆连接 Apple 显示器。在其他没有 Thunderbolt 的机器上，你通常得使用 [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) 才能让它工作。那根线缆也是让 Studio Display 的扬声器和摄像头可靠工作的关键。

如果你使用的是 Apple 6K XDR 显示器，你可能会在你的 `hyprctl monitors` 列表中看到一个幽灵屏幕。你可以在 `~/.config/hypr/monitors.lua` 中用类似 `hl.monitor({ output = "DP-2", disabled = true })` 的写法来关闭它。

### 该买哪台显示器

Omarchy 在支持 2x 的 retina 级显示器上表现最好。这正是你获得那些漂亮、锐利的编程字体所需要的，也是几乎所有配备高分辨率屏幕的新款高端笔记本所优化的方向。在桌面端，这意味着一台 27" 5K 的 [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/)，或者一台 32" 6K 的 [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/)。
