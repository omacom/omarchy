# 快捷键

这是 Omarchy 设置的每一个快捷键的参考。你不需要背下来：`Super + K` 会在屏幕上显示所有主要快捷键（`Super + Alt + K` 显示 Tmux 的，`Super + Ctrl + K` 显示 Herdr 的）。如果你刚开始用，先读[窗口与工作区](08-navigation.md)。

Super 是 PC 键盘上的 Windows 键，也是 Mac 键盘上的 Command 键。

## 快捷键的布局方式

每个快捷键都位于一个平面上，由它的修饰键决定，每个平面只有一个职责。这就是快捷键不会混在一起的原因，也意味着你通常能猜到某个东西在哪里。

| 平面 | 存放什么 | 示例 |
| --- | --- | --- |
| `Super + key` | 系统：窗口、工作区、布局和核心菜单 | `Super + Space` Omarchy 菜单，`Super + W` 关闭窗口，`Super + F` 全屏 |
| `Super + Shift + key` | 应用 | `Super + Shift + B` 浏览器，`Super + Shift + E` 电子邮件，`Super + Shift + N` 编辑器 |
| `Super + Ctrl + key` | 面板和系统菜单 | `Super + Ctrl + A` 音频，`Super + Ctrl + N` 网络，`Super + Ctrl + C` 捕获菜单 |
| `Super + Ctrl + Alt + key` | 快捷操作和通知 | `Super + Ctrl + Alt + T` 显示时间，`Super + Ctrl + Alt + B` 电池，`Super + Ctrl + Alt + C` 截图 |

给一个快捷键加上 `Alt`，你得到的是同一件事的变体，绝不会是毫不相关的东西：

- `Super + Shift + B` 打开浏览器；`Super + Shift + Alt + B` 打开隐私窗口
- `Super + Shift + E` 打开电子邮件；`Super + Shift + Alt + E` 开始写一封新邮件
- `Super + F` 进入全屏；`Super + Alt + F` 铺满宽度
- `Super + Ctrl + C` 打开捕获菜单；`Super + Ctrl + Alt + C` 跳过菜单并截图

添加快捷键时：

1. 先根据它做什么选平面，再选按键。
2. 不要为了腾地方移动现有的快捷键。在正确的平面上找一个空闲的键。
3. 只把 `Alt` 用作不带它的那个快捷键的变体。

有几个快捷键打破了这些规则，因为它们方便。`Shift` 加箭头或 `Tab` 是移动或反向，而不是打开应用，`Print`、媒体键、`Alt + Tab` 和 `Ctrl + Alt + Del` 则按它们在其他地方的老样子工作。它们是例外，不是值得照抄的模式。

如果某个默认值不合你的意（比如你想像在 Windows 上那样用 `Super + Shift + S` 截图），就在 Omarchy 菜单的 _Setup > Keyboard > Keybindings_ 下重新绑定它。

## 导航

这些的讲解见[窗口与工作区](08-navigation.md)。

### 菜单和帮助

| 快捷键 | 功能 |
| --- | --- |
| `Super + Space` | Omarchy 菜单（应用和所有其他内容） |
| `Super + Alt + Space` | 应用网格 |
| `Super + D` | 开始或停止与 Omi 对话（说 “stop” 结束） |
| `Super + Escape` | 系统菜单（挂起、重启等） |
| `Super + Ctrl + L` | 锁定电脑 |
| `Super + K` | 显示所有快捷键 |
| `Super + Alt + K` | 显示 tmux 快捷键 |
| `Super + Ctrl + K` | 显示 herdr 快捷键 |
| `Super + I` | 切换输入语言（有多个布局或输入法时） |
| `Super + Shift + I` | 切回上一个输入语言 |

### 窗口和焦点

