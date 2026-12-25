# 显示器

关于屏幕的几乎所有设置都集中在一个地方：顶部栏中的显示面板，点击显示图标或按 `Super + Ctrl + D` 即可打开。它可以设置每台显示器的缩放、亮度、分辨率、刷新率、旋转和位置，还能设置整个桌面的文字大小。本章介绍这个面板、与之配套的快捷键，以及面板无法覆盖的少数几项设置所用的配置文件。

![带有文字大小滑块、从 1x 到 4x 的缩放按钮，以及两台显示器布局的显示面板](images/monitors-display-panel.webp)

### 缩放

缩放决定了所有内容绘制的大小。Omarchy 让 Hyprland 为每台显示器挑选一个缩放比例，因此密度较低的显示器不会被强制设为 2x。如果这个选择不合你的口味，比如在 27" 或 32" 4K 显示器上，可以这样更改：

- 在显示面板（`Super + Ctrl + D`）中选择一个缩放比例，或者
- 用 `Super + /` 提高、用 `Super + Alt + /` 降低，在几个主要比例（1x、1.25x、1.5x、2x、3x、4x）之间逐步切换。

无论哪种方式，更改都只作用于你当前聚焦的那台显示器，因此笔记本屏幕和外接显示器可以各自使用自己的缩放比例。

你在面板中的选择会按物理显示器保存在 `~/.local/state/omarchy/monitors/settings` 中，因此重启后仍然有效，而且无论这台显示器下次插到哪个接口或扩展坞上，设置都会跟着它走。

#### 当某些应用显示得过大时

GTK 和 X11 应用是逐显示器缩放的例外。它们在所有屏幕之间共享一个缩放比例，由名为 `GDK_SCALE` 的环境变量设置，并且在你于显示面板中选择缩放比例之前，它们一开始会按 2x 显示器来绘制。因此在 1080p 或 1440p 显示器上，它们可能会显示得过大。

解决办法是在面板中为那台显示器选择 1x，然后退出并重新打开那些过大的应用，因为更改只会影响在此之后启动的应用。（你可以用 `Ctrl + Alt + Del` 一次关闭所有窗口！）

一旦你选择了缩放比例，`GDK_SCALE` 就会跟随缩放比例最低的那台显示器，因此在两块不同的屏幕上，这些应用在密度较高的那块上会稍微小一点，而不是在另一块上过大。

### 让文字变大或变小

显示器缩放会改变所有内容的大小。如果你只想要更大或更小的_文字_，可以使用显示面板中的文字大小滑块，或者它背后的命令：

```
omarchy display text size 14
```

它接受 9 到 20 之间的像素大小，并会让 Omarchy shell、GTK 应用和你的终端一起变化，因此整个桌面会保持比例协调。不带参数运行它可以查看你当前的大小，运行 `omarchy display text size reset` 可以恢复默认值。Foot 是唯一拖后腿的：它无法重新加载自己的配置，因此正在运行的终端会保持旧大小，直到你打开一个新的。

### 控制亮度

显示器亮度由专用的亮度增/减功能键控制。按住 `Shift` 再按这些键，可以直接调到最高或最低亮度。这些键控制的是你当前聚焦的那台显示器，因此外接显示器和笔记本屏幕的调节方式相同，要么通过显示器暴露给内核的背光，要么通过 DDC/CI（通过线缆控制显示器的标准）。

### 扩展和镜像笔记本显示器

当你把外接屏幕连接到笔记本时，显示会自动扩展。你可以在显示面板中使用 _Extend_ | _Mirror_、在 Omarchy 菜单中使用 _Trigger > Hardware_，或者按 `Super + Ctrl + Alt + Delete`，把它改成镜像。如果那块外接屏幕是投影仪，而你想一边工作一边展示内容，这一点尤其有用。

扩展时，合上笔记本盖子会自动关闭内置屏幕，打开盖子则会重新开启。你也可以在 Omarchy 菜单中使用 _Trigger > Hardware_，或者按 `Super + Ctrl + Delete` 来手动控制。

合上盖子后的行为取决于电源和屏幕情况：

| 情况 | 合上盖子 |
| --- | --- |
| 已接通电源，且连接了外接屏幕 | 笔记本保持唤醒状态，即使外接屏幕短暂断开连接也是如此 |
| 已接通电源，未连接外接屏幕 | 笔记本会锁定，但不会睡眠 |
| 使用电池 | 笔记本会照常挂起 |

