# 导航

Omarchy 中的一切都通过键盘完成 — _一切！_ 当系统首次启动时，你真的无法仅凭鼠标做任何事情。但你可以按下 `Super + Space` 调出 Omarchy 菜单，从这里你可以完成几乎所有事情。

但 Omarchy 菜单甚至不是大多数时候操作这个系统的主要方式。我们还能更快！所有最重要的应用都直接绑定到单独的快捷键上。你用 `Super + Return` 启动终端，用 `Super + Shift + Return` 启动浏览器。试着一个接一个地做，你就会看到 Hyprland 平铺的魔力在发挥作用：

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

然后你可以按下 `Super + J` 将它们上下堆叠，而不是并排放置：

 ![navigation-stacked](images/navigation-stacked.webp)

再次按下 `Super + J` 让它们回到并排位置。然后在浏览器中尝试 `Super + Shift + Arrow Right` 来交换窗口。

现在尝试 `Super + Shift + T` 启动活动监视器。它会以浮动窗口的形式出现，带有可拖动的标题栏，以及最小化、最大化和关闭按钮。每个浮动窗口都有一个，无论它在哪里。你可以用 `Super + T` 将它平铺（再次按下可让它重新浮动）。现在按下 `Super + Shift + F` 打开文件管理器。你会得到一个整洁的四分屏布局：

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

你用 `Super + Arrow` 在想要激活的窗口之间导航。这会切换焦点，并将光标移动到新应用的中心。在屏幕边缘，它会继续移动到那一侧的显示器上。

如果你按下 `Super + Shift + 2`，你会将当前聚焦的应用移动到第二个工作区。`Super + Shift + 1` 将它移回来。（而 `Super + Shift + Alt + 2` 会将当前聚焦的应用移动到第二个工作区，但不切换到该工作区）。

当有多个显示器时，每个显示器都有自己独立的 1 到 10 号工作区。`Super + 2` 前往你所在显示器的第二个工作区，每个显示器的顶栏都会显示自己的工作区以及它当前正在显示的那个。`Super + Tab` 在你所在显示器的工作区之间循环切换。`Super + Shift + Ctrl + Arrows` 将你所在的窗口移动到那个方向的显示器上，放到它正在显示的工作区上，而 `Super + Shift + Alt + Arrows` 将你所在的工作区移动到那个方向的显示器上，如果编号空闲，它在那里会占用相同的编号。显示器断开连接时，它的工作区会被保留：它们会加入另一个屏幕的工作区，编号排在它已有的工作区之后，当显示器重新连接时，它们会回到原来的编号下。

如果你按住 `Super` 并用鼠标点击一个窗口，你就可以重新安排它的位置。如果你按住 `Super` 并使用鼠标右键，你可以自由调整窗口大小。

你用 `Super + W` 或 `Super + Q` 关闭一个窗口（用 `Ctrl + Alt + Delete` 关闭所有窗口）。

你还可以用 `Super + F` 全屏，甚至可以用 `Super + Alt + F` 仅全宽显示（保留顶栏），或用 `Super + Ctrl + F` 在窗口内全屏（非常适合 YouTube！）。

### Dwindle 与滚动布局

Omarchy 的默认布局叫做 dwindle。它让单个工作区上打开的所有窗口始终可见，即使不得不将它们缩小。

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

但你也可以选择将一个工作区变为滚动布局，在这种布局中，窗口并排排列，延伸到显示屏的可见边缘之外。或者你可以让它浮动，在这种布局中，窗口自由重叠，由你自己放置它们。

按下 `Super + L` 会让单个工作区变为浮动，再按一次会变为滚动，第三次按下会回到 dwindle。`Super + Alt + L` 则以相反的顺序循环切换。本身就浮动的窗口 — 用 `Super + T` 弹出出来的窗口，或者总是以浮动方式打开的应用 — 当工作区回到平铺时仍会保持浮动。顶栏会用布局标记标出你所在的工作区：正方形代表 dwindle，三角形代表浮动，圆形代表滚动。点击该标记也会循环切换布局，带有显示键的笔记本电脑上的该键也是如此。

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

这个选择是按工作区设置的，并且会保持有效。所以你可以让 1 号工作区保持 dwindle 用于浏览，让 2 号工作区保持滚动用于写代码，重启后它们还会以这种方式回来。

如果你希望将滚动布局用作默认布局，你可以在 `~/.config/hypr/looknfeel.lua` 中这样设置：

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### 浮动工作区

