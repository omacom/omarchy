# 切换开关、闲置与屏幕保护程序

你日常改动的很多东西，其实算不上真正的设置。它们只是你开启一小时、然后再关掉的模式：加班晚了开夜间模式，演示时开勿扰，看东西时保持唤醒。Omarchy 把这些叫做切换开关，它们的工作方式都一样：一个快捷键、一个菜单项和一条命令，指向同一个开关。

本章还介绍了你离开时发生的事：屏幕保护程序、闲置锁定和锁定屏幕。

### 切换菜单

`Super + Ctrl + O` 会直接打开 _触发器 > 切换_，你也可以从 Omarchy 菜单（`Super + Space`）一步步走到那里。控制桌面外观的开关就在它旁边，位于 _外观_ 下面。

从终端里，同样的开关是 `omarchy toggle <thing>`。单独运行 `omarchy toggle` 可以看到整个分组。

| 切换项 | 快捷键 | 命令 |
| ------ | ------ | ------- |
| 夜间模式 | — | `omarchy toggle nightlight` |
| 静默通知 | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| 保持唤醒（不闲置锁定） | `Super + Ctrl + I` | `omarchy toggle idle` |
| 崩溃捕获 | — | `omarchy toggle crash-capture` |
| 屏幕保护程序 | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) 主题同步 | — | `omarchy toggle theme sync` |
| 顶部栏 | `Super + Shift + Space` | `omarchy toggle bar` |
| 全屏桌面（无顶部栏、无间隙） | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| 动画、模糊和阴影 | — | `omarchy toggle animations` |
| 触控板 | `Touchpad Toggle` 键 | `omarchy device touchpad` |
| 触摸屏 | — | `omarchy device touchscreen` |
| 挂起 | — | `omarchy toggle suspend` |
| 混合 GPU | — | `omarchy device gpu hybrid` |

触控板、触摸屏和混合 GPU 开关位于 _触发器 > 硬件_（`Super + Ctrl + H`）下面，而不是 _切换_ 下面，因为只有当你真的有这类硬件时，它们才会出现。你关闭的触控板或触摸屏在重启后仍会保持关闭。

_外观_ 中有顶部栏（位于 _菜单栏_ 下面）和动画，还有几样不是 `omarchy toggle` 命令、但行为相同的东西：顶部栏中的电池百分比、默认工作区布局，以及 _窗口_ 下面，窗口间隙（`Super + Shift + Backspace`）和单窗口正方形宽高比（`Super + Ctrl + Backspace`）。

当桌面没有 GPU 可用来绘制、不得不改用 CPU 绘制时，比如在 GPU 尚未受支持的 Mac 上、在大多数虚拟机中，或图形驱动加载失败时，Omarchy 会在该会话中关闭动画、模糊和阴影，并通过一条通知告诉你一次。_外观 > 开启动画_ 可以把它们重新打开，而且 Omarchy 也会为以后的会话记住这个选择。

要从脚本检查某个切换开关的状态，请使用 `omarchy toggle enabled`，它会通过退出代码给出答案：

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

大多数切换开关都是 `~/.local/state/omarchy/toggles/` 下面的一个标志文件。这些标志以关闭状态命名（`screensaver-off`、`suspend-off`、`bar-off`），所以文件存在就表示该功能已禁用。

### 顶部栏中的指示器

