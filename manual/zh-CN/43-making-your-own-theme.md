# 制作你自己的主题

主题就是 `~/.config/omarchy/themes` 中的一个文件夹。它的核心是一个颜色文件 `colors.toml`，Omarchy 会用它为它负责配色的每个应用生成相匹配的配置。只要你的主题放在那个文件夹里，它就会出现在主题选择菜单中。

制作主题有三种方式：

- **借助 agent。** 在 agents 面板中选择 _Vibe Studios > Theme_，从应用启动器打开 Theme Studio，或者运行 `omarchy studio theme`，然后描述一种外观、一种氛围，或者一个地方。你的 agent 处理主题时，Theme Studio 会把主题绘制成桌面。点击桌面即可查看没有窗口遮挡的壁纸，你也可以自己修改任意颜色或壁纸，满意后按 _Apply theme_。
- **手动制作。** 复制一个现有主题作为基础（去 `/usr/share/omarchy/themes` 里找），然后随心所欲地调整。
- **使用 Aether。** 自带的 Aether 应用让你能用一个好看的 GUI 来摆弄颜色、搜索背景，从而创建新主题。用 `Super + Alt + Space` 从应用网格启动它。

### colors.toml 的配色对象

你主要需要调整的文件是 `colors.toml`。它定义了用来生成以下对象配置的颜色集：

- 整个 Omarchy shell（顶栏、菜单、通知、OSD 和锁屏）和 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法和屏幕共享选择器
- 键盘背光
- 几个 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 浅色模式

如果你要做浅色模式主题，就在 `colors.toml` 顶部设置 `mode = "light"`。这样它就会自动为所有应用配上浅色模式。（在主题根目录放一个名为 `light.mode` 的空文件也可以。）

### 启动和登录屏幕

启动时要求输入硬盘密码的屏幕和登录屏幕，都会在主题的 `background` 上用主题的 `accent` 颜色绘制 Omarchy 标志，密码字段用 `foreground`，密码错误时用 `red`。你不需要为它们额外提供任何东西，主题的 `unlock.png` 或 `preview-unlock.png` 也不会被用到。在搭载 Apple Silicon 的 Mac 上，无论用什么主题，硬盘密码屏幕都会保持 Omarchy 的默认外观。

### 为 Omarchy 未覆盖的应用配色

如果你用的应用不在上面的列表里，你可以用模板自己教会 Omarchy 为它配色。在 `~/.config/omarchy/themed/` 中放一个文件，文件名取它要生成的配置文件名再加上 `.tpl` 扩展名，然后用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及调色板其余颜色作为占位符来编写配置。每次你切换主题时，这个文件都会用该主题的颜色重新生成。

那个文件夹里有一个注释完整的 `alacritty.toml.tpl.sample` 可供你复制参考。它列出了所有可用的变量，还有 `_strip` 和 `_rgb` 修饰符，供那些希望颜色不带 `#` 或使用十进制 RGB 的应用使用。你的模板优先级高于 Omarchy 自带的模板，所以你也可以用这种方式覆盖内置应用的配色方式。

### 发布你的主题

要分享你的主题，把它放到一个公开的 git 服务器上，比如 GitHub。然后别人就可以在 Omarchy 菜单（`Super + Space`）里用 _Appearance > Theme > Install_ 通过那个 URL 安装它。

把仓库命名为 `omarchy-[themename]-theme`，安装后主题就会在主题选择菜单中正确地只显示为 `[themename]`。那个 `[themename]` 会成为主题的目录名，所以它有一些规则：

- 它必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会被自动转为小写。
- 其他任何字符，比如空格、引号或非英文字符，都会在安装时被拒绝。

所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能正常安装。

你可以向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送一个 pull request，让你的主题被添加到[额外主题页面](https://omarchy.org/themes/)。

### 已安装的主题可以包含什么

安装别人的主题应该只改变你桌面的外观，永远不该改变它运行什么。因此 Omarchy 会区别对待这两种主题：

- **你自己写的主题**，放在 `~/.config/omarchy/themes` 中，想包含什么都可以。这是你的机器、你的文件，Omarchy 会应用其中的全部内容。
- **通过 `omarchy theme install` 从别人仓库安装的主题**会保留所有与颜色有关的内容，并丢弃少数几个会在你机器上运行代码的文件。

从已安装主题中丢弃的内容，以及丢弃的原因：

| 文件 | 丢弃原因 |
| --- | --- |
| 任意 `.lua` 文件 | 主题的 `hyprland.lua` 是你的合成器在登录时运行的 Lua |
| 终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 终端配置指定了你的终端启动的程序 |
| `vscode.json` | 它指定了要安装的 VSCode 扩展 |

其他一切仍会完全按照主题作者编写的样子工作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和预览都会保留。只有被丢弃的内容会在你的机器上从 `colors.toml` 重新生成。所以如果你要发布主题，别把主题建立在那些文件之上。

Omarchy 通过主题内部是否有它自己的 git 仓库来区分这两种主题，而这正是 `omarchy theme install` 克隆时留下的东西。
