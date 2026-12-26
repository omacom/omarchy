# 窗口与工作区

Omarchy 是一个平铺式桌面：窗口会自动排列以填满屏幕，而不是彼此重叠，你可以从键盘在窗口之间、以及在工作区（虚拟桌面）之间移动。Omarchy 里的一切操作都通过键盘完成。_一切！_

系统首次启动时，你会看到一个空白工作区，上方有顶栏，下方有程序坞，你可以点击程序坞里的应用，或顶栏里的 Omarchy 标志。但更快的方法是按 `Super + Space` 唤出 Omarchy 菜单，从这里你几乎可以做任何事。

![空白工作区，上方是顶栏，下方是固定应用的程序坞](images/navigation-dock.webp)

但 Omarchy 菜单甚至不是为了成为大多数时候操作系统的主要方式而设计的。你还可以更快！所有最重要的应用都直接绑定到了单独的快捷键上。你用 `Super + Return` 启动终端，用 `Super + Shift + Return` 启动浏览器。试着一个接一个地操作，你就会看到 Hyprland 平铺的魔力：

![浏览器和终端并排平铺](images/navigation-browser-terminal.webp)

然后你可以按 `Super + J`，把它们上下堆叠，而不是并排排列：

![浏览器堆叠在终端上方](images/navigation-stacked.webp)

再次按 `Super + J`，把它们恢复到并排位置。然后在浏览器中试试 `Super + Shift + Arrow Right` 来交换窗口。

现在试试 `Super + Shift + T` 启动 Activity Monitor。它会以浮动窗口的形式出现，带有一个可以拖动的标题栏，以及最小化、最大化、平铺和关闭按钮。每个浮动窗口都有一个，无论它在哪里。你可以用它的平铺按钮或 `Super + T` 把它平铺（再按一次就会让它重新浮动，因为平铺的窗口没有标题栏）。现在按 `Super + Shift + F` 打开文件管理器。你会得到一个整洁的四窗口布局：

![四个平铺窗口：浏览器、终端、活动监视器和文件管理器](images/navigation-fourway-tiling.webp)

### 四处移动

这些是你每天都会用到的快捷键。完整列表在[快捷键](10-hotkeys.md)中，`Super + K` 会把它显示在屏幕上。

| 快捷键 | 功能 |
| --- | --- |
| `Super + Arrow` | 将焦点移到那个方向的窗口。光标会移到它的中央，在屏幕边缘时，焦点会继续移到那一侧的显示器上 |
| `Super + Shift + Arrow` | 与那个方向的窗口交换 |
| `Super + 2` | 前往第二个工作区 |
| `Super + Shift + 2` | 将聚焦的窗口移到第二个工作区（`Super + Shift + 1` 把它移回来） |
| `Super + Shift + Alt + 2` | 将聚焦的窗口移到第二个工作区，但不切换过去 |
| `Super + W` 或 `Super + Q` | 关闭窗口 |
| `Ctrl + Alt + Delete` | 关闭所有窗口 |
| `Super + F` | 全屏 |
| `Super + Alt + F` | 全宽，保留顶栏 |
| `Super + Ctrl + F` | 在窗口内全屏（非常适合 YouTube！） |

如果你按住 `Super` 并用鼠标点击一个窗口，你就能重新排列它所在的位置。如果你按住 `Super` 并使用鼠标右键，你可以自由调整窗口大小。

### 多个显示器

有多个显示器时，每个显示器都有自己独立的 1 到 10 号工作区，每个显示器的顶栏都会显示自己的工作区以及当前正在显示的那个。

- `Super + 2` 前往你当前所在显示器的第二个工作区。
- `Super + Tab` 在你当前所在显示器的工作区之间循环。
- `Super + Shift + Ctrl + Arrows` 将你当前所在的窗口移到那个方向的显示器上，并放到它正在显示的工作区上。
- `Super + Shift + Alt + Arrows` 将你当前所在的工作区移到那个方向的显示器上，如果空闲，它在那里会取得相同的编号。