某个模式开启时，顶部栏中间、时钟旁边会出现一个小图标。点击它即可把该模式关回去。有关每个图标的含义以及如何让它们始终可见，请参阅 [指示器](09-the-top-bar.md#indicators)。

### 夜间模式

夜间模式会把屏幕调暖至 4000K，再切换一次就会恢复到 6500K。从切换菜单（`Super + Ctrl + O`）翻转它，或使用 `omarchy toggle nightlight`。它由一个名为 hyprsunset 的程序驱动；如果它还没在运行，切换开关会为你启动它。

默认情况下，屏幕会保持原样，直到你要求变暖。如果你更希望它按时间自动切换，打开 _设置 > 配置 > Hyprsunset_，把配置替换为时间配置：

```
profile {
    time = 20:00
    temperature = 4000
}
```

然后通过把 `o.launch_on_start("hyprsunset")` 添加到 `~/.config/hypr/autostart.lua`，让 hyprsunset 在登录时启动。切换开关使用的 4000K/6500K 组合是固定的，所以如果你想用不同的温度，_设置 > 配置 > Hyprsunset_ 也是你该去的地方。

### 勿扰

`Super + Ctrl + Alt + ,` 会静默通知，开启期间顶部栏中会显示划掉的铃铛指示器。什么都不会丢：被静默的通知会被暂缓，`Super + Shift + Alt + ,` 会把最近几条重新显示到屏幕上。有关哪些通知仍能通过，请参阅 [静默通知](12-notices.md#silencing-notifications)。

### 闲置

当你停止使用机器时，屏幕保护程序会在两分半钟后启动，屏幕会在五分钟后锁定。这些时间是 `~/.config/omarchy/shell.json` 中顶层的 `idle` 块：

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

这两个数字都是从你进入闲置的那一刻起计算的秒数，而不是从彼此起算。所以按默认值，锁定屏幕会在五分钟时接管，无论屏幕保护程序是否运行过。保存文件，shell 会立即采用新的时间。

如果你在锁定截止时间之前关闭屏幕保护程序，那会被算作活动，待定的锁定会被取消。你不会因为瞥了一眼机器就被锁在外面。

要完全停止闲置锁定，`Super + Ctrl + I`（或 `omarchy toggle idle`）会开启保持唤醒，顶部栏中会出现咖啡杯指示器。在长时间演示或想盯着某个构建完成之前，就该按这个。再按一次即可恢复正常。如果你需要从脚本获取当前状态，`omarchy toggle idle status` 会以 JSON 形式打印它。

这里说的是锁定和屏幕保护程序，不是电源。挂起和休眠有它们自己的设置，见 [系统睡眠](37-system-sleep.md)。

### 屏幕保护程序

Omarchy 的屏幕保护程序是带随机文字效果的 ASCII 艺术图，每台显示器运行一个实例。任意按键、点击、滚动或鼠标移动都会关闭它。

你可以从 _系统 > 屏幕保护程序_ 按需启动它（`Super + Esc` 打开系统菜单），即使你已经关闭了闲置屏幕保护程序，它也会强制显示。默认情况下，它没有自己的快捷键。

`omarchy toggle screensaver` 关闭的是闲置时触发的那个，如果你更想从工作状态直接进入锁定状态，就用它。

它绘制的标志可以由你更换，位置在 _外观 > 品牌 > 屏幕保护程序_。上传一个 png 或 svg，Omarchy 会把它转换成 ASCII。请参阅 [品牌](42-branding.md)。

那个叫做 Terminal Effects，它是默认的，但并不是唯一一个。在 _外观 > 屏幕保护程序_ 下选择 _Medusa_，可以看到半透明的水母朝着光游动，使用的是你主题的颜色。选中一个就会立即显示它。

列表下方的 _安装_ 可以从 git 仓库添加一个（`omarchy screensaver install <url>`），等你有了自己的一些之后，_更新_ 和 _移除_ 就会出现。或者让你的 agent 从零做一个：要求飞翔的烤面包机、星空，或任何你 fondly 怀念的东西，omarchy-make-screensaver skill 会从那里接手。别人做的屏幕保护程序是会在你的机器上运行的代码，就像 [插件](46-shell-plugins.md) 一样，所以只从你信任的人那里安装。在没有 GPU 可用来绘制的机器上，比如大多数虚拟机中，无论你选了什么，Omarchy 都会显示 Terminal Effects。

### 锁定屏幕

`Super + Ctrl + L` 会锁定机器。它会运行 Omarchy shell 的锁定屏幕，熄灭显示，把键盘布局重置为第一个，这样你就不会用错字母输入密码，而且如果你正在运行 1Password，它还会在退出时顺便锁定 1Password。

锁定屏幕接受密码，等你设置好指纹之后，它也会接受指纹。这些以及其他身份验证方式，都在 [硬件身份验证](38-hardware-authentication.md) 里介绍。