| 快捷键 | 功能 |
| --- | --- |
| `Super + W` 或 `Super + Q` | 关闭窗口 |
| `Ctrl + Alt + Del` | 关闭所有窗口 |
| `Super + M` | 将窗口最小化到 dock |
| `Super + T` | 在平铺/浮动之间切换窗口 |
| `Super + J` | 切换窗口位置（水平/垂直） |
| `Super + O` | 切换将窗口弹出为 sticky'n'floating |
| `Super + F` | 进入全屏 |
| `Super + Alt + F` | 铺满宽度 |
| `Super + Ctrl + F` | 在窗口内全屏 |
| `Super + Arrow` | 将焦点移到箭头方向的窗口，在屏幕边缘时跨到那一侧的显示器 |
| `Super + Shift + Arrow` | 与箭头方向的另一个窗口交换位置，包括那一侧显示器上的窗口 |
| `Super + Left Mouse` | 拖动窗口 |
| `Super + Right Mouse` | 调整窗口大小 |
| `Alt + Tab` | 在当前工作区中向前循环切换窗口 |
| `Alt + Shift + Tab` | 在当前工作区中向后循环切换窗口 |

### 布局

| 快捷键 | 功能 |
| --- | --- |
| `Super + L` | 在 dwindle、floating 和 scrolling 布局之间循环切换 |
| `Super + Alt + L` | 反向循环切换布局 |

### 工作区

| 快捷键 | 功能 |
| --- | --- |
| `Super + 1…9/0` | 跳转到聚焦显示器上的指定工作区（0 是 10） |
| `Super + Tab` | 跳转到聚焦显示器上的下一个工作区 |
| `Super + Shift + Tab` | 跳转到聚焦显示器上的上一个工作区 |
| `Super + Ctrl + Tab` | 跳转到聚焦显示器上的之前的工作区 |
| `Super + Shift + 1…9/0` | 将窗口移到聚焦显示器上的工作区 |
| `Super + Shift + Alt + 1…9/0` | 将窗口移到聚焦显示器上的工作区但不跟随过去 |
| `Super + Scroll Wheel` | 在聚焦显示器上滚动切换工作区 |
| `Super + S` | 切换全屏 scratchpad |
| `Super + Alt + S` | 将窗口移到全屏 scratchpad |
| `Super + U` | 显示或隐藏 agent 工作区，agents 在那里工作，不挡你的路 |
| `Super + the key above Tab` (grave on US layouts) | 切换 Quake 控制台 |
| `Super + Shift + the key above Tab` (grave on US layouts) | 将窗口移到 Quake 控制台 |

在触控板上，三指和四指滑动可切换工作区、移动窗口，以及打开菜单和 Quake 控制台；手势见[键盘、鼠标和触控板](35-keyboard-mouse-trackpad.md)。

### 显示器和缩放

| 快捷键 | 功能 |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | 将窗口移到那个方向的显示器 |
| `Super + Shift + Alt + Arrows` | 将工作区移到那个方向的显示器 |
| `Ctrl + Alt + Tab`| 在显示器之间向前循环切换焦点 |
| `Ctrl + Alt + Shift + Tab`| 在显示器之间向后循环切换焦点 |
| `Super + /` | 向前逐步切换显示器缩放选项 |
| `Super + Alt + /` | 向后逐步切换显示器缩放选项 |
| `Super + Ctrl + Z` | 放大屏幕（重复按可继续放大） |
| `Super + Ctrl + Alt + Z` | 完全缩小屏幕 |

### 调整窗口大小

| 快捷键 | 功能 |
| --- | --- |
| `Super + Minus` | 向左扩大窗口 |
| `Super + Equal` | 向左缩小窗口 |
| `Super + Shift + Minus` | 向上缩小窗口 |
| `Super + Shift + Equal` | 向下扩大窗口 |
| `Super + Alt + Minus/Equal` | 以更小的步幅做同样的调整 |
| `Super + Ctrl + Minus/Equal` | 以更大的步幅做同样的调整 |
| `Super + Alt + Home` | 保存窗口宽度 |
| `Super + Home` | 恢复保存的窗口宽度 |