显示器被拔掉时，它的工作区会保留下来：它们会加入另一个屏幕的工作区，编号排在它已有工作区之后，当显示器回来时，它们会恢复到原来的编号下。

### Dwindle 与滚动布局

Omarchy 的默认布局叫 dwindle。即使不得不把窗口缩小，它也会让单个工作区上打开的所有窗口始终可见。

![dwindle 布局，三个窗口共享一个工作区](images/navigation-dwindle-layout.webp)

但你也可以选择把一个工作区变成滚动布局，在这种布局中窗口并排排列，延伸到显示器的可见边缘之外。或者你可以把它变成浮动布局，在这种布局中窗口自由重叠，由你自己放置。

![滚动布局，两个全高窗口，以及一条工作区布局设置为滚动的通知](images/navigation-scrolling-layout.webp)

按 `Super + L` 会让单个工作区变成浮动，再按一次会变成滚动，第三次按则返回 dwindle。`Super + Alt + L` 会按相反顺序切换它们。

顶栏会用一个标记标出你当前所在工作区的布局：dwindle 是方形，浮动是三角形，滚动是圆形。点击该标记也会循环切换布局，有这个按键的笔记本电脑上的显示键也可以。

这个选择是按工作区生效的，而且会保留下来。所以你可以让 1 号工作区保持 dwindle 用来浏览网页，让 2 号工作区保持滚动用来写代码，重启后它们也会以这种方式回来。

一个本来就会浮动的窗口（你用 `Super + T` 弹出的那个，或一个总是以浮动方式打开的应用），在工作区回到平铺时仍会保持浮动。

### 默认布局

新的工作区，以及任何你没有用 `Super + L` 给它们指定自己布局的工作区，都会使用默认布局。在 _Appearance > Workspace Layout_ 下挑选它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 可以从终端设置它。

更改默认值会把每个没有窗口的工作区重置为它，而有窗口的工作区则会保留它现有的布局。最小化到程序坞的窗口，仍会被算作它离开的那个工作区上的窗口。

### 浮动工作区

浮动工作区的工作方式像传统桌面：窗口重叠，由你自己移动和调整大小。每个窗口都有一个使用你的主题颜色的标题栏，带有最小化、最大化、平铺和关闭按钮。

![浮动工作区，窗口重叠，每个都有标题栏以及最小化、最大化、平铺和关闭按钮](images/navigation-floating-workspace.webp)

- 点击一个窗口把它带到前面。
- 从任意边或角调整它的大小。
- 双击标题栏可以最大化窗口，同时保留顶栏可见，再双击一次则恢复它的旧大小。
- `Super + M` 也可以最小化聚焦的窗口。最小化的窗口会在程序坞中等待；点击它的应用把它带回来。

Chrome 和其他基于 Chromium 的浏览器会得到相同的标题栏，因为 Omarchy 把它们设置为使用系统标题栏。你已切换回它自己边框的浏览器会跳过标题栏，改用它自己的页眉；`Super + Alt + F` 最大化它，`Super + M` 最小化它。

### 程序坞

每个工作区都有一个程序坞，里面有你固定的应用、所有正在运行的应用，以及一个打开所有应用网格的应用按钮。`Super + Alt + Space` 和 Omarchy 菜单中的 _Apps_ 也会打开那个网格。程序坞会在工作区为空时停留不动，一旦工作区有窗口，它就会隐藏，直到指针到达它的边缘。全屏窗口会把它完全隐藏。

![程序坞显示在两个平铺窗口上方，文件管理器和 Neovim](images/navigation-dock-windows.webp)

![应用网格，带有一个搜索字段和每个已安装应用的图标](images/navigation-apps-grid.webp)

