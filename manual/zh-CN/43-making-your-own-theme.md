# 打造你自己的主题

主题是 `~/.config/omarchy/themes` 中的一个文件夹。它的核心是一个颜色文件 `colors.toml`，Omarchy 会将它转化为它所主题化的每个应用的配套配置。只要你的主题位于那个文件夹中，它就会被列入主题选择菜单。

制作主题有三种方式：

- **借助 agent。** 在 agents 面板中选择 _Vibe Studios > Theme_，从应用启动器打开 Theme Studio，或者运行 `omarchy studio theme`，然后描述一种外观、一种氛围或一个地方。你的 agent 制作主题时，Theme Studio 会将主题绘制成桌面。点击桌面可以查看菜单和面板，再次点击则只查看壁纸，你也可以亲自更改任何颜色或壁纸，满意时按下 _Apply theme_。勾选 _A full theme_ 可以得到一个包含主题所能包含的一切的主题：明亮和暗黑、窗口圆角、间隙和边框、动画、半透明终端、菜单、光标和徽标。_In this theme_ 会显示一个主题拥有什么，并补上它所缺少的内容，因此一个简单的主题以后也能继续成长。
- **手动制作。** 复制一个现有主题作为基础（请查看 `/usr/share/omarchy/themes`），然后尽情调整到你满意为止。
- **使用 Aether。** 附带的 Aether 应用让你可以使用一个漂亮的 GUI 来创建新主题，你可以在其中玩转颜色并搜索背景。从应用网格通过 `Super + Alt + Space` 启动它。

### colors.toml 会主题化什么

你主要需要调整的文件是 `colors.toml`。它定义了用于为以下内容生成配置的颜色集：

- 整个 Omarchy shell（顶栏、菜单、通知、OSD 和锁屏）以及 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法和屏幕共享选择器
- 键盘背光
- 多个 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 明亮模式

如果你正在制作一个明亮模式主题，请在 `colors.toml` 顶部设置 `mode = "light"`。然后它会自动与所有应用的明亮模式配对。（在主题根目录放一个名为 `light.mode` 的空文件也可以。）

### 启动和登录屏幕

启动时询问驱动器密码的屏幕以及登录屏幕，会在你主题的 `background` 上以 `accent` 颜色绘制 Omarchy 徽标，密码字段使用 `foreground`，密码错误时使用 `red`。它们不需要你额外提供任何东西，但主题可以提供：一张 `splash/unlock.png` 可以取代徽标的位置，一张 `splash/shutdown.png` 可以取代关机屏幕的图标。不超过 320 x 200 像素的小图片会被视为像素艺术，并以整数倍放大；更大的图片会以全分辨率平滑渲染（解锁屏幕最高 1920 x 1200，关机屏幕最高 960 x 540）。放在 `colors.toml` 旁边的 `unlock.png` 或 `preview-unlock.png` 不会被使用。在 Apple Silicon Macs 上，无论主题如何，驱动器密码屏幕都会保留 Omarchy 的默认外观。

### 启动声音

主题可以在你登录时用声音向你打招呼。在主题根目录添加一个时长约两秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；超过两秒半的部分会被截断。启动声音默认关闭，直到你在 _Appearance > Sounds > Startup_ 下开启它，那里还会播放当前主题的声音，让你听听效果。要再次聆听，请运行 `omarchy theme startup sound play`。

### 图标、光标、屏保和字体

主题可以不止于颜色，还能带来属于自己的这些内容。它们会在你的主题启用时显示，而人们自己选择的内容会在切换到下一个主题时恢复：

- `icons/` 存放应用图标，其布局与[一个图标集](39-themes.md)相同。
- `cursors/` 存放鼠标光标，其布局与一个光标集相同。
- `screensaver/` 存放一个循环播放的 `screensaver.mp4`，或一个由显卡绘制的 `screensaver.frag` 着色器。
- `fonts/` 存放用于栏、菜单和通知的字体。`family` 是字体的名称，`file` 是它在文件夹中的文件，用它们来选择字体：对于带有 `colors.toml` 的主题，在 `shell.toml` 的 `[font]` 下设置；对于带有 `theme.toml` 的主题，在 `[shell.font]` 下设置，`theme.toml` 包含整个主题并取代 `colors.toml` 的位置。除非 `theme.toml` 在 `[terminal]` 下有一个 `font`，否则终端会保留人们自己选择的字体。

