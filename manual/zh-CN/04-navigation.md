# 导航

Omarchy 里的一切都通过键盘完成——_一切！_ 系统首次启动时，你会看到一个空的工作区，带有顶部栏和程序坞，你可以点击程序坞中的某个应用，或者顶部栏中的 Omarchy 标志。但最快的方法是按下 `Super + Space` 唤出 Omarchy Menu，在这里你几乎可以做任何事。

但 Omarchy 菜单甚至不是设计来作为大多数时候操作系统的主要方式的。我们可以比那更快！所有最重要的应用都直接绑定到了单独的快捷键上。你用 `Super + Return` 启动终端，用 `Super + Shift + Return` 启动浏览器。试着一个接一个地打开，你就会看到 Hyprland 平铺布局的魔力在发挥作用：

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

然后你可以按下 `Super + J` 把它们上下堆叠起来，而不是并排排列：

 ![navigation-stacked](images/navigation-stacked.webp)

再次按下 `Super + J` 让它们回到并排位置。然后在浏览器中试试 `Super + Shift + Arrow Right` 来交换窗口。

现在试试 `Super + Shift + T` 启动 Activity 监视器。它会以浮动窗口的形式出现，带有可拖动的标题栏，以及最小化、最大化、平铺和关闭按钮。每个浮动窗口都有一个，无论它在哪里。你可以用它的平铺按钮或 `Super + T` 来平铺它（再按一次又会让它恢复浮动，因为平铺窗口没有标题栏）。现在按下 `Super + Shift + F` 打开文件管理器。你会得到一个整洁的四分布局：

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

你用 `Super + Arrow` 在想要激活的窗口之间导航。这会切换焦点，并把光标移动到新应用的中央。在屏幕边缘，它会继续移动到那一侧的显示器上。

如果你按下 `Super + Shift + 2`，你会把当前聚焦的应用移动到第二个工作区。`Super + Shift + 1` 把它移回来。（而 `Super + Shift + Alt + 2` 会把当前聚焦的应用移动到第二个工作区，但不会切换过去）。

当有多个显示器时，每个显示器都有自己独立的 1 到 10 号工作区。`Super + 2` 前往你所在显示器的第二个工作区，每个显示器的顶部栏都会显示它自己的工作区以及当前正在显示的那个。`Super + Tab` 在你所在显示器的工作区之间循环切换。`Super + Shift + Ctrl + Arrows` 把你所在的窗口移动到那个方向的显示器上，放到它正在显示的工作区上，而 `Super + Shift + Alt + Arrows` 把你所在的工作区移动到那个方向的显示器上，如果空闲的话，它会保持相同的编号。当你拔掉一个显示器时，它会保留它的工作区：它们会加入另一个屏幕的工作区，编号排在它已有工作区之后，当显示器回来时，它们会恢复到原来的编号。

如果你按住 `Super` 并用鼠标点击一个窗口，你就能重新安排它的位置。如果你按住 `Super` 并使用鼠标右键，你可以自由调整窗口大小。

你用 `Super + W` 或 `Super + Q` 关闭一个窗口（用 `Ctrl + Alt + Delete` 关闭所有窗口）。

你还可以用 `Super + F` 全屏，或者用 `Super + Alt + F` 仅全宽（保留顶部栏），或者用 `Super + Ctrl + F` 在窗口内全屏（非常适合 YouTube！）。

### Dwindle 与滚动布局

Omarchy 的默认布局叫做 dwindle。它让你在一个工作区上打开的所有窗口始终可见，即使它必须把它们缩小。

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

但你也可以选择把一个工作区变成滚动布局，其中窗口并排排列，超出显示器的可见边缘。或者你可以让它变为浮动布局，其中窗口自由重叠，你自己放置它们。

按下 `Super + L` 会让单个工作区变为浮动，再按一次会变为滚动，第三次按下则返回到 dwindle。`Super + Alt + L` 以相反的顺序循环。一个本来就浮动的窗口——你用 `Super + T` 弹出的那个，或者一个总是以浮动方式打开的应用——当工作区回到平铺模式时仍会保持浮动。顶部栏会用它的布局标记你所在的工作区：正方形代表 dwindle，三角形代表浮动，圆形代表滚动。点击那个标记也会循环切换布局，带有显示键的笔记本电脑按那个键也会。

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

这个选择是按工作区生效的，而且会保留下来。所以你可以让工作区 1 保持 dwindle 用于浏览，工作区 2 保持滚动用于写代码，重启后它们还会这样回来。

如果你想把滚动布局用作默认布局，你可以在 `~/.config/hypr/looknfeel.lua` 中这样设置：

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### 浮动工作区

