# 制作你自己的主题

主题就是 `~/.config/omarchy/themes` 里的一个文件夹。它的核心是一个颜色文件 `colors.toml`，Omarchy 会用它为每个可设置主题的应用生成对应的配置。只要你的主题在这个文件夹里，它就会出现在主题选择菜单中。

制作主题有三种方式：

- **借助智能体。** 在智能体面板中选择 _Make something cool > Theme_，从应用启动器打开 Theme Studio，或者运行 `omarchy studio theme`，然后描述一种外观、一种氛围，或者一个地方。你的智能体工作时，Theme Studio 会把这个主题绘制成一个桌面。点击桌面可以查看没有窗口的壁纸，你也可以自己修改任何颜色或壁纸，满意时按下 _Apply theme_。
- **手动制作。** 复制一个现有主题作为基础（在 `/usr/share/omarchy/themes` 中查看），然后尽情调整到你喜欢的样子。
- **使用 Aether。** 附带的 Aether 应用让你通过一个讨人喜欢的 GUI 创建新主题，你可以摆弄颜色，还可以搜索背景。在 `Super + Alt + Space` 打开的应用网格中启动它。

### colors.toml 会为哪些应用设置主题

你必须调整的主要文件是 `colors.toml`。它定义了用于为以下应用生成配置的颜色集：

- 整个 Omarchy shell（顶栏、菜单、通知、OSD 和锁屏界面）以及 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 以及其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法和屏幕共享选择器
- 键盘背光
- 多个 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 浅色模式

如果你在制作浅色模式主题，请在 `colors.toml` 顶部设置 `mode = "light"`。然后它会自动与所有应用的浅色模式配对。（在主题根目录放一个名为 `light.mode` 的空文件也可以。）

### 启动和登录屏幕

启动时询问硬盘密码的屏幕以及登录屏幕，会在主题的 `background` 上用主题的 `accent` 颜色绘制 Omarchy 标志，密码字段使用 `foreground`，密码错误时使用 `red`。你不需要为它们额外提供任何东西，主题的 `unlock.png` 或 `preview-unlock.png` 也不会被使用。在 Apple Silicon Mac 上，无论使用什么主题，硬盘密码屏幕都会保留 Omarchy 的默认外观。

### 为 Omarchy 未覆盖的应用设置主题

如果你使用的应用不在上面的列表中，你可以用模板自己教会 Omarchy 为它设置主题。在 `~/.config/omarchy/themed/` 中放一个文件，文件名以它生成的配置命名，并加上 `.tpl` 扩展名，然后在配置中使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及调色板其余部分作为占位符。每当你切换主题时，这个文件都会用该主题的颜色重新生成。

那个文件夹里有一个带完整注释的 `alacritty.toml.tpl.sample` 可供复制参考。它列出了所有可用的变量，还有适用于想要不带 `#` 的颜色或十进制 RGB 颜色的应用的 `_strip` 和 `_rgb` 修饰符。你的模板优先于 Omarchy 自带的模板，因此你也可以用它来覆盖内置应用的主题设置方式。

### 发布你的主题

要分享你的主题，请把它放在公开的 git 服务器上，例如 GitHub。然后其他人就可以在 Omarchy 菜单（`Super + Space`）中使用 _Install > Style > Theme_，并通过那个 URL 安装它。

将仓库命名为 `omarchy-[themename]-theme`，安装后主题在主题选择菜单中就会正确显示为 `[themename]`。那个 `[themename]` 会成为主题的目录名，因此它有以下规则：

- 它必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会被自动转换为小写。
- 其他任何字符，例如空格、引号或非英文字符，都会在安装时被拒绝。

所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能正常安装。

你可以向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送一个 pull request，让你的主题被添加到[额外主题页面](https://omarchy.org/themes/)。

### 已安装的主题可以包含什么

安装别人的主题应该只改变你的桌面外观，永远不应该改变它运行什么。因此 Omarchy 会以不同方式对待这两类主题：

- **你自己编写的主题**，放在 `~/.config/omarchy/themes` 中，可以包含任何你喜欢的内容。这是你的机器和你的文件，Omarchy 会应用其中全部内容。
- **从别人的仓库安装的主题**，使用 `omarchy theme install` 安装，会保留所有与颜色有关的内容，并丢弃少数会在你的机器上运行代码的文件。

已安装主题中会被丢弃的内容，以及原因：

| 文件 | 为什么会被丢弃 |
| --- | --- |
| 任何 `.lua` 文件 | 主题的 `hyprland.lua` 是你的合成器在登录时会运行的 Lua 代码 |
| 终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 终端配置会指定你的终端启动的程序 |
| `vscode.json` | 它会指定要安装的 VSCode 扩展 |

其他所有内容仍然会完全按照主题作者编写的方式工作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和预览都会被保留。只有被丢弃的内容会在你的机器上根据 `colors.toml` 重新生成。因此，如果你要发布主题，不要围绕这些文件来构建它。

Omarchy 通过主题内部是否有自己的 git 仓库来区分这两类主题，这正是 `omarchy theme install` 在克隆时留下的东西。
