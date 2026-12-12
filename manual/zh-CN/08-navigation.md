# 窗口与工作区

Omarchy 是一个平铺式桌面：窗口会自行排列以填满屏幕，而不是相互重叠，你可以通过键盘在窗口之间以及工作区（虚拟桌面）之间移动。在 Omarchy 中，一切都通过键盘完成。_一切！_

系统首次启动时，你会看到一个空的工作区，上方有顶栏，下方有 dock，你可以点击 dock 中的一个应用，或者点击顶栏中的 Omarchy 标志。但快捷的方法是按下 `Super + Space` 显示 Omarchy 菜单，从这里你可以完成几乎所有操作。

![一个空的工作区，上方是顶栏，下方是已固定应用的 dock](images/navigation-dock.webp)

但 Omarchy 菜单甚至并不是大多数时候操作这个系统的主要方式。你还可以更快！所有最重要的应用都直接绑定到了单个快捷键上。你用 `Super + Return` 启动终端，用 `Super + Shift + Return` 启动浏览器。试着一个接一个地执行，你就会看到 Hyprland 平铺的魔力在发挥作用：

![一个浏览器和一个终端并排平铺](images/navigation-browser-terminal.webp)

然后你可以按下 `Super + J`，将它们上下堆叠，而不是并排排列：

![浏览器堆叠在终端上方](images/navigation-stacked.webp)

再次按下 `Super + J`，将它们恢复到并排的位置。然后在浏览器中试试 `Super + Shift + Arrow Right` 来交换窗口。

现在试试 `Super + Shift + T` 来启动 Activity Monitor。它会以浮动窗口的形式出现，带有一个可供拖动的标题栏，以及最小化、最大化、平铺和关闭它的按钮。每一个浮动窗口都有一个，无论它在哪里。你可以使用它的平铺按钮或 `Super + T` 将它平铺（再次按下该键会让它重新浮动，因为平铺窗口没有标题栏）。现在按下 `Super + Shift + F` 打开文件管理器。你将得到一个整洁的四分布局：

![四个平铺窗口：浏览器、终端、活动监视器和文件管理器](images/navigation-fourway-tiling.webp)

### 移动

这些是你整天都会用到的快捷键。完整列表在[快捷键](10-hotkeys.md)中，`Super + K` 会在屏幕上显示它。

| 快捷键 | 功能 |
| --- | --- |
| `Super + Arrow` | 将焦点移动到该方向上的窗口。光标会移动到它的中心，在屏幕边缘时，焦点会继续移动到该侧的显示器上 |
| `Super + Shift + Arrow` | 将窗口与该方向上的窗口交换 |
| `Super + 2` | 前往第二个工作区 |
| `Super + Shift + 2` | 将聚焦的窗口移动到第二个工作区（`Super + Shift + 1` 将它移回来） |
| `Super + Shift + Alt + 2` | 将聚焦的窗口移动到第二个工作区，但不切换到该工作区 |
| `Super + W` 或 `Super + Q` | 关闭窗口 |
| `Ctrl + Alt + Delete` | 关闭所有窗口 |
| `Super + F` | 全屏 |
| `Super + Alt + F` | 全宽，保留顶栏 |
| `Super + Ctrl + F` | 在窗口内全屏（非常适合 YouTube！） |

如果你按住 `Super` 并用鼠标点击一个窗口，你就可以重新安排它的位置。如果你按住 `Super` 并使用鼠标右键，你可以自由调整窗口的大小。

### 多个显示器

使用多个显示器时，每台显示器都有它自己的 1 到 10 号工作区，每台显示器的顶栏都会显示它自己的工作区以及它正在显示的那一个。

- `Super + 2` 前往你所在显示器的第二个工作区。
- `Super + Tab` 在你所在显示器的工作区之间循环切换。
- `Super + Shift + Ctrl + Arrows` 将你所在的窗口移动到该方向的显示器上，放到它正在显示的工作区上。
- `Super + Shift + Alt + Arrows` 将你所在的工作区移动到该方向的显示器上，在那里，如果该编号空闲，它会占用相同的编号。

