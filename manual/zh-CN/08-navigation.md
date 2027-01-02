# 窗口与工作区

Omarchy 是一个平铺式桌面：窗口会自动排列以填满屏幕，而不是彼此重叠，你可以通过键盘在窗口之间、以及工作区（虚拟桌面）之间移动。Omarchy 中的一切都通过键盘完成。_一切！_

最快的学习方法是让 Omi 带你上手：在 Omarchy 菜单中选择 _学习 > Omi 导览_，或者点击新安装时收到的通知。她会打开几个应用，移动它们，然后让你亲自试试这些快捷键。整个过程只需要几分钟，如果声音被静音了，它还会帮你打开声音，最后用 `Super + D` 结束。

系统首次启动时，你会看到一个空工作区，上面有顶部栏，下面有 dock，你可以点击 dock 中的一个应用，或者顶部栏中的 Omarchy 标志。但最快的方法是按下 `Super + Space` 显示 Omarchy 菜单，从这里你可以完成几乎所有操作。

![一个空工作区，上方是顶部栏，下方是固定应用的 dock](images/navigation-dock.webp)

但 Omarchy 菜单甚至不是大多数时候操作这个系统的主要方式。你可以比那更快！所有最重要的应用都直接绑定到了单个快捷键上。你用 `Super + Return` 启动终端，用 `Super + Shift + Return` 启动浏览器。试着一个接一个地做，你就会看到 Hyprland 平铺的魔力在发挥作用：

![一个浏览器和一个终端并排平铺](images/navigation-browser-terminal.webp)

然后你可以按下 `Super + J`，让它们上下堆叠，而不是并排：

![浏览器堆叠在终端上方](images/navigation-stacked.webp)

再次按下 `Super + J`，让它们回到并排的位置。然后在浏览器中试试 `Super + Shift + Arrow Right` 来交换窗口。

现在试试 `Super + Shift + T` 启动 Activity Monitor。它会以浮动窗口的形式出现，带有可以拖动的标题栏，以及最小化、最大化、平铺和关闭它的按钮。每个浮动窗口都会有一个，无论它在哪里。你可以用它的平铺按钮或 `Super + T` 来平铺它（再按一次就会让它重新浮动，因为平铺窗口没有标题栏）。现在按下 `Super + Shift + F` 打开文件管理器。你会得到一个整洁的四分布局：

![四个平铺窗口：浏览器、终端、活动监视器和文件管理器](images/navigation-fourway-tiling.webp)

### 四处移动

这些是你每天都会用到的快捷键。完整列表在[快捷键](10-hotkeys.md)中，`Super + K` 会将它显示在屏幕上。

| 快捷键 | 功能 |
| --- | --- |
| `Super + Arrow` | 将焦点移动到那个方向的窗口。光标会移动到它的中心，在屏幕边缘时，焦点会继续移动到那一侧的显示器 |
| `Super + Shift + Arrow` | 将这个窗口与那个方向的窗口交换 |
| `Super + 2` | 前往第二个工作区 |
| `Super + Shift + 2` | 将获得焦点的窗口移动到第二个工作区（`Super + Shift + 1` 会将它移回来） |
| `Super + Shift + Alt + 2` | 将获得焦点的窗口移动到第二个工作区，但不切换到它 |
| `Super + W` 或 `Super + Q` | 关闭窗口 |
| `Ctrl + Alt + Delete` | 关闭所有窗口 |
| `Super + F` | 全屏 |
| `Super + Alt + F` | 全宽，并保留顶部栏 |
| `Super + Ctrl + F` | 在窗口内全屏（非常适合 YouTube！） |

如果你按住 `Super` 并用鼠标点击一个窗口，你就可以重新安排它所在的位置。如果你按住 `Super` 并使用鼠标右键，你可以自由调整窗口的大小。

### 多个显示器

有多个显示器时，每个显示器都有它自己的 1 到 10 号工作区，每个显示器的顶部栏都会显示它自己的工作区，以及它正在显示的那个工作区。

- `Super + 2` 会前往你所在显示器的第二个工作区。
- `Super + Tab` 会在你所在显示器的工作区之间循环。
- `Super + Shift + Ctrl + Arrows` 会将你所在的窗口移动到那个方向的显示器上，并放到它正在显示的工作区上。
- `Super + Shift + Alt + Arrows` 会将你所在的工作区移动到那个方向的显示器上，在那里，如果它空闲，它会占用相同的编号。

