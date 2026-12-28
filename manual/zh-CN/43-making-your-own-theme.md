# 打造你自己的主题

主题就是 `~/.config/omarchy/themes` 里的一个文件夹。它的核心是一个颜色文件 `colors.toml`，Omarchy 会把它转成每一个它主题化应用的匹配配置。只要你的主题在这个文件夹里，它就会出现在主题选择菜单中。

有三种制作方式：

- **借助 agent。** 在 agents 面板中选择 _Vibe Studios > Theme_，从应用启动器打开 Theme Studio，或者运行 `omarchy studio theme`，然后描述一种外观、一种氛围，或者一个地方。agent 工作时，Theme Studio 会把主题绘制成桌面。点击桌面可以查看菜单和面板，再点击一次就只看壁纸，你还可以亲手修改任意颜色或壁纸，满意后按下 _Apply theme_。勾选 _A full theme_，就能得到一个包含主题所能包含的一切的完整主题：浅色和深色、窗口圆角、间隙和边框、动画、半透明终端、菜单、光标和徽标。_In this theme_ 会显示一个主题已有什么，并补上它缺少的东西，所以一个简单的主题日后也能逐渐壮大。
- **手动制作。** 复制一个现有主题作为基础（到 `/usr/share/omarchy/themes` 里找），然后随心调整到你满意为止。
- **借助 Aether。** 随附的 Aether 应用让你用一个可爱的 GUI 来创建新主题，你可以玩转颜色并搜索背景。从应用网格中通过 `Super + Alt + Space` 启动它。

### colors.toml 主题化什么

你主要需要调整的文件是 `colors.toml`。它定义了颜色集，用来生成以下内容的配置：

- 整个 Omarchy shell（顶栏、菜单、通知、OSD 和锁屏）以及 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 以及其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法和屏幕共享选择器
- 键盘背光
- 多种 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 浅色模式

如果你在制作浅色模式主题，请在 `colors.toml` 顶部设置 `mode = "light"`。这样它就会自动与所有应用的浅色模式配对。（在主题根目录放一个名为 `light.mode` 的空文件也行。）

### 启动和登录屏幕

开机时要求输入磁盘密码的屏幕以及登录屏幕，会在主题的 `background` 上以主题的 `accent` 颜色绘制 Omarchy 徽标，密码框使用 `foreground`，密码错误时使用 `red`。它们不需要你额外提供任何东西，但主题可以这么做：`splash/unlock.png` 会取代徽标，`splash/shutdown.png` 会取代关机屏幕的图标。把它们画成最大 320 x 200 像素、16 色的像素画。更大的会被缩小到那个尺寸。放在 `colors.toml` 旁边的 `unlock.png` 或 `preview-unlock.png` 不会被使用。在 Apple Silicon Mac 上，无论什么主题，磁盘密码屏幕都会保留 Omarchy 的默认外观。

### 启动声音

主题可以在你登录时用一段声音迎接你。往主题根目录添加一个约两秒长的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；超过两秒半的部分会被切掉。启动声音默认关闭，直到你在 _Appearance > Sounds > Startup_ 下将其开启，那里还会播放当前主题的声音让你先听听看。想再听一次，就运行 `omarchy theme startup sound play`。

### 图标、光标、屏保和字体

主题可以超越颜色，自带下面每一样东西。它们只在你的主题启用时显示，人们自己挑选的东西会在下一个主题时回来：

- `icons/` 保存应用图标，其布局和[图标集](39-themes.md)一样。
- `cursors/` 保存鼠标光标，其布局和光标集一样。
- `screensaver/` 保存一个循环播放的 `screensaver.mp4`，或者一个由显卡绘制的 `screensaver.frag` 着色器。
- `fonts/` 保存用于栏、菜单和通知的字体。`family` 是字体的名称，`file` 是它在文件夹中的文件，二者用来选定一种字体：对于带 `colors.toml` 的主题，写在 `shell.toml` 的 `[font]` 下；对于带 `theme.toml` 的主题，写在 `[shell.font]` 下，`theme.toml` 保存整个主题并取代 `colors.toml`。终端会保留人们自己挑选的字体。

### 为 Omarchy 没有覆盖的应用做主题化

如果你使用的应用不在上面的列表里，你可以用模板自己教会 Omarchy 主题化它。往 `~/.config/omarchy/themed/` 放一个文件，文件名取自它会生成的配置再加上 `.tpl` 扩展名，然后用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及调色板的其余部分作为占位符来编写配置。每当你切换主题时，该文件都会用那个主题的颜色重新生成。

那个文件夹里有一个带完整注释的 `alacritty.toml.tpl.sample` 可以抄。它列出了所有可用的变量，还有 `_strip` 和 `_rgb` 修饰符，供那些希望颜色不带 `#` 或采用十进制 RGB 的应用使用。你的模板优先于 Omarchy 自带的模板，所以你也可以用这个方法来覆盖内置应用的主题化方式。

### 发布你的主题

要分享你的主题，把它放到一个公共 git 服务器上，比如 GitHub。然后人们就可以在 Omarchy 菜单（`Super + Space`）中通过 _Appearance > Theme > Install_ 用那个 URL 来安装它。

把仓库命名为 `omarchy-[themename]-theme`，安装后主题就会在主题选择菜单中正确地只显示为 `[themename]`。那个 `[themename]` 会变成主题的目录名，所以它有这些规则：

- 它必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会被为你转成小写。
- 其他任何东西，比如空格、引号或非英文字符，都会在安装时被拒绝。

所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能顺利安装。

你可以通过向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送 pull request，把你的主题添加到[额外主题页面](https://omarchy.org/themes/)。

### 已安装主题能包含什么

安装别人的主题应该改变你的桌面外观，永远不应该改变它运行什么。所以 Omarchy 对两类主题区别对待：

- **你自己写的主题**在 `~/.config/omarchy/themes` 里，可以包含任何你想要的东西。这是你的机器和你的文件，Omarchy 会把它们全部应用。
- **从别人的仓库安装的主题**通过 `omarchy theme install` 安装，会保留所有与颜色有关的东西，并丢弃少数几个会在你的机器上运行代码的文件。

从已安装主题中被丢弃的东西，以及原因：

| 文件 | 为什么会被丢弃 |
| --- | --- |
| 任何 `.lua` 文件 | 主题的 `hyprland.lua` 是合成器在登录时会运行的 Lua 代码 |
| 终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 终端配置指定了你的终端会启动的程序 |
| `vscode.json` | 它指定了要安装的 VSCode 扩展 |

除非主题带有 `theme.toml`，否则其他一切都会完全按主题作者所写的那样工作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、预览，以及任何图标、光标、屏保和字体都会全部保留。只有被丢弃的东西才会在你的机器上根据 `colors.toml` 重新生成。所以如果你要发布主题，不要围绕那些文件来构建它。把相同的外观写到 `theme.toml` 里，这样每一个安装它的人都能用。

Omarchy 靠看主题内部是否有它自己的 git 仓库来区分这两类，那就是 `omarchy theme install` 克隆时留下来的东西。

## 一个文件装下整个主题

一个 `theme.toml` 可以装下全部东西：颜色、终端的透明程度、窗口布局、间隙、圆角、阴影、动画、标题栏和图片框、栏、菜单和面板、鼠标光标，以及 About 中的徽标。然后只有图片放在它旁边，旧文件会被忽略。它也可以包含主题的一个浅色版本和一个深色版本：

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

用 `omarchy theme mode light` 和 `omarchy theme mode dark` 在它们之间切换。[所有设置都列在这里](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
