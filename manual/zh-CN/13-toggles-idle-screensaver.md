# 切换开关、空闲与屏幕保护程序

你日常改动的许多东西，其实算不上真正的设置。它是一种你打开一小时、然后再关掉的模式：深夜工作时开夜间模式，演示时开勿扰，看东西时保持唤醒。Omarchy 把这些叫做切换开关，它们的工作方式都一样——一个快捷键、一个菜单项和一条命令，操作的都是同一个开关。

### 切换菜单

`Super + Ctrl + O` 会直接打开 _Trigger > Toggle_，你也可以从 Omarchy 菜单（`Super + Space`）一步步走过去。那个列表里的每一项都是一个开关，你可以随手切换，不用操心状态到底存在哪里。控制桌面外观的开关就紧挨着它，位于 _Appearance_ 下。

在终端里，同样的开关就是 `omarchy toggle <thing>`。单独运行 `omarchy toggle` 可以查看整个分组。

| 切换项 | 快捷键 | 命令 |
| ------ | ------ | ------- |
| 夜间模式 | — | `omarchy toggle nightlight` |
| 静默通知 | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| 保持唤醒（空闲时不锁定） | `Super + Ctrl + I` | `omarchy toggle idle` |
| 崩溃捕获 | — | `omarchy toggle crash-capture` |
| 屏幕保护程序 | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) 主题同步 | — | `omarchy toggle theme sync` |
| 菜单栏 | `Super + Shift + Space` | `omarchy toggle bar` |
| 全屏桌面（无栏、无间隙） | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| 动画、模糊与阴影 | — | `omarchy toggle animations` |
| 触控板 | `XF86TouchpadToggle` | `omarchy device touchpad` |
| 触摸屏 | — | `omarchy device touchscreen` |
| 挂起 | — | `omarchy toggle suspend` |
| 混合 GPU | — | `omarchy device gpu hybrid` |

触控板、触摸屏和混合 GPU 开关位于 _Trigger > Hardware_（`Super + Ctrl + H`）下，而不是 Toggle 下，因为它们只有在你确实拥有相应硬件时才会出现。触控板和触摸屏开关在 Hyprland 重新加载后依然有效——被禁用设备的名称会保存到一个小的状态文件中，Hyprland 启动时会读取它并再次禁用该设备。

_Appearance_ 里有菜单栏和动画，还有几项不是 `omarchy toggle` 命令、但行为相同的东西：栏中的电池百分比、默认工作区布局，以及 _Windows_ 下的窗口间隙（`Super + Shift + Backspace`）和单窗口方形宽高比（`Super + Ctrl + Backspace`）。

当 Hyprland 没有 GPU 可用来绘制、转而在 CPU 上渲染（llvmpipe）时，例如在 GPU 尚未受支持的 Mac 上、在大多数虚拟机中，或者图形驱动加载失败时，Omarchy 会在该会话中关闭动画、模糊与阴影，并通过一条通知告诉你一次。_Appearance > Animations On_ 可以把它们重新打开，Omarchy 也会为后续会话记住这一选择。

其中大多数其实只是 `~/.local/state/omarchy/toggles/` 下的一个标志文件。如果你想在脚本里根据某个开关做分支判断，`omarchy-toggle-enabled` 会给你一个退出码，不用你自己去找：

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

这些标志是按关闭状态命名的——`screensaver-off`、`suspend-off`、`bar-off`——所以它们的存在就意味着该功能已禁用。

### 栏中的指示器

当某个模式开启时，你会在顶栏中部、时钟旁边看到一个小字形。那就是指示器小部件，它承载着屏幕录制、待处理提醒、夜间模式、勿扰和保持唤醒，还有在无密码 sudo 或无密码登录开启时、或者有人连接到远程会话时显示的警告。

未激活的指示器会被隐藏。把鼠标悬停在已激活指示器旁边、也就是隐藏指示器本该所在的位置，它们就会以变暗的样子淡入，这样你不用知道快捷键也能点击一个来打开它。点击已激活的指示器会把它关回去。如果你更想让它们一直全部显示，把 `~/.config/omarchy/shell.json` 中 `omarchy.indicators` 条目的 `alwaysShow` 设为 `true`——关于栏小部件如何配置，见[顶栏](05-the-top-bar.md)。

