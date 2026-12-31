# 制作你自己的主题

主题是 `~/.config/omarchy/themes` 中的一个文件夹。它的核心是一个颜色文件 `colors.toml`，Omarchy 会用它为自己主题化的每个应用生成相配的配置。只要你的主题位于该文件夹内，它就会出现在主题选择菜单中。

制作主题有三种方式：

- **使用 agent。** 在 agents 面板中选择 _Vibe Studios > Theme_，从应用启动器打开 Theme Studio，或运行 `omarchy studio theme`，然后描述一种外观、一种氛围或一个地点。在你的 agent 处理主题时，Theme Studio 会将其绘制成一个桌面。点击桌面可查看菜单和面板，再次点击则只查看壁纸，你可以自行更改任何颜色或壁纸，满意后按 _应用主题_。勾选 _完整主题_，即可获得包含主题所能包含一切内容的主题：浅色和深色、窗口圆角、间隙和边框、动画、半透明终端、菜单、光标和标志。_此主题中已有_ 会显示主题已有的内容，并补齐它缺少的内容，因此简单的主题以后也可以成长。
- **手动制作。** 复制一个现有主题作为基础（请查看 `/usr/share/omarchy/themes`），然后随心调整。
- **使用 Aether。** 附带的 Aether 应用让你能通过美观的 GUI 创建新主题，随意玩转颜色并搜索背景。从 `Super + Alt + Space` 的应用网格启动它。

### colors.toml 能主题化什么

你必须调整的主文件是 `colors.toml`。它定义了用于生成以下配置的颜色集：

- 整个 Omarchy shell（顶栏、菜单、通知、OSD 和锁屏）以及 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 及其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法和屏幕共享选择器
- 键盘背光
- 多个 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 浅色模式

如果你制作的是浅色模式主题，请在 `colors.toml` 顶部设置 `mode = "light"`。然后它会自动与所有应用的浅色模式配对。（在主题根目录放一个名为 `light.mode` 的空文件也可以。）

### 启动和登录屏幕

启动时要求输入驱动器密码的屏幕以及登录屏幕，会在主题的 `background` 上以主题的 `accent` 颜色绘制 Omarchy 标志，密码字段使用其 `foreground`，密码错误时使用 `red`。它们不需要你额外提供任何东西，但主题可以提供：`splash/unlock.png` 会取代标志的位置，`splash/shutdown.png` 会取代关机屏幕的图标。不超过 320 × 200 像素的小图片会被视为像素艺术，并按整数倍放大；较大的图片会以全分辨率平滑渲染（解锁图片最高 1920 × 1200，关机图片最高 960 × 540）。要让图片动起来，在它旁边添加后续帧，命名为 `unlock-2.png`、`unlock-3.png` 等（或 `shutdown-2.png`），最多可有 16 张相同尺寸的图片：解锁图片会在驱动器解锁期间播放，关机图片会一直播放到机器关闭。在 `colors.toml` 旁边放的 `unlock.png` 或 `preview-unlock.png` 不会被使用。在 Apple Silicon Mac 上，无论主题如何，驱动器密码屏幕都会保持 Omarchy 的默认外观。

### 启动声音

主题可以在你登录时用声音向你打招呼。在主题根目录添加一个约两秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；超过两秒半的部分会被截断。启动声音默认关闭，直到你在 _外观 > 声音 > 启动_ 下将其打开，那里还会播放当前主题的声音，让你试听。要再次试听，运行 `omarchy theme startup sound play`。

### 图标、光标、屏幕保护程序和字体

主题不止可以提供颜色，还能各自带来自己的这些内容。它们会在你的主题启用期间显示，而人们自己选择的内容会在切换到下一个主题时恢复：

