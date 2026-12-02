# 导航

Omarchy 中的一切都通过键盘完成 — _一切！_ 系统首次启动时，你真的无法仅凭鼠标做任何事。但你可以按下 `Super + Space` 调出 Omarchy 菜单，从这里你几乎可以完成任何操作。

但 Omarchy 菜单甚至不是大多数时候操作系统的主要方式。我们可以比那更快！所有最重要的应用都直接绑定到了单个快捷键上。你用 `Super + Return` 启动终端，用 `Super + Shift + Return` 启动浏览器。试着一个接一个地打开，你就会看到 Hyprland 平铺布局的魔力在发挥作用：

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

然后你可以按下 `Super + J`，将它们上下堆叠，而不是并排排列：

 ![navigation-stacked](images/navigation-stacked.webp)

再次按下 `Super + J`，将它们恢复到并排位置。然后在浏览器中试试 `Super + Shift + Arrow Right` 来交换窗口。

现在试试 `Super + Shift + T` 启动 Activity 监视器。它会以浮动窗口的形式出现，带有可供拖动的标题栏，以及最小化、最大化、平铺和关闭按钮。每个浮动窗口都会有这样一个标题栏，无论它在哪里。你可以使用它的平铺按钮或 `Super + T` 将它平铺（再次按下可让它重新浮动，因为平铺窗口没有标题栏）。现在按下 `Super + Shift + F` 打开文件管理器。你会得到一个整洁的四分布局：

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

你使用 `Super + Arrow` 在想要激活的窗口之间导航。这会切换焦点，并将光标移动到新应用的中心。在屏幕边缘，它会继续移动到那一侧的显示器上。

如果你按下 `Super + Shift + 2`，你会将当前聚焦的应用移动到第二个工作区。`Super + Shift + 1` 将它移回来。（而 `Super + Shift + Alt + 2` 会将当前聚焦的应用移动到第二个工作区，但不切换到该工作区）。

当有多个显示器时，每个显示器都有自己独立的 1 到 10 号工作区。`Super + 2` 会前往你所在显示器的第二个工作区，每个显示器的顶栏都会显示它自己的工作区以及当前正在显示的那个。`Super + Tab` 在你所在显示器的工作区之间循环切换。`Super + Shift + Ctrl + Arrows` 将你所在的窗口移动到那个方向的显示器上，放到它正在显示的工作区上，而 `Super + Shift + Alt + Arrows` 将你所在的工作区移动到那个方向的显示器上，如果该编号空闲，它会在那里占用相同的编号。当你拔掉一个显示器时，它会保留其工作区：它们会加入另一个屏幕的工作区，编号排在它已有的工作区之后，当显示器回来时，它们会回到原来的编号下。

如果你按住 `Super` 并用鼠标点击一个窗口，你将能够重新安排它的位置。如果你按住 `Super` 并使用鼠标右键，你可以自由调整窗口大小。

你使用 `Super + W` 或 `Super + Q` 关闭一个窗口（并使用 `Ctrl + Alt + Delete` 关闭所有窗口）。

你还可以使用 `Super + F` 全屏，甚至可以使用 `Super + Alt + F` 仅全宽（保留顶栏），或使用 `Super + Ctrl + F` 在窗口内全屏（非常适合 YouTube！）。

### Dwindle 与滚动布局

Omarchy 的默认布局称为 dwindle。它始终让你在单个工作区上打开的所有窗口都可见，即使不得不将它们缩小。

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

但你也可以选择将一个工作区变为滚动布局，在这种布局中，窗口并排排列，延伸到显示器可见边缘之外。或者你可以将其设为浮动布局，在这种布局中，窗口自由重叠，由你自己放置它们。

按下 `Super + L` 会将单个工作区变为浮动，再按一次会变为滚动，第三次按下会返回 dwindle。`Super + Alt + L` 会以相反的方向循环。无论如何都会浮动的窗口 — 你用 `Super + T` 弹出的窗口，或总是以浮动方式打开的应用 — 当工作区回到平铺时仍会保持浮动。顶栏会用其布局标记你所在的工作区：正方形表示 dwindle，三角形表示浮动，圆形表示滚动。点击该标记也会循环切换布局，带有显示键的笔记本电脑上的该键也是如此。

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

这个选择是按工作区划分的，并且会保持。所以你可以将工作区 1 保持为 dwindle 用于浏览，将工作区 2 保持为滚动用于写代码，重启后它们还会以那样的方式回来。

如果你希望将滚动布局用作默认布局，你可以在 `~/.config/hypr/looknfeel.lua` 中设置：

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### 浮动工作区