浮动工作区的工作方式就像传统桌面：窗口重叠，你自己移动和调整它们的大小。每个窗口都会得到一个以你的主题颜色显示的标题栏，带有最小化、最大化、平铺和关闭按钮。`Super + M` 也会最小化聚焦的窗口。最小化的窗口会在程序坞中等待；点击它的应用可以把它带回来。点击一个窗口可以把它带到前面。从任何边缘或角落调整它的大小。双击标题栏可以最大化窗口，同时保持顶部栏可见，再次双击可以恢复到它原来的大小。Chrome 和其他基于 Chromium 的浏览器也会得到同样的标题栏，因为 Omarchy 把它们设置为使用系统标题栏。一个你已经切换回它自己的边框的浏览器会跳过标题栏，转而使用它自己的页眉；`Super + Alt + F` 最大化它，`Super + M` 最小化它。

每个工作区都有一个程序坞，里面有你固定的应用、所有正在运行的应用，以及 apps 按钮后面的每个应用的网格，`Super + Alt + Space` 和 Omarchy 菜单中的 _Apps_ 也会打开它。在网格上右键点击一个应用，或者按下 `Delete`，可以卸载它。点击一个应用可以打开它，或者把它的窗口带到前面；再次点击可以在它的窗口之间循环切换。Files 只会从你所在的工作区带回一个窗口，否则会打开一个新窗口，Terminal 和 Agent 总是会启动另一个，不过最小化的窗口会先回来。中键点击打开一个新窗口。沿着程序坞拖动一个图标来移动它；把一个正在运行的应用拖到其他应用中间会让它保留在那里。右键点击可以把一个应用保留在程序坞中、把它移出，或者退出它。工作区为空时，程序坞会保持显示，一旦工作区有了窗口，它就会隐藏，直到指针到达它的边缘。全屏窗口会完全隐藏它。把 apps 按钮拖向屏幕的另一个边缘，可以把程序坞移动到那里。右键点击它，选择 _Position_ 来挑选一个边缘，选择 _Layout_ 来设置默认布局，就像 _Appearance > Workspace Layout_ 所做的那样，选择 _Visibility_ 来让程序坞始终开启、让第一个应用隐藏它，或者让它始终隐藏。`omarchy dock visibility always` 从终端设置这个。图标在空工作区上是裸露地站立的，在工作区有了窗口后，则是在一个玻璃质感的架子上，模糊其后的任何东西；同一菜单中的 _Background_ 可以让它们始终保持 _Glassy_ 或 _Clear_，就像 _Appearance > Dock > Dock Background_ 和 `omarchy dock background glassy` 所做的那样。位置也在 _Appearance > Dock > Dock Position_ 下，`omarchy dock position left` 从终端设置它。你保留在程序坞中的应用在未运行时会变淡。要关闭程序坞，使用 _Appearance > Dock > Dock Visibility > Disable Dock_ 或 `omarchy dock visibility off`。

新工作区，以及任何你没有用 `Super + L` 给它自己布局的工作区，都会使用默认布局。更改默认布局会把每个没有窗口的工作区重置为它，而有窗口的工作区则保留它现有的布局。最小化到程序坞的窗口仍然算作它离开的工作区上的一个窗口。在 _Appearance > Workspace Layout_ 下挑选它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 从终端设置它。

### 窗口分组

窗口可以用 `Super + G` 进行分组。一旦你进入一个分组，在它处于活动状态时你启动的每个窗口都会属于该分组。你可以用 `Super + Ctrl + Arrow Left/Right` 在这些分组窗口之间移动，或者用 `Super + Alt + 1/2/3/4` 按顺序直接前往分组窗口。

你可以用 `Super + Alt + G` 把一个窗口移出分组，或者再次按下 `Super + G` 拆散整个分组。最后，你可以用 `Super + Alt + Arrows` 把分组外的窗口移进分组里。

### 弹出窗口

你可以用 `Super + O` 把一个窗口从它的工作区分配中弹出。那会把它固定为一个浮动窗口，无论你去哪个工作区它都会跟着你。非常适合视频播放器之类的东西。

 ![navigation-popped-window](images/navigation-popped-window.webp)

### 暂存工作区

有一个特殊的全尺寸暂存工作区，它会覆盖在你当前所在的工作区之上。你用 `Super + S` 访问上面的内容，用 `Super + Alt + S` 把窗口放到那里。

它非常适合放控制界面或一个你想快速交互而不离开当前工作区的终端。

### Quake 控制台

最后，有一个半高的 Quake 控制台，它会落下并覆盖在你当前所在的工作区之上。用 `Super + the key above Tab` 切换它（美国布局上是重音符键），用 `Super + Shift + the key above Tab` 把窗口放到那里。

它第一次打开时，会启动你的默认 agent，或者如果你还没有选过一个，它会要求你挑选一个。当控制台只有一个窗口时，它会以居中面板的形式落下，而不是横跨整个屏幕。在上面放第二个应用，它就会恢复到全宽，这样两个应用就有空间并排坐下了。

要把窗口从暂存区或控制台移走，用类似 `Super + Shift + 1` 的方式把它直接发送到另一个工作区。

### 需要一些时间来适应！

习惯这样导航你的桌面需要一点时间，但一旦你习惯了，就很难再回到传统的鼠标驱动的桌面体验了！
