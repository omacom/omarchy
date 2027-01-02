# 顶部栏

屏幕顶部那一条就是顶部栏。它显示你的工作区、时钟，以及声音、网络、电池等的状态，上面的每个图标都会打开一个面板，让你在里面更改这些东西。它是桌面上唯一始终留在屏幕上的部分，所以值得弄清楚那些小图标都管什么。

顶部栏是 Omarchy shell 的一部分，这个单一程序还负责绘制菜单、通知、音量和亮度弹窗，以及锁屏。这就是为什么它能跟其他一切完美地保持同一主题，也是为什么面板会立即打开，而不是启动一个新应用。

## 默认上面有什么

顶部栏有三个区域：

- **左侧：** Omarchy 标志（打开 Omarchy 菜单）和工作区指示器。
- **中间：** 状态[指示器](#indicators)、时钟、Elsewhen（一个世界时钟）、天气，以及一个 Omarchy 更新徽标。
- **右侧：** 系统托盘（来自正在运行的应用的图标）、键盘布局、agents、蓝牙、音频、网络、显示和电源。当多人[共用一台电脑](49-security.md#sharing-a-computer)时，末尾会有一个在他们之间切换的图标。

![顶部栏左侧：Omarchy 标志和工作区编号](images/top-bar-left.webp)
![顶部栏中间：状态指示器、时钟、世界时钟和天气](images/top-bar-center.webp)

![顶部栏右侧：托盘，然后是 agents、蓝牙、音频、显示、网络和电源](images/top-bar-right.webp)

其中有几个只在有话要说时才出现：

- 只有在你配置了多个布局或输入法时，键盘布局才会出现。
- 只有在有 Omarchy 更新在等待时，更新徽标才会出现。
- 当你的网络摄像头正在使用时，右侧会出现一个摄像头小部件，带有其画面的 gamma、对比度和饱和度。
- 当那支 Shure MV7+ 麦克风插入时，右侧会出现一个 Shure MV7+ 小部件。

## 到处点击

几乎每个小部件在左键、右键和中键点击时都会有反应，有几个还会响应滚动。这正是人们容易错过的部分：很多好东西就藏在右键和中键里。

| 小部件 | 左键 | 右键 | 中键 / 滚动 |
| --- | --- | --- | --- |
| 菜单 | Omarchy 菜单 | 新终端 | — |
| 工作区 | 在此显示器上聚焦该工作区 | — | 滚动：下一个/上一个工作区 |
| 时钟 | 日历弹窗 | 循环切换标签格式 | 中键：时区选择器 |
| 世界时钟 | 世界时钟面板 | 刷新 | 中键：刷新 |
| 天气 | 天气预报弹窗 | 以通知形式显示完整天气 | 中键：刷新 |
| 音频 | 音频面板 | 静音 | 中键：面板 · 滚动：音量 |
| 麦克风 | 将麦克风静音 | — | 中键：音频面板 · 滚动：输入音量 |
| 网络 | 网络面板 | — | — |
| 蓝牙 | 蓝牙面板 | 切换无线开关 | — |
| 显示 | 显示面板 | — | 滚动：亮度 |
| 电源 | 电源面板 | 切换电池百分比 | — |
| 媒体 | 播放/暂停 | 封面图弹窗 | 中键：下一首 · 滚动：上一首/下一首 |
| Agents | Agents 面板 | 启动你的 agent | 中键：刷新用量 |
| 托盘 | 悬停以显示抽屉 | 在 chevron 上右键以管理 | — |
| Omarchy 更新 | 运行更新 | — | — |

并非那张表里的所有东西开箱时都在你的顶部栏上。媒体小部件（正在播放的内容，带有滚动显示的曲目和艺人）和麦克风小部件都已内置，但默认关闭。如果你想要它们，就按[重新排列顶部栏](#rearranging-the-bar)下所述把它们加上。

## 面板

点击顶部栏上的一个图标会打开一个面板，它是一个正经的弹窗，带有滑块、列表和键盘导航，而不是一个工具提示。每个面板也都有一个快捷键，所以你永远不必去瞄准一个 16 像素的小图标：

| 快捷键 | 面板 |
| --- | --- |
| `Super + Ctrl + A` | 音频 |
| `Super + Ctrl + N` | 网络 |
| `Super + Ctrl + B` | 蓝牙 |
| `Super + Ctrl + D` | 显示 |
| `Super + Ctrl + P` | 电源 |
| `Super + Ctrl + Alt + D` | 日历 |
| `Super + Ctrl + Alt + E` | 世界时钟 |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | 切换右侧区域中的第 n 个面板 |

Bluetooth、Audio、Display 和 Power 也在 Omarchy 菜单的 _Setup > Hardware_ 下，Wi-Fi 则在 _Setup > Network_ 下，只要它们的图标在顶部栏上，每一个都在那里。

面板不是只读的显示。它们是你真正做事的地方：

- **音频** 有一个主音量滑块、一个输出设备选择器和一个按应用划分的混音器，所以你可以调低那一个浏览器标签页的声音，而不影响其他一切。
- **网络** 扫描 Wi-Fi，显示信号强度，进行连接，并让你选择一个 DNS 提供商。
- **蓝牙** 列出你的设备，带有连接/断开和电池电量。配对新设备在[声音和蓝牙](#sound-and-bluetooth)下有介绍。
- **电源** 显示你的电池的电量、大小和健康状况，以及上次睡眠用掉了多少电池。它绘制过去 24 小时的电池电量图表和接通电源的时间（将鼠标悬停在一个小时上可查看它用了什么），并与你的屏幕开启时间并列。它还会限制充电以保护电池（并带一次性充满到 100% 的选项，供你旅行时用），并切换电源配置文件（它会为电池和 AC 分别记住一个选择）。
- **显示** 一次显示一个显示器，带有其亮度、文字大小、缩放、分辨率和刷新率。当有多个屏幕时，下方的一张地图会按相对大小显示它们全部：将一个拖到另一个旁边来排列它们，右键点击一个来旋转它，或者将整个设置在 Extend 和 Mirror 之间切换。更多内容见[显示器](34-monitors.md)。
- **时钟** 打开一个带有 ISO 周编号和月份步进的月度网格。
- **世界时钟** 为每个城市保留一行，带有其天气以及它的一天过得怎么样。搜索既能找到城镇，也能找到时区，所以 Fort Lauderdale 就是 Fort Lauderdale，而不是 New York。如果顶部的那一行写错了城市，点击它并说出你在哪里。选择另一个时区的地方，系统时钟也会随之移动到那里，这在你旅行时很方便。将鼠标悬停在一个城市上并点击人物按钮，说出住在那里的人：纯名字，或者 `@` GitHub 句柄，好把他们的头像也带过来。

每个面板都既接受键盘，也接受鼠标：方向键移动，`Return` 激活，`Tab` 步进到相邻的面板，`Esc` 关闭。

`Super + Ctrl + 1-9` 在右侧区域从左到右数面板，跳过托盘，因为它没有自己的面板。所以这个数字与你会指的那个图标相符。

### Tailscale 和 Dropbox

只有当你从 _Install > Service_ 安装了对应的服务后，另有两个小部件才会出现在顶部栏上，而且两者都不只是报告状态。服务本身见[商业应用和服务](22-commercial-apps-services.md)。

**Tailscale** 面板会连接和断开你的 tailnet（Tailscale 用你的机器组成的私有网络），在账户之间切换，并选择一个 exit node，也就是你的互联网流量离开时经过的一台机器（你自己的机器和 Mullvad 区域都会出现在那个列表里）。

它还会浏览你的机器。选中一台时，`s` 会通过 Taildrop 将文件发送给它，Taildrop 是 Tailscale 的文件传输，这是将文件移动到你的手机或另一台笔记本电脑的最快方式。`c` 复制该机器的 IP，`n` 复制其名称，`d` 复制其完整的 DNS 名称。每一行机器上也有一个发送按钮，如果你更喜欢点击的话。从终端做同样的事是 `omarchy tailscale send <machine> [file...]`。更多内容见[网络](36-networking.md)。

**Dropbox** 面板处理登录，显示你已用了多少存储空间，并列出最近同步的文件。

移除任何一个服务都会把其小部件从顶部栏上撤下来。

## 声音和蓝牙

有两个面板涵盖了你听到的和听到你的一切：音频（`Super + Ctrl + A`）和蓝牙（`Super + Ctrl + B`）。两者也都能从它们在顶部栏上的图标打开。

### 连接蓝牙耳机、扬声器、鼠标和键盘

1. 将设备置于配对模式。通常是长按其电源或 Bluetooth 按钮，直到一个指示灯闪烁。
2. 用 `Super + Ctrl + B` 打开蓝牙面板。它一打开就开始扫描。如果蓝牙是关着的，先在面板里打开它。
3. 在 _AVAILABLE_ 下找到该设备并点击 _Pair_。

就这样。该设备会移到 _CONNECTED_，从那时起，当它在附近开机时，它会自行重新连接。当它不在时，它会留在面板的 _PAIRED_ 下，在那里你可以手动 _Connect_ 它、_Disconnect_ 它，或者 _Forget_ 它以重新开始。

如果耳机连接后声音仍然从笔记本电脑里出来，在音频面板中将它们选为输出。

### 选择声音从哪里出来、到哪里去

音频面板有三个部分：

- _OUTPUT_ 有音量，以及声音可以去的每个地方：笔记本电脑扬声器、耳机、通过 HDMI 连接的显示器、蓝牙扬声器。点击一个即可将一切发送到那里，包括已经在播放的内容。带降噪的 AirPods 还会在这里显示它们的电池和三种聆听模式：_Noiseless_ 隔绝世界，_Adaptive_ 适应世界，_Transparent_ 让世界进来。
- _INPUT_ 对麦克风做同样的事。
- _SOURCES_ 列出每个此刻正在发出声音的应用，每个都有自己的音量，所以你可以调低一个浏览器标签页或一个游戏，而不影响其余部分。它只在有东西在播放时出现。

在键盘上，音量和静音键会做你期望的事，而 `Alt` 加上音量升高或降低会以更精细的步幅移动。`Shift + Mute` 跳到下一个输出，这是快速在扬声器和耳机之间切换的方式。麦克风静音键会将麦克风静音。

### 从终端

| 命令 | 它做什么 |
| --- | --- |
| `omarchy bluetooth status` | 蓝牙是否开启，以及连接了什么 |
| `omarchy bluetooth on`, `off`, `toggle` | 蓝牙无线开关，跨重启记住 |
| `omarchy bluetooth scan` | 查找附近的设备 |
| `omarchy bluetooth pair "AirPods Pro"` | 按名称或地址配对、信任并连接一个设备 |
| `omarchy bluetooth connect`, `disconnect`, `forget` | 与面板的按钮相同 |
| `omarchy audio output switch` | 跳到下一个输出 |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | 音量，或用 `+1` 和 `-1` 做精细步进 |
| `omarchy audio input mute` | 将麦克风静音或取消静音 |

如果声音或蓝牙完全停止工作，见[故障排除](50-troubleshooting.md)。

## 指示器

中间的那一小簇就是指示器小部件。这些是状态图标，表示你已开启的模式：勿扰、夜灯、一个排队的[提醒](13-reminders.md)、一个正在进行的屏幕录制，以及保持唤醒，此外还有警告，在大多数主题中为红色，当无密码 sudo 或[无密码登录](49-security.md#passwordless-login)开启时会出现。它们在模式激活时亮起，否则就待在一边不碍事。把鼠标悬停在它们旁边，也就是未激活的那些会待的地方，那些就会以变暗的形式淡入，所以你可以点击一个来开启它，而不必知道它的快捷键。点击一个已激活的会把它关回去。还有一个仅表示状态：当有人通过 gliff 连接到这台机器时，一个远程会话会亮起红色。这些模式本身在[切换开关](16-toggles-idle-screensaver.md)中有介绍。

当 [Omarchy Dictation](15-text-extraction-dictation.md) 正在聆听时，顶部栏中会出现一个麦克风。点击它可停止录制并粘贴文字。

如果你更希望它们始终可见，在[配置文件](#the-config-file)中的 `omarchy.indicators` 条目上将 `alwaysShow` 设为 `true`。如果你只关心其中某一些，在 `items` 中列出你想要的：`["Dnd", "Reminder", "NightLight"]`。你可以有多个指示器小部件，所以不同的区域可以显示不同的子集。

## 重新排列顶部栏

你不必打开配置文件就能移动东西。你用鼠标来做：

- **移动顶部栏。** 抓住中间周围一块空的顶部栏区域，朝另一个屏幕边缘拖动，顶部栏就会移到那里。左、右、上或下都行，每个小部件都会适应（垂直栏会退而使用紧凑的仅图标形式）。点击并按住会开始同样的拖动。
- **更改其背景。** 在同一块空白处双击左键，可循环切换顶部栏背景，从 clear 到 glassy 再到 opaque。
- **移动一个小部件。** 拖动任何小部件来重新排序它，或把它扔到另一个区域。其他小部件会滑开，为它将落下的地方腾出空间。

顶部栏的中间是一个盒子：里面的一切都作为一个组保持居中，它两侧的小部件悬挂在其边缘。当你拖动一个小部件时，该盒子会显示为一个轮廓，或者当它为空时在顶部栏上显示为一条线，你可以放到里面或放在它旁边。当一次放置会落入该盒子时，该盒子会长大以容纳该小部件。

一个你想留着但不想总是看得见的小部件可以进入托盘的抽屉：将它拖到托盘上，抽屉就会打开来接纳它。它坐在应用图标之后，每当抽屉出现时它就出现，并在其面板打开时保持其抽屉打开。将它拖回顶部栏上即可放回去。

如果你更喜欢从菜单中选择，_Appearance > Menu Bar_ 有位置，而 _Background_ 选择顶部栏的绘制方式：_Opaque_、_Glassy_（透明的，其背后的内容被模糊），或 _Clear_。

同样的事情也有命令，这正是你为[dotfiles](44-dotfiles.md)设置想要的：

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

要完全添加或删除一个小部件，使用插件命令。`omarchy plugin list` 会打印出 shell 知道的每个小部件及其 id，然后：

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### 任务栏或菜单栏

另有三个小部件已内置但默认关闭，用于让一个栏像你来自的那台电脑上的栏一样工作。它们显示在顶部或底部的栏上。

| 小部件 | 它是什么 | 打开它 |
| --- | --- | --- |
| 窗口列表 | 该工作区的窗口，按图标和标题列出。点击一个来聚焦它，或者最小化你正在用的那个；中键点击关闭它 | `omarchy plugin enable omarchy.window-list` |
| 菜单栏 | 你正在用的应用及其窗口的菜单，以及当 Omarchy 菜单不在顶部栏上时系统的一个菜单 | `omarchy plugin enable omarchy.menu-bar` |
| 屏幕标题 | Omarchy 版本和空闲的内存 | `omarchy plugin enable omarchy.screen-title` |

窗口列表和菜单栏还能将最小化的窗口带回来。没有这两者时，当一个窗口被最小化时，一个关闭着的 dock 就会出来。

Omarchy 菜单可以在其标志旁边带一个词，例如 Start：

```bash
omarchy bar set omarchy.menu label Start
```

该菜单在屏幕中间打开。要让它紧靠其按钮打开，就像开始菜单那样：

```bash
omarchy bar set omarchy.menu attached true --json
```

## 隐藏顶部栏

`Super + Shift + Space` 会关闭顶部栏再重新打开它。面板和快捷键仍然工作，你只是拿回了那些像素。它也在菜单的 _Appearance > Menu Bar > Hide_ 下。

## 配置文件

这一切都存储在 `~/.config/omarchy/shell.json` 中，位于 `bar` 键下。这是一个裁剪过的版本：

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

每个小部件都是五个布局数组之一中的一个条目，其设置就内联在该条目上。没有单独的设置文件，也没有 `config` 子对象。时钟的 `format`、`formatAlt`（右键点击循环到的内容）和 `verticalFormat` 都就住在那里的 `{ "id": "omarchy.clock" }` 上。

`center` 是顶部栏中间的盒子：里面的一切作为一个组在屏幕上居中。`centerBegin` 和 `centerEnd` 悬挂在该盒子的两边，这就是时钟即使在天气和更新徽标来来去去时也能保持正中间的原因。在 `center` 中放入多个小部件，它们会一起居中；将其留空，`centerBegin` 和 `centerEnd` 就会在顶部栏中间相遇。

有一条规则值得内化：**一旦你有了自己的 `shell.json`，算数的就是它**。在你自定义任何东西之前，shell 会读取 Omarchy 的默认文件。你拖动一个小部件、运行 `omarchy bar`，或自己编辑该文件的那一刻，它就是你的了。Omarchy 不会将其默认值合并到你的文件中，所以未来 Omarchy 版本中的新默认小部件不会自动出现在你的顶部栏上。`omarchy bar defaults` 能在你想要一个干净的起点时，随时把随附的布局放回去。

同一个文件还在顶层、`bar` 键之外保存了你的空闲计时。见[空闲](16-toggles-idle-screensaver.md#idle)。
