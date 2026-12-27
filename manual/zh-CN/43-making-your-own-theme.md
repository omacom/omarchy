# 制作你自己的主题

主题是 `~/.config/omarchy/themes` 中的一个文件夹。它的核心是一个颜色文件 `colors.toml`，Omarchy 会用它为每个受其主题控制的应用生成相匹配的配置。只要你的主题位于该文件夹中，它就会出现在主题选择菜单里。

制作主题有三种方式：

- **借助 agent。** 在 agents 面板中选择 _Vibe Studios > Theme_，从应用启动器打开 Theme Studio，或运行 `omarchy studio theme`，然后描述一种外观、一种氛围或一个地点。在你的 agent 处理主题时，Theme Studio 会将主题绘制为桌面。点击桌面可查看没有窗口的壁纸，你也可以自行更改任何颜色或壁纸，满意后按下 _Apply theme_。
- **手动制作。** 复制一个现有主题作为基础（请查看 `/usr/share/omarchy/themes`），然后随心所欲地调整。
- **使用 Aether。** 附带的 Aether 应用让你可以使用精美的 GUI 来尝试颜色并搜索背景。通过 `Super + Alt + Space` 从应用网格启动它。

### colors.toml 为哪些内容提供主题

你需要调整的主要文件是 `colors.toml`。它定义了用于生成以下内容配置的颜色集：

- 整个 Omarchy shell（顶部栏、菜单、通知、OSD 和锁屏）以及 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法和屏幕共享选择器
- 键盘背光
- 多个 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 浅色模式

如果你正在制作浅色模式主题，请在 `colors.toml` 顶部设置 `mode = "light"`。之后，它会自动为所有应用配对浅色模式。（在主题根目录中放入一个名为 `light.mode` 的空文件也可以。）

### 启动和登录屏幕

启动时要求输入驱动器密码的屏幕和登录屏幕，会以主题的 `accent` 颜色在 `background` 上绘制 Omarchy 标志，密码字段使用 `foreground`，密码错误时使用 `red`。你无需为它们额外提供任何内容，主题的 `unlock.png` 或 `preview-unlock.png` 也不会被使用。在 Apple Silicon Mac 上，无论使用什么主题，驱动器密码屏幕都会保留 Omarchy 的默认外观。

### 启动声音

主题可以在你登录时用声音迎接你。将一个约两秒长的 `startup.mp3`、`startup.ogg` 或 `startup.wav` 添加到主题根目录；超过两秒半的部分会被截断。启动声音默认关闭，直到你在 _Appearance > Sounds > Startup_ 下将其开启，那里还会播放当前主题的声音供你试听。如需再次试听，请运行 `omarchy theme startup sound play`。

### 为 Omarchy 未覆盖的应用提供主题

如果你使用的应用不在上面的列表中，你可以用模板自行教会 Omarchy 为它提供主题。将一个文件放入 `~/.config/omarchy/themed/`，文件名以它生成的配置命名并加上 `.tpl` 扩展名，然后使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及调色板中的其余颜色作为占位符来编写配置。每次切换主题时，该文件都会用该主题的颜色重新生成。

该文件夹中有一个带完整注释的 `alacritty.toml.tpl.sample` 可供复制。它列出了你可以使用的每个变量，以及适用于那些希望颜色不带 `#` 或使用十进制 RGB 的应用的 `_strip` 和 `_rgb` 修饰符。你的模板优先于 Omarchy 自带的模板，因此你也可以用它来覆盖内置应用的主题方式。

### 分发你的主题

要分享你的主题，请将其放到公共 git 服务器上，例如 GitHub。然后，其他人可以使用该 URL，通过 Omarchy 菜单（`Super + Space`）中的 _Appearance > Theme > Install_ 来安装它。

将仓库命名为 `omarchy-[themename]-theme`，安装后主题就会在主题选择菜单中正确地仅显示为 `[themename]`。该 `[themename]` 会成为主题的目录名，因此它有以下规则：

- 它必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会自动转换为小写。
- 任何其他字符，例如空格、引号或非英文字符，都会在安装时被拒绝。

因此，`omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都可以正常安装。

通过向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送 pull request，你可以将你的主题添加到[额外主题页面](https://omarchy.org/themes/)。

### 已安装主题可以包含什么

安装他人的主题应该改变桌面的外观，永远不应该改变它运行的内容。因此，Omarchy 会区别对待这两种主题：

- **你自己编写的主题**，位于 `~/.config/omarchy/themes` 中，可以包含任何你想要的内容。这是你的机器和你的文件，Omarchy 会应用其中的全部内容。
- **从他人仓库安装的主题**，使用 `omarchy theme install` 安装，会保留所有与颜色有关的内容，并丢弃少数会在你的机器上运行代码的文件。

已安装主题中会被丢弃的内容及其原因：

| 文件 | 丢弃原因 |
| --- | --- |
| 任何 `.lua` 文件 | 主题的 `hyprland.lua` 是你的合成器在登录时运行的 Lua |
| 终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 终端配置指定了终端启动时运行的程序 |
| `vscode.json` | 它指定了要安装的 VSCode 扩展 |

除非主题包含 `theme.toml`，否则其他所有内容仍会完全按照主题作者编写的方式工作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和预览都会被保留。只有被丢弃的内容会在你的机器上从 `colors.toml` 重新生成。因此，如果你要分发主题，不要围绕这些文件来构建。将相同的外观放入 `theme.toml` 中，这样每个安装它的人都能正常使用。

Omarchy 通过主题内部是否有自己的 git 仓库来区分这两种主题，这正是 `omarchy theme install` 在克隆时留下的内容。

## 用一个文件定义整个主题

一个 `theme.toml` 可以包含一切：颜色、终端的透明度、窗口的布局、间隙、圆角、阴影和动画、栏、菜单和面板、鼠标光标，以及 About 中的标志。然后，它旁边只放图片，旧文件会被忽略。它还可以同时包含主题的浅色和深色版本：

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
