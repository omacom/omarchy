# 制作你自己的主题

你可以将自己的主题添加到 `~/.config/omarchy/themes`。只需复制一个现有主题作为基础（可在 `/usr/share/omarchy/themes` 中查看），然后随心所欲地进行调整。只要你的主题位于该文件夹中，它就会被列入主题选择菜单。

你主要需要调整的文件是 `colors.toml`。它定义了颜色集，随后会用这些颜色为终端（Foot/Alacritty/Ghostty/Kitty）、btop、Chrome 和其他 Chromium 浏览器、Hyprland、Neovim、Helix、VSCode、Obsidian、Qt 应用、键盘背光、输入法、屏幕共享选择器、应用图标、多个 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）以及整个 Omarchy shell（顶部栏、菜单、通知、OSD 和锁屏）生成配置。

你也可以使用自带的 Aether 应用程序来创建一个新主题，它提供了一个讨人喜欢的 GUI 界面，让你可以玩转颜色并搜索背景。只需在 `Super + Alt + Space` 上从应用网格启动它即可。

### 已安装的主题可以包含什么

你在 `~/.config/omarchy/themes` 中自己编写的主题可以包含任何你想要的内容——这是你的机器、你的文件，Omarchy 会应用其中的全部内容。

你使用 `omarchy theme install` 从他人的仓库安装的主题会保留所有与颜色相关的内容，并会丢失少数几个会在你的机器上运行代码的文件：任何 `.lua` 文件、终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`）以及 `vscode.json`。主题的 `hyprland.lua` 是你的合成器在登录时会运行的 Lua，终端配置指定了你的终端启动的程序，而 `vscode.json` 指定了要安装的 VSCode 扩展。安装他人的主题应当改变你的桌面外观，绝不应当改变它运行的内容。

其他所有内容仍会完全按照主题作者编写的样子工作——`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和预览都会被保留。只有被丢弃的内容会在你的机器上根据 `colors.toml` 重新生成。

Omarchy 通过主题内部是否拥有自己的 git 仓库来区分这两种情况，这正是 `omarchy theme install` 克隆时会留下的东西。所以你自己写的主题仍然归你所有，而你从互联网上拉下来的主题只保留颜色。

### 浅色模式

如果你正在制作浅色模式主题，请在 `colors.toml` 顶部设置 `mode = "light"`。然后它会自动与所有应用的浅色模式配对。（旧的做法是在主题根目录放一个名为 `light.mode` 的空文件，这种做法仍然有效。）

### 启动和登录屏幕

启动时要求输入驱动器密码的屏幕以及登录屏幕，会在主题的 `background` 上以其 `accent` 颜色绘制 Omarchy 标志，密码字段使用其 `foreground`，密码错误时使用 `red`。你不需要为它们额外提供任何东西：Omarchy 不再使用主题的 `unlock.png` 或 `preview-unlock.png`。在搭载 Apple Silicon 的 Mac 上，无论使用什么主题，驱动器密码屏幕都会保留 Omarchy 的默认外观。

### 为 Omarchy 未涵盖的应用设置主题

如果你使用的应用不在上述列表中，你可以用模板亲自教会 Omarchy 为它设置主题。在 `~/.config/omarchy/themed/` 中放一个文件，文件名以它生成的配置命名并加上 `.tpl` 扩展名，然后使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及调色板的其余部分作为占位符来编写配置。每次你切换主题时，该文件都会用该主题的颜色重新生成。

该文件夹中有一个注释非常完整的 `alacritty.toml.tpl.sample` 可供你复制——它列出了你可以使用的每一个变量，以及适用于那些希望颜色不带 `#` 或采用十进制 RGB 的应用的 `_strip` 和 `_rgb` 修饰符。你的模板优先于 Omarchy 自带的模板，因此你也可以用它来覆盖内置应用的主题设置方式。

### 分发你的主题

如果你想分发你的主题供他人使用，你需要将其放在一个公共 git 服务器上，例如 GitHub。然后人们就可以在 Omarchy 菜单中使用 _Install > Style > Theme_，通过该 URL 安装它。建议你遵循 `omarchy-[themename]-theme` 这一命名惯例，因为安装后主题会在主题选择菜单中正确显示为 `[themename]`。

剩下的那个 `[themename]` 会成为主题的目录名，因此它必须是一个 Omarchy 可以安全传递的名称：它必须以字母、数字或下划线开头，其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。大写字母会为你转换为小写，但其他任何字符——空格、引号、非英文字符——都会在安装时被拒绝，而不是被转换成目录名。因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都可以正常安装。

请记住，一旦主题从仓库安装，它所附带的任何 `.lua`、终端配置或 `vscode.json` 都会被丢弃，因此不要围绕这些东西来构建主题。

你可以通过向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送一个 pull request，将你的主题添加到[额外主题页面](https://omarchy.org/themes/)。
