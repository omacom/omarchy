# 打造你自己的主题

主题就是 `~/.config/omarchy/themes` 里的一个文件夹。它的核心是一个颜色文件 `colors.toml`，Omarchy 会用它为每个受主题影响的应用生成匹配的配置。只要你的主题位于那个文件夹里，它就会出现在主题选择菜单中。

制作主题有三种方式：

- **使用 agent。** 在 agents 面板中选择 _Vibe Studios > Theme_，从应用启动器打开 Theme Studio，或运行 `omarchy studio theme`，然后描述一种外观、一种氛围，或一个地点。你的 agent 制作主题时，Theme Studio 会把主题绘制成桌面。点击桌面可以查看菜单和面板，再次点击则只显示壁纸，你还可以自行更改任意颜色或壁纸，满意时按 _Apply theme_。勾选 _A full theme_ 可以得到一个包含主题所能容纳的一切的完整主题：浅色和深色、窗口圆角、间隙和边框、动画、半透明终端、菜单、光标和徽标。_In this theme_ 显示主题已经拥有什么，并添加它所缺少的内容，这样一个简单的主题日后也能逐渐丰富起来。
- **手动制作。** 以一个现有主题为基础进行复制（请到 `/usr/share/omarchy/themes` 中查看），然后尽情调整到你满意为止。
- **使用 Aether。** 随附的 Aether 应用让你能用一个好看的 GUI 创建新主题，尝试各种颜色并搜索背景。从应用网格中通过 `Super + Alt + Space` 启动它。

### colors.toml 能主题化哪些内容

你主要需要调整的文件是 `colors.toml`。它定义了颜色集，用来为以下内容生成配置：

- 整个 Omarchy shell（顶栏、菜单、通知、OSD 和锁屏界面）和 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法和屏幕共享选择器
- 键盘背光
- 若干 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 浅色模式

如果你在制作浅色模式主题，请在 `colors.toml` 顶部设置 `mode = "light"`。然后它会自动与所有应用的浅色模式配对。（在主题根目录放一个名为 `light.mode` 的空文件也同样有效。）

### 启动和登录屏幕

启动时要求输入磁盘密码的屏幕，以及登录屏幕，都会在主题的 `background` 上以主题的 `accent` 颜色绘制 Omarchy 徽标，密码字段使用其 `foreground`，密码错误时则使用 `red`。你不需要为它们额外提供任何东西，但主题可以这么做：`splash/unlock.png` 会代替徽标，`splash/shutdown.png` 会代替关机屏幕的图标。请把它们绘制成最高 320 x 200 像素、16 色的像素画。更大的图片会被缩小到那个尺寸。放在 `colors.toml` 旁边的 `unlock.png` 或 `preview-unlock.png` 不会被使用。在 Apple Silicon Mac 上，无论使用什么主题，磁盘密码屏幕都会保持 Omarchy 的默认外观。

### 启动音效

主题可以在你登录时用声音向你打招呼。把一个约两秒钟的 `startup.mp3`、`startup.ogg` 或 `startup.wav` 添加到主题根目录；超过两秒半的部分会被截断。启动音效默认关闭，直到你在 _Appearance > Sounds > Startup_ 下将其开启；那里还会播放当前主题的音效，让你能听到它。想再听一次，请运行 `omarchy theme startup sound play`。

### 图标、光标、屏幕保护程序和字体

主题可以超越颜色，还自带其中的每一种。它们会在你的主题启用期间显示，而人们自己选择的内容会在下一个主题中回来：

