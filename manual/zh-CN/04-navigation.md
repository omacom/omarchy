# 导航

Omarchy 中的一切都通过键盘完成——_一切！_ 系统首次启动时，你真的无法仅凭鼠标做任何事。但你可以按 `Super + Space` 唤出 Omarchy Menu，从这里你可以完成几乎所有事情。

但 Omarchy menu 甚至本就不是用来在大多数时间操作系统的主要方式。我们还能更快！所有最重要的应用程序都直接绑定到单独的热键上。你用 `Super + Return` 启动终端，用 `Super + Shift + Return` 启动浏览器。试着一个接一个地做，你就会看到 Hyprland 平铺的魔力在发挥作用：

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

然后你可以按 `Super + J` 将它们堆叠在一起，而不是并排显示：

 ![navigation-stacked](images/navigation-stacked.webp)

再次按 `Super + J` 将它们返回到并排位置。然后在浏览器中尝试按 `Super + Shift + Arrow Right` 来交换窗口。

现在尝试按 `Super + Shift + T` 启动 Activity monitor。它将作为浮动窗口出现，带有可供拖动的标题栏，以及最小化、最大化、平铺和关闭它的按钮。每个浮动窗口都有一个，无论它在哪里。你可以使用它的平铺按钮或 `Super + T` 将它平铺（并再次按该键使它重新浮动，因为平铺的窗口没有标题栏）。现在按 `Super + Shift + F` 打开文件管理器。你将得到一个整洁的四分设置：

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

你使用 `Super + Arrow` 在你想要激活的窗口之间导航。这将切换焦点，并将光标移动到新应用程序的中心。在屏幕边缘，它会继续移动到该侧的显示器上。

如果你按 `Super + Shift + 2`，你将把当前聚焦的应用程序移动到第二个工作区上。`Super + Shift + 1` 将它移回来。（而 `Super + Shift + Alt + 2` 将把当前聚焦的应用程序移动到第二个工作区上，而不切换到该工作区）。

当有多台显示器时，每台显示器都有自己的 1 到 10 号工作区。`Super + 2` 前往你所在显示器的第二个工作区，每台显示器的顶栏都会显示自己的工作区以及它正在显示的那一个。`Super + Tab` 在你所在显示器的工作区之间循环切换。`Super + Shift + Ctrl + Arrows` 将你所在的窗口移动到那个方向的显示器上，移动到它正在显示的工作区上，而 `Super + Shift + Alt + Arrows` 将你所在的工作区移动到那个方向的显示器上，在那里如果那个编号空闲，它将采用相同的编号。显示器被拔掉后会保留它的工作区：它们会加入另一个屏幕的工作区，编号排在它已经拥有的工作区之后，并在显示器回来时回到它们原来的编号之下。

如果你按住 `Super` 并用鼠标点击一个窗口，你将能够重新安排它的位置。如果你按住 `Super` 并使用鼠标右键，你可以自由调整窗口大小。

你用 `Super + W` 或 `Super + Q` 关闭一个窗口（并用 `Ctrl + Alt + Delete` 关闭所有窗口）。

你也可以用 `Super + F` 进入全屏，或者用 `Super + Alt + F` 仅仅进入全宽（保留顶栏），甚至用 `Super + Ctrl + F` 在窗口内全屏（非常适合 YouTube！）。

### Dwindle 与滚动布局

Omarchy 的默认布局称为 dwindle。它让单个工作区上打开的所有窗口始终保持可见，即使不得不将它们缩小。

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

但你也可以选择将一个工作区变为滚动布局，在这种布局中窗口并排排列，延伸到显示屏的可见边缘之外。或者你可以将它设为浮动布局，在这种布局中窗口自由重叠，由你自己放置它们。

按 `Super + L` 将单个工作区变为浮动，再按一次变为滚动，第三次按则返回 dwindle。`Super + Alt + L` 以相反的方向在它们之间切换。一个无论如何都会浮动的窗口——你用 `Super + T` 弹出的窗口，或总是浮动打开的应用——在工作区回到平铺时会继续浮动。顶栏会用其布局标记你所在的工作区：dwindle 为正方形，浮动为三角形，滚动为圆形。点击该标记也会循环切换布局，具有显示键的笔记本电脑上的该键也会如此。

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

这个选择按工作区生效，而且会保持不变。因此你可以将工作区 1 保持在 dwindle 用于浏览，将工作区 2 保持在滚动布局用于写代码，它们在重启后会以同样的方式回来。

如果你希望使用滚动布局作为默认布局，你可以在 `~/.config/hypr/looknfeel.lua` 中设置：

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### 浮动工作区