当你拔掉一个显示器时，它会保留它的工作区：它们会加入另一个屏幕的工作区，并排在它已经有的工作区之后编号，当显示器回来时，它们会回到原来的编号下。

### dwindle 与 scrolling 布局

Omarchy 的默认布局叫 dwindle。它会让单个工作区上打开的所有窗口始终可见，即使它不得不把它们缩小。

![dwindle 布局，三个窗口共享一个工作区](images/navigation-dwindle-layout.webp)

但你也可以选择将一个工作区变成 scrolling 布局，在这种布局中，窗口会并排排列，并延伸到显示器的可见边缘之外。或者你可以让它变成浮动布局，在这种布局中，窗口会自由重叠，由你自己放置它们。

![scrolling 布局，两个全高窗口，以及一条提示，说明该工作区布局已设置为 scrolling](images/navigation-scrolling-layout.webp)

按下 `Super + L` 会让单个工作区变成浮动，再按一次会变成 scrolling，第三次按下会回到 dwindle。`Super + Alt + L` 会以相反的顺序循环它们。

顶部栏会用其布局标记你所在的工作区：正方形表示 dwindle，三角形表示浮动，圆形表示 scrolling。点击那个标记也会循环布局，带有显示按键的笔记本电脑用那个按键也可以。

这个选择是按工作区生效的，并且会保持不变。所以你可以让 1 号工作区保持 dwindle 用于浏览，2 号工作区保持 scrolling 用于写代码，重启后它们还会以那种方式回来。

一个本来就会浮动的窗口（你用 `Super + T` 弹出的窗口，或者一个总是以浮动方式打开的应用）会在工作区回到平铺时继续保持浮动。

### 默认布局

新工作区，以及任何你没有用 `Super + L` 给它自己设置布局的工作区，都会使用默认布局。在 _外观 > 工作区布局_ 下选择它：平铺、浮动或 Scrolling。用 `omarchy hyprland workspace layout default scrolling` 可以从终端设置它。

更改默认布局会将每个没有窗口的工作区重置为它，而有窗口的工作区会保留它现有的布局。一个被最小化到 dock 的窗口仍然算作它离开的那个工作区上的一个窗口。

### 浮动工作区

浮动工作区的工作方式就像传统桌面：窗口会重叠，你可以自己移动它们并调整它们的大小。每个窗口都会获得一个你主题颜色的标题栏，带有最小化、最大化、平铺和关闭按钮。

![一个浮动工作区，窗口彼此重叠，每个都有标题栏以及最小化、最大化、平铺和关闭按钮](images/navigation-floating-workspace.webp)

- 点击一个窗口，将它带到前面。
- 从任何边缘或角落调整它的大小。
- 双击标题栏可以最大化窗口，同时保持顶部栏可见，再次双击可以恢复它原来的大小。
- `Super + M` 也会最小化获得焦点的窗口。最小化的窗口会在 dock 中等待；点击它的应用可以将它带回来。

Chrome 和其他基于 Chromium 的浏览器会获得相同的标题栏，因为 Omarchy 将它们设置为使用系统标题栏。一个你已经切换回它自己的边框的浏览器会跳过标题栏，转而使用它自己的标题区域；`Super + Alt + F` 会最大化它，`Super + M` 会最小化它。

### dock

每个工作区都有一个 dock，带有你固定的应用、所有正在运行的应用，以及一个打开每个应用网格的应用按钮。`Super + Alt + Space` 和 Omarchy 菜单中的 _Apps_ 也会打开那个网格。当工作区为空时，dock 会保持在外，一旦工作区有了一个窗口，它就会隐藏，直到指针到达它的边缘。全屏窗口会将它完全隐藏。

![dock 显示在两个平铺窗口之上，这两个窗口是文件管理器和 Neovim](images/navigation-dock-windows.webp)

![应用网格，带有一个搜索字段和每个已安装应用的图标](images/navigation-apps-grid.webp)

| 这样做 | 可以这样 |
| --- | --- |
| 点击一个应用 | 打开它，或者将其窗口带到前面。再次点击可以在它的窗口之间循环 |
| 中键点击一个应用 | 打开一个新窗口 |
| 右键点击一个应用 | 将它保留在 dock 中、将它从 dock 中移除，或者退出它 |
| 沿着 dock 拖动一个图标 | 移动它。将一个正在运行的应用拖到其他应用中间会将它保留在那里 |
| 将应用按钮拖向屏幕的另一条边缘 | 将 dock 移动到那里 |
| 右键点击应用按钮 | 设置 _Position_、_Layout_、_Visibility_ 和 _Background_ |
| 右键点击网格上的一个应用，或者按下 `Delete` | 卸载它 |

