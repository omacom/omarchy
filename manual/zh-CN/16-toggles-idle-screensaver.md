# 切换、空闲与屏幕保护程序

你日常改动的很多东西，其实算不上是设置。它更像是一种模式：打开用上一个小时，然后再关掉：深夜工作时开夜灯，演示时开勿扰模式，观看内容时保持唤醒。Omarchy 将这些称为切换，它们的工作方式都一样：一个快捷键、一个菜单项和一条命令，触发的是同一个开关。

本章还会介绍你离开时发生的情况：屏幕保护程序、空闲锁定和锁屏界面。

### 切换菜单

`Super + Ctrl + O` 会直接打开 _Trigger > Toggle_，你也可以从 Omarchy 菜单（`Super + Space`）一步步进入那里。与桌面外观相关的开关就在它旁边，位于 _Appearance_ 下。

在终端中，同样的开关是 `omarchy toggle <thing>`。单独运行 `omarchy toggle` 即可查看整个分组。

| 切换项 | 快捷键 | 命令 |
| ------ | ------ | ------- |
| 夜灯 | — | `omarchy toggle nightlight` |
| 静默通知 | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| 保持唤醒（无空闲锁定） | `Super + Ctrl + I` | `omarchy toggle idle` |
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

触控板、触摸屏和混合 GPU 的开关位于 _Trigger > Hardware_（`Super + Ctrl + H`）下，而不是 Toggle 下，因为只有当你确实拥有这类硬件时，它们才会显示。你关闭的触控板或触摸屏在重启后仍会保持关闭状态。

_Appearance_ 中包含顶栏（位于 _Menu Bar_ 下）和动画，还包含几项并非 `omarchy toggle` 命令、但行为相同的内容：顶栏中的电池百分比、默认工作区布局，以及 _Windows_ 下的窗口间隙（`Super + Shift + Backspace`）和单窗口正方形长宽比（`Super + Ctrl + Backspace`）。

当桌面没有 GPU 可用于绘制、不得不改用 CPU 绘制时，例如在 GPU 尚未受支持的 Mac 上、在大多数虚拟机中，或图形驱动加载失败时，Omarchy 会在该会话中关闭动画、模糊和阴影，并通过一条通知一次性告知你。_Appearance > Animations On_ 可以把它们重新打开，Omarchy 也会为后续会话记住这一选择。

如需从脚本中检查某个切换项的状态，请使用 `omarchy toggle enabled`，它通过退出代码给出答案：

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

大多数切换项都是 `~/.local/state/omarchy/toggles/` 下的一个标志文件。这些标志以关闭状态命名（`screensaver-off`、`suspend-off`、`bar-off`），因此它们的存在即表示该功能已禁用。

### 顶栏中的指示器

当某个模式开启时，你会在顶栏中部、时钟旁边看到一个小字形。点击它即可将该模式重新关闭。有关每个指示器的含义以及如何让它们始终可见，请参阅[指示器](09-the-top-bar.md#indicators)。

### 夜灯

夜灯会将屏幕色温暖至 4000K，再次切换则会将其恢复至 6500K。你可以从切换菜单（`Super + Ctrl + O`）切换它，也可以使用 `omarchy toggle nightlight`。它由一个名为 hyprsunset 的程序驱动；如果该程序尚未运行，切换操作会为你启动它。

默认情况下，在你要求变暖之前，屏幕不会有任何变化。如果你更希望它按时钟自动切换，请打开 _Setup > Config > Hyprsunset_，并将配置文件替换为时间配置文件：

```
profile {
    time = 20:00
    temperature = 4000
}
```

然后，将 `o.launch_on_start("hyprsunset")` 添加到 `~/.config/hypr/autostart.lua`，让 hyprsunset 在登录时启动。切换所使用的 4000K/6500K 组合是固定的，因此如果你想使用不同的温度，_Setup > Config > Hyprsunset_ 也是你要去的地方。

### 勿扰模式

`Super + Ctrl + Alt + ,` 会静默通知，开启期间，顶栏中会显示划掉的铃铛指示器。任何内容都不会丢失：被静默的通知会被暂时扣留，`Super + Shift + Alt + ,` 会将最近的几条重新显示在屏幕上。有关哪些通知仍能通过，请参阅[静默通知](12-notices.md#silencing-notifications)。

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

这两个数字都是以你进入空闲状态的那一刻为起点计算的秒数，而不是彼此相对计算。因此，使用默认值时，无论屏幕保护程序是否运行过，锁屏界面都会在五分钟时接管。保存文件后，shell 会立即采用新的时间设置。

如果你在锁定截止时间之前关闭了屏幕保护程序，这会被视为一次活动，待处理的锁定会被取消。你不会因为瞥了一眼机器就被锁在外面。

要完全停止空闲锁定，`Super + Ctrl + I`（或 `omarchy toggle idle`）会开启保持唤醒，顶栏中会出现咖啡杯指示器。在长时间演示或想盯着某个构建完成之前，就该按下这个。再次按下即可恢复正常。如果你需要从脚本中获取它，`omarchy toggle idle status` 会以 JSON 形式打印当前状态。

这里说的是锁定和屏幕保护程序，而不是电源。挂起和休眠有它们自己的设置，详见[系统睡眠](37-system-sleep.md)。

### 屏幕保护程序

Omarchy 的屏幕保护程序是运行着随机文字效果的 ASCII 艺术，每个显示器运行一个实例。任意按键、点击、滚动或鼠标移动都会关闭它。

你可以从 _System > Screensaver_ 按需启动它（`Super + Esc` 会打开 System 菜单），即使你已经关闭了空闲屏幕保护程序，它也会强制启动。它默认没有自己的快捷键。

`omarchy toggle screensaver` 是关闭空闲屏幕保护程序的开关，如果你更愿意从工作状态直接进入锁定状态，就用它。

它绘制的徽标可以由你更改，位置在 _Appearance > Branding > Screensaver_ 下。上传 png 或 svg，Omarchy 会将其转换为 ASCII。请参阅[品牌](42-branding.md)。

### 锁屏界面

`Super + Ctrl + L` 会锁定机器。这会运行 Omarchy shell 的锁屏界面，使显示器变黑，将键盘布局重置为第一个布局，这样你就不会用错误的字母输入密码，并且如果你正在运行 1Password，它还会在退出时顺带锁定 1Password。

锁屏界面接受密码，一旦你设置了指纹，它也会接受指纹。这些内容以及其他身份验证方式，都在[硬件身份验证](38-hardware-authentication.md)中介绍。