调整大小用的是 0 右边的那两个键，不论你的键盘上印的是什么：美式键盘上是 `-` 和 `=`，丹麦语和瑞典语上是 `+` 和 `´`，挪威语上是 `+` 和 `\`，德语上是 `ß` 和 `´`，西班牙语上是 `'` 和 `¡`，日语 (JIS) 上是 `-` 和 `^`。`Super + K` 会按你的键盘上印的样子列出它们。在 JIS 上，`Super + ^` 是 `Super + Equal`，而 `Super + Shift + -`（它输入 `=`）是 `Super + Shift + Minus`。显示器缩放和密码管理器使用 `/`；在那些只能用 Shift 才能输入 `/` 的布局上（大多数欧洲布局都是这样），它们改用右 Shift 左边的那个键（丹麦语和德语上是 `-`）。

### 窗口组

| 快捷键 | 功能 |
| --- | --- |
| `Super + G` | 切换窗口分组 |
| `Super + Alt + G` | 将窗口移出分组 |
| `Super + Alt + Tab` | 在分组内的窗口之间循环切换 |
| `Super + Alt + Shift + Tab` | 在分组内的窗口之间向后循环切换 |
| `Super + Alt + Scroll Wheel` | 在分组内的窗口之间循环切换 |
| `Super + Alt + 1/2/3/4/5` | 跳转到分组中的指定窗口 |
| `Super + Alt + Arrow` | 按箭头方向将窗口移入分组，包括那一侧显示器上的窗口 |
| `Super + Ctrl + Left/Right` | 在平铺分组内的窗口之间移动 |

## 系统控件

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | 音频面板    |
| `Super + Ctrl + B`           | Bluetooth 面板    |
| `Super + Ctrl + N`           | Wifi/网络面板    |
| `Super + Ctrl + D`           | 显示面板    |
| `Super + Ctrl + P`           | 电源面板    |
| `Super + Ctrl + X`           | Agents 面板    |
| `Super + Ctrl + Alt + D`           | 日历面板    |
| `Super + Ctrl + Alt + E`           | 世界时钟面板    |
| `Super + Ctrl + 1-9`           | 按位置切换栏面板    |
| `Super + Ctrl + S` | 分享菜单（通过 LocalSend） |
| `Super + Ctrl + C` | 捕获菜单（截图、录屏、取色器） |
| `Super + Ctrl + O` | 切换菜单 |
| `Super + Ctrl + H` | 硬件菜单 |
| `Super + Ctrl + E` | Emoji 选择器 |
| `Super + Ctrl + .` | 转码媒体 |
| `Super + Shift + Ctrl + A` | 启动你的默认 agent |
| `Power` key | 系统菜单 |
| `Copilot` key | 开始或停止与 Omi 对话 |

## 调节

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | 屏幕亮度最高 |
| `Shift + Brightness Down` | 屏幕亮度最低 |
| `Alt + Brightness Up/Down` | 精确地以 1% 调节亮度 |
| `Alt + Volume Up/Down` | 精确地以 1% 调节音量 |
| `Keyboard Brightness Up/Down` | 键盘背光调亮/调暗 |
| `Keyboard Backlight` | 循环切换键盘背光级别 |
| `Ctrl + Brightness Up/Down` | 键盘背光调亮/调暗，适用于没有专用键的键盘 |
| `Mic Mute` | 静音麦克风 |
| `Shift + Mute` | 切换音频输出 |
| `Touchpad Toggle` | 打开或关闭触控板 |
| `Display` key | 循环切换工作区布局 |
| `Alt + Play` | 下一首 |
| `Alt + Shift + Play` | 上一首 |