浮动工作区像传统桌面一样工作：窗口重叠，你自己移动和调整它们的大小。每个窗口都有一个采用你的主题颜色的标题栏，带有最小化、最大化、平铺和关闭按钮。`Super + M` 也会最小化聚焦的窗口。最小化的窗口在程序坞中等待；点击它的应用将其带回来。点击一个窗口将其带到前面。从任何边缘或角落调整它的大小。双击标题栏在保持顶栏可见的同时最大化窗口，再次双击则恢复其旧大小。Chrome 和其他基于 Chromium 的浏览器、Disks 和 Document Viewer 跳过标题栏，改用自己的标头；`Super + Alt + F` 最大化它们，`Super + M` 最小化它们。

每个工作区都有一个程序坞，其中有你固定的应用、正在运行的一切，以及 apps 按钮后面的每个应用的网格，`Super + Alt + Space` 和 Omarchy menu 中的 _Apps_ 也会打开它。在网格上右键点击一个应用，或按 `Delete`，即可卸载它。点击一个应用打开它，或将其窗口带到前面；再次点击在其窗口之间循环。Files 只会带回你所在工作区的一个窗口，否则会打开一个新窗口，而 Terminal 和 Agent 总是启动另一个，尽管最小化的窗口会首先回来。中键点击打开一个新窗口。沿程序坞拖动一个图标来移动它；将一个正在运行的应用拖到其他应用之间会将其保留在那里。右键点击将一个应用保留在程序坞中、将其取出，或退出它。当工作区为空时程序坞保持在外，一旦工作区有了一个窗口它就会隐藏，直到指针到达其边缘。全屏窗口会完全隐藏它。将 apps 按钮拖向屏幕的另一个边缘，将程序坞移动到那里。右键点击它使用 _Position_ 来选择边缘，使用 _Layout_ 来像 _Appearance > Workspace Layout_ 那样设置默认布局，使用 _Visibility_ 来让程序坞始终开启、让第一个应用隐藏它，或让它始终隐藏。`omarchy dock visibility always` 从终端设置该选项。图标裸露地站在它们后面的任何东西之上；同一菜单中的 _Backdrop_ 在它们下面放一个模糊的架子，就像 _Appearance > Dock > Dock Backdrop_ 和 `omarchy dock backdrop on` 所做的那样。位置也在 _Appearance > Dock > Dock Position_ 下，`omarchy dock position left` 从终端设置它。你保留在程序坞中的应用在未运行时会褪色。要关闭程序坞，使用 _Appearance > Dock > Dock Visibility > Disable Dock_ 或 `omarchy dock visibility off`。

新工作区，以及任何你没有用 `Super + L` 为其指定自己的布局的工作区，都使用默认布局。更改默认布局会将每个没有窗口的工作区重置为它，而有窗口的工作区则保留它所拥有的布局。最小化到程序坞的窗口仍然算作它离开的工作区上的一个窗口。在 _Appearance > Workspace Layout_ 下选择它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 从终端设置它。

### 窗口分组

可以使用 `Super + G` 对窗口进行分组。一旦你进入一个组，在该组处于活动状态时启动的每个窗口都将属于该组。你可以使用 `Super + Ctrl + Arrow Left/Right` 在这些分组的窗口之间移动，或使用 `Super + Alt + 1/2/3/4` 按顺序直接前往分组的窗口。

你可以用 `Super + Alt + G` 将一个窗口移出分组，或再次按 `Super + G` 拆解整个组。最后，你可以用 `Super + Alt + Arrows` 将组外的窗口移动到组内。

### 弹出窗口

你可以用 `Super + O` 将一个窗口从其工作区分配中弹出。那将把它固定为一个浮动窗口，无论你去哪个工作区它都会跟随你。非常适合视频播放器之类的东西。

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad 工作区

有一个特殊的全尺寸 Scratchpad 工作区覆盖在你当前所在的工作区上。你使用 `Super + S` 访问上面的内容，使用 `Super + Alt + S` 将窗口放置在那里。

它非常适合你想要快速交互而不离开当前工作区的控件或终端。

### Quake 控制台

最后，有一个半高 Quake 控制台在你当前所在的工作区上降下。用 `Super + the key above Tab` 切换它（在美式布局上为 grave 键），使用 `Super + Shift + the key above Tab` 将一个窗口放置在那里。

第一次打开时，它会启动你的默认 agent，或者如果你还没有选择一个，它会要求你选择一个。当控制台只容纳单个窗口时，它作为居中的面板降下，而不是跨越整个屏幕。在上面放置第二个应用，它就会恢复全宽，这样两个应用就有空间并排坐下。

要将一个窗口从 Scratchpad 或控制台移走，用类似 `Super + Shift + 1` 的按键将其直接发送到另一个工作区。

### 这需要一些时间来适应！

像这样导航你的桌面需要一些时间来适应，但一旦你习惯了，就很难再回到传统的鼠标驱动桌面体验了！
