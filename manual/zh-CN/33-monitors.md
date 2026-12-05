# 显示器

Omarchy 在支持 2x 缩放的 Retina 级显示器上表现最佳。这正是你获得那些漂亮、锐利的程序员字体所需要的。几乎所有配备高分辨率屏幕的新款高端笔记本都是为此优化的。你会想在 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) 或 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) 上运行它。

Omarchy 让 Hyprland 为每个显示器挑选一个缩放比例，因此密度较低的显示器不会被强制使用 2x。如果这个选择不合你的口味，比如在 27" 或 32" 4K 显示器上，可以从顶栏的显示面板（`Super + Ctrl + D`）中选择一个分数缩放比例，或者通过打开 `~/.config/hypr/monitors.lua` 并切换到针对该组合的推荐设置，为每个显示器设置默认值：

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK 和 X11 应用是例外：在你在显示面板中选择缩放比例之前，它们一开始是按 2x 显示器绘制的。如果你使用的是 1080p 或 1440p 显示器，而它们显示得过大，请在面板中选择 1x，或者自行设置：

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

对 `GDK_SCALE` 的更改适用于在更改后启动的应用（而且 GTK 只接受整数，所以请将其保持为与你的显示器缩放比例最接近的整数）。因此，请确保在更改后退出那些你拥有的、显示过大的窗口（或者用 `Ctrl + Alt + Del` 关闭所有窗口！）。

你还可以使用 `Super + /` 快速逐步提高主要显示器缩放比例（1x、1.25x、1.6x、2x、3x、4x），使用 `Super + Alt + /` 将其降低，或者从顶栏的显示面板中选择一个。这些更改只作用于你当前聚焦的显示器，因此笔记本屏幕和外接显示器可以各有自己的缩放比例。该面板还可以设置每个显示器的亮度、分辨率、刷新率和旋转，并带有下文所述的文字大小滑块。你的选择会针对该物理显示器保存在 `~/.local/state/omarchy/monitors/settings` 中，因此它们在重启后依然保留，并会跟随显示器到它下次插入的任何端口或扩展坞。它们优先于 `~/.config/hypr/monitors.lua` 中针对同一显示器的任何规则，而 Omarchy 从不编辑该文件。如果你更愿意完全在该文件中设置你的显示器，请向其中添加 `omarchy_monitor_panel_settings = false`，面板的更改将只会持续到 Hyprland 重新加载为止。由于 `GDK_SCALE` 对所有屏幕只有一个值，所选缩放比例会根据缩放比例最低的显示器来设置它，因此 X11 应用在密度更高的屏幕上会显得稍小，而不是在另一块屏幕上过大。

### 让文字变大或变小

显示器缩放会改变一切的大小。如果你只想让_文字_变大或变小，有一个单一的旋钮可以做到这一点：

```
omarchy display text size 14
```

它接受 9 到 20 之间的像素大小，并会一起调整 Omarchy shell、GTK 应用和你的终端，使整个桌面保持比例协调。不带参数运行它可以查看你当前的状态，使用 `omarchy display text size reset` 可以恢复默认值。Foot 是唯一的掉队者：它没有重新加载其配置的方法，因此正在运行的终端会保持旧大小，直到你打开一个新的。

### 扩展和镜像笔记本显示器

当你将外接屏幕连接到笔记本时，显示会自动扩展。但你可以使用顶栏显示面板中的 _Extend_ | _Mirror_、Omarchy 菜单中的 _Trigger > Hardware_，或 `Super + Ctrl + Alt + Delete` 将其改为镜像。这在外接屏幕是投影仪、你想一边工作一边展示内容时尤其有帮助。

当你正在扩展时，合上笔记本盖子会自动关闭内置屏幕。打开盖子会将其重新开启。你也可以使用 Omarchy 菜单中的 _Trigger > Hardware_ 或 `Super + Ctrl + Delete` 手动控制这一点。

笔记本接通电源时，合上盖子永远不会让它进入睡眠，因此停靠的笔记本即使外接屏幕短暂断开连接也会保持唤醒。没有连接外接屏幕时，在接通电源时合上盖子只会锁定它。在电池供电时，合上盖子会像往常一样挂起。

### 排列多个屏幕

Hyprland 在多个屏幕下工作得很好。顶栏的显示面板会按它们所在的位置绘制它们：将一个拖到另一个的侧边即可将其移到那里，排列方式会与每个显示器的其他设置一起保存。对于面板未涵盖的任何内容，请在 [Hyprland 显示器文档](https://wiki.hypr.land/Configuring/Basics/Monitors/) 中阅读更多关于如何布局它们的内容。在 Omarchy 中，这些设置以 `hl.monitor` 条目的形式放在 `~/.config/hypr/monitors.lua` 中——该文件附带了注释示例，用于保持显示器关闭、面板不提供的模式、10-bit 颜色和可变刷新率。

每个显示器都拥有自己的 1 到 10 号工作区，因此 `Super + 1` 始终表示你所在显示器的第一个工作区。在幕后，Hyprland 仍会跨所有显示器对工作区编号：你的笔记本屏幕（或第一台显示器）获得 1–10，下一台显示器获得 11–20，依此类推，并且每个显示器每次插入时都会保留其编号块。如果你为特定显示器编写[工作区规则](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/)或窗口规则，请使用这些数字，因此工作区 12 就是你的第二台显示器的第二个工作区。`~/.local/state/omarchy/monitors/workspaces` 列出了每个显示器拥有的编号块。

方向键可以在你的布局中共用一条边的显示器之间工作。仅在一个角落相接或之间有间隙的屏幕不是邻居，因此请使用 `Ctrl + Alt + Tab` 在它们之间切换。

| 快捷键 | 跨显示器 |
| --- | --- |
| `Super + Arrow` | 当该方向再没有窗口时，将焦点移动到该侧的显示器 |
| `Super + Shift + Arrow` | 与该侧显示器上的一个窗口交换 |
| `Super + Alt + Arrow` | 将窗口移动到该侧显示器上的一个组中 |
| `Super + Shift + Ctrl + Arrow` | 将窗口移动到该侧的显示器上、它正在显示的工作区 |
| `Super + Shift + Alt + Arrow` | 将工作区移动到该侧的显示器上，如果其编号空闲则保持该编号 |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | 将焦点移动到下一台或上一台显示器，无论布局如何 |
| `Super + 1-0`、`Super + Tab`、`Super + Scroll Wheel` | 停留在你所在的显示器上 |

你也可以看看 [Hyprmon](https://github.com/erans/hyprmon/)，如果你想要一个 TUI 来帮助你定位多个屏幕。

### 控制亮度

显示器亮度由专用的亮度调高/调低功能键控制。如果你按住 Shift 再按这些键，就会达到最大或最小亮度。这些键控制你当前聚焦的显示器，因此支持 DDC/CI 的外接显示器会以与笔记本屏幕相同的方式进行调节。

### Apple 显示器

如果你使用的是 Apple 显示器，只要你聚焦于 Apple 显示器，常规的键盘亮度键也会自动工作。这是通过 `asdcontrol` 命令实现的。

请注意，如果你使用的是 Apple 6K XDR 显示器，你可能会在 `hyprctl monitors` 列表中看到一个幻影屏幕。你可以在 `~/.config/hypr/monitors.lua` 中使用类似 `hl.monitor({ output = "DP-2", disabled = true })` 的设置将其关闭。

在 Intel 机器上，你应该使用普通的 Thunderbolt 电缆连接 Apple 显示器。在其他没有 Thunderbolt 的机器上，你通常必须使用 [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) 才能让它工作。
