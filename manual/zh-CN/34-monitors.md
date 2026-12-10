# 显示器

关于屏幕的几乎所有设置都集中在一个地方：顶部栏中的显示面板，点击显示图标或按 `Super + Ctrl + D` 即可打开。它可以设置每台显示器的缩放、亮度、分辨率、刷新率、旋转和位置，以及整个桌面的文字大小。本章介绍该面板、与之配套的快捷键，以及面板无法覆盖的少数几项设置所在的配置文件。

![显示面板，其中有文字大小滑块、从 1x 到 4x 的缩放按钮，以及两台显示器的布局](images/monitors-display-panel.webp)

### 缩放

缩放决定所有内容的绘制大小。Omarchy 让 Hyprland 为每台显示器自行选择缩放比例，因此低像素密度的显示器不会被强制设为 2x。如果这个选择不合你的口味，比如在 27" 或 32" 4K 显示器上，可以这样更改：

- 在显示面板（`Super + Ctrl + D`）中选择缩放比例，或者
- 使用 `Super + /` 提高、`Super + Alt + /` 降低，在主要缩放比例（1x、1.25x、1.6x、2x、3x、4x）之间逐步切换。

无论哪种方式，更改只会应用到当前聚焦的显示器，因此笔记本屏幕和外接显示器可以各有自己的缩放比例。

你在面板中所做的选择会按物理显示器保存在 `~/.local/state/omarchy/monitors/settings` 中，因此重启后仍然有效，并且无论该显示器下次接到哪个接口或扩展坞，都会跟随它。

#### 当某些应用显示过大时

GTK 和 X11 应用是按显示器缩放的例外。它们在所有屏幕上共用一个缩放比例，由名为 `GDK_SCALE` 的环境变量设置，并且在你在显示面板中选择缩放比例之前，一开始会按 2x 显示器绘制。因此在 1080p 或 1440p 显示器上，它们可能会显示过大。

解决办法是在面板中为该显示器选择 1x，然后退出并重新打开显示过大的应用，因为更改只会影响在此之后启动的应用。（你可以用 `Ctrl + Alt + Del` 一次关闭所有窗口！）

一旦你选择了缩放比例，`GDK_SCALE` 就会跟随缩放比例最低的显示器，因此当有两块不同的屏幕时，这些应用在密度更高的那块上会显得稍小，而不是在另一块上显示过大。

### 让文字变大或变小

显示器缩放会改变所有内容的大小。如果你只想让_文字_变大或变小，请使用显示面板中的文字大小滑块，或者其背后的命令：

```
omarchy display text size 14
```

该命令接受 9 到 20 之间的像素大小，并会同时调整 Omarchy shell、GTK 应用程序和你的终端，使整个桌面保持比例协调。不带参数运行它可以查看当前值，运行 `omarchy display text size reset` 则可恢复默认值。Foot 是唯一拖后腿的：它没有重新加载其配置的方法，因此正在运行的终端会保持旧大小，直到你打开一个新终端。

### 控制亮度

显示器亮度由专用的亮度增减功能键控制。按住 `Shift` 再按这些键，可直接达到最大或最小亮度。这些键控制你当前聚焦的显示器，因此支持 DDC/CI（通过线缆控制显示器的标准）的外接显示器，会像笔记本屏幕一样被调节。

### 扩展和镜像笔记本显示器

当你将外接屏幕连接到笔记本时，显示会自动扩展。你可以在显示面板中通过 _Extend_ | _Mirror_、Omarchy 菜单中的 _Trigger > Hardware_，或 `Super + Ctrl + Alt + Delete` 将其改为镜像。如果那块外接屏幕是投影仪，而你想一边展示一边工作，这一点尤其有用。

当你使用扩展模式时，合上笔记本盖子会自动关闭内置屏幕，打开盖子则会重新开启。你也可以通过 Omarchy 菜单中的 _Trigger > Hardware_ 或 `Super + Ctrl + Delete` 手动控制这一点。

合上盖子会发生什么，取决于电源和屏幕情况：

