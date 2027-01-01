# 显示器

关于屏幕的几乎所有设置都集中在一个地方：顶部栏中的显示面板，点击显示图标或按 `Super + Ctrl + D` 即可打开。它可以设置每台显示器的缩放、亮度、分辨率、刷新率、旋转和位置，还能设置整个桌面的文字大小。本章介绍该面板、与之配套的快捷键，以及面板无法覆盖的少数几项设置所用的配置文件。

![带有文字大小滑块、1x 到 4x 的缩放按钮以及两台显示器布局的显示面板](images/monitors-display-panel.webp)

### 缩放

缩放决定所有内容的绘制大小。Omarchy 让 Hyprland 为每台显示器挑选缩放比例，因此密度较低的显示器不会被强制使用 2x。如果挑选的结果不合你的口味，比如在 27" 或 32" 4K 显示器上，你可以更改：

- 在显示面板（`Super + Ctrl + D`）中挑选一个缩放比例，或者
- 使用 `Super + /` 提高、使用 `Super + Alt + /` 降低，在主要缩放比例（1x、1.25x、1.5x、2x、3x、4x）之间逐步切换。

无论哪种方式，更改都只应用于你当前聚焦的显示器，因此笔记本屏幕和外接显示器可以各有自己的缩放比例。

你在面板中的选择会按物理显示器保存在 `~/.local/state/omarchy/monitors/settings` 中，因此重启后仍然有效，而且显示器下次插入哪个端口或扩展坞时都会跟随过去。

#### 当某些应用显示得过大时

GTK 和 X11 应用在所有屏幕上共用一个缩放比例。Omarchy 会根据已连接显示器中最低的缩放比例设置 `GDK_SCALE`，并取整为整数，即使你还没有打开显示面板也是如此。在两块不同的屏幕上，这些应用在密度更高的那块上可能看起来有点小。

如果自动缩放对你的显示器来说不对，请在面板中挑选一个缩放比例，然后重新启动那些显示不对的应用。如果从启动器打开的应用仍然使用之前的缩放比例，请注销后重新登录。你也可以在 `~/.config/hypr/monitors.lua` 中用类似 `hl.env("GDK_SCALE", "1")` 的一行来设置 `GDK_SCALE`。面板中为已连接显示器保存的缩放比例优先。

### 放大或缩小文字

显示器缩放会改变所有内容的大小。如果你只想放大或缩小_文字_，请使用显示面板中的文字大小滑块，或者它背后的命令：

```
omarchy display text size 14
```

该命令接受 9 到 20 之间的像素大小，并会同时调整 Omarchy shell、GTK 应用程序和你的终端，使整个桌面保持比例协调。不带参数运行它可以查看当前值，运行 `omarchy display text size reset` 可以恢复默认值。Foot 是唯一跟不上的：它没有重新加载其配置的方法，因此正在运行的终端会保持旧大小，直到你打开一个新终端。

### 控制亮度

显示器亮度由专用的亮度调高/调低功能键控制。按住 `Shift` 的同时按这些键，可以调到最大或最小亮度。这些键控制你当前聚焦的显示器，因此外接显示器与笔记本屏幕的调节方式相同，可以通过显示器暴露的内核背光，也可以通过 DDC/CI（通过线缆控制显示器的标准）来调节。

### 扩展和镜像笔记本显示器

当你将外接屏幕连接到笔记本时，显示会自动扩展。你可以在显示面板中使用 _Extend_ | _Mirror_、在 Omarchy 菜单中使用 _Trigger > Hardware_，或者按 `Super + Ctrl + Alt + Delete`，将其改为镜像。这在外接屏幕是投影仪、你想一边展示某些内容一边工作时特别有帮助。

当你使用扩展模式时，合上笔记本盖子会自动关闭内置屏幕，打开盖子则会重新打开它。你也可以在 Omarchy 菜单中使用 _Trigger > Hardware_ 或按 `Super + Ctrl + Delete` 手动控制这一点。

合上盖子会发生什么，取决于电源和屏幕情况：