### 排列多块屏幕

显示面板会按屏幕实际所在的位置绘制它们：把一块屏幕拖到另一块的侧边即可将它移到那里，排列方式会与每台显示器的其他设置一起保存。

对于面板未覆盖的任何设置，可以向 `~/.config/hypr/monitors.lua` 添加 `hl.monitor` 条目。该文件附带了注释示例，涵盖保持显示器关闭、面板不提供的模式、10-bit 色彩和可变刷新率，其余内容请参阅 [Hyprland 显示器文档](https://wiki.hypr.land/Configuring/Basics/Monitors/)。你也可以看看 [Hyprmon](https://github.com/erans/hyprmon/)，如果你想用一个 TUI 来帮助你定位多块屏幕。

Omarchy 从不编辑 `monitors.lua`，而且在面板中所做的选择优先于该文件中针对同一台显示器的任何规则。如果你更愿意完全在该文件中设置显示器，可以向其中添加 `omarchy_monitor_panel_settings = false`，这样面板的更改只会持续到 Hyprland 重新加载为止。

### 在屏幕之间移动

方向键适用于布局中共享一条边的显示器之间。只在角落相接的屏幕，或者之间存在间隙的屏幕，并不相邻，因此请用 `Ctrl + Alt + Tab` 在它们之间切换。

| 快捷键 | 跨显示器 |
| --- | --- |
| `Super + Arrow` | 当该方向上没有窗口时，将焦点移到那一侧的显示器 |
| `Super + Shift + Arrow` | 与那一侧显示器上的一个窗口交换 |
| `Super + Alt + Arrow` | 将窗口移到那一侧显示器上的一个分组中 |
| `Super + Shift + Ctrl + Arrow` | 将窗口移到那一侧的显示器，并放到它正在显示的工作区上 |
| `Super + Shift + Alt + Arrow` | 将工作区移到那一侧的显示器，如果其编号空闲则保持不变 |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | 将焦点移到下一台或上一台显示器，不受布局影响 |
| `Super + 1-0`、`Super + Tab`、`Super + Scroll Wheel` | 停留在你当前所在的显示器上 |

### 每台显示器上的工作区

每台显示器都有自己独立的 1 到 10 号工作区，因此 `Super + 1` 始终指你当前所在显示器的第一个工作区。

只有当你为特定显示器编写 Hyprland [工作区规则](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/)或窗口规则时，你才需要了解下面这部分。在底层，Hyprland 仍会跨所有显示器为工作区编号：你的笔记本屏幕（或第一台显示器）获得 1–10，下一台显示器获得 11–20，依此类推，而且每台显示器每次接入时都会保留自己的编号段。在规则中使用这些编号，因此工作区 12 是你第二台显示器的第二个工作区。`~/.local/state/omarchy/monitors/workspaces` 列出了每台显示器拥有的编号段。

### Apple 显示器

如果你使用的是 Apple 显示器，当你聚焦于它时，常规的键盘亮度键也会自动起作用。当显示器暴露了内核背光时，这通过内核背光完成，否则通过 `asdcontrol` 命令完成。

在 Intel 机器上，使用普通 Thunderbolt 线缆连接 Apple 显示器。在其他没有 Thunderbolt 的机器上，通常必须使用 [DP + USB-A -> USB-C 线缆](https://www.amazon.com/dp/B0BNX7MS6N) 才能使其工作。这条线缆也是让 Studio Display 的扬声器和摄像头可靠工作的关键。

如果你使用的是 Apple 6K XDR 显示器，你可能会在 `hyprctl monitors` 列表中看到一块幻影屏幕。你可以在 `~/.config/hypr/monitors.lua` 中用类似 `hl.monitor({ output = "DP-2", disabled = true })` 的代码将其关闭。

### 该买哪台显示器

Omarchy 在支持 2x 的 retina 级显示器上表现最佳。你需要这样的显示器才能得到那些漂亮、锐利的编程字体，而且几乎所有带高分辨率屏幕的新款高端笔记本都是为此优化的。在桌面上，这意味着 27" 5K 的 [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/)，或者 32" 6K 的 [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/)。
