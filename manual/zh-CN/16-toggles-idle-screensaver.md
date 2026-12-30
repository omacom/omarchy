# 开关、闲置与屏幕保护程序

很多你日常改来改去的东西，其实算不上是设置。它是你打开一个小时、用完再关掉的一种模式：加班到很晚时开夜灯，演示时开勿扰，看东西时保持唤醒。Omarchy 把这些叫做开关，而且它们的工作方式都一样：一个快捷键、一个菜单项和一条命令，触发的是同一个开关。

本章还会讲你离开时会发生什么：屏幕保护程序、闲置锁定和锁屏。

### 开关菜单

`Super + Ctrl + O` 会直接打开 _Trigger > Toggle_，你也可以从 Omarchy 菜单（`Super + Space`）一步步走过去。控制桌面外观的开关就在它旁边，位于 _Appearance_ 下。

在终端里，同样的开关是 `omarchy toggle <thing>`。单独运行 `omarchy toggle` 可以看到整组开关。

| 切换项 | 快捷键 | 命令 |
| ------ | ------ | ------- |
| 夜灯 | — | `omarchy toggle nightlight` |
| 静默通知 | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| 保持唤醒（不闲置锁定） | `Super + Ctrl + I` | `omarchy toggle idle` |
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

触控板、触摸屏和混合 GPU 开关位于 _Trigger > Hardware_（`Super + Ctrl + H`）下，而不是 Toggle 下，因为它们只在你确实有相应硬件时才会出现。你关掉的触控板或触摸屏在重启后仍会保持关闭。

_Appearance_ 里有顶栏（位于 _Menu Bar_ 下）和动画，还有几样不是 `omarchy toggle` 命令、但行为方式相同的东西：顶栏中的电池百分比、默认工作区布局，以及 _Windows_ 下的窗口间隙（`Super + Shift + Backspace`）和单窗口正方形长宽比（`Super + Ctrl + Backspace`）。

当桌面没有 GPU 可用来绘制、不得不改用 CPU 绘制时，比如在 GPU 尚未受支持的 Mac 上、在大多数虚拟机中，或者图形驱动加载失败时，Omarchy 会在该会话中关闭动画、模糊和阴影，并用一条通知告诉你一次。_Appearance > Animations On_ 可以把它们重新打开，而且 Omarchy 也会为以后的会话记住这个选择。

要从脚本中检查某个开关，请使用 `omarchy toggle enabled`，它会通过退出码给出答案：

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

大多数开关都是 `~/.local/state/omarchy/toggles/` 下的一个标志文件。这些标志以关闭状态命名（`screensaver-off`、`suspend-off`、`bar-off`），所以它们的存在就意味着该功能已禁用。

### 顶栏中的指示器

