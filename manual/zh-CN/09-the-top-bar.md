# 顶部栏

屏幕顶部那一条就是顶部栏。它显示你的工作区、时钟，以及声音、网络、电池等的状态，而且上面的每个图标都会打开一个面板，让你在里面更改这些东西。它是桌面上唯一始终显示在屏幕上的部分，所以值得了解一下这些小图标都是做什么的。

顶部栏是 Omarchy shell 的一部分，这一个程序还负责绘制菜单、通知、音量和亮度弹窗，以及锁屏。这就是为什么它能和其它所有部分完美地保持同一主题，也是为什么面板会立即打开，而不是启动一个新应用。

## 默认上面有什么

顶部栏有三个区域：

- **左侧：** Omarchy 标志（打开 Omarchy 菜单）和工作区指示器。
- **中央：** 状态[指示器](#indicators)、时钟、Elsewhen（一款世界时钟）、天气，以及一个 Omarchy 更新徽标。
- **右侧：** 系统托盘（来自正在运行的应用的图标）、键盘布局、agents、bluetooth、音频、网络、显示和电源。

![顶部栏左侧：Omarchy 标志和工作区编号](images/top-bar-left.webp)
![顶部栏中央：状态指示器、时钟、世界时钟和天气](images/top-bar-center.webp)

![顶部栏右侧：托盘，然后是 agents、bluetooth、音频、显示、网络和电源](images/top-bar-right.webp)

其中有几个只有在有话要说时才会出现：

- 只有当你配置了多个布局或输入法时，键盘布局才会出现。
- 只有当有 Omarchy 更新在等待时，更新徽标才会出现。
- 当你的网络摄像头正在使用时，右侧会出现一个摄像头组件，带有其画面的 gamma、对比度和饱和度。
- 当那支麦克风插入时，右侧会出现一个 Shure MV7+ 组件。

## 到处点击

几乎每个组件在左键、右键和中键点击时都有作用，有几个还会响应滚动。这就是人们容易错过的部分：很多好东西都藏在右键和中键里。

| 组件 | 左键 | 右键 | 中键 / 滚动 |
| --- | --- | --- | --- |
| 菜单 | Omarchy 菜单 | 新终端 | — |
| 工作区 | 在此显示器上聚焦该工作区 | — | 滚动：下一个/上一个工作区 |
| 时钟 | 日历弹窗 | 循环切换标签格式 | 中键：时区选择器 |
| 世界时钟 | 世界时钟面板 | 刷新 | 中键：刷新 |
| 天气 | 天气预报弹窗 | 以通知形式显示完整天气 | 中键：刷新 |
| 音频 | 音频面板 | 静音 | 中键：面板 · 滚动：音量 |
| 麦克风 | 使麦克风静音 | — | 中键：音频面板 · 滚动：输入音量 |
| 网络 | 网络面板 | — | — |
| Bluetooth | Bluetooth 面板 | 切换无线电 | — |
| 显示 | 显示面板 | — | 滚动：亮度 |
| 电源 | 电源面板 | 切换电池百分比 | — |
| 媒体 | 播放/暂停 | 封面图弹窗 | 中键：下一首 · 滚动：上一首/下一首 |
| Agents | Agents 面板 | 启动你的 agent | 中键：刷新用量 |
| 托盘 | 悬停以显示抽屉 | 在折叠箭头上右键以进行管理 | — |
| Omarchy 更新 | 运行更新 | — | — |

并非表格里的所有内容开箱即用地都在你的顶部栏上。媒体组件（正在播放的内容，带有滚动的曲目和艺术家）和麦克风组件都已内置，但默认关闭。如果你想要它们，就按[重新排列顶部栏](#rearranging-the-bar)下所述添加它们。

## 面板

点击顶部栏上的图标会打开一个面板，它是一个带有滑块、列表和键盘导航的正式弹窗，而不是工具提示。每个面板也都有一个快捷键，所以你永远不必去瞄准一个 16 像素的小图标：

| 快捷键 | 面板 |
| --- | --- |
| `Super + Ctrl + A` | 音频 |
| `Super + Ctrl + N` | 网络 |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | 显示 |
| `Super + Ctrl + P` | 电源 |
| `Super + Ctrl + Alt + D` | 日历 |
| `Super + Ctrl + Alt + E` | 世界时钟 |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | 切换右侧区域中的第 n 个面板 |

这些面板不是只读的显示。它们是你实际做事情的地方：

- **音频**有一个主音量滑块、一个输出设备选择器和一个按应用划分的混音器，所以你可以调低那一个浏览器标签，而不影响其它所有内容。
- **网络**扫描 Wi-Fi，显示信号强度，进行连接，并让你选择一个 DNS 提供商。
- **Bluetooth**列出你的设备，带有连接/断开和电池电量。配对新设备在[声音与 Bluetooth](#sound-and-bluetooth)下有介绍。
- **电源**显示你的电池电量、尺寸和健康状况，以及上次睡眠消耗了多少电池。它会绘制最近 24 小时电池电量和接通电源时间的图表（将鼠标悬停在某一小时上，查看该时段的耗电情况），并同时显示你的亮屏时间。它还会限制充电以保护电池（并提供一次充电到 100% 的机会，供你出行时使用），并切换电源配置文件（它会为电池和 AC 分别记住一个选择）。
- **显示**一次显示一个显示器，带有其亮度、文字大小、缩放、分辨率和刷新率。当有多个屏幕时，下方的地图会以相对大小显示所有屏幕：将一个拖到另一个旁边来排列它们，右键点击一个来旋转它，或者在 Extend 和 Mirror 之间切换整个布局。更多内容请参阅[显示器](34-monitors.md)。
- **时钟**打开一个带有 ISO 周编号和月份步进的月度网格。
- **世界时钟**每个城市保留一行，带有其天气和这一天的进展情况。搜索可以找到城镇和时区，所以 Fort Lauderdale 就是 Fort Lauderdale，而不是 New York。如果顶部的那一行显示了错误的城市，点击它并说明你在哪里。选择另一个时区的地方，系统时钟也会随之移动到那里，这在你旅行时很方便。将鼠标悬停在一个城市上并点击人物按钮，说明谁住在那里：普通姓名，或者 `@` GitHub 用户名，以便把他们的头像也带过来。

每个面板都支持键盘和鼠标：方向键移动，`Return` 激活，`Tab` 步进到相邻的面板，`Esc` 关闭。

`Super + Ctrl + 1-9` 从左到右计算右侧区域中的面板，跳过托盘，因为它没有自己的面板。所以这个数字与你会指向的图标一致。

### Tailscale 和 Dropbox

只有当你从 _Install > Service_ 安装了相应的服务后，另外两个组件才会出现在顶部栏上，而且两者都不只是报告状态。有关服务本身，请参阅[商业应用与服务](22-commercial-apps-services.md)。

**Tailscale** 面板连接和断开你的 tailnet（Tailscale 用你的机器组成的私有网络），在账户之间切换，并选择一个 exit node，也就是你的互联网流量离开时经过的机器（你自己的机器和 Mullvad 地区都会出现在那个列表中）。

它还会浏览你的机器。选中一台机器后，`s` 通过 Taildrop（Tailscale 的文件传输）向它发送文件，这是把文件移动到你的手机或另一台笔记本电脑最快的方法。`c` 复制机器的 IP，`n` 复制其名称，`d` 复制其完整的 DNS 名称。每一行机器上也有一个发送按钮，如果你更喜欢点击的话。从终端执行同样的操作是 `omarchy tailscale send <machine> [file...]`。更多内容请参阅[网络](36-networking.md)。

**Dropbox** 面板处理登录，显示你已用了多少存储空间，并列出最近同步的文件。

删除任何一个服务都会把它的组件从顶部栏上移除。

## 声音与 Bluetooth

两个面板涵盖了你听到的和听到你的所有内容：音频对应 `Super + Ctrl + A`，Bluetooth 对应 `Super + Ctrl + B`。两者也可以从顶部栏上的图标打开。

### 连接 Bluetooth 耳机、扬声器、鼠标和键盘

1. 将设备置于配对模式。通常是长按其电源或 Bluetooth 按钮，直到指示灯闪烁。
2. 用 `Super + Ctrl + B` 打开 Bluetooth 面板。它一打开就会扫描。如果 Bluetooth 处于关闭状态，先在面板中打开它。
3. 在 _AVAILABLE_ 下找到设备并点击 _Pair_。

就是这样。设备会移动到 _CONNECTED_，从那以后，当它在附近打开时，它会自行重新连接。当它不在附近时，它会留在面板的 _PAIRED_ 下，在那里你可以手动 _Connect_ 它、_Disconnect_ 它，或 _Forget_ 它重新开始。

如果耳机连接后声音仍继续从笔记本电脑出来，请在音频面板中选择它们作为输出。

### 选择声音的输出和输入位置

音频面板有三个部分：

- _OUTPUT_ 有音量，以及声音可以去的每个地方：笔记本电脑扬声器、耳机、通过 HDMI 的显示器、Bluetooth 扬声器。点击一个即可把所有声音发送到那里，包括已经在播放的声音。
- _INPUT_ 对麦克风做同样的事情。
- _SOURCES_ 列出每个当前正在发出声音的应用，每个都有自己的音量，所以你可以调低一个浏览器标签或一款游戏，而不影响其余部分。它只在有东西播放时出现。

在键盘上，音量和静音键的作用正如你所期望的，而 `Alt` 加音量增加或减少会以更精细的步幅移动。`Shift + Mute` 跳到下一个输出，这是快速地在扬声器和耳机之间切换的方法。麦克风静音键使麦克风静音。

### 从终端

| 命令 | 作用 |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth 是否打开，以及连接了什么 |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth 无线电，重启后记住 |
| `omarchy bluetooth scan` | 查找附近的设备 |
| `omarchy bluetooth pair "AirPods Pro"` | 按名称或地址配对、信任并连接设备 |
| `omarchy bluetooth connect`, `disconnect`, `forget` | 与面板的按钮相同 |
| `omarchy audio output switch` | 跳到下一个输出 |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | 音量，或用 `+1` 和 `-1` 进行精细步进 |
| `omarchy audio input mute` | 使麦克风静音或取消静音 |

如果声音或 Bluetooth 完全停止工作，请参阅[故障排除](50-troubleshooting.md)。

## 指示器

中央的小集群就是指示器组件。这些是你已打开模式的状态图标：勿扰、夜灯、排队的[提醒](13-reminders.md)、正在进行的屏幕录制和保持唤醒，以及当无密码 sudo 或[无密码登录](49-security.md#passwordless-login)开启时的红色警告。当模式处于活动状态时它们会亮起，否则就不会碍事。将鼠标悬停在它们旁边，也就是非活动图标所在的位置，那些图标就会变暗淡地淡入，所以你可以点击一个来打开它，而无需知道它的快捷键。点击一个活动中的图标会把它关闭。还有一个仅表示状态：当有人通过 gliff 远程连接到这台机器时，远程会话会亮起红色。这些模式本身在[开关](16-toggles-idle-screensaver.md)中有介绍。

如果你希望它们始终可见，请在[配置文件](#the-config-file)中的 `omarchy.indicators` 条目上把 `alwaysShow` 设置为 `true`。如果你只关心其中的一部分，请在 `items` 中列出你想要的那些：`["Dnd", "Reminder", "NightLight"]`。你可以有多个指示器组件，所以不同的区域可以显示不同的子集。

## 重新排列顶部栏

你不必打开配置文件来移动东西。你用鼠标来做：

- **移动顶部栏。**抓住中央周围顶部栏的一块空白区域，并将其拖向另一个屏幕边缘，顶部栏就会移动到那里。左、右、上或下都可以，而且每个组件都会适应（垂直栏会退回到紧凑的仅图标形式）。点击并按住会开始同样的拖动。
- **更改其背景。**双击左键点击同一空白区域，以循环切换顶部栏背景，从透明到玻璃质感到不透明。
- **移动组件。**拖动任何组件来重新排序它，或把它扔到另一个区域。其它组件会滑开，为它将落下的位置腾出空间。

顶部栏的中间是一个盒子：里面的任何东西都作为一组保持居中，而它两侧的组件都悬挂在它的边缘。当你拖动一个组件时，这个盒子会显示为轮廓，或者当它为空时显示为横跨顶部栏的一条线，你可以放入其中或放在旁边。当放置会落入盒子时，盒子会增长以容纳该组件。

你想要保留但不想始终看到的组件可以放入托盘的抽屉中：将它拖到托盘上，抽屉就会打开以接收它。它位于应用图标之后，每当抽屉出现时都会出现，并且当其面板打开时保持抽屉打开。将它拖回顶部栏上以将其放回。

如果你更喜欢从菜单中选择，_Appearance > Menu Bar_ 有位置，而 _Background_ 选择顶部栏的绘制方式：_Opaque_、_Glassy_（透明，后面的内容模糊）或 _Clear_。

同样的事情也有命令，这就是你为 [dotfiles](44-dotfiles.md) 设置所需要的：

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

要完全添加或删除一个组件，请使用插件命令。`omarchy plugin list` 打印 shell 知道的每个组件及其 id，然后：

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## 隐藏顶部栏

`Super + Shift + Space` 关闭顶部栏并重新打开它。面板和快捷键继续工作，你只是拿回了那些像素。它也在菜单的 _Appearance > Menu Bar > Hide_ 下。

## 配置文件

所有内容都存储在 `~/.config/omarchy/shell.json` 中的 `bar` 键下。这里是一个精简版本：

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

每个组件都是五个布局数组之一中的一个条目，其设置内联在该条目上。没有单独的设置文件，也没有 `config` 子对象。时钟的 `format`、`formatAlt`（右键点击循环到的内容）和 `verticalFormat` 都位于 `{ "id": "omarchy.clock" }` 上。

`center` 是顶部栏中间的盒子：里面的所有内容都作为一组在屏幕上居中。`centerBegin` 和 `centerEnd` 悬挂在盒子的两侧，这就是为什么即使天气和更新徽标来来去去，时钟仍保持在正中央。在 `center` 中放入多个组件，它们会一起居中；将其留空，`centerBegin` 和 `centerEnd` 就会在顶部栏中间相遇。

有一条规则值得牢记：**一旦你有了自己的 `shell.json`，就以它为准**。在你自定义任何内容之前，shell 读取 Omarchy 的默认文件。你拖动一个组件、运行 `omarchy bar` 或自己编辑文件的那一刻，你就拥有了它。Omarchy 不会将其默认值合并到你的文件中，所以未来 Omarchy 版本中的新默认组件不会自动出现在你的顶部栏上。只要你想要一个干净的起点，`omarchy bar defaults` 就会恢复出厂布局。

同一个文件还在顶层、`bar` 键之外保存了你的空闲计时。请参阅[空闲](16-toggles-idle-screensaver.md#idle)。