## 启动应用

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Return`           | 终端    |
| `Super + Alt + Return` | Tmux 终端 |
| `Super + Ctrl + Return` | Herdr (agent manager) |
| `Super + Shift + Return` or `Super + Shift + B`  | 浏览器    |
| `Super + Shift + Alt + B`           | 浏览器（隐私/无痕）    |
| `Super + Shift + F`           | 文件管理器    |
| `Super + Shift + Alt + F`           | 在终端的 cwd 中打开文件管理器    |
| `Super + Shift + M`           | 音乐 (Spotify)    |
| `Super + Shift + Alt + M`           | 音乐 (cliamp)    |
| `Super + Shift + /`           | 密码管理器 (1password)    |
| `Super + Shift + Q` or `Calculator` key  | 计算器 (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, once installed)    |
| `Super + Shift + T`           | 活动 (btop)    |
| `Super + Shift + N`           | 编辑器 (Plain, or your chosen default)  |
| `Super + Shift + C`           | 日历 ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | 电子邮件 ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | 新电子邮件 ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | 消息应用 (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | 消息应用 (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | 消息应用 (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | 写作 (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (new post) |
| `Super + Shift + Y`           | YouTube |

在 _Setup > Keyboard > Keybindings_ 下更改或添加快捷键。

在中国版上，无法在中国大陆使用的服务的快捷键会指向本地替代服务：`Super + Shift + A` 打开 DeepSeek，`Super + Shift + Alt + A` 打开 Qwen，`Super + Shift + Y` 打开 Bilibili，`Super + Shift + S` 打开 Amap，`Super + Shift + X` 打开 Weibo。那里，Spotify、Signal、HEY、WhatsApp、Google Messages 和 Google Photos 的快捷键未绑定。

## 通用剪贴板

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + A`           | 在支持 `Ctrl + A` 的应用中全选    |
| `Super + C`           | 复制    |
| `Super + X`           | 剪切（终端中除外）    |
| `Super + V`           | 粘贴    |
| `Super + Ctrl + V`           | 剪贴板管理器    |

这些到处都能用，包括终端。见[剪贴板](11-unified-clipboard-history.md)。

## 捕获

| Hotkey              | Function                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | 截图                      |
| `Super + Ctrl + Alt + C`            | 截图（同样的截图，适用于没有 Print Screen 键的键盘） |
| `Super + Ctrl + C` | 捕获菜单 |
| `Alt + Print Screen`            | 录屏                     |
| `Super + Shift + Ctrl + Alt + C` | 无音频录屏，跳过菜单（再按一次停止） |
| `Super + Print Screen` | 取色器 |
| `Super + Ctrl + Print Screen` | 将文本提取到剪贴板 |
| `Super + Alt + [` | 录制时缩小 webcam 浮层 |
| `Super + Alt + ]` | 录制时放大 webcam 浮层 |
| `Alt + Shift + L` | 从 webapp 或浏览器复制当前 URL |
| `Alt + Shift + D` | 将当前页面上的视频下载到 `~/Videos` |
| `Alt + Space` | 开始/停止听写（需要 _Setup > Dictation > Engine_） |
| `Right Alt` | 按住听写（需要 _Setup > Dictation > Engine_） |

录屏时，这个快捷键会先问你想要哪种音频，然后开始录制。再按一次停止。详情见[截图和录屏](14-screenshots-recording.md)。

所有捕获选项也可以在 Omarchy 菜单（`Super + Space`）的 _Trigger > Capture_ 下访问。

