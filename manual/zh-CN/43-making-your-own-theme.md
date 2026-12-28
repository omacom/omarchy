# 制作你自己的主题

主题是 `~/.config/omarchy/themes` 中的一个文件夹。它的核心是一个颜色文件 `colors.toml`，Omarchy 会用它为每个被纳入主题系统的应用生成配套配置。只要你的主题位于该文件夹中，它就会出现在主题选择菜单里。

有三种制作方法：

- **借助 agent。** 在 agents 面板中选择 _Vibe Studios > Theme_，从应用启动器打开 Theme Studio，或者运行 `omarchy studio theme`，然后描述一种外观、一种氛围或者一个地方。你的 agent 工作时，Theme Studio 会把主题绘制成桌面。点击桌面可以查看菜单和面板，再次点击则只显示壁纸，你可以亲自修改任何颜色或壁纸，满意后按下 _Apply theme_。勾选 _A full theme_，就能得到一个包含主题所能包含的一切的主题：浅色和深色、窗口圆角、间隙和边框、动画、半透明终端、菜单、光标和徽标。_In this theme_ 会显示一个主题已有什么，并补上它缺少的部分，这样简单的主题以后也能继续成长。
- **手动制作。** 复制一个现有主题作为基础（在 `/usr/share/omarchy/themes` 中查看），然后尽情调整到你满意为止。
- **使用 Aether。** 自带的 Aether 应用让你能通过一个精美的 GUI 来玩转颜色并搜索背景。在 `Super + Alt + Space` 打开的应用网格中启动它。

### colors.toml 负责配色的内容

你主要需要调整的文件是 `colors.toml`。它定义了一套颜色，用于生成以下内容的配置：

- 整个 Omarchy shell（顶栏、菜单、通知、OSD 和锁屏）以及 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 以及其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法和屏幕共享选择器
- 键盘背光
- 多个 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 浅色模式

如果你在制作浅色模式主题，请在 `colors.toml` 顶部设置 `mode = "light"`。之后它会自动与所有应用的浅色模式配对。（在主题根目录放一个名为 `light.mode` 的空文件也可以。）

### 启动和登录屏幕

启动时询问硬盘密码的屏幕和登录屏幕，会在主题的 `background` 上用主题的 `accent` 颜色绘制 Omarchy 徽标，密码框使用 `foreground`，密码错误时使用 `red`。你不需要为它们额外提供任何东西，但主题也可以提供：`splash/unlock.png` 会取代徽标的位置，`splash/shutdown.png` 则取代关机屏幕的图标。请把它们画成像素画，尺寸最多为 320 乘 200 像素，且最多使用 16 种颜色。更大的会被缩小到那个尺寸。放在 `colors.toml` 旁边的 `unlock.png` 或 `preview-unlock.png` 不会被使用。在 Apple Silicon Mac 上，无论主题是什么，硬盘密码屏幕都会保留 Omarchy 的默认外观。

### 启动声音

主题可以在你登录时用声音向你打招呼。把一个约两秒钟的 `startup.mp3`、`startup.ogg` 或 `startup.wav` 添加到主题根目录；超过两秒半的部分会被截断。启动声音默认关闭，直到你在 _Appearance > Sounds > Startup_ 下开启它，那里还会播放当前主题的声音让你试听。想再听一次，运行 `omarchy theme startup sound play`。

### 图标、光标、屏幕保护程序和字体

主题可以不止于颜色，还能自带以下每一项。它们会在你的主题启用时显示，而人们自己之前选定的内容会在切换到下一个主题时恢复：

- `icons/` 存放应用图标，布局方式和[图标集](39-themes.md)一样。
- `cursors/` 存放鼠标光标，布局方式和光标集一样。
- `screensaver/` 存放循环播放的 `screensaver.mp4`，或者一个供显卡绘制的 `screensaver.frag` 着色器。
- `fonts/` 存放用于栏、菜单和通知的字体。`family`（即字体名称）和 `file`（即它在文件夹中的文件）用来选定一个字体：对于带 `colors.toml` 的主题，在 `shell.toml` 的 `[font]` 下设置；对于带 `theme.toml` 的主题，在 `[shell.font]` 下设置，`theme.toml` 包含整个主题并取代 `colors.toml`。终端会保留人们自己选定的字体，除非 `theme.toml` 在 `[terminal]` 下设置了 `font`。

