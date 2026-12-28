# 开关、空闲与屏幕保护程序

你日常更改的很多东西其实算不上设置。它们是你打开一小时、然后再关掉的模式：工作到很晚时开夜灯，演示时开勿扰，看东西时保持唤醒。Omarchy 把这些叫做开关，它们的工作方式都一样：一个快捷键、一个菜单项和一条命令，全都指向同一个开关。

本章还介绍你离开时会发生什么：屏幕保护程序、空闲锁定和锁屏。

### 开关菜单

`Super + Ctrl + O` 可直接打开_触发器 > 开关_，你也可以从 Omarchy 菜单（`Super + Space`）一步步走到那里。控制桌面外观的开关就在它旁边，位于_外观_下。

在终端里，同一批开关是 `omarchy toggle <thing>`。单独运行 `omarchy toggle` 可以看到整组开关。

| 开关 | 快捷键 | 命令 |
| ------ | ------ | ------- |
| 夜灯 | — | `omarchy toggle nightlight` |
| 静默通知 | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| 保持唤醒（不空闲锁定） | `Super + Ctrl + I` | `omarchy toggle idle` |
| 崩溃捕获 | — | `omarchy toggle crash-capture` |
| 屏幕保护程序 | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) 主题同步 | — | `omarchy toggle theme sync` |
| 顶栏 | `Super + Shift + Space` | `omarchy toggle bar` |
| 全屏桌面（无顶栏、无间隙） | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| 动画、模糊和阴影 | — | `omarchy toggle animations` |
| 触控板 | `Touchpad Toggle` 键 | `omarchy device touchpad` |
| 触摸屏 | — | `omarchy device touchscreen` |
| 挂起 | — | `omarchy toggle suspend` |
| 混合 GPU | — | `omarchy device gpu hybrid` |

触控板、触摸屏和混合 GPU 开关位于_触发器 > 硬件_（`Super + Ctrl + H`）下，而不是_开关_下，因为它们只有在你确实拥有相应硬件时才会显示。你关掉的触控板或触摸屏在重启后仍会保持关闭。

_外观_里有顶栏（在_菜单栏_下）和动画，还有几样不是 `omarchy toggle` 命令、但行为相同的东西：顶栏中的电池百分比、默认工作区布局，以及_窗口_下的窗口间隙（`Super + Shift + Backspace`）和单窗口方形宽高比（`Super + Ctrl + Backspace`）。

当桌面没有 GPU 可用来绘制、不得不改用 CPU 绘制时，比如在 GPU 尚未受支持的 Mac 上、在大多数虚拟机中，或者图形驱动加载失败时，Omarchy 会在该会话中关闭动画、模糊和阴影，并用一条通知告诉你一次。_外观 > 开启动画_可以把它们恢复，Omarchy 也会为以后的会话记住这个选择。

要从脚本检查某个开关，请使用 `omarchy toggle enabled`，它通过退出代码给出答案：

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

大多数开关都是 `~/.local/state/omarchy/toggles/` 下的一个标志文件。这些标志按关闭状态命名（`screensaver-off`、`suspend-off`、`bar-off`），所以它们的存在就意味着该功能已禁用。

### 顶栏中的指示器

