# 键盘、鼠标、触控板

键盘布局和输入语言可从 Omarchy 菜单（`Super + Space`）在 _Setup > Keyboard_ 下选择。更精细的设置，如按键重复速度、指针灵敏度、自然滚动和触控板手势，则在 _Setup > Input_ 下设置，该选项会在你的编辑器中打开输入设置。你在那里设置的任何内容都会替换 Omarchy 的默认设置。

## 键盘布局

在 _Setup > Keyboard > Keyboard Inputs_ 下选择你打字时使用的布局，如 English 和 French。可选项与安装程序提供的相同。如果有多个布局，按 `Super + I` 向前循环切换，按 `Super + Shift + I` 向后切换，或者使用出现在顶栏右侧的键盘指示器。

## 调整键盘、鼠标和触控板

Hyprland 让你可以非常细致地配置所有输入设备。你可以把键盘重复速度调得快如超音速，也可以让触控板使用自然滚动。下面是应放在 _Setup > Input_ 下的示例：

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

你可以在 Hyprland wiki 上[查看所有输入选项](https://wiki.hypr.land/Configuring/Basics/Variables/#input)。

### 组合键

CapsLock 用作普通的 Caps Lock，而 `Shift + CapsLock` 是组合键，也就是启动[快捷 emoji](10-hotkeys.md#quick-emojis)和[其他补全](10-hotkeys.md#quick-completions)的键。如果你想把组合键放到别处，请替换 `kb_options` 中的 `omarchy:shift_caps_compose`。例如，下面这样会把组合键移到 Right Alt：

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### 将 Alt 用作 Super

在某些键盘上，用 Windows 或 Cmd 键作为 Super 并不方便。你可以用以下更改把它与 Alt 互换：

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### 功能键

笔记本电脑键盘的顶行默认发送媒体键（音量、亮度等），按住 `Fn` 则得到 F1-F12。`Fn + Esc` 会将其锁定为相反的方式，直到你再次按下它。

大多数键盘会自己记住该锁定状态。ASUS 笔记本电脑和 Apple 风格的键盘则将其交给 Linux，因此每次开机都会从媒体键开始。如果你想让它们改为从 F1-F12 开始，请运行 `omarchy device keyboard toprow fnkeys`（运行 `omarchy device keyboard toprow mediakeys` 可切回去）。在某些笔记本电脑上，它会在重启后生效。Apple Silicon Mac 保留自己的设置。

## 触控板手势

在触控板上滑动即可在桌面中移动：

| 手势 | 操作 |
| --- | --- |
| 三指向左 / 向右滑动 | 上一个 / 下一个工作区，包括空工作区 |
| 三指向上滑动 | 切换 AI 控制台 |
| 三指向下滑动 | 打开 Omarchy 菜单 |
| 四指向左 / 向右滑动 | 将活动窗口移到上一个 / 下一个工作区 |
| 四指向下滑动 | 切换全屏 |

要更改某个手势，请先在 _Setup > Input_ 下将其取消设置，然后再添加你自己的[触控板手势](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/)，因为 Hyprland 不接受在相同手指数和方向上有两个手势：

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

要关闭 Omarchy 的所有手势，请在 `~/.config/hypr/hyprland.lua` 顶部附近、Omarchy 默认设置加载之前，设置 `omarchy_default_gestures = false`。

在配备触觉触控板的 Dell XPS 笔记本电脑上，你还可以在 _Trigger > Hardware > Touchpad Haptics_ 下将点击力度设置为 low、mid 或 high。

## 输入中文、日文和韩文

这些语言通过输入法输入：你在普通键盘上输入发音或笔画，输入法会将它们转换为字符。Omarchy 会为你设置好输入法，并让每种语言使用相同的切换快捷键。

### 设置方法

安装时，当安装程序询问你的键盘时，请选择 Japanese、Korean、Chinese (Simplified, Pinyin)、Taiwan (Zhuyin) 或 Hong Kong (Cangjie)。Omarchy 会自动配置键盘和匹配的输入法，包括在离线首次启动设置期间。

| 安装程序选项 | 输入法 |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc，搭配 US 键盘布局 |
| Korean | 标准双套 Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing，采用其标准 Zhuyin 排列 |
| Hong Kong (Cangjie) | Cangjie，采用 Hong Kong 字形 |

安装后，在 _Setup > Keyboard > Input Methods_ 下添加或删除输入法。与 _Keyboard Inputs_ 一样，该选择器会在 Omarchy 菜单内打开，并勾选你当前的选择。点击或按 `Enter` 即可切换某个选项，每次更改都会立即生效。取消选择某个输入法会将其从循环中移除，但不会卸载它，键盘布局仍可使用。

选择输入语言不会更改桌面语言。反过来，在 _Setup > Region > Language_ 下选择 Japanese、Korean 或 Chinese 时，如果你还没有输入法，它会添加对应的输入法。

### 输入时切换

输入以 Latin 模式开始。

| 键 | 作用 |
| --- | --- |
| `Super + I` | 循环到下一个输入法或键盘布局 |
| `Super + Shift + I` | 反向循环，因此在配置了三个选项时，你可以在相邻的两个选项之间来回移动 |
| 单独轻点 `Shift` | 从 Pinyin 等输入法中跳出到 Latin 字母，下次轻点再跳回来，就像 Sogou、Microsoft Pinyin 和 macOS 的做法一样。`Shift` 加字母仍然输入大写字母。 |
| 全角/半角（Japanese 键盘） | 切换 Japanese 输入 |
| 変換 / 無変換（Japanese 键盘） | 打开 / 关闭 Japanese 输入 |
| 한/영 (Korean) | 打开和关闭 Hangul |
| 한자 (Korean) | 转换为 Hanja |

使用 Korean 时，无论你的键盘有专用键，还是像许多笔记本电脑那样为这些键发送 Right Alt 和 Right Ctrl，한/영 和 한자 都能工作。因此在那种情况下，Right Alt 和 Right Ctrl 不是普通的修饰键，听写改用 `Alt + Space` 切换。

一旦你有多个键盘布局或输入法，键盘指示器就会出现在顶栏右侧。点击它可切换输入语言；Japanese 会为平假名显示 あ。如果你还有多个键盘布局，右键点击指示器可循环切换这些布局。

要在 Japanese 字符选项中选择，请切换到 Japanese，输入例如 `nihongo` 这样的词，然后按两次 `Space`。按 `Enter` 接受你的选择。

### 须知

- 即使你用 Dvorak、Colemak 或 AZERTY 输入 Latin 字母，Hangul、Zhuyin 和 Cangjie 的按键仍保持在标准位置。如果你的不是这样，因为你在旧版本的 Omarchy 上添加了 Hangul 或 Chewing，请在 _Setup > Keyboard > Input Methods_ 下取消选择并重新选择它，以将其按键移到这些位置。Omarchy 不会动你已经在用于打字的引擎。
- `Ctrl + Space` 继续可用于 Tmux 和 Herdr，`Shift + CapsLock` 继续是组合键。
- `Super + I` 与你已在使用的任何 Fcitx 切换键并存，你的自定义切换键会被保留。你可以在 _Setup > Keyboard > Keybindings_ 下覆盖该快捷键。
- Quick、Boshiamy 和 Array 与 Cangjie 在同一个软件包中，并出现在 _Input Methods_ 选择器中。
- 输入法和组合键都运行在每个会话中已经运行的 [Fcitx5](https://fcitx-im.org/) 服务上。如需其他引擎布局或按键，请使用 `omarchy pkg add fcitx5-configtool` 安装其设置工具，并从终端启动它。

### 从终端操作

`omarchy setup keyboard` 和 `omarchy setup input` 打开与菜单相同的选择器。要直接添加一种语言，请使用 `omarchy setup input mozc`、`hangul`、`pinyin`、`chewing` 或 `cangjie5`。
