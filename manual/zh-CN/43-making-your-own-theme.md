# 打造你自己的主题

主题就是 `~/.config/omarchy/themes` 里的一个文件夹。它的核心是一个颜色文件 `colors.toml`，Omarchy 会用它为每个可换主题的应用生成配套配置。只要你的主题在这个文件夹里，它就会出现在主题选择菜单中。

制作主题有三种方式：

- **借助 agent。** 在 agents 面板中选择 _Vibe Studios > Theme_，从应用启动器打开 Theme Studio，或运行 `omarchy studio theme`，然后描述一种外观、一种氛围，或一个地方。Theme Studio 会在你的 agent 处理主题时，把主题绘制成桌面。点击桌面可查看没有窗口的壁纸，你也可以自己修改任何颜色或壁纸，满意后按下 _Apply theme_。
- **手动制作。** 复制一个现有主题作为基础（到 `/usr/share/omarchy/themes` 里找），然后随心调整。
- **使用 Aether。** 自带的 Aether 应用让你能用一个好看的 GUI 创建新主题，随意调整颜色并搜索背景。从 `Super + Alt + Space` 的应用网格启动它。

### colors.toml 能主题化哪些内容

你主要需要调整的文件是 `colors.toml`。它定义了用于生成以下内容配置的颜色集：

- 整个 Omarchy shell（顶栏、菜单、通知、OSD 和锁屏）以及 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法和屏幕共享选择器
- 键盘背光
- 几款 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 浅色模式

如果你要做浅色模式主题，在 `colors.toml` 顶部设置 `mode = "light"`。之后它会自动为所有应用配对浅色模式。（在主题根目录放一个名为 `light.mode` 的空文件也可以。）

### 启动和登录屏幕

启动时要求输入硬盘密码的屏幕和登录屏幕，会在主题的 `background` 上用主题的 `accent` 色绘制 Omarchy 标志，密码框使用 `foreground`，密码错误时使用 `red`。你不需要为它们额外提供任何东西，主题的 `unlock.png` 或 `preview-unlock.png` 也不会被使用。在 Apple Silicon Mac 上，无论用什么主题，硬盘密码屏幕都会保持 Omarchy 的默认外观。

### 为 Omarchy 未覆盖的应用换主题

如果你用的某个应用不在上面的列表里，你可以自己用模板教 Omarchy 为它换主题。在 `~/.config/omarchy/themed/` 里放一个文件，文件名以它生成的配置命名，再加上 `.tpl` 扩展名，然后用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及调色板其余部分作为占位符来编写配置。每次切换主题时，该文件都会用该主题的颜色重新生成。

那个文件夹里有一个注释齐全的 `alacritty.toml.tpl.sample` 可供复制参考。它列出了所有可用的变量，还有 `_strip` 和 `_rgb` 修饰符，供那些希望颜色不带 `#` 或使用十进制 RGB 的应用使用。你的模板优先于 Omarchy 自带的模板，所以你也可以用它来覆盖内置应用的主题方式。

### 分发你的主题

要分享你的主题，把它放到一个公开的 git 服务器上，比如 GitHub。然后别人就可以在 Omarchy 菜单（`Super + Space`）的 _Appearance > Theme > Install_ 中用那个 URL 安装它。

将仓库命名为 `omarchy-[themename]-theme`，安装后主题在主题选择菜单中就会正确地只显示为 `[themename]`。那个 `[themename]` 会成为主题的目录名，所以它有以下规则：

- 它必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会为你转换成小写。
- 其他任何字符，比如空格、引号或非英文字符，都会在安装时被拒绝。

所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能正常安装。

你可以通过向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送 pull request，让你的主题添加到[额外主题页面](https://omarchy.org/themes/)。

### 已安装主题可以包含什么

安装别人的主题应该只改变桌面的外观，永远不该改变它运行什么。因此 Omarchy 会区别对待这两种主题：

- **你自己编写的主题**，存放在 `~/.config/omarchy/themes` 中，可以包含任何你想要的内容。这是你的机器、你的文件，Omarchy 会应用其中的全部内容。
- **从别人的仓库用 `omarchy theme install` 安装的主题**会保留所有与颜色有关的内容，并丢掉少数会在你的机器上运行代码的文件。

从已安装主题中丢弃的内容及其原因：

| 文件 | 丢弃原因 |
| --- | --- |
| 任何 `.lua` 文件 | 主题的 `hyprland.lua` 是你的合成器在登录时会运行的 Lua |
| 终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 终端配置会指定你的终端要启动的程序 |
| `vscode.json` | 它会指定要安装的 VSCode 扩展 |

除非主题包含 `theme.toml`，否则其他一切都会完全按照主题作者编写的样子工作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和预览都会保留。只有被丢弃的部分会在你的机器上从 `colors.toml` 重新生成。所以如果你要分发主题，别围绕那些文件来构建。把同样的外观放进 `theme.toml` 里，这样每个安装它的人都能用。

Omarchy 通过主题内部是否有自己的 git 仓库来区分这两种主题，而这正是 `omarchy theme install` 克隆时留下的东西。

## 一个文件搞定整个主题

`theme.toml` 可以容纳一切：颜色、终端的透明程度、窗口的布局、间隙、圆角、阴影和动画、栏、菜单和面板、鼠标光标，以及 About 中的标志。然后旁边只放图片，旧文件会被忽略。它还可以同时容纳主题的浅色版本和深色版本：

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
