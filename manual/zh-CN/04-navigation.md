# 导航

Omarchy 中的一切都通过键盘完成——_一切！_系统首次启动时，你真的无法仅凭鼠标做任何事。但你可以按 `Super + Space` 唤出 Omarchy 菜单，从这里你几乎可以完成所有操作。

但 Omarchy 菜单甚至本就不是打算在大多数时候作为操作系统的主要方式。我们可以比那更快！所有最重要的应用程序都直接绑定到单个快捷键上。你用 `Super + Return` 启动终端，用 `Super + Shift + Return` 启动浏览器。试着一个接一个地操作，你就会看到 Hyprland 平铺的魔力在发挥作用：

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

然后你可以按 `Super + J`，将它们上下堆叠，而不是并排排列：

 ![navigation-stacked](images/navigation-stacked.webp)

再次按 `Super + J`，将它们恢复到并排位置。然后在浏览器中尝试按 `Super + Shift + Arrow Right` 来交换窗口。

现在尝试按 `Super + Shift + T` 启动活动监视器。它会以浮动窗口的形式出现，带有可供拖动的标题栏，以及最小化、最大化、平铺和关闭按钮。每一个浮动窗口都会有一个，无论它在哪里。你可以使用它的平铺按钮或按 `Super + T` 来平铺它（再次按下则会让它恢复浮动，因为平铺窗口没有标题栏）。现在按 `Super + Shift + F` 打开文件管理器。你将得到一个整洁的四分布局：

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

你可以用 `Super + Arrow` 在你想要激活的窗口之间导航。这将切换焦点，并将光标移动到新应用程序的中心。在屏幕边缘，它会继续移动到该侧的显示器上。

如果你按 `Super + Shift + 2`，你会将当前聚焦的应用程序移动到第二个工作区。`Super + Shift + 1` 会将它移回来。（而 `Super + Shift + Alt + 2` 会将当前聚焦的应用程序移动到第二个工作区，但不会切换到那个工作区）。

当有多台显示器时，每台显示器都有自己独立的 1 到 10 号工作区。`Super + 2` 会前往你所在显示器的第二个工作区，每台显示器的顶栏都会显示它自己的工作区以及它当前正在显示的那个。`Super + Tab` 会在你所在显示器的工作区之间循环切换。`Super + Shift + Ctrl + Arrows` 会将你所在的窗口移动到那个方向的显示器上，并放到它当前显示的工作区上，而 `Super + Shift + Alt + Arrows` 会将你所在的工作区移动到那个方向的显示器上，在那里，如果同编号的工作区空闲，它会占据相同的编号。当你拔掉一台显示器时，它会保留其工作区：它们会加入另一块屏幕的工作区，编号排在它已有工作区之后，并在显示器回来时恢复到它们原来的编号之下。

如果你按住 `Super` 并用鼠标点击一个窗口，你将能够重新安排它的位置。如果你按住 `Super` 并使用鼠标右键，你可以自由调整窗口大小。

你用 `Super + W` 或 `Super + Q` 关闭一个窗口（并用 `Ctrl + Alt + Delete` 关闭所有窗口）。

你还可以按 `Super + F` 全屏，甚至按 `Super + Alt + F` 仅全宽（保留顶栏），或按 `Super + Ctrl + F` 在窗口内全屏（非常适合 YouTube！）。

### Dwindle 与滚动布局

Omarchy 的默认布局称为 dwindle。它让单个工作区上打开的所有窗口始终保持可见，即使不得不将它们缩小。

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

但你也可以选择将一个工作区变为滚动布局，在这种布局下窗口并排排列，延伸到显示器的可见边缘之外。或者你可以将它变为浮动布局，在这种布局下窗口可自由重叠，并由你自己摆放。

按 `Super + L` 会将单个工作区转为浮动，再按一次会将其转为滚动，第三次则会将其恢复为 dwindle。`Super + Alt + L` 会以相反的方向在它们之间切换。一个本来就浮动的窗口——你用 `Super + T` 弹出的窗口，或者一个总是以浮动方式打开的应用——在工作区回到平铺时仍会保持浮动。顶栏会用其布局来标记你所在的工作区：dwindle 为正方形，浮动为三角形，滚动为圆形。点击该标记也会循环切换布局，带有显示键的笔记本电脑上的显示键同样可以。

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

这一选择是按工作区进行的，并且会保持不变。因此，你可以让 1 号工作区保持 dwindle 用于浏览，让 2 号工作区保持滚动用于代码，重启后它们还会以这种方式回来。

如果你希望使用滚动布局作为默认布局，你可以在 `~/.config/hypr/looknfeel.lua` 中设置：

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### 浮动工作区