某个模式开启时，你会在顶栏中间、时钟旁边看到一个小字形。点击它即可把该模式关掉。参见[指示器](09-the-top-bar.md#indicators)，了解每个指示器的含义以及如何让它们始终可见。

### 夜灯

夜灯会把屏幕暖化到 4000K，再切换一次则恢复到 6500K。从开关菜单（`Super + Ctrl + O`）或用 `omarchy toggle nightlight` 来切换它。它由一个名为 hyprsunset 的程序驱动；如果该程序尚未运行，开关会替你启动它。

默认情况下，屏幕会保持原样，直到你要求变暖。如果你更希望它按时钟切换，请打开_设置 > 配置 > Hyprsunset_，并把配置文件替换为时间配置：

```
profile {
    time = 20:00
    temperature = 4000
}
```

然后把 `o.launch_on_start("hyprsunset")` 添加到 `~/.config/hypr/autostart.lua`，让 hyprsunset 在登录时启动。开关使用的 4000K/6500K 组合是固定的，所以如果你想要不同的色温，同样去_设置 > 配置 > Hyprsunset_。

### 勿扰

`Super + Ctrl + Alt + ,` 会静默通知，开启期间顶栏中会显示划掉的铃铛指示器。什么都不会丢失：被静默的通知会被延后，`Super + Shift + Alt + ,` 会把最近几条重新显示到屏幕上。参见[静默通知](12-notices.md#silencing-notifications)，了解哪些内容仍然能通过。

### 空闲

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

这两个数字都是从你进入空闲的那一刻起计算的秒数，而不是彼此相对计算。所以使用默认值时，无论屏幕保护程序是否运行过，锁屏都会在五分钟时接管。保存文件，shell 会立即采用新的时间。

如果你在锁定截止时间之前关闭了屏幕保护程序，那会被计为活动，待定的锁定会被取消。你不会因为瞥了一眼机器就被锁在外面。

要完全停止空闲锁定，`Super + Ctrl + I`（或 `omarchy toggle idle`）会打开保持唤醒，顶栏中会出现咖啡杯指示器。在长时间演示或想盯着某个构建完成之前，就该按这个。再按一次即可恢复正常。如果你需要从脚本获取，`omarchy toggle idle status` 会以 JSON 形式打印当前状态。

这里讲的是锁定和屏幕保护程序，不是电源。挂起和休眠有它们自己的设置，见[系统睡眠](37-system-sleep.md)。

### 屏幕保护程序

Omarchy 的屏幕保护程序是穿过随机文字效果运行的 ASCII 艺术，每个显示器一个实例。任何按键、点击、滚动或鼠标移动都会关闭它。

你可以从_系统 > 屏幕保护程序_按需启动它（`Super + Esc` 打开系统菜单），即使你已经关闭了空闲屏幕保护程序，它也会强制显示。默认情况下，它没有自己的快捷键。

`omarchy toggle screensaver` 就是用来关闭空闲屏幕保护程序的，如果你更想直接从工作状态进入锁定状态，就用它。

它绘制的标志可以由你更改，位于_外观 > 品牌 > 屏幕保护程序_下。上传一张 png 或 svg，Omarchy 会把它转换为 ASCII。参见[品牌](42-branding.md)。

那一款叫做 Terminal Effects，它是默认款，但不是唯一一款。在_外观 > 屏幕保护程序_下选择 _Medusa_，可以看到半透明的水母朝着光游动，颜色使用你的主题色。选一款就会立即显示它。

列表下方的_安装_可以从一个 git 仓库添加一款（`omarchy screensaver install <url>`），而一旦你有了自己的几款，_更新_和_移除_就会出现。或者让你的 agent 从零做一款：想要飞行的烤面包机、星空，或者任何你 fondly 记得的东西，尽管提，omarchy-make-screensaver skill 会从那里接手。别人做的屏幕保护程序就是在你的机器上运行的代码，就像一个[插件](46-shell-plugins.md)，所以只从你信任的人那里安装。在没有 GPU 可用来绘制的机器上，比如大多数虚拟机，Omarchy 无论你选了哪一款都会显示 Terminal Effects。

### 锁屏

`Super + Ctrl + L` 会锁定机器。它会运行 Omarchy shell 的锁屏、让显示器变黑、把你的键盘布局重置为第一个，这样你就不会用错字母输入密码，而且如果你正在运行 1Password，它还会在退出时锁定 1Password。

锁屏接受密码，一旦你设置了指纹，它也会接受指纹。这些以及其他身份验证方式都在[硬件身份验证](38-hardware-authentication.md)中介绍。

`omarchy lock screen layout` 用来选择它的外观：`field` 只显示密码字段，`clock` 在其上方显示大时钟，`corner` 在角落显示小时钟，`splash` 则是与解锁驱动器时相同的屏幕。`omarchy lock screen blur off` 会让壁纸保持清晰，`omarchy-shell lock preview` 会在不锁定的情况下显示效果。有些主题会自带锁屏，当你切换到下一个主题时，你自己的锁屏就会回来。
