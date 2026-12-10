# 制作你自己的主题

主题是 `~/.config/omarchy/themes` 中的一个文件夹。它的核心是一个颜色文件 `colors.toml`，Omarchy 会将其转化为它所主题化的每个应用的匹配配置。只要你的主题位于该文件夹内，它就会包含在主题选择菜单中。

有两种制作方式：

- **手动制作。** 复制一个现有主题作为基础（在 `/usr/share/omarchy/themes` 中查看），然后随心调整。
- **使用 Aether。** 附带的 Aether 应用让你可以使用一个可爱的 GUI 来创建新主题，尝试各种颜色并搜索背景。从应用网格通过 `Super + Alt + Space` 启动它。

### `colors.toml` 会主题化哪些内容

你必须调整的主要文件是 `colors.toml`。它定义了用于生成以下配置的颜色集：

- 整个 Omarchy shell（顶栏、菜单、通知、OSD 和锁屏）以及 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法和屏幕共享选择器
- 键盘背光
- 多个 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 浅色模式

如果你正在制作浅色模式主题，在你的 `colors.toml` 顶部设置 `mode = "light"`。然后它会自动与所有应用的浅色模式配对。（在主题根目录放一个名为 `light.mode` 的空文件也可以。）

### 启动和登录屏幕

启动时要求输入驱动器密码的屏幕以及登录屏幕，会以你主题的 `accent` 颜色在其 `background` 上绘制 Omarchy 标志，密码字段使用其 `foreground`，密码错误时使用 `red`。你不需要为它们额外提供任何东西，主题的 `unlock.png` 或 `preview-unlock.png` 也不会被使用。在 Apple Silicon Mac 上，无论使用什么主题，驱动器密码屏幕都会保持 Omarchy 的默认外观。

### 为 Omarchy 未涵盖的应用设置主题

如果你使用的应用不在上面的列表中，你可以用模板亲自教 Omarchy 为它设置主题。在 `~/.config/omarchy/themed/` 中放一个文件，文件名以它生成的配置文件命名并加上 `.tpl` 扩展名，然后使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及调色板其余颜色作为占位符来编写配置。每次你切换主题时，该文件都会用该主题的颜色重新生成。

该文件夹中有一个带完整注释的 `alacritty.toml.tpl.sample` 可供复制。它列出了你可以使用的每个变量，以及 `_strip` 和 `_rgb` 修饰符，供那些希望颜色不带 `#` 或以十进制 RGB 表示的应用使用。你的模板优先于 Omarchy 自带的模板，因此你也可以用它来覆盖内置应用的主题化方式。

### 分发你的主题

要分享你的主题，将它放到公共 git 服务器上，比如 GitHub。然后人们就可以在 Omarchy 菜单（`Super + Space`）中使用 _安装 > 样式 > 主题_ 并提供该 URL 来安装它。

将仓库命名为 `omarchy-[themename]-theme`，安装后该主题在主题选择菜单中会正确显示为纯粹的 `[themename]`。该 `[themename]` 会成为主题的目录名，因此它有如下规则：

- 它必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会为你自动转为小写。
- 任何其他字符，比如空格、引号或非英语字符，都会在安装时被拒绝。

因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能顺利安装。

你可以通过向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送 pull request，让你的主题添加到[额外主题页面](https://omarchy.org/themes/)。

### 已安装的主题可以包含什么

安装他人的主题应该改变你的桌面外观，绝不改变它运行的内容。因此 Omarchy 以不同方式对待这两种主题：

- **你自己编写的主题**，位于 `~/.config/omarchy/themes` 中，可以包含任何你想要的内容。这是你的机器和你的文件，Omarchy 会应用其中的全部内容。
- **从他人仓库安装的主题**，使用 `omarchy theme install` 安装，会保留所有与颜色相关的内容，并丢弃那少数几个会在你机器上运行代码的文件。

已安装主题中会被丢弃的内容及其原因：

| 文件 | 被丢弃的原因 |
| --- | --- |
| 任何 `.lua` 文件 | 主题的 `hyprland.lua` 是你的合成器在登录时运行的 Lua |
| 终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 终端配置指定了你的终端启动的程序 |
| `vscode.json` | 它指定了要安装的 VSCode 扩展 |

其他一切仍然完全按照主题作者编写的方式工作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和预览都会被保留。只有被丢弃的内容才会在你的机器上从 `colors.toml` 重新生成。因此，如果你要分发主题，不要围绕这些文件来构建它。

Omarchy 通过主题内部是否有自己的 git 仓库来区分这两种主题，这正是 `omarchy theme install` 在克隆时留下的东西。
