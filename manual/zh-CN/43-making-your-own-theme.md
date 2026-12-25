# 制作你自己的主题

主题是 `~/.config/omarchy/themes` 中的一个文件夹。它的核心是一个颜色文件 `colors.toml`，Omarchy 会用它为它所主题化的每个应用生成相匹配的配置。只要你的主题位于那个文件夹中，它就会出现在主题选择菜单里。

制作主题有三种方法：

- **使用 agent。** 在 agents 面板中选择 _Make something cool > Theme_，从应用启动器打开 Theme Studio，或者运行 `omarchy studio theme`，然后描述一种外观、一种氛围，或者一个地方。Theme Studio 会在你的 agent 处理主题时，把主题绘制成一个桌面。点击桌面可以查看没有窗口的壁纸，你也可以自己更改任何颜色或壁纸，满意时按下 _Apply theme_。
- **手动制作。** 复制一个现有的主题作为基础（可以在 `/usr/share/omarchy/themes` 中查看），然后尽情调整到你喜欢为止。
- **使用 Aether。** 附带的 Aether 应用让你可以使用一个漂亮的 GUI 来创建新主题，调整颜色并搜索背景。从 `Super + Alt + Space` 打开的应用网格中启动它。

### colors.toml 会为哪些应用生成主题

你需要调整的主要文件是 `colors.toml`。它定义了用于生成以下配置的颜色集：

- 整个 Omarchy shell（顶栏、菜单、通知、OSD 和锁屏）以及 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法和屏幕共享选择器
- 键盘背光
- 几款 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 浅色模式

如果你正在制作浅色模式主题，请在 `colors.toml` 的顶部设置 `mode = "light"`。然后它会自动与所有应用的浅色模式配对。（在主题的根目录放一个名为 `light.mode` 的空文件也可以。）

### 启动和登录屏幕

启动时询问驱动器密码的屏幕以及登录屏幕，会在 `background` 上以你主题的 `accent` 颜色绘制 Omarchy 标志，密码字段使用 `foreground`，密码错误时使用 `red`。你不需要为它们额外提供任何东西，主题的 `unlock.png` 或 `preview-unlock.png` 也不会被使用。在 Apple Silicon Mac 上，无论使用什么主题，驱动器密码屏幕都会保持 Omarchy 的默认外观。

### 为 Omarchy 未覆盖的应用设置主题

如果你使用的应用不在上面的列表中，你可以使用模板来教会 Omarchy 自己为它生成主题。将一个文件放在 `~/.config/omarchy/themed/` 中，按它生成的配置文件命名，再加上 `.tpl` 扩展名，然后使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及调色板的其他项作为占位符来编写配置。每次切换主题时，该文件都会用那个主题的颜色重新生成。

那个文件夹中有一个带有完整注释的 `alacritty.toml.tpl.sample`，你可以以它为模板进行复制。它列出了所有可用的变量，以及适用于那些希望颜色不带 `#` 或使用十进制 RGB 的应用的 `_strip` 和 `_rgb` 修饰符。你的模板优先于 Omarchy 自带的模板，因此你也可以用它来覆盖内置应用的主题生成方式。

### 分发你的主题

要分享你的主题，请把它放在公共 git 服务器上，比如 GitHub。然后其他人可以使用该 URL，通过 Omarchy 菜单（`Super + Space`）中的 _Appearance > Theme > Install_ 来安装它。

将仓库命名为 `omarchy-[themename]-theme`，安装后该主题在主题选择菜单中就会正确地只显示为 `[themename]`。那个 `[themename]` 会成为主题的目录名，因此有以下规则：

- 它必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会为你转换成小写字母。
- 其他任何字符，如空格、引号或非英文字符，都会在安装时被拒绝。

因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都可以顺利安装。

你可以通过向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送 pull request，将你的主题添加到[额外的主题页面](https://omarchy.org/themes/)。

### 已安装的主题可以包含什么

安装别人的主题应该只改变你桌面的外观，而永远不要改变它运行什么。因此 Omarchy 会对这两种主题区别对待：

- **你自己在 `~/.config/omarchy/themes` 中编写的主题**可以包含任何你喜欢的内容。这是你的机器，也是你的文件，Omarchy 会应用其中的全部内容。
- **使用 `omarchy theme install` 从别人的仓库安装的主题**会保留所有与颜色有关的内容，而去掉少数会在你的机器上运行代码的文件。

已安装主题中会被去掉的文件及其原因：

| 文件 | 删除原因 |
| --- | --- |
| 任何 `.lua` 文件 | 主题的 `hyprland.lua` 是你的合成器在登录时运行的 Lua |
| 终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 终端配置指定了你的终端要启动的程序 |
| `vscode.json` | 它指定了要安装的 VSCode 扩展 |

其他所有内容都依然会完全按主题作者所写的那样工作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和预览都会被保留。只有被去掉的文件才会在你的机器上根据 `colors.toml` 重新生成。因此，如果你要分发主题，不要围绕那些文件来构建它。

Omarchy 通过检查主题内部是否有它自己的 git 仓库来区分这两种主题，这正是 `omarchy theme install` 克隆时所留下的东西。
