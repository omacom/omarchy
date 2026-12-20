# 快捷键

这是 Omarchy 设置的每个快捷键的参考。你不需要背下来：`Super + K` 会在屏幕上显示所有主要快捷键（`Super + Alt + K` 显示 Tmux 的，`Super + Ctrl + K` 显示 Herdr 的）。如果你刚入门，先读[窗口与工作区](08-navigation.md)。

Super 是 PC 键盘上的 Windows 键，也是 Mac 键盘上的 Command 键。

## 快捷键的布局方式

每个快捷键都位于一个平面上，由它的修饰键决定，每个平面只有一个用途。这让快捷键不会混在一起，也意味着你通常能猜出某个功能在哪里。

| 平面 | 存放什么 | 示例 |
| --- | --- | --- |
| `Super + key` | 系统：窗口、工作区、布局和核心菜单 | `Super + Space` Omarchy 菜单，`Super + W` 关闭窗口，`Super + F` 全屏 |
| `Super + Shift + key` | 应用 | `Super + Shift + B` 浏览器，`Super + Shift + E` 邮件，`Super + Shift + N` 编辑器 |
| `Super + Ctrl + key` | 面板和系统菜单 | `Super + Ctrl + A` 音频，`Super + Ctrl + N` 网络，`Super + Ctrl + C` 捕获菜单 |
| `Super + Ctrl + Alt + key` | 快捷操作和提示 | `Super + Ctrl + Alt + T` 显示时间，`Super + Ctrl + Alt + B` 电池，`Super + Ctrl + Alt + C` 截图 |

给快捷键加上 `Alt` 会得到同一功能的变体，绝不会是无关的功能：

- `Super + Shift + B` 打开浏览器；`Super + Shift + Alt + B` 打开隐私窗口
- `Super + Shift + E` 打开邮件；`Super + Shift + Alt + E` 新建一封邮件
- `Super + F` 进入全屏；`Super + Alt + F` 进入全宽
- `Super + Ctrl + C` 打开捕获菜单；`Super + Ctrl + Alt + C` 跳过菜单直接截图

添加快捷键时：

1. 先按它的功能选平面，再选按键。
2. 不要挪动已有的快捷键来腾位置。在正确的平面上找一个空闲按键。
3. 只用 `Alt` 表示没有 `Alt` 的那个快捷键的变体。

少数快捷键打破了这些规则，因为这样更方便。用 `Shift` 加方向键或 `Tab` 是移动或反向，而不是打开应用，`Print`、媒体键、`Alt + Tab` 和 `Ctrl + Alt + Del` 的工作方式和其他地方一样。它们是例外，不是值得照抄的模式。

如果默认设置不适合你（比如你想像 Windows 上那样用 `Super + Shift + S` 截图），在 Omarchy 菜单的 _设置 > 键盘 > 快捷键绑定_ 里重新绑定。

## 导航

见[窗口与工作区](08-navigation.md)了解这些操作的讲解。

### 菜单和帮助

| 快捷键 | 功能 |
| --- | --- |
| `Super + Space` | Omarchy 菜单（应用和其他一切） |
| `Super + Alt + Space` | 应用网格 |
| `Super + D` | 开始或停止 agent 对话（说“stop”结束） |
| `Super + Escape` | 系统菜单（挂起、重启等） |
| `Super + Ctrl + L` | 锁定计算机 |
| `Super + K` | 显示所有快捷键 |
| `Super + Alt + K` | 显示 tmux 快捷键 |
| `Super + Ctrl + K` | 显示 herdr 快捷键 |
| `Super + I` | 切换输入语言（有多个布局或输入法时） |
| `Super + Shift + I` | 反向切换输入语言 |

### 窗口和焦点