浮动工作区的工作方式就像传统桌面：窗口相互重叠，由你自己移动和调整大小。每个窗口都有一个采用你的主题颜色的标题栏，带有最小化、最大化和关闭按钮。`Super + M` 也会最小化聚焦的窗口。最小化的窗口会在 Dock 中等待；点击它的应用即可将它带回来。点击一个窗口可将它带到前台。从任何边缘或角落调整它的大小。双击标题栏可最大化窗口，同时保持顶栏可见，再次双击可恢复其原来的大小。Chrome 和其他基于 Chromium 的浏览器、Disks 和 Document Viewer 会跳过标题栏，改用它们自己的标头；`Super + Alt + F` 可最大化它们，`Super + M` 可最小化它们。

每个工作区都有一个 Dock，其中有你固定的应用、所有正在运行的应用，以及应用按钮后面的所有应用网格，`Super + Alt + Space` 和 Omarchy 菜单中的 _Apps_ 也会打开它。在网格上右键点击一个应用，或按下 `Delete`，即可卸载它。点击一个应用可打开它，或将其窗口带到前台；再次点击可在其窗口之间循环切换。Files 只会带回你所在工作区的一个窗口，否则会打开一个新窗口，而 Terminal 和 Agent 总是会启动另一个，不过最小化的窗口会先被带回来。中键点击会打开一个新窗口。沿着 Dock 拖动一个图标可移动它；将一个正在运行的应用拖到其他应用中间会将它保留在那里。右键点击可将一个应用保留在 Dock 中、将其从中移除，或退出它。当工作区为空时，Dock 会一直显示，一旦工作区有了一个窗口，它就会隐藏，直到指针到达其边缘。全屏窗口会将它完全隐藏。将应用按钮拖向屏幕的另一条边缘可将 Dock 移动到那里。右键点击它，选择 _Position_ 来挑选一条边缘，选择 _Layout_ 来像 _Appearance > Workspace Layout_ 那样设置默认布局，选择 _Visibility_ 来让 Dock 始终开启、让第一个应用隐藏它，或让它始终隐藏。`omarchy dock visibility always` 可从终端进行该设置。位置也位于 _Appearance > Dock > Dock Position_ 下，`omarchy dock position left` 可从终端进行设置。你保留在 Dock 中的应用在未运行时会变淡。要将 Dock 仅保留在浮动工作区上，请使用 _Appearance > Dock > Dock Only on Floating_ 或 `omarchy dock tiling off`。

新工作区，以及任何你没有用 `Super + L` 为其指定自己布局的工作区，都会使用默认布局。更改默认布局会将每个没有窗口的工作区重置为该布局，而有窗口的工作区则会保持它现有的布局。最小化到 Dock 的窗口仍算作它所离开的工作区上的一个窗口。在 _Appearance > Workspace Layout_ 下选择它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 可从终端进行设置。

### 窗口分组

可以使用 `Super + G` 对窗口进行分组。一旦你进入一个分组，在该分组处于活动状态时启动的每个窗口都将属于该分组。你可以使用 `Super + Ctrl + Arrow Left/Right` 在这些分组窗口之间移动，或使用 `Super + Alt + 1/2/3/4` 按顺序直接前往分组窗口。

你可以用 `Super + Alt + G` 将一个窗口移出分组，或再次按下 `Super + G` 解散整个分组。最后，你可以用 `Super + Alt + Arrows` 将分组外的窗口移入分组。

### 弹出窗口

你可以用 `Super + O` 将一个窗口从其工作区分配中弹出出来。这会将它固定为一个浮动窗口，无论你前往哪个工作区，它都会跟随着你。非常适合视频播放器之类的应用。

 ![navigation-popped-window](images/navigation-popped-window.webp)

### 暂存工作区

有一个特殊的全尺寸暂存工作区，它会覆盖在你当前所在的任何工作区之上。你使用 `Super + S` 访问上面的内容，使用 `Super + Alt + S` 将窗口放置到那里。

它非常适合你想要快速交互、又不想离开当前工作区的控件或终端。

### Quake 控制台

最后，还有一个半高 Quake 控制台，它会从上方滑下，覆盖在你当前所在的任何工作区之上。用 `Super + the key above Tab` 切换它（在美国布局中是 grave），并用 `Super + Shift + the key above Tab` 将一个窗口放置到那里。

它第一次打开时，会启动你的默认 agent，或者如果你还没有选择过一个，就会要求你挑选一个。当控制台只容纳单个窗口时，它会以居中面板的形式滑下，而不是横跨整个屏幕。在上面放第二个应用，它就会恢复到全宽，这样两者就有空间并排摆放了。

要将窗口从暂存区或控制台移走，可用类似 `Super + Shift + 1` 的操作将其直接发送到另一个工作区。

### 这需要一些时间来适应！

像这样导航你的桌面需要一点时间来适应，但一旦你习惯了，就很难再回到传统的鼠标驱动的桌面体验了！