当你拔掉一台显示器时，它会保留它的工作区：它们会加入另一个屏幕的工作区，编号排在它已有工作区之后，当显示器回来时，它们会恢复到原来的编号下。

### Dwindle 与滚动布局

Omarchy 的默认布局称为 dwindle。它会让单个工作区上打开的所有窗口始终保持可见，即使这意味着必须将它们缩小。

![dwindle 布局，三个窗口共享一个工作区](images/navigation-dwindle-layout.webp)

但你也可以选择将一个工作区改为滚动布局，在这种布局下，窗口会并排排列，超出显示器的可见边缘。或者你可以将它改为浮动布局，在这种布局下，窗口可以自由重叠，由你自己放置它们。

![滚动布局，两个全高窗口，以及一条工作区布局已设置为滚动的通知](images/navigation-scrolling-layout.webp)

按下 `Super + L` 会将单个工作区变为浮动，再按一次会变为滚动，第三次按下会恢复为 dwindle。`Super + Alt + L` 以相反的顺序循环切换它们。

顶栏会用它的布局来标记你所在的工作区：正方形表示 dwindle，三角形表示浮动，圆形表示滚动。点击该标记也会循环切换布局，带有显示键的笔记本电脑上的该按键也是如此。

这个选择是按工作区生效的，并且会保留。所以你可以将工作区 1 保持为 dwindle 用于浏览，将工作区 2 保持为滚动用于编写代码，重启后它们还会以这种方式回来。

一个本来就浮动的窗口（你用 `Super + T` 弹出的窗口，或者一个总是以浮动方式打开的应用），在工作区恢复为平铺时仍会保持浮动。

### 默认布局

新的工作区，以及任何你没有用 `Super + L` 为其指定自己布局的工作区，都会使用默认布局。在 _Appearance > Workspace Layout_ 下选择它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 从终端设置它。

更改默认布局会将每一个没有窗口的工作区重置为它，而有窗口的工作区会保留它现有的布局。一个最小化到 dock 的窗口仍然算作它离开的那个工作区上的一个窗口。

### 浮动工作区

浮动工作区的工作方式像传统的桌面：窗口相互重叠，你自己移动它们并调整它们的大小。每个窗口都有一个采用你的主题颜色的标题栏，带有最小化、最大化、平铺和关闭按钮。

![一个浮动工作区，其中有重叠的窗口，每个窗口都有标题栏以及最小化、最大化、平铺和关闭按钮](images/navigation-floating-workspace.webp)

- 点击一个窗口将它带到前面。
- 从任意边缘或角落调整它的大小。
- 双击标题栏可最大化窗口，同时保持顶栏可见，再次双击可恢复它原来的大小。
- `Super + M` 也会最小化聚焦的窗口。一个最小化的窗口会在 dock 中等待；点击它的应用将它带回来。

Chrome 和其他基于 Chromium 的浏览器会得到相同的标题栏，因为 Omarchy 将它们设置为使用系统标题栏。一个你已切回其自身边框的浏览器会跳过该标题栏，改用它自己的标题区；`Super + Alt + F` 最大化它，`Super + M` 最小化它。

### dock

每个工作区都有一个 dock，带有你已固定的应用、所有正在运行的应用，以及一个打开所有应用网格的 apps 按钮。`Super + Alt + Space` 和 Omarchy 菜单中的 _Apps_ 也会打开该网格。当工作区为空时，dock 会保持可见，一旦工作区有了一个窗口，它就会隐藏，直到指针到达它的边缘。一个全屏窗口会让它完全隐藏。

![dock 显示在两个平铺窗口上方，这两个窗口是文件管理器和 Neovim](images/navigation-dock-windows.webp)

![apps 网格，带有一个搜索字段和每个已安装应用的图标](images/navigation-apps-grid.webp)