| 这样做 | 来 |
| --- | --- |
| 点击一个应用 | 打开它，或把它的窗口带到前面。再次点击在它的窗口之间循环 |
| 中键点击一个应用 | 打开一个新窗口 |
| 右键点击一个应用 | 把它保留在程序坞中、把它移除，或退出它 |
| 沿程序坞拖动一个图标 | 移动它。把一个正在运行的应用拖到其他应用中间会把它保留在那里 |
| 把应用按钮朝屏幕的另一条边拖动 | 把程序坞移到那里 |
| 右键点击应用按钮 | 设置 _Position_、_Layout_、_Visibility_ 和 _Background_ |
| 右键点击网格上的应用，或按 `Delete` | 卸载它 |

少数应用对点击的反应有所不同。Files 只会带回你当前所在工作区的一个窗口，否则就打开一个新窗口。Terminal 和 Agent 总会启动另一个窗口，不过最小化的窗口会先回来。你保留在程序坞中的应用，在未运行时会变淡。

应用按钮的菜单、Omarchy 菜单中的 _Appearance_，以及终端中的命令，都会更改相同的设置：

| 设置 | 它做什么 | 在 Omarchy 菜单中 | 从终端 |
| --- | --- | --- | --- |
| _Position_ | 选择程序坞所在的屏幕边缘 | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | 设置[默认布局](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | 让程序坞始终开启、让第一个应用隐藏它，或让它始终隐藏 | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | 让图标始终保持 _Glassy_ 或 _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

除非你设置了背景，否则图标会在空白工作区上裸露地站立，而一旦工作区有了窗口，它们就会站在一个毛玻璃架子上，模糊它后面的任何东西。

要关闭程序坞，使用 _Appearance > Dock > Visibility > Disable_ 或 `omarchy dock visibility off`。

### 桌面图标

桌面开箱即是空白的。_Appearance > Desktop Icons_ 会在它的左侧或右侧放下图标，分别对应你的电脑、主文件夹、文档、磁盘、网络、浏览器、终端、设置和回收站。双击一个打开它。

如果只想有其中一部分，就按顺序说出你想要的那些：

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### 分组窗口

一个组是多个窗口共享一个瓷砖，就像标签页。你用 `Super + G` 来分组窗口。一旦你进入一个组，在它处于活动状态时，你启动的每个窗口都将属于该组。你可以用 `Super + Ctrl + Arrow Left/Right` 在这些分组窗口之间移动，或用 `Super + Alt + 1/2/3/4` 按顺序直接前往分组窗口。

你可以用 `Super + Alt + G` 把一个窗口移出分组，或再次按 `Super + G` 解散整个组。最后，你可以用 `Super + Alt + Arrows` 把组外的窗口移入组内。

### 弹出窗口

你可以用 `Super + O` 把一个窗口弹出它在工作区的分配。那会把它固定为浮动窗口，无论你去哪个工作区它都会跟随你。非常适合视频播放器之类的东西。

![活动监视器被弹出，浮在两个平铺窗口上方](images/navigation-popped-window.webp)

### 暂存工作区

有一个特殊的全尺寸暂存工作区，它会覆盖在你当前所在的任何工作区之上。你用 `Super + S` 访问它上面的内容，你用 `Super + Alt + S` 把窗口放到那里。

它非常适合放控件或一个你想快速交互、又不想离开当前工作区的终端。

### Quake 控制台

最后，有一个半高高度的 Quake 控制台会从你当前所在的工作区上方落下。用 `Super + the key above Tab` 切换它（美国布局上是重音符键），用 `Super + Shift + the key above Tab` 把窗口放到那里。

它第一次打开时，会启动一个终端。如果你更想把你的默认 [agent](32-ai.md) 放在那里，在 _Setup > Keyboard > Qconsole_ 下挑选它。在这个设置存在之前安装的机器会保持使用 agent，直到你更改它。

当控制台只包含单个窗口时，它会作为一个居中的面板落下，而不是横跨屏幕。在上面放第二个应用，它就会恢复到全宽，这样两个应用就有空间并排摆放。

要把窗口移出暂存区或控制台，直接把它发送到另一个工作区，比如用 `Super + Shift + 1`。

### 需要一点时间来适应！

习惯用这种方式在桌面中导航需要一点时间，但一旦你习惯了，就很难再回到传统的鼠标驱动的桌面体验了！
