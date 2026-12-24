# 键盘、鼠标、触控板

键盘布局和输入语言从 Omarchy 菜单（`Super + Space`）中选择，位于 _Setup > Keyboard_ 下。更细致的设置，比如按键重复速度、指针灵敏度、自然滚动和触控板手势，则在 _Setup > Hardware > Input_ 下设置，它会在你的编辑器中打开输入设置。你在那里设置的任何内容都会替换 Omarchy 的默认设置。

## 键盘布局

在 _Setup > Keyboard > Layouts_ 下选择你打字时使用的布局，例如 English 和 French。可选项与安装程序提供的相同。如果有多个布局，按 `Super + I` 循环向前切换，按 `Super + Shift + I` 反向切换，或者使用顶部栏右侧出现的键盘指示器。

## 调整键盘、鼠标和触控板

Hyprland 让你可以非常细致地配置所有输入设备。你可以把键盘重复速度改得快得离谱，也可以让触控板使用自然滚动。下面是你可以在 _Setup > Hardware > Input_ 下填写的示例：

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

你可以前往 Hyprland wiki [查看所有输入选项](https://wiki.hypr.land/Configuring/Basics/Variables/#input)。

### 组合键

CapsLock 的作用是普通的大写锁定键，而 `Shift + CapsLock` 是组合键，也就是启动[快速表情符号](10-hotkeys.md#quick-emojis)和[其他补全](10-hotkeys.md#quick-completions)的按键。如果你更想把组合键放在别处，请替换 `kb_options` 中的 `omarchy:shift_caps_compose`。例如，下面这段将组合键移到 Right Alt：

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### 将 Alt 用作 Super

在某些键盘上，把 Windows 或 Cmd 键用作 Super 并不方便。你可以用以下更改把它与 Alt 互换：

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### 功能键

笔记本电脑键盘的顶行默认发送媒体键（音量、亮度等等），按住 `Fn` 则得到 F1-F12。`Fn + Esc` 会将它锁定为相反的方式，直到你再次按下该组合键。

大多数键盘会自行记住该锁定状态。ASUS 笔记本电脑和 Apple 风格的键盘则将其交给 Linux，因此每次开机都会从媒体键开始。如果你想让它们改为从 F1-F12 开始，请运行 `omarchy device keyboard toprow fnkeys`（运行 `omarchy device keyboard toprow mediakeys` 则改回去）。在某些笔记本电脑上，它会在重启后生效。Apple Silicon Mac 保留自己的设置。

## 触控板手势

在触控板上滑动即可在桌面中移动：

| 手势 | 操作 |
| --- | --- |
| 三指向左 / 向右 | 上一个 / 下一个工作区，包括空工作区 |
| 三指向上 | 切换 AI 控制台 |
| 三指向下 | 打开 Omarchy 菜单 |
| 四指向左 / 向右 | 将当前窗口移到上一个 / 下一个工作区 |
| 四指向下 | 切换全屏 |

要更改其中一个手势，请先在 _Setup > Hardware > Input_ 下将其取消设置，然后再添加你自己的[触控板手势](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/)，因为 Hyprland 不会接受两个相同手指数和方向的手势：

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

要关闭 Omarchy 的所有手势，请在 `~/.config/hypr/hyprland.lua` 顶部附近、在 Omarchy 的默认设置加载之前设置 `omarchy_default_gestures = false`。

在配备触觉触控板的 Dell XPS 笔记本电脑上，你也可以在 _Trigger > Hardware > Touchpad Haptics_ 下将点击强度设置为 low、mid 或 high。

## 输入中文、日语和韩语

这些语言通过输入法输入：你在普通键盘上输入发音或笔画，输入法会把它们转换成字符。Omarchy 会为你设置好输入法，并让每种语言使用相同的切换热键。

### 设置

安装时，当安装程序询问你的键盘时，请选择 Japanese、Korean、Chinese (Simplified, Pinyin)、Taiwan (Zhuyin) 或 Hong Kong (Cangjie)。Omarchy 会自动配置键盘和匹配的输入法，包括在离线首次启动设置期间。

| 安装程序选项 | 输入法 |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc，搭配 US 键盘布局 |
| Korean | 标准两套式 Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing，采用其标准 Zhuyin 排列 |
| Hong Kong (Cangjie) | Cangjie，采用 Hong Kong 字形 |

安装后，在 _Setup > Keyboard > Input Methods_ 下添加或删除输入法。与 _Layouts_ 一样，选择器会在 Omarchy 菜单中打开，并勾选你当前的选择。点击或按 `Enter` 可切换某个选项，每次更改都会立即生效。取消选择某个输入法会将它从循环中移除，但不会卸载它，键盘布局仍然可用。

选择输入语言不会更改桌面语言。反过来，在 _Setup > Region > Language_ 下选择 Japanese、Korean 或 Chinese 时，如果你还没有输入法，它会添加相应的输入法。

### 输入时切换

输入以 Latin 模式开始。

| 按键 | 作用 |
| --- | --- |
| `Super + I` | 循环切换到下一个输入法或键盘布局 |
| `Super + Shift + I` | 反向循环切换，因此在配置了三个时，你可以在相邻的两个之间移动 |
| 单独轻点 `Shift` | 暂时从 Pinyin 等输入法中退出到 Latin 字母，再次轻点则切回来，就像 Sogou、Microsoft Pinyin 和 macOS 的工作方式一样。`Shift` 加字母仍然输入大写字母。 |
| 全角/半角（Japanese 键盘） | 切换 Japanese 输入 |
| 変換 / 無変換（Japanese 键盘） | 开启 / 关闭 Japanese 输入 |
| 한/영（Korean） | 开启和关闭 Hangul |
| 한자（Korean） | 转换为 Hanja |

对于 Korean，无论你的键盘有专用键，还是像许多笔记本电脑那样为这些键发送 Right Alt 和 Right Ctrl，한/영 和 한자 都能工作。因此在那里 Right Alt 和 Right Ctrl 不是普通的修饰键，改用 `Alt + Space` 切换听写。

当你有多个键盘布局或输入法时，键盘指示器会出现在顶部栏右侧。点击它可切换输入语言；Japanese 以 あ 表示平假名。如果你还有多个键盘布局，右键点击该指示器可循环切换那些布局。

要从 Japanese 字符选项中选择，请切换到 Japanese，输入例如 `nihongo` 这样的词，然后按两次 `Space`。按 `Enter` 确认你的选择。

### 须知

- 即使你使用 Dvorak、Colemak 或 AZERTY 输入 Latin 字母，Hangul、Zhuyin 和 Cangjie 按键仍保持在标准位置。如果你的并非如此，因为你是在旧版 Omarchy 上添加的 Hangul 或 Chewing，请在 _Setup > Keyboard > Input Methods_ 下取消选择并重新选择它，将其按键移到那里。你已经在用某个引擎输入时，Omarchy 不会动它。
- `Ctrl + Space` 仍可供 Tmux 和 Herdr 使用，`Shift + CapsLock` 仍是组合键。
- `Super + I` 会与你已经使用的任何 Fcitx 切换键一起工作，你的自定义切换键会被保留。你可以在 _Setup > Keyboard > Keybindings_ 下覆盖该热键。
- Quick、Boshiamy 和 Array 与 Cangjie 在同一个软件包中，并会出现在 _Input Methods_ 选择器中。
- 输入法和组合键都运行在每个会话中已经运行的 [Fcitx5](https://fcitx-im.org/) 服务上。要使用其他引擎布局或按键，请使用 `omarchy pkg add fcitx5-configtool` 安装其设置工具，并从终端启动它。

### 从终端操作

`omarchy setup keyboard` 和 `omarchy setup input` 会打开与菜单相同的选择器。要直接添加一种语言，请使用 `omarchy setup input mozc`、`hangul`、`pinyin`、`chewing` 或 `cangjie5`。
