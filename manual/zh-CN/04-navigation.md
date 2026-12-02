# 导航

Omarchy 里的一切都通过键盘完成——_一切！_ 系统首次启动时，只靠鼠标你真的什么都做不了。但你可以按下 `Super + Space` 唤出 Omarchy Menu，从这里你几乎可以完成所有事情。

但 Omarchy 菜单甚至不打算成为大多数时候操作的主要方式。我们可以比那更快！所有最重要的应用程序都直接绑定到了各自的快捷键上。你用 `Super + Return` 启动终端，用 `Super + Shift + Return` 启动浏览器。试着一个接一个地打开，你就会看到 Hyprland 平铺的魔力正在发挥作用：

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

然后你可以按下 `Super + J`，让它们彼此上下堆叠，而不是并排排列：

 ![navigation-stacked](images/navigation-stacked.webp)

再次按下 `Super + J`，让它们回到并排的位置。然后在浏览器中试试 `Super + Shift + Arrow Right`，交换这些窗口。

现在试试 `Super + Shift + T` 来启动 Activity monitor。它会以浮动窗口的形式出现，带有一个可以用来拖动的标题栏，以及最小化、最大化、平铺和关闭按钮。每个浮动窗口都会有一个，无论它在哪里。你可以用它的平铺按钮或 `Super + T` 来平铺它（再按一次就会让它重新浮动，因为平铺窗口没有标题栏）。现在按下 `Super + Shift + F` 打开文件管理器。你会得到一个整洁的四路布局：

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

你用 `Super + Arrow` 在你想要激活的窗口之间导航。这会切换焦点，并将光标移动到新应用程序的中心。在屏幕边缘，它会继续移动到那一侧的显示器上。

如果你按下 `Super + Shift + 2`，你会把当前聚焦的应用程序移到第二个工作区。`Super + Shift + 1` 会把它移回来。（而 `Super + Shift + Alt + 2` 会把当前聚焦的应用程序移到第二个工作区，但不会切换到那个工作区）。

有多台显示器时，每台显示器都有自己独立的 1 到 10 号工作区。`Super + 2` 会前往你当前所在显示器的第二个工作区，每台显示器的顶栏都会显示它自己的工作区以及它当前正在显示的工作区。`Super + Tab` 会在你当前所在显示器的工作区之间循环切换。`Super + Shift + Ctrl + Arrows` 会把你当前所在的窗口移到那个方向的显示器上，移到它当前显示的工作区上，而 `Super + Shift + Alt + Arrows` 会把你当前所在的工作区移到那个方向的显示器上，在那里，如果同号工作区空闲，它会占用同号位置。当你拔掉一台显示器时，它会保留自己的工作区：它们会加入另一台屏幕的工作区，编号排在它已有工作区之后，当显示器回来时，它们会回到原来的编号下。

如果你按住 `Super` 并用鼠标点击一个窗口，你就能重新安排它的位置。如果你按住 `Super` 并使用鼠标右键，你可以自由调整窗口大小。

你用 `Super + W` 或 `Super + Q` 关闭一个窗口（并用 `Ctrl + Alt + Delete` 关闭所有窗口）。

你还可以用 `Super + F` 进入全屏，甚至可以用 `Super + Alt + F` 只占满宽度（保留顶栏），或者用 `Super + Ctrl + F` 在窗口内全屏（非常适合 YouTube！）。

### Dwindle 与滚动布局

Omarchy 的默认布局叫作 dwindle。它让你在一个工作区上打开的所有窗口始终可见，即使不得不把它们缩小。

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

但你也可以选择把一个工作区变成滚动布局，在那里窗口并排排列，延伸到显示器可见边缘之外。或者你可以把它变成浮动布局，在那里窗口自由重叠，由你自己摆放它们。

按下 `Super + L` 会把单个工作区变成浮动布局，再按一次会变成滚动布局，第三次按下会回到 dwindle。`Super + Alt + L` 会以相反的方向在它们之间切换。一个本来就浮动的窗口——你用 `Super + T` 弹出的窗口，或者一个总是以浮动方式打开的应用——当工作区回到平铺时，它会保持浮动。顶栏会用其布局标记你当前所在的工作区：正方形代表 dwindle，三角形代表浮动，圆形代表滚动。点击那个标记也会循环切换布局，带有显示键的笔记本电脑上的那个按键也可以。

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

这个选择是按工作区设置的，而且会被保留。所以你可以把工作区 1 保持在 dwindle 上用于浏览，把工作区 2 保持在滚动布局上用于写代码，重启后它们会以同样的方式回来。

如果你希望把滚动布局用作默认布局，你可以在 `~/.config/hypr/looknfeel.lua` 中这样设置：

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### 浮动工作区