| 快捷键 | 功能 |
| --- | --- |
| `Super + W` 或 `Super + Q` | 关闭窗口 |
| `Ctrl + Alt + Del` | 关闭所有窗口 |
| `Super + M` | 将窗口最小化到停靠栏 |
| `Super + T` | 在平铺和浮动之间切换窗口 |
| `Super + J` | 切换窗口位置（水平和垂直） |
| `Super + O` | 切换将窗口弹出为 sticky'n'floating |
| `Super + F` | 进入全屏 |
| `Super + Alt + F` | 进入全宽 |
| `Super + Ctrl + F` | 在窗口内部进入全屏 |
| `Super + Arrow` | 将焦点移动到箭头方向的窗口，在屏幕边缘时跨到那一侧的显示器 |
| `Super + Shift + Arrow` | 与箭头方向的另一个窗口交换，包括那一侧显示器上的窗口 |
| `Super + Left Mouse` | 拖动窗口 |
| `Super + Right Mouse` | 调整窗口大小 |
| `Alt + Tab` | 在活动工作区上向前循环窗口 |
| `Alt + Shift + Tab` | 在活动工作区上向后循环窗口 |

### 布局

| 快捷键 | 功能 |
| --- | --- |
| `Super + L` | 在 dwindle、浮动和滚动布局之间循环 |
| `Super + Alt + L` | 反向循环布局 |

### 工作区

| 快捷键 | 功能 |
| --- | --- |
| `Super + 1…9/0` | 跳转到聚焦显示器上的指定工作区（0 是 10） |
| `Super + Tab` | 跳转到聚焦显示器上的下一个工作区 |
| `Super + Shift + Tab` | 跳转到聚焦显示器上的上一个工作区 |
| `Super + Ctrl + Tab` | 跳转到聚焦显示器上的前一个工作区 |
| `Super + Shift + 1…9/0` | 将窗口移动到聚焦显示器上的工作区 |
| `Super + Shift + Alt + 1…9/0` | 将窗口移动到聚焦显示器上的工作区，但不跟随 |
| `Super + Scroll Wheel` | 在聚焦显示器上滚动切换工作区 |
| `Super + S` | 切换完整暂存区 |
| `Super + Alt + S` | 将窗口移动到完整暂存区 |
| `Super + U` | 显示或隐藏 agent 工作区，agent 在那里工作，不打扰你 |
| `Super + the key above Tab`（美国布局上是 grave） | 切换 Quake 控制台 |
| `Super + Shift + the key above Tab`（美国布局上是 grave） | 将窗口移动到 Quake 控制台 |

在触控板上，三指和四指滑动可切换工作区、移动窗口，以及打开菜单和 Quake 控制台；手势见[键盘、鼠标和触控板](35-keyboard-mouse-trackpad.md)。

### 显示器和缩放

| 快捷键 | 功能 |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | 将窗口移动到那个方向的显示器 |
| `Super + Shift + Alt + Arrows` | 将工作区移动到那个方向的显示器 |
| `Ctrl + Alt + Tab`| 在显示器之间向前循环焦点 |
| `Ctrl + Alt + Shift + Tab`| 在显示器之间向后循环焦点 |
| `Super + /` | 向前步进显示器缩放选项 |
| `Super + Alt + /` | 向后步进显示器缩放选项 |
| `Super + Ctrl + Z` | 放大屏幕（重复可进一步放大） |
| `Super + Ctrl + Alt + Z` | 从屏幕完全缩小 |

### 调整窗口大小

| 快捷键 | 功能 |
| --- | --- |
| `Super + Minus` | 向左扩大窗口 |
| `Super + Equal` | 向左缩小窗口 |
| `Super + Shift + Minus` | 向上缩小窗口 |
| `Super + Shift + Equal` | 向下扩大窗口 |
| `Super + Alt + Minus/Equal` | 以更小步幅进行同样的调整 |
| `Super + Ctrl + Minus/Equal` | 以更大步幅进行同样的调整 |
| `Super + Alt + Home` | 保存窗口宽度 |
| `Super + Home` | 恢复已保存的窗口宽度 |