当某个模式开启时，你会在顶栏中间、时钟旁边看到一个小字形。点击它即可把该模式关回去。有关每个指示器的含义以及如何让它们始终可见，请参阅[指示器](09-the-top-bar.md#indicators)。

### 夜灯

夜灯会把屏幕调暖至 4000K，再次切换则会把它恢复到 6500K。你可以从开关菜单（`Super + Ctrl + O`）切换它，也可以用 `omarchy toggle nightlight`。它由一个名为 hyprsunset 的程序驱动，如果它尚未运行，开关会为你启动它。

默认情况下，在你要求变暖之前，屏幕不会被动过。如果你更想让它按时钟自动切换，请打开 _Setup > Config > Hyprsunset_，并将 profile 替换为时间 profile：

```
profile {
    time = 20:00
    temperature = 4000
}
```

然后，将 `o.launch_on_start("hyprsunset")` 添加到 `~/.config/hypr/autostart.lua`，让 hyprsunset 在登录时启动。开关使用的 4000K/6500K 组合是固定的，所以如果你想要不同的色温，也要去 _Setup > Config > Hyprsunset_ 修改。

### 勿扰

`Super + Ctrl + Alt + ,` 会静默通知，开启期间，顶栏中会显示划掉的铃铛指示器。什么都不会丢：被静默的通知会被暂缓，`Super + Shift + Alt + ,` 会把最近的几条重新显示到屏幕上。有关哪些通知仍能通过，请参阅[静默通知](12-notices.md#silencing-notifications)。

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

两个数字都是从你进入闲置状态的那一刻开始计算的秒数，而不是彼此相对计算。所以使用默认值时，无论屏幕保护程序是否运行过，锁屏都会在五分钟时接管。保存文件，shell 会立即采用新的时间设置。

如果你在锁定截止时间之前关闭了屏幕保护程序，这会计为一次活动，待定的锁定会被取消。你不会因为瞥了一眼机器就被锁在外面。

要完全停止闲置时锁定，`Super + Ctrl + I`（或 `omarchy toggle idle`）会打开保持唤醒，顶栏中会出现咖啡杯指示器。在长时间演示或想盯着某个构建完成之前，就该按这个。再按一次即可恢复正常。如果你需要从脚本中获取当前状态，`omarchy toggle idle status` 会以 JSON 形式打印当前状态。

这里讲的是锁定和屏幕保护程序，不是电源。挂起和休眠有它们自己的设置，见[系统睡眠](37-system-sleep.md)。

### 屏幕保护程序

Omarchy 的屏幕保护程序是 ASCII 艺术，会随机应用文字效果，每个显示器运行一个实例。任意按键、点击、滚动或鼠标移动都会关闭它。

你可以从 _System > Screensaver_ 按需启动它（`Super + Esc` 打开 System 菜单），即使你已经关闭了闲置屏幕保护程序，它也会强制显示。默认情况下，它没有自己的快捷键。

`omarchy toggle screensaver` 用来关闭闲置屏幕保护程序，如果你更想从工作状态直接进入锁定状态，就用它。

它绘制的徽标可以由你更改，位于 _Appearance > Branding > Screensaver_ 下。上传一个 png 或 svg，Omarchy 会将其转换为 ASCII。见[品牌](42-branding.md)。

那个叫做 Terminal Effects，是默认的，但它不是唯一一个。在 _Appearance > Screensaver_ 下选择 _Medusa_，可以看到半透明的水母朝着光游动，使用的是你主题的颜色。选择其中一个会立即显示它。

列表下方的 _Install_ 可以从 git 仓库添加一个（`omarchy screensaver install <url>`），而一旦你有了自己的屏幕保护程序，_Update_ 和 _Remove_ 就会出现。或者让你的 agent 从零做一个：要求会飞的吐司机、星空，或者任何你怀念的东西，omarchy-make-screensaver skill 会从那里接手。别人做的屏幕保护程序是在你的机器上运行的代码，就像[插件](46-shell-plugins.md)一样，所以请从你信任的人那里安装。在没有 GPU 可用来绘制的机器上，比如大多数虚拟机，Omarchy 无论你选了什么都会显示 Terminal Effects。

### 锁屏

`Super + Ctrl + L` 会锁定机器。这会运行 Omarchy shell 的锁屏、使显示屏变黑、将键盘布局重置为第一个，这样你就不会用错误的字母系统输入密码，并且如果你正在运行 1Password，它还会在退出时锁定 1Password。

锁屏接受密码，一旦你设置了指纹，它也会接受指纹。这部分以及其他身份验证方式，在[硬件身份验证](38-hardware-authentication.md)中介绍。

`omarchy lock screen layout` 用来选择它的外观：`field` 表示仅显示密码字段，`clock` 表示在大时钟下方显示，`corner` 表示在角落显示小时钟，`splash` 表示使用与解锁驱动器时相同的屏幕。`omarchy lock screen blur off` 会让壁纸保持清晰，`omarchy-shell lock preview` 会在不锁定的情况下显示结果。某些主题会自带自己的锁屏，当你切换到下一个主题时，你的锁屏就会回来。如果你在其之上选择了另一种外观，`omarchy lock screen layout theme` 会恢复为主题的外观。