## 通知

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + ,` | 操作最新通知：打开它，或按下它唯一的按钮，或从它的选项中选择，或在它没有选项时忽略它  |
| `Super + Shift + ,` | 忽略所有通知 |
| `Super + Ctrl + ,` | 用键盘控制通知  |
| `Super + Alt + ,` | 忽略最新通知  |
| `Super + Shift + Alt + ,` | 打开通知历史  |
| `Super + Ctrl + Alt + ,` | 切换静默通知  |

## 样式

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 选择新主题（也可以用 `Super + Ctrl + Shift + Space`） |
| `Super + Ctrl + W` | 选择主题背景（也可以用 `Super + Ctrl + Space`） |
| `Super + Backspace` | 切换窗口透明度 |
| `Super + Ctrl + Backspace` | 切换单窗口正方形比例 |

用 Omarchy 菜单中的 _Appearance > Background > Install_ 添加你自己的背景图片。

所有样式选项也可以在 Omarchy 菜单（`Super + Space`）的 _Appearance_ 下访问。

## 开关

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | 切换空闲时锁定 |
| `Super + Ctrl + Delete` | 切换笔记本显示屏开/关 |
| `Super + Ctrl + Alt + Delete` | 切换笔记本显示屏镜像 |
| `Super + Shift + Space` | 切换顶栏  |
| `Shift + Play` | 切换到下一个媒体源 |
| `Super + Shift + Backspace` | 切换窗口间隙 |
| `Super + Ctrl + Alt + F` | 切换全屏桌面（顶栏 + 窗口间隙） |

## 提醒

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | 设置提醒  |
| `Super + Ctrl + Alt + R` | 查看所有提醒  |
| `Super + Ctrl + Shift + R` | 清除所有提醒  |

## 提示

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | 以通知形式显示时间  |
| `Super + Ctrl + Alt + B` | 以通知形式显示电池  |
| `Super + Ctrl + Alt + W` | 切换以通知形式显示天气  |

## Tmux

大多数 Tmux 快捷键都以 prefix 键开头：按下它，松开，然后按下一个键。prefix 是 `Ctrl + Space`（`Ctrl + B` 也可以）。你可以在 `~/.config/tmux/tmux.conf` 中更改这些快捷键。Tmux 是什么，见[终端](25-terminal.md#tmux)。

### 窗格

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + v` | 在旁边拆分窗格（垂直） |
| `Prefix + h` | 在下方拆分窗格（水平） |
| `Prefix + x` | 关闭窗格 |
| `Prefix + z` | 切换窗格缩放（全屏） |
| `Alt + Return` | 在下方拆分窗格（无需前缀键） |
| `Alt + Shift + Return` | 在旁边拆分窗格（无需前缀键） |
| `Alt + Escape` | 关闭窗格（无需前缀键） |
| `Ctrl + Alt + Arrows` | 在窗格之间移动 |
| `Ctrl + Alt + Shift + Arrows` | 调整窗格大小 |

### 窗口

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + c` | 新窗口 |
| `Prefix + k` | 关闭窗口 |
| `Prefix + r` | 重命名窗口 |
| `Alt + 1-9` | 前往指定窗口 |
| `Alt + Arrow Left/Right` | 在窗口之间移动 |
| `Alt + Shift + Arrow Left/Right` | 将窗口左移/右移 |

### 会话

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + C` | 新会话 |
| `Prefix + K` | 关闭会话 |
| `Prefix + R` | 重命名会话 |
| `Prefix + N` | 下一个会话 |
| `Prefix + P` | 上一个会话 |
| `Alt + Arrow Up/Down` | 在会话之间移动 |
| `Prefix + s` | 列出会话 |
| `Prefix + d` | 从会话分离 |