调整大小使用 0 右边的两个键，不管你的键盘上印的是什么：美国键盘上是 `-` 和 `=`，丹麦语和瑞典语是 `+` 和 `´`，挪威语是 `+` 和 `\`，德语是 `ß` 和 `´`，西班牙语是 `'` 和 `¡`，日语（JIS）是 `-` 和 `^`。`Super + K` 会按你的键盘上印出的样子列出它们。在 JIS 上，`Super + ^` 是 `Super + Equal`，而 `Super + Shift + -`（输入 `=`）是 `Super + Shift + Minus`。显示器缩放和密码管理器使用 `/`；在只能用 Shift 输入 `/` 的布局上，如大多数欧洲布局，它们改用右 Shift 左边的键（丹麦语和德语上是 `-`）。

### 窗口组

| 快捷键 | 功能 |
| --- | --- |
| `Super + G` | 切换窗口分组 |
| `Super + Alt + G` | 将窗口移出分组 |
| `Super + Alt + Tab` | 在分组内的窗口之间循环 |
| `Super + Alt + Shift + Tab` | 在分组内的窗口之间向后循环 |
| `Super + Alt + Scroll Wheel` | 在分组内的窗口之间循环 |
| `Super + Alt + 1/2/3/4/5` | 跳转到分组内的指定窗口 |
| `Super + Alt + Arrow` | 按箭头方向将窗口移入分组，包括那一侧显示器上的窗口 |
| `Super + Ctrl + Left/Right` | 在平铺组内的窗口之间移动 |