### 为 Omarchy 未涵盖的应用提供主题

如果你使用的应用不在上面的列表中，你可以用一个模板亲自教会 Omarchy 为它提供主题。在 `~/.config/omarchy/themed/` 中放一个文件，其名称以它生成的配置命名，并加上 `.tpl` 扩展名，然后使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及调色板的其余部分作为占位符来编写配置。每次切换主题时，该文件都会用那个主题的颜色重新生成。

那个文件夹中有一个带完整注释的 `alacritty.toml.tpl.sample` 可供复制参考。它列出了你可以使用的每个变量，以及 `_strip` 和 `_rgb` 修饰符，供那些希望颜色不带 `#` 或以十进制 RGB 表示的应用使用。你的模板优先于 Omarchy 自己的模板，因此你也可以用这种方法来覆盖内置应用的主题方式。

### 分发你的主题

要分享你的主题，请把它放到一个公共 git 服务器上，比如 GitHub。然后人们就可以在 Omarchy 菜单（`Super + Space`）中使用 _Appearance > Theme > Install_，通过那个 URL 安装它。

将仓库命名为 `omarchy-[themename]-theme`，安装后主题就会在主题选择菜单中正确地只显示为 `[themename]`。那个 `[themename]` 会成为主题的目录名称，因此它有以下规则：

- 它必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会为你自动转换为小写。
- 任何其他字符，如空格、引号或非英文字符，都会在安装时被拒绝。

因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都可以正常安装。

你可以通过向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送 pull request，让你的主题被添加到[额外主题页面](https://omarchy.org/themes/)。

### 已安装的主题可以包含什么

安装别人的主题应该改变你桌面的外观，永远不应该改变它运行什么。因此 Omarchy 对这两种主题区别对待：

- **你自己编写的主题**，位于 `~/.config/omarchy/themes` 中，可以包含任何你喜欢的内容。这是你的机器和你的文件，Omarchy 会应用其中的全部内容。
- **从别人的仓库安装的主题**，使用 `omarchy theme install` 安装，会保留所有与颜色有关的内容，并丢弃少数会在你的机器上运行代码的文件。

已安装的主题会丢弃什么，以及原因：

| 文件 | 被丢弃的原因 |
| --- | --- |
| 任何 `.lua` 文件 | 主题的 `hyprland.lua` 是你的合成器在登录时运行的 Lua |
| 终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 终端配置指定了你的终端启动的程序 |
| `vscode.json` | 它指定了一个要安装的 VSCode 扩展 |

除非主题有一个 `theme.toml`，否则其他一切都会完全按照主题作者编写的样子工作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、预览以及任何图标、光标、屏保和字体都会被保留。只有被丢弃的内容才会在你的机器上从 `colors.toml` 重新生成。因此，如果你要分发一个主题，不要围绕那些文件来构建它。改为把相同的外观放进 `theme.toml` 中，这样它们对每个安装它的人都有效。

Omarchy 通过主题内部是否有自己的 git 仓库来区分这两种主题，这正是 `omarchy theme install` 克隆时留下的东西。

## 用一个文件装下整个主题

一个 `theme.toml` 可以容纳一切：颜色、终端的透明程度、窗口的布局、间隙、圆角、阴影、动画、标题栏和相框、栏、菜单和面板、鼠标光标，以及 About 中的徽标。它还可以安排栏、dock 和桌面上的图标，当你切换到另一个主题时，你自己的安排会恢复。届时只有图片放在它旁边，较旧的文件会被忽略。它还可以包含一个主题的明亮和暗黑两个版本：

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