### 复制模式 (vi-style)

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + [` | 进入复制模式 |
| `v` | 开始选择（在复制模式下） |
| `y` | 复制选择内容（在复制模式下） |

### 通用

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + q` | 重新加载配置 |
| `Prefix + ?` | 显示 Tmux 快捷键 |
| `Prefix + :` | 命令提示符 |

### Tmux 布局函数

这些函数必须在 Tmux 会话内运行。每个函数长什么样，见 [Tmux 布局函数](25-terminal.md#tmux-layout-functions)。

| 命令 | 功能 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | 创建带有编辑器、AI 和终端的开发布局 |
| `tdlm <ai> [<second_ai>]` | 为每个子目录创建开发布局 |
| `tds` | 创建带有编辑器、diff 监视器、终端和 opencode 的开发方形布局 |
| `tsl <count> <command>` | 创建多窗格 swarm 布局 |

## Ghostty 终端

Ghostty 是你可以使用 Omarchy 菜单中的 _Install > Terminal_ 安装的[终端](25-terminal.md)之一。

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 在下方新建拆分 |
| `Ctrl + Shift + O` | 在旁边新建拆分 |
| `Ctrl + Alt + Arrows` | 在拆分之间移动 |
| `Super + Ctrl + Shift + Arrows` | 按 10 行调整拆分大小 |
| `Super + Ctrl + Shift + Alt + Arrows` | 按 100 行调整拆分大小 |
| `Ctrl + Shift + T` | 新标签页  |
| `Ctrl + Shift + Arrows` | 在标签页之间移动 |
| `Alt + Numbers` | 前往指定标签页 |
| `Shift + Pg Up/Down` | 滚动历史 |
| `Ctrl + Left mouse` | 在浏览器中打开链接 |

## 文件管理器

| Hotkey              | Function                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | 前往路径                     |
| `Space`               | 预览文件（用箭头导航） |
| `Alt + Up`       | 上到父文件夹        |

## Neovim (w/ lazyvim)

### 导航

| Hotkey                   | Function                        |
| ------------------------ | ------------------------------- |
| `Space`                    | 显示命令选项            |
| `Space Space`              | 通过模糊搜索打开文件      |
| `Space E`                  | 切换侧边栏                  |
| `Space G G`                | 显示 git 控件               |
| `Space S G`                | 搜索文件内容             |
| `Ctrl + W W`               | 在侧边栏和编辑器之间跳转 |
| `Ctrl + Left/right arrow`  | 更改侧边栏大小          |
| `Shift + H`                      | 前往左侧文件标签页             |
| `Shift + L`                      | 前往右侧文件标签页            |
| `Space B D`                | 关闭文件标签页                  |

### 在侧边栏中时

| Hotkey                   | Function                        |
| ------------------------ | ------------------------------- |
| `A`                        | 在父目录中添加新文件      |
| `Shift + A`                | 在父目录中添加新子目录    |
| `D`                        | 删除高亮的文件/目录     |
| `M`                        | 移动高亮的文件/目录       |
| `R`                        | 重命名高亮的文件/目录     |
| `?`                        | 显示所有命令的帮助      |

[查看 LazyVim 配置的所有 Neovim 快捷键](https://www.lazyvim.org/keymaps)。

## 快捷 Emoji

你可以用 `Super + Ctrl + E` 显示一个完整的 emoji 选择器，它会把你选的内容直接输入到你正在用的应用中，或者你也可以用这些快捷访问选项。按 `Shift + CapsLock`，松开，然后输入后面的两个键。

| Hotkey       | EM | 线索       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | 微笑      |
| `Shift + CapsLock M C` | 😂 | 哭        |
| `Shift + CapsLock M L` | 😍 | 爱       |
| `Shift + CapsLock M V` | ✌️ | 胜利    |
| `Shift + CapsLock M H` | ❤️ | 心      |
| `Shift + CapsLock M Y` | 👍 | 是        |
| `Shift + CapsLock M N` | 👎 | 否         |
| `Shift + CapsLock M F` | 🖕 | 操       |
| `Shift + CapsLock M W` | 🤞 | 愿望       |
| `Shift + CapsLock M R` | 🤘 | 摇滚       |
| `Shift + CapsLock M K` | 😘 | 吻       |
| `Shift + CapsLock M E` | 🙄 | 翻白眼    |
| `Shift + CapsLock M I` | 😉 | 眨眼       |
| `Shift + CapsLock M P` | 🙏 | 祈祷 |
| `Shift + CapsLock M D` | 🤤 | 流口水      |
| `Shift + CapsLock M M` | 💰 | 钱      |
| `Shift + CapsLock M X` | 🎉 | 庆祝 |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | 干杯      |
| `Shift + CapsLock M O` |👌 | 好的 |
| `Shift + CapsLock M G` |👋 | 问候 |
| `Shift + CapsLock M A` |💪 | 手臂 |
| `Shift + CapsLock M B` |🤯 | 炸裂 |

## 快捷补全

| Hotkey       | 补全内容       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | 你的姓名（按设置时输入的内容）  |
| `Shift + CapsLock Space E` | 你的电子邮件（按设置时输入的内容）  |

你可以通过编辑 `~/.XCompose` 添加更多你自己的内容，然后在终端运行 `omarchy restart xcompose`，让更改被拾取。
