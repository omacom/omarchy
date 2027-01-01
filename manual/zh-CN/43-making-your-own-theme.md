# 制作你自己的主题

主题就是 `~/.config/omarchy/themes` 里的一个文件夹。它的核心是一个颜色文件 `colors.toml`，Omarchy 会用它为每个由其提供主题的应用生成配套配置。只要你的主题位于该文件夹里，它就会出现在主题选择菜单中。

制作主题有三种方式：

- **借助 agent。** 在 agents 面板中选择 _Vibe Studios > Theme_，从应用启动器打开 Theme Studio，或运行 `omarchy studio theme`，然后描述一种外观、一种氛围或一个地方。你的 agent 制作主题时，Theme Studio 会把该主题绘制成桌面模样。在窗口、菜单和面板以及仅壁纸之间切换预览，自己修改任何颜色或壁纸，满意后按 _Apply theme_。选择 _Full theme_ 可获得一个包含主题所能包含的一切的主题：明亮与暗黑、窗口圆角、间隙与边框、动画、半透明终端、菜单、光标和徽标。_Add to this theme_ 会补上主题缺少的内容，因此简单的主题日后也能不断丰富。
- **手动制作。** 复制一个现有主题作为基础（见 `/usr/share/omarchy/themes`），然后尽情调整到你满意为止。
- **使用 Aether。** 内置的 Aether 应用让你能通过一个赏心悦目的 GUI 来玩转颜色和搜索背景，从而创建新主题。用 `Super + Alt + Space` 从应用网格启动它。

### `colors.toml` 的主题范围

你必须调整的主要文件是 `colors.toml`。它定义了用于为以下内容生成配置的颜色集：

- 整个 Omarchy shell（顶栏、菜单、通知、OSD 和锁屏）和 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法和屏幕共享选择器
- 键盘背光
- 多个 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 明亮模式

如果你在制作明亮模式主题，请在 `colors.toml` 顶部设置 `mode = "light"`。然后它会自动与所有应用的明亮模式配对。（在主题根目录放一个名为 `light.mode` 的空文件也可以。）

### 启动和登录屏幕

启动时要求输入驱动器密码的屏幕以及登录屏幕，会在主题的 `background` 上以主题的 `accent` 颜色绘制 Omarchy 徽标，密码字段使用其 `foreground`，密码错误时使用 `red`。它们不需要附带任何额外内容，但主题可以提供这些内容：`splash/unlock.png` 会取代徽标的位置，`splash/shutdown.png` 会取代关机屏幕的图标。不超过 320 x 200 像素的小图片会被视为像素画，并按整数倍放大；较大的图片会以全分辨率平滑渲染（解锁图片最高 1920 x 1200，关机图片最高 960 x 540）。要让图片动起来，可在它旁边添加后续帧，如 `unlock-2.png`、`unlock-3.png` 等（或 `shutdown-2.png`），相同尺寸的图片最多 16 张：解锁图片会在驱动器解锁期间播放，关机图片会一直播放到机器关闭。`colors.toml` 旁边的 `unlock.png` 或 `preview-unlock.png` 不会被使用。在 Apple Silicon Mac 上，无论主题如何，驱动器密码屏幕都会保持 Omarchy 的默认外观。

### 启动声音

主题可以在你登录时用声音向你打招呼。在主题根目录添加一个约两秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；超过两秒半的内容会被截断。启动声音默认关闭，直到你在 _Appearance > Sounds > Startup_ 下将其开启，那里还会播放当前主题的声音供你试听。要再次试听，运行 `omarchy theme startup sound play`。

### 图标、光标、屏幕保护程序和字体

主题不止可以提供颜色，还可以自带以下每一项内容。它们会在你的主题启用时显示，人们自己选择的内容会在切换到下一个主题时恢复：