### 夜间模式

夜间模式会把屏幕暖化到 4000K，再切换一次则恢复到 6500K。从切换菜单（`Super + Ctrl + O`）或用 `omarchy toggle nightlight` 来翻它。它由 hyprsunset 驱动，如果 hyprsunset 尚未运行，切换操作会为你启动它。

默认情况下，hyprsunset 对你的屏幕什么都不做。`~/.config/hypr/hyprsunset.conf` 附带了一个恒等配置文件，正是为了让显示器在你要求暖化之前保持原样。如果你更想让它按时钟切换，把它换成一个时间配置文件：

```
profile {
    time = 20:00
    temperature = 4000
}
```

然后通过把 `o.launch_on_start("hyprsunset")` 添加到 `~/.config/hypr/autostart.lua`，让 hyprsunset 在登录时启动。切换操作使用的 4000K/6500K 这一对数值是固定的，所以如果你想要不同的色温，就去改配置文件。

### 勿扰

`Super + Ctrl + Alt + ,` 会静默通知。它开启时不会弹出任何吐司提示，栏中会坐着一个划掉的铃铛指示器，提醒你桌面为什么安静了下来。

不过什么都不会丢失。被静默的通知会被扣住：用 `Super + Shift + Alt + ,` 把最近几条重新放回屏幕。其余内容见[通知](10-notices.md)。

有三类消息仍然能穿透：Omarchy 自己为你刚做的事显示的确认吐司（"Theme changed"、"Screenshot saved"）、从命令行发送的严重警报，以及验证码。那些把一切都标为严重、想强行挤到你面前的聊天应用不算在内。

### 空闲

空闲行为归 Omarchy shell 管，计时是 `~/.config/omarchy/shell.json` 中的一个顶层 `idle` 块：

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

两个数字都是从你进入空闲的那一刻起算的秒数——不是彼此相对计时。所以按默认值，屏幕保护程序会在两分半钟后出现，锁屏会在五分钟时接管，无论屏幕保护程序是否运行过。保存文件，shell 就会立刻采用新的计时。

如果你在锁屏截止时间之前关闭了屏幕保护程序，那就算作一次活动，待处理的锁定会被取消。你不会因为瞥了一眼机器就被锁在外面。

要完全停止空闲时锁定，`Super + Ctrl + I`——或者 `omarchy toggle idle`——会打开保持唤醒，栏中会出现咖啡杯指示器。在长时间演示之前，或者有你想盯着看的构建时，就该按这一下。再按一次则恢复正常。如果你需要从脚本里获取当前状态，`omarchy toggle idle status` 会以 JSON 形式打印出来。

这里说的是锁定和屏幕保护程序，不是电源。挂起和休眠有它们自己的设置，见[系统睡眠](36-system-sleep.md)。

### 屏幕保护程序

Omarchy 的屏幕保护程序是 ASCII 艺术，穿过随机文字效果运行，每个显示器一个实例。任意按键或鼠标移动都会退出它。

你可以从 _System > Screensaver_（`Super + Esc`）按需启动它，即使你已经关闭了空闲屏幕保护程序，它也会强制启动。默认没有为它绑定快捷键。

`omarchy toggle screensaver` 才是关闭空闲屏幕保护程序的开关，如果你更想从工作状态直接进入锁定状态的话。任意按键、点击、滚动或鼠标移动都会关闭它。

它绘制的标志可以由你来改，位于 _Appearance > Branding > Screensaver_ 下。上传一个 png 或 svg，Omarchy 会把它转换成 ASCII。见[品牌](41-branding.md)。

### 锁屏

`Super + Ctrl + L` 会锁定机器。它会运行 Omarchy shell 的锁屏、熄灭显示器、把键盘布局重置为第一个，这样你就不会用错字母表输入密码，并且——如果你正在运行 1Password——在退出时把它也锁定。

锁屏接受密码，一旦你设置了指纹，它也会接受指纹。这一项以及其他身份验证方式，在[硬件身份验证](37-hardware-authentication.md)中有介绍。