## 系统控制

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Super + Ctrl + A` | 音频面板 |
| `Super + Ctrl + B` | Bluetooth 面板 |
| `Super + Ctrl + N` | Wifi/网络面板 |
| `Super + Ctrl + D` | 显示面板 |
| `Super + Ctrl + P` | 电源面板 |
| `Super + Ctrl + X` | Agents 面板 |
| `Super + Ctrl + Alt + D` | 日历面板 |
| `Super + Ctrl + Alt + E` | 世界时钟面板 |
| `Super + Ctrl + 1-9` | 按位置切换栏面板 |
| `Super + Ctrl + S` | 分享菜单（通过 LocalSend） |
| `Super + Ctrl + C` | 捕获菜单（截图、录制、取色器） |
| `Super + Ctrl + O` | 切换菜单 |
| `Super + Ctrl + H` | 硬件菜单 |
| `Super + Ctrl + E` | 表情符号选择器 |
| `Super + Ctrl + .` | 转码媒体 |
| `Super + Shift + Ctrl + A` | 启动你的默认 agent |
| `Power` 键 | 系统菜单 |
| `Super + Shift + Copilot` 键 | Omarchy 菜单 |

## 调节

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | 最大屏幕亮度 |
| `Shift + Brightness Down` | 最小屏幕亮度 |
| `Alt + Brightness Up/Down` | 精确的 1% 亮度变化 |
| `Alt + Volume Up/Down` | 精确的 1% 音量变化 |
| `Keyboard Brightness Up/Down` | 键盘背光更亮和更暗 |
| `Keyboard Backlight` | 循环键盘背光等级 |
| `Ctrl + Brightness Up/Down` | 在没有专用键的键盘上调亮和调暗键盘背光 |
| `Mic Mute` | 静音麦克风 |
| `Shift + Mute` | 切换音频输出 |
| `Touchpad Toggle` | 打开或关闭触控板 |
| `Display` 键 | 循环工作区布局 |
| `Alt + Play` | 下一曲目 |
| `Alt + Shift + Play` | 上一曲目 |

## 启动应用

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Super + Return` | 终端 |
| `Super + Alt + Return` | Tmux 终端 |
| `Super + Ctrl + Return` | Herdr（agent 管理器） |
| `Super + Shift + Return` 或 `Super + Shift + B` | 浏览器 |
| `Super + Shift + Alt + B` | 浏览器（隐私和无痕） |
| `Super + Shift + F` | 文件管理器 |
| `Super + Shift + Alt + F` | 在终端当前工作目录打开文件管理器 |
| `Super + Shift + M` | 音乐（Spotify） |
| `Super + Shift + Alt + M` | 音乐（cliamp） |
| `Super + Shift + /` | 密码管理器（1password） |
| `Super + Shift + Q` 或 `Calculator` 键 | 计算器（Omacalc） |
| `Super + Shift + D` | Docker（lazydocker，安装后） |
| `Super + Shift + T` | 活动（btop） |
| `Super + Shift + N` | 编辑器（Plain，或你选的默认编辑器） |
| `Super + Shift + C` | 日历（[HEY](https://hey.com/)） |
| `Super + Shift + E` | 邮件（[HEY](https://hey.com/)） |
| `Super + Shift + Alt + E` | 新建邮件（[HEY](https://hey.com/)） |
| `Super + Shift + A` | AI（ChatGPT） |
| `Super + Shift + Alt + A` | AI（Grok） |
| `Super + Shift + G` | 消息（Signal） |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | 消息（WhatsApp） |
| `Super + Shift + Ctrl + G` | 消息（Google） |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | 写作（Omawrite） |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X（新帖子） |
| `Super + Shift + Y` | YouTube |

在 _设置 > 键盘 > 快捷键绑定_ 下更改或添加快捷键。

在中国版上，在中国大陆无法使用的服务的快捷键会指向本地替代品：`Super + Shift + A` 打开 DeepSeek，`Super + Shift + Alt + A` 打开 Qwen，`Super + Shift + Y` 打开 Bilibili，`Super + Shift + S` 打开 Amap，`Super + Shift + X` 打开 Weibo。那里 Spotify、Signal、HEY、WhatsApp、Google Messages 和 Google Photos 的快捷键不绑定。

## 通用剪贴板

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Super + A` | 在支持 `Ctrl + A` 的应用中全选 |
| `Super + C` | 复制 |
| `Super + X` | 剪切（不在终端中） |
| `Super + V` | 粘贴 |
| `Super + Ctrl + V` | 剪贴板管理器 |

这些在任何地方都能用，包括终端。见[剪贴板](11-unified-clipboard-history.md)。

## 捕获

| 快捷键 | 功能 |
| ------------------- | ------------------------------ |
| `Print Screen` | 截图 |
| `Super + Ctrl + Alt + C` | 截图（同样的截图，适用于没有 Print Screen 键的键盘） |
| `Super + Ctrl + C` | 捕获菜单 |
| `Alt + Print Screen` | 屏幕录制 |
| `Super + Shift + Ctrl + Alt + C` | 无音频的屏幕录制，跳过菜单（再次按下停止） |
| `Super + Print Screen` | 取色器 |
| `Super + Ctrl + Print Screen` | 将文本提取到剪贴板 |
| `Super + Alt + [` | 录制时缩小网络摄像头叠加层 |
| `Super + Alt + ]` | 录制时放大网络摄像头叠加层 |
| `Alt + Shift + L` | 从 webapp 或浏览器复制当前 URL |
| `Alt + Shift + D` | 将当前页面上的视频下载到 `~/Videos` |
| `Alt + Space` | 开始和停止听写（需要 _设置 > 默认项 > 听写_） |
| `Right Alt` | 按住听写（需要 _设置 > 默认项 > 听写_） |

屏幕录制时，快捷键会先询问你想要哪种音频，然后开始录制。再次按下即可停止。详情见[截图和录制](14-screenshots-recording.md)。

所有捕获选项也可以在 Omarchy 菜单（`Super + Space`）的 _触发 > 捕获_ 下访问。

## 通知

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Super + ,` | 对最新通知采取操作：打开它或按它唯一的按钮，从它的选项中选择，或在它没有选项时关闭它 |
| `Super + Shift + ,` | 关闭所有通知 |
| `Super + Ctrl + ,` | 用键盘控制通知 |
| `Super + Alt + ,` | 关闭最新通知 |
| `Super + Shift + Alt + ,` | 打开通知历史 |
| `Super + Ctrl + Alt + ,` | 切换静默通知 |

## 样式

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 选择新主题（也可以用 `Super + Ctrl + Shift + Space`） |
| `Super + Ctrl + W` | 选择主题背景（也可以用 `Super + Ctrl + Space`） |
| `Super + Backspace` | 切换窗口的透明度 |
| `Super + Ctrl + Backspace` | 切换单窗口方形宽高比 |

用 Omarchy 菜单中的 _安装 > 样式 > 背景_ 添加你自己的背景图片。

所有样式选项也可以在 Omarchy 菜单（`Super + Space`）的 _外观_ 下访问。

## 开关切换

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | 切换空闲时锁定 |
| `Super + Ctrl + Delete` | 打开和关闭笔记本显示屏 |
| `Super + Ctrl + Alt + Delete` | 切换笔记本显示屏镜像 |
| `Super + Shift + Space` | 切换顶栏 |
| `Shift + Play` | 切换到下一个媒体源 |
| `Super + Shift + Backspace` | 切换窗口间隙 |
| `Super + Ctrl + Alt + F` | 切换全屏桌面（顶栏 + 窗口间隙） |

## 提醒

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | 设置提醒 |
| `Super + Ctrl + Alt + R` | 查看所有提醒 |
| `Super + Ctrl + Shift + R` | 清除所有提醒 |

## 提示

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | 以通知形式显示时间 |
| `Super + Ctrl + Alt + B` | 以通知形式显示电池 |
| `Super + Ctrl + Alt + W` | 切换以通知形式显示天气 |

## Tmux

大多数 Tmux 快捷键以前缀键开始：按下它，松开，然后按下一个键。前缀是 `Ctrl + Space`（`Ctrl + B` 也可以）。你可以在 `~/.config/tmux/tmux.conf` 中更改这些快捷键。Tmux 是什么见[终端](25-terminal.md#tmux)。

### 窗格

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Prefix + v` | 在旁边拆分窗格（垂直） |
| `Prefix + h` | 在下方拆分窗格（水平） |
| `Prefix + x` | 终止窗格 |
| `Prefix + z` | 切换窗格缩放（全屏） |
| `Alt + Return` | 在下方拆分窗格（无前缀） |
| `Alt + Shift + Return` | 在旁边拆分窗格（无前缀） |
| `Alt + Escape` | 终止窗格（无前缀） |
| `Ctrl + Alt + Arrows` | 在窗格之间移动 |
| `Ctrl + Alt + Shift + Arrows` | 调整窗格大小 |

### 窗口

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Prefix + c` | 新窗口 |
| `Prefix + k` | 终止窗口 |
| `Prefix + r` | 重命名窗口 |
| `Alt + 1-9` | 转到指定窗口 |
| `Alt + Arrow Left/Right` | 在窗口之间移动 |
| `Alt + Shift + Arrow Left/Right` | 将窗口左移和右移 |

### 会话

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Prefix + C` | 新会话 |
| `Prefix + K` | 终止会话 |
| `Prefix + R` | 重命名会话 |
| `Prefix + N` | 下一个会话 |
| `Prefix + P` | 上一个会话 |
| `Alt + Arrow Up/Down` | 在会话之间移动 |
| `Prefix + s` | 列出会话 |
| `Prefix + d` | 从会话分离 |

### 复制模式（vi 风格）

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Prefix + [` | 进入复制模式 |
| `v` | 开始选择（在复制模式中） |
| `y` | 复制选择（在复制模式中） |

### 通用

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Prefix + q` | 重新加载配置 |
| `Prefix + ?` | 显示 Tmux 快捷键 |
| `Prefix + :` | 命令提示符 |

### Tmux 布局函数

这些函数必须在 Tmux 会话内运行。每个函数的样子见 [Tmux 布局函数](25-terminal.md#tmux-layout-functions)。

| 命令 | 功能 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | 创建带有编辑器、AI 和终端的开发布局 |
| `tdlm <ai> [<second_ai>]` | 按子目录创建开发布局 |
| `tds` | 创建带有编辑器、diff 监视器、终端和 opencode 的开发方形布局 |
| `tsl <count> <command>` | 创建多窗格 swarm 布局 |

## Ghostty 终端

Ghostty 是你可以使用 Omarchy 菜单中 _安装 > 终端_ 安装的[终端](25-terminal.md)之一。

| 快捷键 | 功能 |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 在下方新建拆分 |
| `Ctrl + Shift + O` | 在旁边新建拆分 |
| `Ctrl + Alt + Arrows` | 在拆分之间移动 |
| `Super + Ctrl + Shift + Arrows` | 按 10 行调整拆分大小 |
| `Super + Ctrl + Shift + Alt + Arrows` | 按 100 行调整拆分大小 |
| `Ctrl + Shift + T` | 新标签页 |
| `Ctrl + Shift + Arrows` | 在标签页之间移动 |
| `Alt + Numbers` | 转到指定标签页 |
| `Shift + Pg Up/Down` | 滚动历史 |
| `Ctrl + Left mouse` | 在浏览器中打开链接 |

## 文件管理器

| 快捷键 | 功能 |
| ------------------- | ------------------------------ |
| `Ctrl + L` | 转到路径 |
| `Space` | 预览文件（方向键导航） |
| `Alt + Up` | 转到上级文件夹 |

## Neovim（搭配 lazyvim）

### 导航

| 快捷键 | 功能 |
| ------------------------ | ------------------------------- |
| `Space` | 显示命令选项 |
| `Space Space` | 通过模糊搜索打开文件 |
| `Space E` | 切换侧边栏 |
| `Space G G` | 显示 git 控件 |
| `Space S G` | 搜索文件内容 |
| `Ctrl + W W` | 在侧边栏和编辑器之间跳转 |
| `Ctrl + Left/right arrow` | 更改侧边栏大小 |
| `Shift + H` | 转到左侧文件标签页 |
| `Shift + L` | 转到右侧文件标签页 |
| `Space B D` | 关闭文件标签页 |

### 在侧边栏中

| 快捷键 | 功能 |
| ------------------------ | ------------------------------- |
| `A` | 在父目录中添加新文件 |
| `Shift + A` | 在父目录中添加新子目录 |
| `D` | 删除高亮的文件和目录 |
| `M` | 移动高亮的文件和目录 |
| `R` | 重命名高亮的文件和目录 |
| `?` | 显示所有命令的帮助 |

[查看 LazyVim 配置的所有 Neovim 快捷键](https://www.lazyvim.org/keymaps)。

## 快速表情符号

你可以用 `Super + Ctrl + E` 显示一个完整的表情符号选择器，它会将你的选择直接输入到你正在使用的应用中，也可以使用这些快速访问选项。按 `Shift + CapsLock`，松开，然后输入后面的两个键。

| 快捷键 | EM | 提示 |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | 微笑 |
| `Shift + CapsLock M C` | 😂 | 笑哭 |
| `Shift + CapsLock M L` | 😍 | 爱慕 |
| `Shift + CapsLock M V` | ✌️ | 胜利 |
| `Shift + CapsLock M H` | ❤️ | 爱心 |
| `Shift + CapsLock M Y` | 👍 | 好 |
| `Shift + CapsLock M N` | 👎 | 不 |
| `Shift + CapsLock M F` | 🖕 | 竖中指 |
| `Shift + CapsLock M W` | 🤞 | 祝愿 |
| `Shift + CapsLock M R` | 🤘 | 摇滚 |
| `Shift + CapsLock M K` | 😘 | 飞吻 |
| `Shift + CapsLock M E` | 🙄 | 翻白眼 |
| `Shift + CapsLock M I` | 😉 | 眨眼 |
| `Shift + CapsLock M P` | 🙏 | 祈祷 |
| `Shift + CapsLock M D` | 🤤 | 流口水 |
| `Shift + CapsLock M M` | 💰 | 钱 |
| `Shift + CapsLock M X` | 🎉 | 庆祝 |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | 干杯 |
| `Shift + CapsLock M O` |👌 | 好 |
| `Shift + CapsLock M G` |👋 | 问候 |
| `Shift + CapsLock M A` |💪 | 手臂 |
| `Shift + CapsLock M B` |🤯 | 爆炸 |

## 快速补全

| 快捷键 | 补全 |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | —（长破折号）   |
| `Shift + CapsLock Space N` | 你的姓名（按设置时输入的内容）  |
| `Shift + CapsLock Space E` | 你的电子邮件（按设置时输入的内容）  |

你可以通过编辑 `~/.XCompose` 添加更多你自己的补全，然后在终端中运行 `omarchy restart xcompose` 让更改生效。