| 情况 | 合上盖子 |
| --- | --- |
| 已接通电源，已连接外接屏幕 | 笔记本保持唤醒，即使外接屏幕短暂断开连接也是如此 |
| 已接通电源，没有外接屏幕 | 笔记本会锁定，但不会睡眠 |
| 使用电池供电 | 笔记本会像平常一样挂起 |

### 排列多块屏幕

显示面板会按屏幕实际所在位置绘制它们：将一块屏幕拖到另一块屏幕的侧边即可将它移到那里，排列方式会与每台显示器的其他设置一起保存。

对于面板未覆盖的任何内容，请将 `hl.monitor` 条目添加到 `~/.config/hypr/monitors.lua`。该文件附带了注释示例，介绍如何保持一台显示器关闭、面板不提供的模式、10-bit 色彩和可变刷新率，其余内容请参阅 [Hyprland 显示器文档](https://wiki.hypr.land/Configuring/Basics/Monitors/)。你也可以看看 [Hyprmon](https://github.com/erans/hyprmon/)，如果你想要一个 TUI 来帮助你定位多块屏幕的话。

Omarchy 从不编辑 `monitors.lua`，面板中所做的选择优先于该文件中针对同一台显示器的任何规则。如果你宁愿完全在该文件中设置显示器，请向其中添加 `omarchy_monitor_panel_settings = false`，面板的更改将只持续到 Hyprland 重新加载为止。

### 在屏幕之间移动

方向键可以在布局中共用一条边的显示器之间工作。只在角落相接或之间有间隙的屏幕不算相邻，因此请使用 `Ctrl + Alt + Tab` 在它们之间切换。

| 快捷键 | 跨显示器 |
| --- | --- |
| `Super + Arrow` | 当该方向上再没有窗口时，将焦点移到那一侧的显示器 |
| `Super + Shift + Arrow` | 与那一侧显示器上的一个窗口交换 |
| `Super + Alt + Arrow` | 将窗口移到那一侧显示器上的一个分组中 |
| `Super + Shift + Ctrl + Arrow` | 将窗口移到那一侧的显示器上，放到它正在显示的工作区上 |
| `Super + Shift + Alt + Arrow` | 将工作区移到那一侧的显示器上，如果其编号空闲则保持该编号 |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | 将焦点移到下一台或上一台显示器，无论布局如何 |
| `Super + 1-0`、`Super + Tab`、`Super + Scroll Wheel` | 停留在你当前所在的显示器上 |

### 每个显示器上的工作区

每台显示器都有自己的 1 到 10 号工作区，因此 `Super + 1` 始终表示你当前所在显示器的第一个工作区。

只有当你为特定显示器编写 Hyprland [工作区规则](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) 或窗口规则时，才需要了解其余内容。在幕后，Hyprland 仍然跨所有显示器对工作区编号：你的笔记本屏幕（或第一台显示器）获得 1–10，下一台显示器获得 11–20，依此类推，而且每台显示器每次插入时都会保留自己的编号段。请在规则中使用这些编号，因此工作区 12 是第二台显示器的第二个工作区。`~/.local/state/omarchy/monitors/workspaces` 列出了每台显示器拥有哪些编号段。

### Apple 显示器

如果你使用 Apple 显示器，当你聚焦于它时，常规键盘亮度键也会自动工作。这通过显示器暴露的内核背光实现，否则通过 `asdcontrol` 命令实现。

在 Intel 机器上，使用普通 Thunderbolt 线缆连接 Apple 显示器。在其他没有 Thunderbolt 的机器上，通常必须使用 [DP + USB-A -> USB-C 线缆](https://www.amazon.com/dp/B0BNX7MS6N) 才能使其工作。这条线缆也是让 Studio Display 的扬声器和摄像头可靠工作的关键。

如果你使用 Apple 6K XDR 显示器，你可能会在 `hyprctl monitors` 列表中看到一个幻影屏幕。你可以在 `~/.config/hypr/monitors.lua` 中用类似 `hl.monitor({ output = "DP-2", disabled = true })` 的代码将其关闭。

### 该买哪台显示器

Omarchy 在支持 2x 的 retina 级显示器上表现最佳。你需要这种显示器才能获得那些漂亮、清晰的编程字体，而且几乎所有新的高端高分辨率笔记本屏幕都为此进行了优化。在桌面上，这意味着 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) 或 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/)。