- `icons/` 存放应用图标，其布局与[图标集](39-themes.md)相同。要使用 Omarchy 已有的图标集，改为在 `theme.toml` 中命名它：在 `[icons]` 下写 `name = "Cutout"`。两者都存在时，你的图标会覆盖该图标集。
- `cursors/` 存放鼠标光标，其布局与光标集相同。
- `screensaver/` 存放循环播放的 `screensaver.mp4`，或供显卡绘制的 `screensaver.frag` 着色器。
- `fonts/` 存放用于栏、菜单和通知的字体。`family`（字体名称）和 `file`（其在文件夹中的文件）用于选定一种字体：对于带有 `colors.toml` 的主题，写在 `shell.toml` 的 `[font]` 下；对于带有 `theme.toml` 的主题，写在 `[shell.font]` 下，`theme.toml` 容纳整个主题并取代 `colors.toml` 的位置。终端会保留人们选择的字体，除非 `theme.toml` 在 `[terminal]` 下有 `font`。

### 为 Omarchy 未覆盖的应用提供主题

如果你使用的应用不在上面的列表中，你可以用模板教 Omarchy 自己为它提供主题。在 `~/.config/omarchy/themed/` 中放一个文件，文件名以它生成的配置命名并加上 `.tpl` 扩展名，然后用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及调色板的其余部分作为占位符来编写该配置。每次切换主题时，该文件都会用该主题的颜色重新生成。

该文件夹中有一个带完整注释的 `alacritty.toml.tpl.sample` 可供复制。它列出了你可以使用的每个变量，以及 `_strip` 和 `_rgb` 修饰符，供那些希望颜色不带 `#` 或以十进制 RGB 表示的应用使用。你的模板优先于 Omarchy 自带的模板，因此你也可以用这种方法覆盖内置应用的主题方式。

### 分发你的主题

要分享你的主题，把它放到公开的 git 服务器上，比如 GitHub。然后人们就可以在 Omarchy 菜单（`Super + Space`）中使用 _Appearance > Theme > Install_，通过该 URL 安装它。

将仓库命名为 `omarchy-[themename]-theme`，主题安装后在主题选择菜单中会正确地仅显示为 `[themename]`。该 `[themename]` 会成为主题的目录名，因此对它有一些规则：

- 它必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会为你转换为小写。
- 任何其他内容，如空格、引号或非英文字符，都会在安装时被拒绝。

因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能正常安装。

你可以向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送 pull request，让你的主题添加到[额外主题页面](https://omarchy.org/themes/)。

### 已安装主题可以包含什么

安装别人的主题应该改变的是你桌面的外观，永远不该改变它运行什么。因此 Omarchy 对两类主题区别对待：

- **你自己编写的主题**，位于 `~/.config/omarchy/themes`，可以包含任何你想要的内容。这是你的机器和你的文件，Omarchy 会应用其中的全部内容。
- **从别人仓库安装的主题**，通过 `omarchy theme install` 安装，会保留所有与颜色有关的内容，并丢弃少数会在你机器上运行代码的文件。

已安装主题中会被丢弃的内容及其原因：

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

除非主题有 `theme.toml`，否则其他一切仍会完全按照主题作者编写的方式工作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、预览以及任何图标、光标、屏幕保护程序和字体都会被保留。只有被丢弃的内容会在你的机器上根据 `colors.toml` 重新生成。因此，如果你在分发主题，不要围绕这些文件来构建它。改为把相同的外观放进 `theme.toml`，它们就能为每个安装它的人工作。

Omarchy 通过主题内部是否有自己的 git 仓库来区分这两类，这正是 `omarchy theme install` 在克隆时留下的东西。

## 用一个文件容纳整个主题

一个 `theme.toml` 可以容纳一切：颜色、终端的透明程度、窗口的布局、间隙、圆角、阴影、动画、标题栏和画框、栏、菜单和面板、鼠标光标以及“关于”中的徽标。它还可以排列栏、dock 和桌面上的图标，当你切换到另一个主题时，你原来的排列会恢复。那时只有图片放在它旁边，旧文件会被忽略。它也可以同时容纳主题的明亮和暗黑版本：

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