浮动工作区的工作方式像传统桌面：窗口重叠，你自己移动和调整它们的大小。每个窗口都会获得一个采用你的主题颜色的标题栏，带有最小化、最大化、平铺和关闭按钮。`Super + M` 也会最小化聚焦的窗口。最小化的窗口会在 Dock 中等待；点击它的应用将其带回来。点击一个窗口将其带到前面。从任何边缘或角落调整它的大小。双击标题栏可最大化窗口同时保持顶栏可见，再次双击可恢复其原来的大小。Chrome 和其他基于 Chromium 的浏览器、Disks 和 Document Viewer 会跳过标题栏，转而使用它们自己的标头；`Super + Alt + F` 会最大化它们，`Super + M` 会最小化它们。

每个工作区都有一个 Dock，里面有你固定的应用、所有正在运行的应用，以及应用按钮后面的所有应用组成的网格，`Super + Alt + Space` 和 Omarchy 菜单中的 _Apps_ 也会打开它。右键点击网格上的一个应用，或按下 `Delete`，即可卸载它。点击一个应用将其打开，或将其窗口带到前面；再次点击可在其窗口之间循环。Files 只会从你所在的工作区带回一个窗口，否则会打开一个新窗口，Terminal 和 Agent 总是会启动另一个，但最小化的窗口会先回来。中键点击会打开一个新窗口。沿着 Dock 拖动一个图标来移动它；将一个正在运行的应用拖到其他应用之间会将其保留在那里。右键点击可将一个应用保留在 Dock 中、将其移除或退出它。当工作区为空时，Dock 会一直显示，一旦工作区有了一个窗口，它就会隐藏，直到指针到达其边缘。全屏窗口会将其完全隐藏。将应用按钮拖向屏幕的另一个边缘，可将 Dock 移动到那里。右键点击它选择 _Position_ 来挑选一个边缘，选择 _Layout_ 来设置默认布局，就像 _Appearance > Workspace Layout_ 所做的那样，选择 _Visibility_ 来让 Dock 始终开启、让第一个应用将其隐藏，或让它始终隐藏。`omarchy dock visibility always` 可从终端设置这一点。当工作区为空时，图标会直接独立显示，而一旦工作区有了一个窗口，它们就会站在一块玻璃质感的架子上，模糊其后的任何内容；同一菜单中的 _Background_ 可让它们始终保持 _Glassy_ 或 _Clear_，就像 _Appearance > Dock > Dock Background_ 和 `omarchy dock background glassy` 所做的那样。位置也在 _Appearance > Dock > Dock Position_ 下，`omarchy dock position left` 可从终端设置它。你保留在 Dock 中的应用在未运行时会变淡。要关闭 Dock，请使用 _Appearance > Dock > Dock Visibility > Disable Dock_ 或 `omarchy dock visibility off`。

新工作区，以及任何你没有用 `Super + L` 为其指定自己布局的工作区，都会使用默认布局。更改默认布局会将每个没有窗口的工作区重置为它，而有窗口的工作区会保持它已有的布局。最小化到 Dock 的窗口仍算作它离开的工作区上的一个窗口。在 _Appearance > Workspace Layout_ 下挑选它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 可从终端设置它。

### 窗口分组

可以使用 `Super + G` 对窗口进行分组。一旦你进入一个分组，在该分组处于活动状态时，你启动的每个窗口都将属于该分组。你可以使用 `Super + Ctrl + Arrow Left/Right` 在这些分组窗口之间移动，或使用 `Super + Alt + 1/2/3/4` 直接按顺序前往分组窗口。

你可以使用 `Super + Alt + G` 将一个窗口移出分组，或再次按下 `Super + G` 解散整个分组。最后，你可以使用 `Super + Alt + Arrows` 将分组外的窗口移入分组中。

### 弹出窗口

你可以使用 `Super + O` 将一个窗口从其工作区分配中弹出。那会将其固定为一个浮动窗口，无论你前往哪个工作区，它都会跟着你。非常适合视频播放器之类的东西。

 ![navigation-popped-window](images/navigation-popped-window.webp)

### 暂存工作区

有一个特殊的全尺寸暂存工作区，它会覆盖在你当前所在工作区的上面。你使用 `Super + S` 访问其上的内容，使用 `Super + Alt + S` 将窗口放置在那里。

它非常适合用于你想快速交互而不离开当前工作区的控件或终端。

### Quake 控制台

最后，还有一个半高 Quake 控制台，它会下拉覆盖在你当前所在工作区的上面。使用 `Super + Tab 上方的键`（在 US 布局上是重音符键）切换它，并使用 `Super + Shift + Tab 上方的键` 将一个窗口放置在那里。

第一次打开它时，它会启动你的默认 agent，或者如果你还没有选择一个，它会要求你挑选一个。当控制台只容纳单个窗口时，它会作为居中面板下拉，而不是横跨屏幕。在其上放置第二个应用，它就会恢复到全宽，这样两者就有空间并排而坐。

要将窗口从暂存区或控制台移走，使用类似 `Super + Shift + 1` 的方式将其直接发送到另一个工作区。

### 需要一些时间来适应！

习惯像这样导航你的桌面需要一点时间，但一旦你习惯了，就很难再回到传统的鼠标驱动桌面体验了！