浮动工作区的工作方式就像传统桌面：窗口重叠，并由你自己移动和调整大小。每个窗口都会获得一个采用你的主题颜色的标题栏，并带有最小化、最大化、平铺和关闭按钮。`Super + M` 也会最小化聚焦的窗口。最小化的窗口会在程序坞中等待；点击它的应用即可将其带回来。点击一个窗口可将其带到前面。从任何边缘或角落调整其大小。双击标题栏可最大化窗口，同时保持顶栏可见，再次双击则可恢复其原来的大小。Chrome 和其他基于 Chromium 的浏览器、Disks 和 Document Viewer 会跳过标题栏，转而使用它们自己的标头；`Super + Alt + F` 会最大化它们，`Super + M` 会最小化它们。

每个工作区都有一个程序坞，其中包含你固定的应用、正在运行的所有内容，以及位于应用按钮后面的所有应用网格，`Super + Alt + Space` 和 Omarchy 菜单中的 _Apps_ 也会打开它。在网格上右键点击一个应用，或按 `Delete`，即可卸载它。点击一个应用可打开它，或将其窗口带到前面；再次点击可在其窗口之间循环切换。Files 只会带回你所在工作区的一个窗口，否则会打开一个新窗口，而 Terminal 和 Agent 总是会启动另一个，不过最小化的窗口会先回来。点击鼠标中键会打开一个新窗口。沿着程序坞拖动一个图标可移动它；将一个正在运行的应用拖到其他应用之间会将其保留在那里。右键点击可将一个应用保留在程序坞中、将其移出，或退出它。当工作区为空时，程序坞会保持显示，而一旦工作区有了一个窗口，它就会隐藏，直到指针到达其边缘。全屏窗口会让它完全隐藏。将应用按钮拖向屏幕的另一边缘可将程序坞移动到那里。右键点击它，选择 _Position_ 可选择一条边缘，选择 _Layout_ 可像 _Appearance > Workspace Layout_ 那样设置默认布局，选择 _Visibility_ 可使程序坞始终开启、让第一个应用将其隐藏，或使其始终隐藏。`omarchy dock visibility always` 可从终端设置这一点。位置也位于 _Appearance > Dock > Dock Position_ 之下，`omarchy dock position left` 可从终端设置它。你保留在程序坞中的应用在未运行时会变淡。要将程序坞仅限于浮动工作区，请使用 _Appearance > Dock > Dock Only on Floating_ 或 `omarchy dock tiling off`。

新工作区，以及任何你尚未用 `Super + L` 为其指定专属布局的工作区，都会使用默认布局。更改默认布局会将每个没有窗口的工作区重置为它，而带有窗口的工作区则会保留其已有布局。最小化到程序坞的窗口仍计为它所离开的工作区上的一个窗口。在 _Appearance > Workspace Layout_ 下选择它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 可从终端设置它。

### 窗口分组

可以使用 `Super + G` 对窗口进行分组。一旦你进入一个组，在该组处于活动状态时启动的每一个窗口都会属于该组。你可以使用 `Super + Ctrl + Arrow Left/Right` 在这些分组窗口之间移动，或使用 `Super + Alt + 1/2/3/4` 按顺序直接前往分组窗口。

你可以用 `Super + Alt + G` 将一个窗口移出分组，或再次按 `Super + G` 拆解整个组。最后，你可以用 `Super + Alt + Arrows` 将组外的窗口移入组中。

### 弹出窗口

你可以用 `Super + O` 将一个窗口从其工作区分配中弹出。这会将其固定为一个浮动窗口，无论你前往哪个工作区，它都会跟随你。非常适合视频播放器等。

 ![navigation-popped-window](images/navigation-popped-window.webp)

### 暂存工作区

有一个特殊的全尺寸暂存工作区，它会覆盖在你当前所在的任何工作区之上。你用 `Super + S` 访问其上的内容，用 `Super + Alt + S` 将窗口放置在那里。

它非常适合用于你想快速交互而不离开当前工作区的控件或终端。

### Quake 控制台

最后，有一个半高高度的 Quake 控制台，它会下拉覆盖在你当前所在的任何工作区之上。用 `Super + the key above Tab` 切换它（美式布局上为 grave），并用 `Super + Shift + the key above Tab` 将一个窗口放置在那里。

它首次打开时，会启动你的默认 agent，或者如果你尚未选择一个，则会要求你选择一个。当控制台只容纳单个窗口时，它会以一个居中的面板形式下拉，而不是横跨整块屏幕。在其上放置第二个应用，它就会恢复为全宽，这样两者就有空间并排摆放了。

要将一个窗口从暂存区或控制台上移走，用类似 `Super + Shift + 1` 的操作将其直接发送到另一个工作区。

### 需要花点时间适应！

像这样导航你的桌面需要一点时间来适应，但一旦你适应了，就很难再回到传统的鼠标驱动的桌面体验了！