| 情况 | 合上盖子 |
| --- | --- |
| 已接通电源，已连接外接屏幕 | 笔记本保持唤醒，即使外接屏幕短暂断开连接也是如此 |
| 已接通电源，未连接外接屏幕 | 笔记本锁定，但不进入睡眠 |
| 使用电池 | 笔记本照常挂起 |

### 排列多个屏幕

显示面板会按屏幕实际所在位置绘制它们：将一块屏幕拖到另一块的侧边即可把它移到那里，该排列会与每台显示器的其他设置一起保存。

对于面板未覆盖的任何内容，请将 `hl.monitor` 条目添加到 `~/.config/hypr/monitors.lua`。该文件附带了注释示例，用于保持某台显示器关闭、使用面板不提供的模式、10 位色彩和可变刷新率，其余内容请参阅 [Hyprland 显示器文档](https://wiki.hypr.land/Configuring/Basics/Monitors/)。你也可以看看 [Hyprmon](https://github.com/erans/hyprmon/)，如果你想用一个 TUI 来帮助你定位多个屏幕。

Omarchy 从不编辑 `monitors.lua`，并且在面板中所做的选择优先于其中针对同一显示器的任何规则。如果你宁愿完全在该文件中设置显示器，请在其中添加 `omarchy_monitor_panel_settings = false`，这样面板所做的更改只会持续到 Hyprland 重新加载为止。

### 在屏幕之间移动

方向键可以跨越布局中共用一条边的显示器。仅在角落相接的屏幕，或之间有间隙的屏幕，并不是邻居，因此请使用 `Ctrl + Alt + Tab` 在它们之间切换。

| 快捷键 | 跨显示器 |
| --- | --- |
| `Super + Arrow` | 当该方向上再没有窗口时，将焦点移到该侧的显示器 |
| `Super + Shift + Arrow` | 与该侧显示器上的一个窗口交换 |
| `Super + Alt + Arrow` | 将窗口移到该侧显示器上的一个组中 |
| `Super + Shift + Ctrl + Arrow` | 将窗口移到该侧的显示器，放到它正在显示的工作区上 |
| `Super + Shift + Alt + Arrow` | 将工作区移到该侧的显示器，如果其编号空闲则保持不变 |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | 将焦点移到下一台或上一台显示器，不论布局如何 |
| `Super + 1-0`、`Super + Tab`、`Super + Scroll Wheel` | 停留在你当前所在的显示器上 |

### 每台显示器上的工作区

每台显示器都有自己独立的 1 到 10 号工作区，因此 `Super + 1` 始终表示你当前所在显示器的第一个工作区。

只有当你为特定显示器编写 Hyprland [工作区规则](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) 或窗口规则时，才需要了解本节其余内容。在底层，Hyprland 仍然会跨所有显示器为工作区编号：你的笔记本屏幕（或第一台显示器）获得 1–10，下一台显示器获得 11–20，依此类推，并且每台显示器每次接入时都会保留自己的编号区块。在你的规则中使用这些编号，因此工作区 12 是第二台显示器的第二个工作区。`~/.local/state/omarchy/monitors/workspaces` 列出了每台显示器拥有的编号区块。

### Apple 显示器

如果你使用的是 Apple 显示器，当你聚焦于它时，常规键盘亮度键也会自动工作。这是通过 `asdcontrol` 命令实现的。

在 Intel 机器上，使用普通 Thunderbolt 线缆连接 Apple 显示器。在其他没有 Thunderbolt 的机器上，通常必须使用 [DP + USB-A -> USB-C 线缆](https://www.amazon.com/dp/B0BNX7MS6N) 才能使其工作。这根线缆也是让 Studio Display 的扬声器和摄像头可靠工作的关键。

如果你使用的是 Apple 6K XDR 显示器，可能会在 `hyprctl monitors` 列表中看到一块幻影屏幕。你可以在 `~/.config/hypr/monitors.lua` 中用类似 `hl.monitor({ output = "DP-2", disabled = true })` 的代码将其关闭。

### 该买哪台显示器

Omarchy 在支持 2x 的 retina 级显示器上体验最佳。这是获得那些美观、清晰的编程字体所需要的，也是几乎所有配备高分辨率屏幕的新款高端笔记本所优化的目标。在桌面上，这意味着 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) 或 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/)。