- `icons/` 存放应用图标，其布局和[图标集](39-themes.md)一样。
- `cursors/` 存放鼠标光标，其布局和光标集一样。
- `screensaver/` 存放循环播放的 `screensaver.mp4`，或一个供显卡绘制的 `screensaver.frag` 着色器。
- `fonts/` 存放用于顶栏、菜单和通知的字体。`family`（字体名称）和 `file`（文件夹中的字体文件）用于选取一个字体：对于带 `colors.toml` 的主题，请在 `shell.toml` 的 `[font]` 下设置；对于带 `theme.toml` 的主题，请在 `[shell.font]` 下设置，`theme.toml` 包含整个主题，并取代 `colors.toml`。终端会保留人们自己选择的字体，除非 `theme.toml` 在 `[terminal]` 下有 `font`。

### 为 Omarchy 未覆盖的应用设置主题

如果你使用的应用不在上面的列表中，你可以用模板自己教会 Omarchy 为它设置主题。把文件放到 `~/.config/omarchy/themed/` 中，以它所生成的配置命名，并加上 `.tpl` 扩展名，然后用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及调色板中的其他颜色作为占位符来编写配置。每当你切换主题时，该文件都会用那个主题的颜色重新生成。

那个文件夹里有一个带完整注释的 `alacritty.toml.tpl.sample` 可供复制。它列出了所有可用的变量，以及 `_strip` 和 `_rgb` 修饰符，适用于那些希望颜色不带 `#` 或以十进制 RGB 表示的应用。你的模板优先于 Omarchy 自带的模板，因此你也可以用它来覆盖内置应用的主题生成方式。

### 分发你的主题

要分享你的主题，请把它放到一个公开的 git 服务器上，比如 GitHub。然后人们就可以在 Omarchy 菜单（`Super + Space`）中通过 _Appearance > Theme > Install_ 使用那个 URL 安装它。

把仓库命名为 `omarchy-[themename]-theme`，安装后主题就会在主题选择菜单中正确显示为 `[themename]`。这个 `[themename]` 会成为主题的目录名，因此它有一些规则：

- 它必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会被自动转换为小写。
- 其他任何内容，比如空格、引号或非英文字符，都会在安装时被拒绝。

因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都可以顺利安装。

你可以通过向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送 pull request，把你的主题添加到[额外主题页面](https://omarchy.org/themes/)。

### 已安装的主题可以包含什么

安装别人的主题应该只改变桌面的外观，永远不应该改变它运行什么。因此 Omarchy 会区别对待这两种主题：

- **你自己编写的主题**位于 `~/.config/omarchy/themes`，可以包含你想要的任何内容。这是你的机器和你的文件，Omarchy 会应用其中的全部内容。
- **从别人仓库安装的主题**使用 `omarchy theme install` 时，会保留所有与颜色有关的内容，并失去少数几个会在你的机器上运行代码的文件。

已安装的主题会丢弃什么，以及为什么：

| 文件 | 被丢弃的原因 |
| --- | --- |
| 任何 `.lua` 文件 | 主题的 `hyprland.lua` 是合成器在登录时会运行的 Lua |
| 终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 终端配置指定了终端启动时要运行的程序 |
| `vscode.json` | 它指定了要安装的 VSCode 扩展 |

除非主题带有 `theme.toml`，否则其他所有内容都依然完全按照主题作者编写的样子工作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、预览图，以及所有图标、光标、屏幕保护程序和字体都会保留。只有被丢弃的内容会在你的机器上根据 `colors.toml` 重新生成。因此，如果你正在分发一个主题，不要围绕那些文件来构建它。相反，把同样的外观放到 `theme.toml` 中，这样它们对所有安装它的人都能正常工作。

Omarchy 通过主题内部是否有它自己的 git 仓库来区分这两种情况，而那正是 `omarchy theme install` 在克隆时留下的东西。

## 一个文件装下整个主题

一个 `theme.toml` 可以容纳一切：颜色、终端的透明程度、窗口的布局、间隙、圆角、阴影、动画、标题栏和图片边框、顶栏、菜单和面板、鼠标光标，以及 About 中的徽标。这样它的旁边就只需放图片，旧文件也会被忽略。它还可以同时包含主题的浅色版本和深色版本：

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