### 为 Omarchy 未覆盖的应用应用主题

如果你使用的应用不在上面的列表中，你可以用一个模板自己教会 Omarchy 为它应用主题。把一个文件放进 `~/.config/omarchy/themed/` 中，文件名以它生成的配置命名并加上 `.tpl` 扩展名，然后在配置中使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及调色板中的其他颜色作为占位符。每当你切换主题时，该文件都会用该主题的颜色重新生成。

那个文件夹中有一个注释完整的 `alacritty.toml.tpl.sample` 可供复制。它列出了你可以使用的每个变量，还列出了 `_strip` 和 `_rgb` 修饰符，供那些希望颜色不带 `#` 或者采用十进制 RGB 的应用使用。你的模板优先于 Omarchy 自带的模板，所以你也可以用这种方法来覆盖内置应用的主题方式。

### 分发你的主题

要分享你的主题，把它放到一个公开的 git 服务器上，比如 GitHub。然后人们可以在 Omarchy 菜单（`Super + Space`）中使用 _Appearance > Theme > Install_，并输入那个 URL 来安装它。

将仓库命名为 `omarchy-[themename]-theme`，安装后主题就会在主题选择菜单中正确地只显示为 `[themename]`。那个 `[themename]` 会成为主题的目录名，所以它有一些规则：

- 它必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会被自动为你转换为小写。
- 任何其他字符，比如空格、引号或非英文字符，都会在安装时被拒绝。

所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能顺利安装。

你可以通过向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送 pull request，把你的主题添加到[额外主题页面](https://omarchy.org/themes/)。

### 已安装的主题可以包含什么

安装别人的主题应该改变你的桌面外观，永远不应该改变它运行什么。因此，Omarchy 对这两类主题区别对待：

- **你自己写的主题**，位于 `~/.config/omarchy/themes` 中，可以包含任何你想要的东西。这是你的机器、你的文件，Omarchy 会应用其中全部内容。
- **从别人的仓库安装的主题**，通过 `omarchy theme install` 安装，会保留一切与颜色有关的内容，并丢弃那少数几个会在你的机器上运行代码的文件。

以下是一个已安装主题中会被丢弃的内容及其原因：

| 文件 | 丢弃原因 |
| --- | --- |
| 任何 `.lua` 文件 | 主题的 `hyprland.lua` 是你的合成器会在登录时运行的 Lua |
| 终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 终端配置会指定你的终端启动的程序 |
| `vscode.json` | 它会指定要安装的 VSCode 扩展 |

除非主题带有一个 `theme.toml`，否则其他一切都会完全按照主题作者写的那样运作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、预览，以及任何图标、光标、屏幕保护程序和字体都会全部保留。只有被丢弃的部分会在你的机器上从 `colors.toml` 重新生成。所以如果你要分发一个主题，不要围绕那些文件来构建它。而是把同样的外观放进 `theme.toml` 里，这样每个安装它的人都能用上。

Omarchy 通过主题内部是否有它自己的 git 仓库来区分这两类，这正是 `omarchy theme install` 在克隆时留下的东西。

## 一个文件装下整个主题

一个 `theme.toml` 可以装下一切：颜色、终端的透明程度、窗口的布局、间隙、圆角、阴影、动画、标题栏和图片边框、栏、菜单和面板、鼠标光标，以及 About 中的徽标。它还可以安排栏、dock 和桌面上的图标，而当你切换到另一个主题时，你自己的安排就会恢复。然后旁边只放图片，旧文件会被忽略。它还可以同时装下主题的浅色版本和深色版本：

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

使用 `omarchy theme mode light` 和 `omarchy theme mode dark` 在它们之间切换。[每个设置都列在这里](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