浮动工作区的工作方式就像传统桌面：窗口相互重叠，由你自己移动和调整它们的大小。每个窗口都会有一个采用你的主题颜色的标题栏，带有最小化、最大化、平铺和关闭按钮。`Super + M` 也会最小化聚焦的窗口。最小化的窗口会停留在程序坞中；点击它的应用即可把它带回来。点击一个窗口可以把它带到前面。从任意边缘或角落调整它的大小。双击标题栏可以最大化窗口，同时保留顶栏可见，再双击一次可以恢复它原来的大小。Chrome 和其他基于 Chromium 的浏览器、Disks 和 Document Viewer 会跳过标题栏，转而使用它们自己的标头；`Super + Alt + F` 可以最大化它们，`Super + M` 可以最小化它们。

每个工作区都有一个程序坞，里面有你固定的应用、所有正在运行的应用，以及应用按钮后面的一个包含所有应用的网格，`Super + Alt + Space` 和 Omarchy 菜单中的 _Apps_ 也可以打开这个网格。在网格上右键点击一个应用，或按 `Delete`，即可卸载它。点击一个应用可以打开它，或把它的窗口带到前面；再次点击可以在它的窗口之间循环切换。Files 只会从你当前所在的工作区带回一个窗口，否则就会打开一个新窗口，Terminal 和 Agent 则总是会再启动一个，不过最小化的窗口会先回来。中键点击会打开一个新窗口。沿着程序坞拖动一个图标可以移动它；把一个正在运行的应用拖进其他应用之间会让它留在那里。右键点击可以把一个应用保留在程序坞中、把它从中移除，或退出它。当一个工作区为空时，程序坞会保持显示，一旦工作区有了一个窗口，它就会隐藏，直到指针到达它的边缘。全屏窗口会把它完全隐藏。把应用按钮拖向屏幕的另一条边缘，可以把程序坞移到那里。右键点击它，使用 _Position_ 来挑一条边缘，使用 _Layout_ 来像 _Appearance > Workspace Layout_ 那样设置默认布局，以及使用 _Visibility_ 来让程序坞始终可见、让第一个应用隐藏它，或让它始终隐藏。`omarchy dock visibility always` 可以从终端设置这一点。图标站立在一个玻璃质感的架子上，它会模糊后面的任何东西；同一菜单中的 _Background > Clear_ 会让它们改为裸露显示，就像 _Appearance > Dock > Dock Background > Clear Dock_ 和 `omarchy dock background none` 所做的那样。这个位置也位于 _Appearance > Dock > Dock Position_ 下，`omarchy dock position left` 可以从终端设置它。你保留在程序坞中的应用在未运行时会变淡。要关闭程序坞，请使用 _Appearance > Dock > Dock Visibility > Disable Dock_ 或 `omarchy dock visibility off`。

新工作区，以及任何你没有用 `Super + L` 给它们指定自己布局的工作区，都会使用默认布局。更改默认布局会把每个没有窗口的工作区重置为该布局，而有窗口的工作区则会保留它现有的布局。最小化到程序坞的窗口仍算作其离开的工作区上的一个窗口。在 _Appearance > Workspace Layout_ 下挑选它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 可以从终端设置它。

### 窗口分组

可以使用 `Super + G` 把窗口分组。一旦你进入一个组，在该组处于激活状态时你启动的每个窗口都会属于这个组。你可以使用 `Super + Ctrl + Arrow Left/Right` 在这些分组窗口之间移动，或使用 `Super + Alt + 1/2/3/4` 按顺序直接前往分组窗口。

你可以用 `Super + Alt + G` 把一个窗口移出分组，或者再次按下 `Super + G` 解散整个组。最后，你可以用 `Super + Alt + Arrows` 把组外的窗口移到组内。

### 弹出窗口

你可以用 `Super + O` 把一个窗口从其工作区分配中弹出。那会把它固定为一个浮动窗口，无论你前往哪个工作区它都会跟着你。非常适合视频播放器之类的东西。

 ![navigation-popped-window](images/navigation-popped-window.webp)

### 暂存工作区

有一个特殊的全尺寸暂存工作区，它会覆盖在你当前所在的任何工作区之上。你用 `Super + S` 访问上面的内容，用 `Super + Alt + S` 把窗口放在那里。

它非常适合存放你想快速交互、又不想离开当前工作区的控件或终端。

### Quake 控制台

最后，还有一个半高高度的 Quake 控制台，它会下拉覆盖在你当前所在的任何工作区之上。用 `Super + the key above Tab` 切换它（在美国布局上是 grave），用 `Super + Shift + the key above Tab` 把一个窗口放在那里。

首次打开时，它会启动你的默认 agent，或者如果你还没有选择，就会要求你挑选一个。当控制台只容纳一个窗口时，它会以居中面板的形式下拉，而不是横跨整个屏幕。在上面放上第二个应用，它就会恢复到全宽，这样两个应用就有空间并排摆放了。

要把窗口从暂存工作区或控制台上移走，直接用类似 `Super + Shift + 1` 的快捷键把它发送到另一个工作区。

### 需要一点时间适应！

需要一点时间来适应像这样导航你的桌面，但一旦你习惯了，你会发现很难再回到传统的鼠标驱动桌面体验！