有几个应用对点击的回应有所不同。Files 只会带回你所在工作区的一个窗口，否则会打开一个新窗口。Terminal 和 Agent 总是会启动另一个窗口，不过最小化的窗口会先回来。你保留在 dock 中的应用在没有运行时会变淡。

应用按钮的菜单、Omarchy 菜单中的 _Appearance_，以及终端中的命令，都会更改相同的设置：

| 设置 | 作用 | 在 Omarchy 菜单中 | 从终端 |
| --- | --- | --- | --- |
| _Position_ | 选择 dock 所在的屏幕边缘 | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | 设置[默认布局](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | 让 dock 始终开启、让第一个应用隐藏它，或者让它始终隐藏 | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | 让图标始终保持 _Glassy_ 或 _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

除非你设置了背景，否则图标会在空工作区上裸露地立着，而一旦工作区有了一个窗口，它们就会立在一个玻璃质感的架子上，这个架子会模糊它后面的任何东西。

要关闭 dock，请使用 _Appearance > Dock > Visibility > Disable_ 或 `omarchy dock visibility off`。这样它只会在有窗口被最小化时出现，以便你可以将那个窗口找回，除非顶部栏有一个[窗口列表或菜单栏](09-the-top-bar.md#a-taskbar-or-a-menu-bar)。

### 桌面图标

桌面开箱即是空的。_Appearance > Desktop Icons_ 会将图标放在它的左侧或右侧，包括你的计算机、主文件夹、文档、磁盘、网络、浏览器、终端、设置和回收站。双击其中一个即可打开它。

如果只想拥有其中一部分，请按顺序说出你想要的那些：

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### 窗口分组

一个分组是几个窗口共享一个图块，就像标签页一样。你使用 `Super + G` 对窗口进行分组。一旦你进入了一个分组，在它处于活动状态时启动的每个窗口都会属于这个分组。你可以使用 `Super + Ctrl + Arrow Left/Right` 在这些分组窗口之间移动，或者使用 `Super + Alt + 1/2/3/4` 直接按顺序前往分组窗口。

你可以用 `Super + Alt + G` 将一个窗口移出分组，或者再次按下 `Super + G` 拆散整个分组。最后，你可以用 `Super + Alt + Arrows` 将分组之外的窗口移入分组。

### 弹出窗口

你可以用 `Super + O` 将一个窗口从它在工作区中的分配中弹出。这会将它固定为一个浮动窗口，无论你前往哪个工作区，它都会跟着你。非常适合视频播放器之类的东西。

![活动监视器被弹出并浮动在两个平铺窗口上方](images/navigation-popped-window.webp)

### Scratchpad 工作区

有一个特殊的全尺寸 scratchpad 工作区，它会覆盖在你当前所在的任何工作区之上。你使用 `Super + S` 访问它上面的内容，并使用 `Super + Alt + S` 将窗口放到那里。

它非常适合放一些你想快速交互、又不离开当前工作区的控件或终端。

### Quake 控制台

最后，有一个半高 Quake 控制台，它会下拉覆盖在你当前所在的任何工作区之上。用 `Super + the key above Tab`（在美式布局中是 grave）切换它，并使用 `Super + Shift + the key above Tab` 将窗口放到那里。

它第一次打开时，会启动一个终端。如果你更想让你的默认[智能体](32-ai.md)出现在那里，请在 _Setup > Keyboard > Qconsole_ 下选择它。在这个设置存在之前安装的机器会保持使用智能体，直到你更改它。

当控制台只容纳一个窗口时，它会以居中面板的形式下拉，而不是横跨整个屏幕。在它上面放第二个应用，它就会回到全宽，这样两个应用就有空间并排坐下。

要将窗口从 scratchpad 或控制台上移走，请用类似 `Super + Shift + 1` 的方式直接将它发送到另一个工作区。

### 需要一些时间来适应！

像这样导航你的桌面需要一点时间来习惯，但一旦你习惯了，就很难再回到传统的鼠标驱动的桌面体验了！
