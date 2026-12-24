# 键盘、鼠标、触控板

键盘布局和输入语言可在 Omarchy 菜单（`Super + Space`）中的 _Setup > Keyboard_ 里选择。更细致的设置，比如按键重复速度、指针灵敏度、自然滚动和触控板手势，在 _Setup > Input_ 里设置，它会在你的编辑器中打开输入设置。你在那里设置的任何内容都会替换 Omarchy 的默认设置。

## 键盘布局

在 _Setup > Keyboard > Layouts_ 里选择你打字所用的布局，比如英语和法语。选项与安装程序提供的选项相同。如果选择了多个，按 `Super + I` 循环切换，按 `Super + Shift + I` 反向切换，或者使用顶栏右侧出现的键盘指示器。

## 调整键盘、鼠标和触控板

Hyprland 让你可以非常细致地配置所有输入设备。你可以把按键重复速度改得快如音速，也可以让触控板使用自然滚动。下面是一个示例，说明在 _Setup > Input_ 里应填入什么内容：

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

CapsLock 用作普通的 Caps Lock，而 `Shift + CapsLock` 是组合键，也就是启动[快速表情符号](10-hotkeys.md#quick-emojis)和[其他补全](10-hotkeys.md#quick-completions)的按键。如果你想把组合键放到别处，请替换 `kb_options` 中的 `omarchy:shift_caps_compose`。例如，这会把组合键移到 Right Alt：

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### 用 Alt 代替 Super

在某些键盘上，把 Windows 或 Cmd 键用作 Super 不太方便。你可以用以下更改把它与 Alt 互换：

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### 功能键

笔记本电脑键盘的顶排默认发送媒体键（音量、亮度等等），按住 `Fn` 才能使用 F1-F12。`Fn + Esc` 会反向锁定这一设置，直到你再次按下它。

大多数键盘会自己记住这种锁定。ASUS 笔记本电脑和 Apple 风格的键盘则把它交给 Linux，因此每次开机都会从媒体键开始。要改为从 F1-F12 开始，请运行 `omarchy device keyboard toprow fnkeys`（并用 `omarchy device keyboard toprow mediakeys` 返回）。在某些笔记本电脑上，它会在重启后生效。Apple Silicon Macs 保留自己的设置。

## 触控板手势

在触控板上滑动，可以在桌面上移动：

| 手势 | 操作 |
| --- | --- |
| 三指左滑 / 右滑 | 上一个 / 下一个工作区，包括空工作区 |
| 三指上滑 | 切换 AI 控制台 |
| 三指下滑 | 打开 Omarchy 菜单 |
| 四指左滑 / 右滑 | 将活动窗口移到上一个 / 下一个工作区 |
| 四指下滑 | 切换全屏 |

要更改某个手势，请先在 _Setup > Input_ 里把它取消设置，再添加你自己的[触控板手势](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/)，因为 Hyprland 不会接受两个相同手指和方向的手势：

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

要关掉 Omarchy 的所有手势，请在 `~/.config/hypr/hyprland.lua` 顶部附近、Omarchy 默认设置加载之前，设置 `omarchy_default_gestures = false`。

在配备触觉触控板的 Dell XPS 笔记本电脑上，你还可以在 _Trigger > Hardware > Touchpad Haptics_ 里将点击强度设置为低、中或高。

## 输入中文、日语和韩语

这些语言通过输入法输入：你在普通键盘上输入发音或笔画，输入法把它们转换为字符。Omarchy 会为你设置好一个，并给每种语言提供相同的切换热键。

### 设置

安装时，当安装程序询问你的键盘时，请选择日语、韩语、中文（简体，Pinyin）、台湾（Zhuyin）或香港（Cangjie）。Omarchy 会自动配置键盘和匹配的输入法，包括在离线首次启动设置期间。

| 安装程序选项 | 输入法 |
| --- | --- |
| 日语 | Mozc |
| 日语（美式键盘） | Mozc，使用美式键盘布局 |
| 韩语 | 标准两套式 Hangul |
| 中文（简体，Pinyin） | Pinyin |
| 台湾（Zhuyin） | Chewing，采用其标准 Zhuyin 排列 |
| 香港（Cangjie） | Cangjie，采用香港字形 |

安装后，在 _Setup > Keyboard > Input Methods_ 里添加或删除输入法。与 _Layouts_ 一样，选择器会在 Omarchy 菜单内部打开，你的当前选择会被勾选。单击或按 `Enter` 即可切换某个选项，每次更改都会立即生效。取消选择某个输入法会把它从循环中移除，但不会卸载它，并且键盘布局仍然可用。

选择输入语言不会更改桌面语言。反过来，在 _Setup > Region > Language_ 里选择日语、韩语或中文时，如果你还没有输入法，它会添加对应的输入法。

### 输入时切换

开始输入时处于 Latin 模式。

| 按键 | 作用 |
| --- | --- |
| `Super + I` | 循环到下一个输入法或键盘布局 |
| `Super + Shift + I` | 反向循环，因此配置了三个时，你可以在两个相邻项之间移动 |
| 单独轻点 `Shift` | 退出 Pinyin 等输入法，转为输入 Latin 字母，再次轻点则返回，与 Sogou、Microsoft Pinyin 和 macOS 的工作方式相同。`Shift` 加字母仍然输入大写字母。 |
| 全角/半角（日语键盘） | 切换日语输入 |
| 変換 / 無変換（日语键盘） | 打开 / 关闭日语输入 |
| 한/영（韩语） | 开关 Hangul |
| 한자（韩语） | 转换为 Hanja |

对于韩语，无论你的键盘有专用键，还是像许多笔记本电脑那样为这些键发送 Right Alt 和 Right Ctrl，한/영 和 한자 都能工作。因此在那里 Right Alt 和 Right Ctrl 不是普通的修饰键，听写改为用 `Alt + Space` 切换。

当你有多个键盘布局或输入法后，键盘指示器会出现在顶栏右侧。单击它可切换输入语言；日语会显示 あ 表示平假名。如果你还有多个键盘布局，右键单击指示器可循环切换那些布局。

要在日语字符选项之间选择，请切换到日语，输入一个词，例如 `nihongo`，然后按两次 `Space`。按 `Enter` 接受你的选择。

### 须知

- 即使你用 Dvorak、Colemak 或 AZERTY 输入 Latin 字母，Hangul、Zhuyin 和 Cangjie 的按键也会保持在标准位置。如果你的没有保持在标准位置，因为你是在旧版 Omarchy 上添加了 Hangul 或 Chewing，请在 _Setup > Keyboard > Input Methods_ 里取消选择并重新选择它，把它的按键移到那里。Omarchy 不会动你已经在用的输入引擎。
- `Ctrl + Space` 仍可供 Tmux 和 Herdr 使用，`Shift + CapsLock` 仍是组合键。
- `Super + I` 可以与你已经在用的任何 Fcitx 切换键一起工作，你的自定义切换键会被保留。你可以在 _Setup > Keyboard > Keybindings_ 里覆盖这个热键。
- Quick、Boshiamy 和 Array 与 Cangjie 在同一个软件包中，并会出现在 _Input Methods_ 选择器中。
- 输入法和组合键都运行在 [Fcitx5](https://fcitx-im.org/) 服务上，该服务已经在每个会话中运行。对于替代的引擎布局或按键，请用 `omarchy pkg add fcitx5-configtool` 安装它的设置工具，并从终端启动它。

### 从终端操作

`omarchy setup keyboard` 和 `omarchy setup input` 会打开与菜单相同的选择器。要直接添加一种语言，请使用 `omarchy setup input mozc`、`hangul`、`pinyin`、`chewing` 或 `cangjie5`。