- `icons/` 存放应用图标，其布局与[图标集](39-themes.md)相同。要使用 Omarchy 已有的图标集，改为在 `theme.toml` 中命名：`[icons]` 下的 `name = "Cutout"`。
- `cursors/` 存放鼠标光标，其布局与光标集相同。
- `screensaver/` 存放循环播放的 `screensaver.mp4`，或供显卡绘制的 `screensaver.frag` 着色器。
- `fonts/` 存放用于栏、菜单和通知的字体。`family`（字体名称）和 `file`（其在文件夹中的文件）用于选择一款字体：对于带有 `colors.toml` 的主题，在 `shell.toml` 的 `[font]` 下设置；对于带有 `theme.toml` 的主题，在 `[shell.font]` 下设置，`theme.toml` 包含整个主题，并取代 `colors.toml` 的位置。终端会保留人们选择的字体，除非 `theme.toml` 的 `[terminal]` 下有 `font`。

### 为 Omarchy 未涵盖的应用设置主题

如果你使用的应用不在上面的列表中，你可以通过模板教 Omarchy 自己为它设置主题。在 `~/.config/omarchy/themed/` 中放一个文件，文件名以它生成的配置文件命名，再加上 `.tpl` 扩展名，并使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及调色板其余部分作为占位符来编写配置。每次你切换主题时，该文件都会用该主题的颜色重新生成。

该文件夹中有一个带完整注释的 `alacritty.toml.tpl.sample` 可供复制。它列出了你可以使用的每个变量，还有 `_strip` 和 `_rgb` 修饰符，供那些希望颜色不带 `#` 或采用十进制 RGB 的应用使用。你的模板优先于 Omarchy 自带的模板，因此你也可以用它来覆盖内置应用的主题化方式。

### 分发你的主题

要分享你的主题，把它放到公开的 git 服务器上，例如 GitHub。然后人们就可以在 Omarchy 菜单（`Super + Space`）中使用 _外观 > 主题 > 安装_，并提供该 URL 来安装它。

将仓库命名为 `omarchy-[themename]-theme`，安装后主题在主题选择菜单中会正确地仅显示为 `[themename]`。这个 `[themename]` 会成为主题的目录名，因此它有以下规则：

- 必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会为你转换为小写。
- 其他任何内容，例如空格、引号或非英文字符，都会在安装时被拒绝。

因此，`omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能正常安装。

你可以通过向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送 pull request，让你的主题添加到[额外主题页面](https://omarchy.org/themes/)。

### 已安装的主题可以包含什么

安装别人的主题应该只改变你的桌面外观，绝不能改变它运行的内容。因此，Omarchy 对这两类主题区别对待：

- **你自己编写的主题**，位于 `~/.config/omarchy/themes` 中，可以包含你喜欢的任何内容。这是你的机器和你的文件，Omarchy 会应用其中全部内容。
- **从别人的仓库安装的主题**，使用 `omarchy theme install` 安装，会保留所有与颜色有关的内容，并删除少数会在你的机器上运行代码的文件。

已安装主题中会删除什么，以及为什么：

| 文件 | 删除原因 |
| --- | --- |
| 任何 `.lua` 文件 | 主题的 `hyprland.lua` 是你的合成器在登录时运行的 Lua |
| 终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 终端配置会指定你的终端启动的程序 |
| `vscode.json` | 它会指定要安装的 VSCode 扩展 |

除非主题有 `theme.toml`，否则其他所有内容仍会完全按照主题作者编写的方式工作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、预览，以及任何图标、光标、屏幕保护程序和字体都会保留。只有被删除的内容才会在你的机器上从 `colors.toml` 重新生成。因此，如果你要分发主题，不要围绕这些文件来构建它。改为将相同的外观放进 `theme.toml`，这样安装它的每个人都能用上。

Omarchy 通过主题内部是否有自己的 git 仓库来区分这两类主题，这正是 `omarchy theme install` 在克隆时留下的内容。

## 用一个文件容纳整个主题

一个 `theme.toml` 可以容纳一切：颜色、终端的透明程度、窗口布局、间隙、圆角、阴影、动画、标题栏和相框、栏、菜单和面板、鼠标光标，以及“关于”中的标志。它还可以排列桌面上的栏、dock 和图标，当你切换到另一个主题时，你自己的设置会恢复。然后它旁边只放图片，旧文件会被忽略。它还可以容纳主题的浅色和深色两个版本：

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

使用 `omarchy theme mode light` 和 `omarchy theme mode dark` 在它们之间切换。[所有设置都列在这里](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