| 这样做 | 来 |
| --- | --- |
| 点击一个应用 | 打开它，或将它的窗口带到前面。再次点击可依次循环切换它的各个窗口 |
| 中键点击一个应用 | 打开一个新窗口 |
| 右键点击一个应用 | 将它保留在 dock 中、将它从中取出，或退出它 |
| 沿 dock 拖动一个图标 | 移动它。将一个正在运行的应用拖到其他应用中间会将它保留在那里 |
| 将 apps 按钮拖向屏幕的另一条边 | 将 dock 移动到那里 |
| 右键点击 apps 按钮 | 设置 _Position_、_Layout_、_Visibility_ 和 _Background_ |
| 右键点击网格上的一个应用，或按下 `Delete` | 卸载它 |

少数应用对点击的响应方式不同。Files 只会从你所在的工作区带回一个窗口，否则会打开一个新窗口。Terminal 和 Agent 始终启动另一个窗口，不过最小化的窗口会先回来。你保留在 dock 中的应用在未运行时会呈淡化显示。

apps 按钮的菜单、Omarchy 菜单中的 _Appearance_，以及终端中的命令，都会更改相同的设置：

| 设置 | 它的作用 | 在 Omarchy 菜单中 | 从终端 |
| --- | --- | --- | --- |
| _Position_ | 选择 dock 位于屏幕的哪一条边 | _Appearance > Dock > Dock Position_ | `omarchy dock position left` |
| _Layout_ | 设置[默认布局](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | 让 dock 始终开启、让第一个应用隐藏它，或让它始终隐藏 | _Appearance > Dock > Dock Visibility_ | `omarchy dock visibility always` |
| _Background_ | 让图标始终保持 _Glassy_ 或 _Clear_ | _Appearance > Dock > Dock Background_ | `omarchy dock background glassy` |

除非你设置了背景，否则图标会在空的工作区上直接裸露地立着，而在工作区有了一个窗口后，它们会立在一个玻璃质感的架子上，模糊其后的任何内容。

要关闭 dock，请使用 _Appearance > Dock > Dock Visibility > Disable Dock_ 或 `omarchy dock visibility off`。

### 窗口分组

一个组是共享一个平铺位置的多个窗口，就像标签页一样。你使用 `Super + G` 对窗口进行分组。一旦你进入一个组，在该组处于活动状态时启动的每个窗口都将属于该组。你可以使用 `Super + Ctrl + Arrow Left/Right` 在这些分组窗口之间移动，或者使用 `Super + Alt + 1/2/3/4` 按顺序直接前往分组窗口。

你可以用 `Super + Alt + G` 将一个窗口移出分组，或者再次按下 `Super + G` 解散整个组。最后，你可以用 `Super + Alt + Arrows` 将组外的窗口移入组中。

### 弹出窗口

你可以用 `Super + O` 将一个窗口从它的工作区分配中弹出。这会将它固定为一个浮动窗口，无论你前往哪个工作区，它都会跟着你。非常适合视频播放器之类的应用。

![活动监视器已弹出并浮动在两个平铺窗口上方](images/navigation-popped-window.webp)

### Scratchpad 工作区

有一个特殊的全尺寸 scratchpad 工作区，它会覆盖在你当前所在的工作区上。你使用 `Super + S` 访问其上的内容，使用 `Super + Alt + S` 将窗口放到那里。

它非常适合用于你想快速与之交互、又不想离开当前工作区的控件或终端。

### Quake 控制台

最后，有一个半高的 Quake 控制台，它会在你当前所在的工作区上降下。用 `Super + the key above Tab`（美式布局上的重音符键）切换它，用 `Super + Shift + the key above Tab` 将一个窗口放到那里。

它第一次打开时，会启动你的默认[agent](32-ai.md)，或者如果你还没有选择一个，会要求你选择一个。当控制台只容纳一个窗口时，它会以居中面板的形式降下，而不是横跨整个屏幕。在它上面放第二个应用，它就会恢复到全宽，这样两者就有空间并排摆放了。

要将一个窗口从 scratchpad 或控制台上移走，直接用类似 `Super + Shift + 1` 的操作将它发送到另一个工作区。

### 需要一些时间来适应！

适应以这种方式导航你的桌面需要一点时间，但一旦你适应了，就很难再回到传统的鼠标驱动的桌面体验了！
